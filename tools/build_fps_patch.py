"""Build fps_counter.mon: an on-screen frame-rate counter for Hard Drivin' (C64, PAL).

Hooks the frame flip at $0AE1 (replaces `LDA $C0D5` with `JSR hook`).
Over each window of >= 100 ticks (50 Hz, ~2 s) it accumulates 501 (10 x 50.125 Hz) per rendered frame,
then divides by the ticks: result = fps * 10, rounded. It shows "d.d" in the top-left
of the 3D window, in the back buffer just before it is displayed. The backdrop redraws
that area every frame, so nothing needs cleaning up.

Usage: python -I tools/build_fps_patch.py   (writes fps_counter.mon and fps_counter.lst)
"""
import os
import sys

BASE = 0x553C          # 199 zero bytes, no references in the listing ($553C-$5602)
LIMIT = 0x5603
DATA = 0xCBC8          # 56 zero bytes after wait_raster_ff, no references ($CBC8-$CBFF)
DATA_LIMIT = 0xCC00
HOOK_SITE = 0x0AE1     # LDA $C0D5 (3 bytes) in the main loop, just before the flip

TICKS = 0xC0D6         # raster IRQ tick counter, reset at the start of every frame
BUFSEL = 0xC0D5        # $00 = buffer at $4000 being finished, $20 = buffer at $6000
# Where to draw: character row ROW (0-14) and byte columns COL..COL+2 of the bitmap.
# The 3D window is cols 4-35 (col 4 sits under a black mask sprite). Row 1 avoids the top
# lines of row 0, which the 24-row border may hide. If a game sprite covers the counter, change these.
ROW, COL = 1, 5
assert 0 <= ROW <= 14 and 5 <= COL <= 33
CELL1 = ROW * 320 + COL * 8          # offset from bitmap start ($4000 / $6000)
CELL2, CELL3 = CELL1 + 8, CELL1 + 16
COLRAM = 0xD800 + ROW * 40 + COL                    # colour RAM for those cells (%11 pixels use it)
WHITE = 0x01
FPS_K = 501            # 10 x PAL frame rate (50.125 Hz), so num / ticks = fps * 10

OPS = {
    # mnemonic: {mode: opcode}
    'lda': {'zp': 0xA5, 'imm': 0xA9, 'abs': 0xAD, 'absx': 0xBD, 'absy': 0xB9},
    'sta': {'zp': 0x85, 'abs': 0x8D, 'absx': 0x9D, 'absy': 0x99},
    'ldx': {'imm': 0xA2, 'abs': 0xAE},
    'ldy': {'imm': 0xA0},
    'adc': {'imm': 0x69, 'abs': 0x6D},
    'sbc': {'imm': 0xE9, 'abs': 0xED},
    'cmp': {'imm': 0xC9, 'abs': 0xCD},
    'inc': {'abs': 0xEE},
    'asl': {'abs': 0x0E, 'acc': 0x0A},
    'rol': {'abs': 0x2E, 'acc': 0x2A},
    'lsr': {'acc': 0x4A},
    'jsr': {'abs': 0x20},
    'clc': {'imp': 0x18}, 'sec': {'imp': 0x38}, 'tax': {'imp': 0xAA}, 'tay': {'imp': 0xA8},
    'txa': {'imp': 0x8A}, 'tya': {'imp': 0x98}, 'pha': {'imp': 0x48}, 'pla': {'imp': 0x68},
    'inx': {'imp': 0xE8}, 'dex': {'imp': 0xCA}, 'dey': {'imp': 0x88}, 'rts': {'imp': 0x60},
    'bcc': {'rel': 0x90}, 'bcs': {'rel': 0xB0}, 'bne': {'rel': 0xD0}, 'bpl': {'rel': 0x10},
}
SIZE = {'imp': 1, 'acc': 1, 'imm': 2, 'zp': 2, 'rel': 2, 'abs': 3, 'absx': 3, 'absy': 3}

# Program: list of items; operand expressions are Python evaluated with labels in scope.
P = []
def L(label): P.append(('label', label))
def I(mn, mode='imp', arg=None, note=''): P.append(('ins', mn, mode, arg, note))
def B(name, data): P.append(('data', name, data))
def ORG(addr, limit): P.append(('org', addr, limit))

# X and Y are not preserved: nothing after $0AE1 reads them before L_1E5A loads X.
ORG(BASE, LIMIT)
L('hook')
I('lda', 'zp', '0x01'); I('pha')
I('lda', 'imm', '0x35', 'I/O on, so colour RAM can be written')
I('sta', 'zp', '0x01')
# --- accumulate this frame: num += FPS_K, acc_ticks += this frame's ticks
I('clc'); I('lda', 'abs', 'num_lo'); I('adc', 'imm', f'{FPS_K & 0xFF}'); I('sta', 'abs', 'num_lo')
I('lda', 'abs', 'num_hi'); I('adc', 'imm', f'{FPS_K >> 8}'); I('sta', 'abs', 'num_hi')
I('clc'); I('lda', 'abs', 'acc_ticks'); I('adc', 'abs', f'{TICKS:#x}'); I('sta', 'abs', 'acc_ticks')
I('cmp', 'imm', '100', 'window of 100 ticks = 2 s')
I('bcc', 'rel', 'draw')
# --- fps10 = num / acc_ticks (16 iterations; remainder may reach 9 bits, handled via carry)
I('lda', 'imm', '0'); I('ldx', 'imm', '16')
L('dloop')
I('asl', 'abs', 'num_lo'); I('rol', 'abs', 'num_hi'); I('rol', 'acc')
I('bcs', 'rel', 'dsub'); I('cmp', 'abs', 'acc_ticks'); I('bcc', 'rel', 'dskip')
L('dsub')
I('sbc', 'abs', 'acc_ticks'); I('inc', 'abs', 'num_lo')
L('dskip')
I('dex'); I('bne', 'rel', 'dloop')
I('lda', 'abs', 'num_lo', 'quotient < 256, so num_hi is now 0')
I('cmp', 'imm', '100'); I('bcc', 'rel', 'okval'); I('lda', 'imm', '99', '10.0 fps shows as 9.9')
L('okval')
I('sta', 'abs', 'fps10')
I('lda', 'imm', '0'); I('sta', 'abs', 'num_lo'); I('sta', 'abs', 'acc_ticks')
# --- draw "d.d" into both bitmaps (fixed addresses, no patching)
L('draw')
I('lda', 'abs', 'fps10'); I('ldx', 'imm', '0')
L('tens')
I('cmp', 'imm', '10'); I('bcc', 'rel', 'tdone'); I('sbc', 'imm', '10'); I('inx'); I('bne', 'rel', 'tens')
L('tdone')
# A = tenths, X = whole fps.  glyph address = glyphs + digit*5 (glyphs does not cross a page)
I('sta', 'abs', 'g2 + 1'); I('asl', 'acc'); I('asl', 'acc'); I('adc', 'abs', 'g2 + 1')
I('adc', 'imm', 'glyphs & 0xFF'); I('sta', 'abs', 'g2 + 1')
I('txa'); I('sta', 'abs', 'g1 + 1'); I('asl', 'acc'); I('asl', 'acc'); I('adc', 'abs', 'g1 + 1')
I('adc', 'imm', 'glyphs & 0xFF'); I('sta', 'abs', 'g1 + 1')
I('ldy', 'imm', '7'); I('lda', 'imm', '0')
L('clr')
for buf in (0x4000, 0x6000):
    for cell in (CELL1, CELL2, CELL3):
        I('sta', 'absy', f'{buf + cell:#x}')
I('dey'); I('bpl', 'rel', 'clr')
I('lda', 'imm', '0x30', 'decimal point on line 5')
I('sta', 'abs', f'{0x4000 + CELL2 + 5:#x}'); I('sta', 'abs', f'{0x6000 + CELL2 + 5:#x}')
I('ldy', 'imm', '4')
L('gl')
L('g1'); I('lda', 'absy', 'glyphs', 'operand patched above')
I('sta', 'absy', f'{0x4000 + CELL1 + 1:#x}'); I('sta', 'absy', f'{0x6000 + CELL1 + 1:#x}')
L('g2'); I('lda', 'absy', 'glyphs', 'operand patched above')
I('sta', 'absy', f'{0x4000 + CELL3 + 1:#x}'); I('sta', 'absy', f'{0x6000 + CELL3 + 1:#x}')
I('dey'); I('bpl', 'rel', 'gl')
I('lda', 'imm', f'{WHITE:#x}'); I('ldx', 'imm', '2')
L('col')
I('sta', 'absx', f'{COLRAM:#x}'); I('dex'); I('bpl', 'rel', 'col')
I('pla'); I('sta', 'zp', '0x01')
I('lda', 'abs', f'{BUFSEL:#x}', 'the instruction the hook replaced')
I('rts')

# 3x5 font, multicolour pairs %11 per pixel: 111=$FC 101=$CC 001=$0C 100=$C0 010=$30 110=$F0
F = {'111': 0xFC, '101': 0xCC, '001': 0x0C, '100': 0xC0, '010': 0x30, '110': 0xF0}
FONT = ['111 101 101 101 111', '010 110 010 010 111', '111 001 111 100 111', '111 001 111 001 111',
        '101 101 111 001 001', '111 100 111 001 111', '111 100 111 101 111', '111 001 001 001 001',
        '111 101 111 101 111', '111 101 111 001 111']
ORG(DATA, DATA_LIMIT)
B('glyphs', [F[r] for g in FONT for r in g.split()])
B('num_lo', [0]); B('num_hi', [0]); B('acc_ticks', [0]); B('fps10', [0])


def assemble():
    labels = {}
    for pass_no in (1, 2):
        pc, limit = None, None
        segs = []         # list of (start, limit, [(addr, bytes, text)])
        for item in P:
            if item[0] == 'org':
                if segs and pc > limit:
                    sys.exit(f'segment at {segs[-1][0]:04X} too big: ends at {pc:04X}, limit {limit:04X}')
                pc, limit = item[1], item[2]
                segs.append((pc, limit, []))
                continue
            out = segs[-1][2]
            if item[0] == 'label':
                labels[item[1]] = pc
                continue
            if item[0] == 'data':
                labels[item[1]] = pc
                out.append((pc, bytes(item[2]), f'.byte ({len(item[2])})  ; {item[1]}'))
                pc += len(item[2])
                continue
            _, mn, mode, arg, note = item
            op = OPS[mn][mode]
            val = 0
            if arg is not None:
                try:
                    val = eval(arg, {}, labels)
                except NameError:
                    if pass_no == 2:
                        raise
                    val = pc if mode == 'rel' else 0xFFFF
            if mode in ('imp', 'acc'):
                b = bytes([op])
            elif mode in ('imm', 'zp'):
                b = bytes([op, val & 0xFF])
            elif mode == 'rel':
                off = val - (pc + 2)
                if pass_no == 2 and not -128 <= off <= 127:
                    sys.exit(f'branch out of range at {pc:04X}')
                b = bytes([op, off & 0xFF])
            else:
                b = bytes([op, val & 0xFF, (val >> 8) & 0xFF])
            text = f'{mn} {arg}' if arg is not None else mn
            if mode == 'imm':
                text = f'{mn} #{arg}'
            out.append((pc, b, text + (f'   ; {note}' if note else '')))
            pc += len(b)
        if pc > limit:
            sys.exit(f'segment at {segs[-1][0]:04X} too big: ends at {pc:04X}, limit {limit:04X}')
    if (labels['glyphs'] >> 8) != ((labels['glyphs'] + 49) >> 8):
        sys.exit('glyphs cross a page boundary')
    return segs, labels


def main():
    segs, labels = assemble()
    here = os.path.dirname(os.path.abspath(__file__))
    root = os.path.dirname(here)
    lines, lst = [], []
    inv = {v: k for k, v in labels.items()}
    for start, limit, out in segs:
        blob = b''.join(b for _, b, _ in out)
        for i in range(0, len(blob), 16):
            lines.append(f'> {start + i:04x} ' + ' '.join(f'{x:02x}' for x in blob[i:i + 16]))
        print(f'segment ${start:04X}-${start + len(blob) - 1:04X}: {len(blob)} bytes, {limit - start - len(blob)} spare')
        for a, b, t in out:
            lab = inv.get(a, '')
            lst.append(f'{a:04X}  {" ".join(f"{x:02X}" for x in b[:3]):<9} {lab + ":" if lab else "":<10} {t}')
        lst.append('')
    hook = labels['hook']
    lines.append(f'> {HOOK_SITE:04x} 20 {hook & 0xFF:02x} {hook >> 8:02x}')
    lines.append('x')
    lst.append(f'{HOOK_SITE:04X}  20 {hook & 0xFF:02X} {hook >> 8:02X}  (hook: was AD D5 C0 = LDA $C0D5)')
    with open(os.path.join(root, 'fps_counter.mon'), 'w', newline='\n') as f:
        f.write('\n'.join(lines) + '\n')
    with open(os.path.join(root, 'fps_counter.lst'), 'w', newline='\n') as f:
        f.write('\n'.join(lst) + '\n')


if __name__ == '__main__':
    main()
