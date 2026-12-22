#!/usr/bin/env python3
"""Rebuild the Hard Drivin' versions in ../builds from source.

    python tools/build.py                 build everything into build-output/
    python tools/build.py realtime        build one version
    python tools/build.py --check         build, then compare with builds/

Needs Python 3.8+, ca65 and ld65 (cc65), and exomizer 2.x. Each is looked for on
the PATH; or point at them with --exomizer FILE and --cc65 FOLDER.

Everything starts from builds/harddrivin_clean.prg: the original game with the
cracker intro removed. That file is a memory image packed twice:
  1. exomizer, removed here with "exomizer desfx"
  2. a run-length code, one 256-byte page at a time, unpacked by decode()
This script unpacks both, writes the patches over the image, and packs it again.
"""
import argparse, os, re, shutil, subprocess, sys, tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
STREAM = 0x0D50         # where the run-length data starts
VERSIONS = ('clean_fps', 'fastfill', 'fastfill_fps', 'reu', 'smooth', 'c128', 'realtime')
OUTPUT = {'reu': 'reu_fastfill_fps', 'smooth': 'reu_smooth', 'c128': 'c128_2mhz'}
SOURCES = {'reu': 'src', 'smooth': 'src', 'c128': 'src/c128', 'realtime': 'src/realtime'}

def jsr(a): return bytes([0x20, a & 255, a >> 8])
def jmp(a): return bytes([0x4C, a & 255, a >> 8])
def word(a): return bytes([a & 255, a >> 8])


# --- tools -----------------------------------------------------------------
class Tools:
    def __init__(self, exomizer, cc65):
        self.exo = self.find(exomizer or 'exomizer')
        self.ca65 = self.find(str(Path(cc65) / 'ca65') if cc65 else 'ca65')
        self.ld65 = self.find(str(Path(cc65) / 'ld65') if cc65 else 'ld65')
        self.tmp = Path(tempfile.mkdtemp(prefix='harddrivin-'))

    @staticmethod
    def find(name):
        p = shutil.which(name)
        if not p: sys.exit(f'Cannot find {name}. Install it or give its location (see --help).')
        return str(Path(p).resolve())

    def run(self, *cmd):
        r = subprocess.run([str(c) for c in cmd], cwd=self.tmp, stdout=subprocess.PIPE,
                           stderr=subprocess.STDOUT, universal_newlines=True)
        if r.returncode: sys.exit(f'Failed: {" ".join(map(str, cmd))}\n{r.stdout}')

    def assemble(self, source, config, out='%O', **defines):
        """Assemble and link one file. Returns its labels."""
        name = source.stem
        (self.tmp / f'{name}.cfg').write_text(config)
        d = [x for k, v in defines.items() for x in ('-D', f'{k}={v}')]
        self.run(self.ca65, *d, '-g', '-o', f'{name}.o', source)
        self.run(self.ld65, '-C', f'{name}.cfg', '-Ln', f'{name}.lbl', '-o', f'{name}.bin', f'{name}.o')
        return {l.split()[2][1:]: int(l.split()[1], 16) for l in (self.tmp / f'{name}.lbl').read_text().splitlines()}

    def read(self, name): return (self.tmp / name).read_bytes()
    def write(self, name, data): (self.tmp / name).write_bytes(bytes(data))

    def pack(self, raw):
        self.write('raw.prg', raw)
        self.run(self.exo, 'sfx', '0x80d', 'raw.prg', '-o', 'packed.prg')
        return self.read('packed.prg')


def one_segment(start, size):
    return f'MEMORY{{M:start=${start:X},size=${size:X},file=%O;}}SEGMENTS{{CODE:load=M,type=rw;}}\n'


# --- the game image --------------------------------------------------------
class Image:
    """The unpacked game, plus what is needed to pack it again."""
    def __init__(self, tools):
        self.t = tools
        tools.write('clean.prg', (ROOT / 'builds/harddrivin_clean.prg').read_bytes())
        tools.run(tools.exo, 'desfx', 'clean.prg', '-o', 'clean_raw.prg')
        self.raw = tools.read('clean_raw.prg')
        self.packed = bytearray(65536)
        self.packed[0x801:0x801 + len(self.raw) - 2] = self.raw[2:]
        self.fix = self.packed.find(bytes.fromhex('ad921be651'))    # LDA $1B92 / INC $51
        assert self.fix > 0
        self.zp = self.fix - 0x50                                   # its copy of zero page
        self.flags = self.page_flags()
        self.mem = self.decode()

    def page_flags(self):
        """(address, bit) for pages 2-255: bit set = page stored as it is."""
        z = bytearray(self.packed[self.zp:self.zp + 256]); group = z[0xF6]; ad = z[0x87]; out = []
        for _ in range(2, 256):
            carry = group >> 7; group = group << 1 & 255
            if carry: group = (group << 1 | 1) & 255; ad -= 1
            out.append((ad, z[ad] & 1)); z[ad] >>= 1
        return out

    def decode(self):
        b = self.packed; p = STREAM; out = bytearray(65536)
        for page in range(2, 256):
            a = page * 256
            if self.flags[page - 2][1]: out[a:a + 256] = b[p:p + 256]; p += 256; continue
            mark = b[p]; p += 1; y = 0
            while y < 256:
                c = b[p]; p += 1
                if c == mark:
                    n = min(b[p] or 256, 256 - y); out[a + y:a + y + n] = bytes([b[p + 1]]) * n; p += 2; y += n
                else: out[a + y] = c; y += 1
        return out

    @staticmethod
    def encode_page(d):
        unused = [x for x in range(256) if x not in d]
        mark = unused[0] if unused else min(range(256), key=d.count)
        r = bytearray([mark]); i = 0
        while i < 256:
            j = i
            while j < 256 and d[j] == d[i]: j += 1
            if j - i > 3 or d[i] == mark: r += bytes([mark, j - i & 255, d[i]])
            else: r += d[i:j]
            i = j
        return r

    def build(self, *patches):
        """Apply {address: bytes} patches and return a packed, runnable program."""
        img = bytearray(self.mem)
        for p in patches:
            for a, v in p.items(): img[a:a + len(v)] = v
        data = bytearray(); count = {}; flags = {}
        for page in range(2, 256):
            d = bytes(img[page * 256:page * 256 + 256]); e = self.encode_page(d); plain = len(e) >= 256
            data += d if plain else e
            ad = self.flags[page - 2][0]; c = count.get(ad, 0)
            flags[ad] = flags.get(ad, 0) | plain << c; count[ad] = c + 1
        n = bytearray(self.packed); n[STREAM:STREAM + len(data)] = data; last = STREAM + len(data) - 1
        # the start-up code moves the data to the top of memory: tell it the new length
        y = last - 0x50 & 255
        n[0x818] = y; n[0x81A:0x81C] = word(last - y); n[0x81D:0x81F] = word(0xFFFF - y)
        n[self.fix + 1:self.fix + 3] = word(0x10000 - len(data))
        for ad, v in flags.items(): n[self.zp + ad] = v
        return self.t.pack(b'\x01\x08' + n[0x801:last + 1])

    def expect(self, checks):
        """Stop if the game does not hold the bytes a patch is about to replace."""
        for a, h in checks.items():
            got = self.mem[a:a + len(h) // 2].hex()
            if got != h: sys.exit(f'Unexpected bytes at ${a:04X}: {got}, wanted {h}')


def monitor_patch(name):
    """Read a VICE monitor file made of '> address bytes' lines."""
    out = {}
    for l in (ROOT / name).read_text().splitlines():
        g = re.match(r'>\s*([0-9a-f]{4})\s+(.*)', l)
        if not g: continue
        a, d = int(g[1], 16), bytes.fromhex(g[2])
        run = next((k for k in out if k + len(out[k]) == a), None)      # join lines that follow on
        if run is None: out[a] = d
        else: out[run] += d
    return out


# --- REU -------------------------------------------------------------------
def reu_patches(img, lab):
    p = {0xACDB: img.t.read('reu_game.bin'), 0xAC00: jsr(lab['reu_backdrop']) + jmp(0xAC0E), 0x0AC8: jsr(lab['transform_reu'])}
    for a in (0x31FE, 0x3236, 0x3276, 0x32AE): p[a] = jsr(lab['scale_reu'])
    for a in (0x3211, 0x3249, 0x3289): p[a] = jsr(lab['scale12_reu']) + jmp(a + 11)
    p[0x32C1] = jsr(lab['scale12_last']) + jmp(0x32CC)
    return p

def reu_tables(img, scale12, size, module=None):
    """Write the tables that reu_boot.s includes. scale12 = offset of the times-12 table."""
    m = bytearray(img.mem)
    m[0x736E:0x74AE] = (ROOT / 'tools/depth_table.bin').read_bytes()   # filled in at race start
    b0 = bytearray(size)
    b0[0x100:0x200] = b'\xAA\x55' * 128; b0[0x200:0x300] = b'\x55\xAA' * 128        # ground
    for p in range(3): b0[0x400 + p * 512:0x600 + p * 512] = m[0xFC28 + p * 256:0xFD28 + p * 256] * 2   # mountains, doubled
    high = lambda x: m[0x2921 + (x & 255)] + m[0x28E1 + (x >> 8)] & 255
    curve = lambda c, n: m[(m[0x2861 + c] | m[0x28A1 + c] << 8) + n]
    depth = [m[0x543C + y] | (256 if y >= 0xF3 else 0) for y in range(256)] + [m[0x736E + y] | m[0x73AE + y] << 8 for y in range(256)]
    fine = [high(d) for d in depth]
    for i, d in enumerate(depth):
        v = (d * high(12) & 0xFFFF) + (fine[i] * 12 + curve(d & 63, 12) if d else 0)
        b0[scale12 + 2 * i:scale12 + 2 * i + 2] = word(v & 0xFFFF)
    if module: b0[module[0]:module[0] + len(module[1])] = module[1]
    w = img.t.write
    w('t_bank0.bin', b0); w('t_depth.bin', b''.join(map(word, depth)))
    w('t_q.bin', b''.join(bytes([q, 0]) for q in fine)); w('t_cidx.bin', [d & 63 for d in depth])
    w('t_curve.bin', [curve(c, n) for n in range(64) for c in range(64)])

def with_boot(img, src, game):
    """Put the REU start-up program in front of the packed game."""
    entry = int(re.search(rb'\x9e *(\d+)', game[2:20])[1])
    img.t.write('t_game.bin', game[2:])
    img.t.assemble(src / 'reu_boot.s', one_segment(0x7FF, 0xC800), ENTRY=entry)
    return img.t.read('reu_boot.bin')


# --- driving ---------------------------------------------------------------
DRIVE_CHECKS = {0x0A27: 'a9008dd6c0', 0xB085: '20f49d', 0x0AA1: '20212a', 0x0AAA: '202933', 0x3340: '2055ae',
                0x2CF5: '6dd005', 0xAB12: 'cecc05', 0xAAEA: 'a901', 0xAAFC: 'a905', 0xAAD2: '4c2fca',
                0x3364: 'ad5c03', 0xA8AA: '6908', 0xA8D3: '6908'}
FAST_CHECKS = {0x09E5: '20de7a', 0x0A0E: '4c1e7a', 0x0ADA: 'c905', 0xB10A: 'a9f28df0afa9af8df1afa9008d12d0',
               0xB073: 'a9398df0afa9b28df1afa9998d12d0', 0x31FE: '20c730', 0x0AAD: 'a9ea8d0074', 0x0AC5: '20f0ca'}

def drive_config(stub, module, fast):
    seg = [('R', 0xAE55, 0x39, 'RES', 'res'), ('S', stub, 0x5F80 - stub, 'STUB', 'stub'), ('M', 0x7410, module, 'MOD', 'mod')]
    if fast: seg += [('L', 0x2A8, 0x40, 'LOW', 'low'), ('L2', 0x2E9, 0x17, 'LOW2', 'low2'),
                     ('A', 0xAAD, 0x18, 'MAIN', 'main'), ('B', 0xAC00, 0xE, 'BACK', 'back')]
    mem = ''.join(f'{n}:start=${a:X},size=${s:X},file="dr_{f}.bin"{",fill=yes" if n == "M" else ""};' for n, a, s, _, f in seg)
    return f'MEMORY{{{mem}}}SEGMENTS{{{"".join(f"{g}:load={n},type=rw;" for n, _, _, g, _ in seg)}}}\n'

def drive_patches(img, L, stub):
    r = img.t.read; img.expect(DRIVE_CHECKS)
    return {0xAE55: r('dr_res.bin').ljust(0x39, b'\0'), stub: r('dr_stub.bin'),
            0x0A27: jsr(L['load_module']) + b'\xEA\xEA',        # start of the main loop
            0xB085: jsr(L['irq_sample']),                       # 50 Hz: joystick and clock
            0x0AA1: jsr(L['drive']), 0x0AAA: jsr(L['move']), 0x3340: b'\xEA' * 3,
            0xAB12: jmp(L['offroad']), 0xAAEA: b'\xA9\x02', 0xAAFC: b'\xA9\x32',    # 20 s off-road
            0xAAD2: jmp(L['score'])}

def fast_patches(img, L, lab):
    """2 MHz in the border, and the 20 fps limit."""
    r = img.t.read; img.expect(FAST_CHECKS)
    vec = lambda a, line: bytes([0xA9, a & 255, 0x8D, 0xF0, 0xAF, 0xA9, a >> 8, 0x8D, 0xF1, 0xAF, 0xA9, line])
    return {0x02A8: r('dr_low.bin'), 0x02E9: r('dr_low2.bin'), 0x0AAD: r('dr_main.bin'), 0xAC00: r('dr_back.bin'),
            0x09E5: jsr(L['restart']), 0x0A0E: jmp(L['timeup']), 0x0ADB: b'\x02',
            0xB10A: vec(L['fast_on'], 251), 0xB073: vec(L['fast_off'], 45), 0x31FE: jsr(L['first_scale']),
            0x32C1: jsr(lab['scale12_last']) + jsr(L['release']) + jmp(0x32CC),
            0x5580: jsr(L['fpsfmt']) + b'\xEA' * 3}


# --- polygon filler and real-time stunts -----------------------------------
def span_patches(img, L, S):
    """The new span loop has moved, so repoint the 100 places that modify it."""
    m = img.mem; p = {}
    old = {0x0F27: 'sw_row', 0x0F3F: 'sw_right', 0x0F42: 'sw_left', 0x0F72: 'put_one', 0x0F77: 'sw_cross', 0x0F8F: 'put_left', 0x0FA6: 'put_right'}
    moved = {a: S[n] for a, n in old.items()}
    moved[0x0F19] = S['stepcall'] + 1; moved[0x0F1A] = S['stepcall'] + 2
    for i in range(0x600, 0x2410):
        t = m[i + 1] | m[i + 2] << 8
        if not 0xF14 <= i < 0xFD5 and m[i] in (0x8D, 0x6C) and t in moved: p[i + 1] = word(moved[t])
    assert len(p) == 100, len(p)
    for i in (0x1325, 0x13DF, 0x13E6, 0x14B0, 0x14B7, 0x156F, 0x1576): del p[i + 1]; p[i] = jsr(L['offscreen'])
    img.expect({0x0FD5: '207621', 0x1158: '200022', 0x134E: '903f', 0x140F: '903f', 0x166C: 'a5cf4cd315', 0x16FF: 'a5cf4c7116',
                0x3E26: 'f9253f', 0x3EBA: '79253f', 0x3ECF: '79253f', 0x3EE1: '6dd005', 0x3439: 'c95790'})
    p.update({0x0F14: img.t.read('span.bin'), 0x0FD5: jsr(L['setup_right']), 0x1158: jsr(L['setup_left']),
              0x1A56: bytes(a ^ b for a, b in zip(m[0x1A4F:0x1A56], m[0x1A56:0x1A5D])),     # dither: b becomes a eor b
              0x134F: b'\x86', 0x1410: b'\x83', 0x166C: jmp(0x15D3), 0x16FF: jmp(0x1671),   # edge steppers: skip a reload
              0x3E26: b'\xED' + word(L['climb']), 0x3EBA: b'\x6D' + word(L['climb']), 0x3ECF: b'\x6D' + word(L['climb']),
              0x3EE1: b'\x6D' + word(L['step']), 0x3439: jmp(L['loopcheck'])})
    return p


# --- versions --------------------------------------------------------------
def build(img, name):
    fps, fill = monitor_patch('fps_counter.mon'), monitor_patch('fastfill_patch.mon')
    if name == 'clean_fps': return img.build(fps)
    if name == 'fastfill_fps': return img.build(fps, fill)
    if name == 'fastfill':          # patched in place, without repacking the pages
        raw = img.raw
        for a, v in fill.items():
            was = bytes(img.mem[a:a + len(v)])
            if was == v: continue
            assert raw.count(was) == 1, hex(a); raw = raw.replace(was, v)
        return img.t.pack(raw)

    t = img.t; src = ROOT / SOURCES[name]
    lab = t.assemble(src / 'reu_game.s', one_segment(0xACDB, 0x17A))
    parts = [fps, fill, reu_patches(img, lab)]
    if name == 'reu':
        reu_tables(img, 0x1000, 0x1400)
        return with_boot(img, src, img.build(*parts))

    fast = name != 'smooth'; stub = 0x5F58 if fast else 0x5F56; defs = {}
    if fast: defs = {'SCALE': lab['scale_reu'], 'BACKDROP': lab['reu_backdrop']}
    if name == 'realtime':
        S = t.assemble(src / 'span.s', one_segment(0x0F14, 0xC1))
        defs.update(FILL=S['fill'], RIGHTIS=S['right_is'], LEFTIS=S['left_is'], SWRIGHT=S['sw_right'])
    L = t.assemble(src / 'drive.s', drive_config(stub, 0x310 if name == 'realtime' else 0x300, fast), **defs)
    parts.append(drive_patches(img, L, stub))
    if fast: parts.append(fast_patches(img, L, lab))
    if name == 'realtime': parts.append(span_patches(img, L, S))
    if fast: reu_tables(img, 0x1400, 0x1800, (0x1010, t.read('dr_mod.bin')))
    else: reu_tables(img, 0x1000, 0x1800, (0x1410, t.read('dr_mod.bin')))
    return with_boot(img, src, img.build(*parts))


def main():
    ap = argparse.ArgumentParser(description="Rebuild the Hard Drivin' versions from source.")
    ap.add_argument('version', nargs='*', help='one or more of: ' + ', '.join(VERSIONS) + ' (default: all)')
    ap.add_argument('-o', '--output', default=str(ROOT / 'build-output'), help='output folder (default: build-output)')
    ap.add_argument('--check', action='store_true', help='compare the results with builds/')
    ap.add_argument('--exomizer', help='path to exomizer'); ap.add_argument('--cc65', help='folder holding ca65 and ld65')
    a = ap.parse_args()
    for v in a.version:
        if v not in VERSIONS: ap.error(f'unknown version {v}; choose from {", ".join(VERSIONS)}')
    out = Path(a.output); out.mkdir(parents=True, exist_ok=True); t = Tools(a.exomizer, a.cc65); bad = 0
    try:
        img = Image(t)
        for v in a.version or VERSIONS:
            data = build(img, v); f = f'harddrivin_{OUTPUT.get(v, v)}.prg'; (out / f).write_bytes(data); note = ''
            if a.check:
                ref = ROOT / 'builds' / f
                same = ref.exists() and ref.read_bytes() == data; bad += not same
                note = '  identical to builds/' if same else '  DIFFERS from builds/'
            print(f'{f:36}{len(data):6} bytes{note}')
    finally: shutil.rmtree(t.tmp, ignore_errors=True)
    return 1 if bad else 0

if __name__ == '__main__': sys.exit(main())
