; Boot program: checks for the REU, fills it with tables, then starts the packed game.
        .setcpu "6502"
CMD=$DF01
STASH=$90
DEST=$0801
src=$FB
dst=$FD
        .segment "CODE"
        .org $07FF
        .word $0801
        .word bend
        .word 2026
        .byte $9E,"2061",0
bend:   .word 0
        .assert * = $080D, error, "sys"
        sei
        lda #$35
        sta $01
        lda #0
        sta $D020
        sta $D021
        sta $D015
        lda #$1B
        sta $D011
        ldx #0
@cls:   lda #$20
        sta $0400,x
        sta $0500,x
        sta $0600,x
        sta $06E8,x
        lda #1
        sta $D800,x
        sta $D900,x
        sta $DA00,x
        sta $DAE8,x
        inx
        bne @cls
        lda #$15
        sta $D018
        lda #$C8
        sta $D016
        lda #$03
        sta $DD00
        ldx #0
@m:     lda msg1,x
        beq @det
        sta $0400+11*40+7,x
        inx
        bne @m
; --- detect: banks 0,2,3,4,7 must be separate memory (512 KB or more) ---
@det:   ldx #4
@w:     lda banks,x
        sta cell
        jsr onebyte
        lda #STASH
        sta CMD
        dex
        bpl @w
        ldx #4
@r:     lda #$FF
        sta cell
        jsr onebyte
        lda #STASH+1
        sta CMD
        lda cell
        cmp banks,x
        bne noreu
        dex
        bpl @r
        jmp fill
noreu:  ldx #0
@n:     lda msg2,x
        beq *
        sta $0400+13*40+4,x
        inx
        bne @n
onebyte:lda #<cell
        sta $DF02
        lda #>cell
        sta $DF03
        lda #$F0
        sta $DF04
        lda #$FF
        sta $DF05
        lda banks,x
        sta $DF06
        lda #1
        sta $DF07
        lda #0
        sta $DF08
        sta $DF09
        sta $DF0A
        rts
banks:  .byte 0,2,3,4,7
cell:   .byte 0

; --- bank 0: blank, ground, panorama, scale(Y,12) ---
fill:   lda #<bank0
        sta $DF02
        lda #>bank0
        sta $DF03
        lda #0
        sta $DF04
        sta $DF05
        sta $DF06
        sta $DF07
        lda #>(bank0_end-bank0)
        sta $DF08
        lda #STASH
        sta CMD
; --- banks 4-7: n * depth, n=0..255, two depth tables ---
        lda #0
        sta flag
p1:     jsr clracc
        lda #0
        sta n
p1n:    lda n
        asl a
        sta mid
        lda flag
        rol a
        ora #4
        sta bank
        lda #<acc
        ldx #>acc
        jsr stash512
        ldx #0                  ; acc += depth
la:     clc
        lda acc,x
d0:     adc depth,x
        sta acc,x
        lda acc+1,x
d1:     adc depth+1,x
        sta acc+1,x
        clc
        lda acc+256,x
d2:     adc depth+256,x
        sta acc+256,x
        lda acc+257,x
d3:     adc depth+257,x
        sta acc+257,x
        inx
        inx
        bne la
        inc n
        bne p1n
; --- banks 2-3: n * q + curve ---
        jsr clracc
        lda #<curve
        sta src
        lda #>curve
        sta src+1
        lda #0
        sta n
p2n:    ldx #0                  ; first half of the Y range, then second
lb:     txa
        lsr a
        tax
q2:     ldy cidx,x
        txa
        asl a
        tax
        lda acc,x
        clc
        adc (src),y
        sta out,x
        lda acc+1,x
        adc #0
        sta out+1,x
        inx
        inx
        bne lb
lc:     txa
        lsr a
        tax
q3:     ldy cidx+128,x
        txa
        asl a
        tax
        lda acc+256,x
        clc
        adc (src),y
        sta out+256,x
        lda acc+257,x
        adc #0
        sta out+257,x
        inx
        inx
        bne lc
        lda n
        asl a
        sta mid
        lda flag
        ora #2
        sta bank
        lda #<out
        ldx #>out
        jsr stash512
        ldx #0                  ; acc += q
ld_:     clc
        lda acc,x
e0:     adc qtab,x
        sta acc,x
        lda acc+1,x
        adc #0
        sta acc+1,x
        clc
        lda acc+256,x
e1:     adc qtab+256,x
        sta acc+256,x
        lda acc+257,x
        adc #0
        sta acc+257,x
        inx
        inx
        bne ld_
        lda src
        clc
        adc #64
        sta src
        bcc @e
        inc src+1
@e:     inc n
        lda n
        cmp #64
        beq p2done
        jmp p2n
p2done:
        lda flag
        bne launch
        inc flag
        inc d0+2                ; second depth table
        inc d0+2
        inc d1+2
        inc d1+2
        inc d2+2
        inc d2+2
        inc d3+2
        inc d3+2
        inc e0+2
        inc e0+2
        inc e1+2
        inc e1+2
        inc q2+2
        inc q3+2
        jmp p1
clracc: ldx #0
        txa
@z:     sta acc,x
        sta acc+256,x
        inx
        bne @z
        rts
stash512:
        sta $DF02
        stx $DF03
        lda #0
        sta $DF04
        sta $DF07
        lda mid
        sta $DF05
        lda bank
        sta $DF06
        lda #2
        sta $DF08
        lda #STASH
        sta CMD
        rts
; --- move the packed game to $0801 and run it ---
launch: ldx #mover_end-mover-1
@k:     lda mover,x
        sta $0340,x
        dex
        bpl @k
        lda #<game
        sta src
        lda #>game
        sta src+1
        lda #<DEST
        sta dst
        lda #>DEST
        sta dst+1
        ldy #0
        ldx #>(game_end-game)+1
        jmp $0340
mover:  lda (src),y
        sta (dst),y
        iny
        bne mover
        inc src+1
        inc dst+1
        dex
        bne mover
        lda #$37
        sta $01
        jmp ENTRY
mover_end:
n:      .byte 0
flag:   .byte 0
mid:    .byte 0
bank:   .byte 0
.macro scr s
  .repeat .strlen(s),I
    .if .strat(s,I) >= $41 && .strat(s,I) <= $5A
      .byte .strat(s,I)-$40
    .else
      .byte .strat(s,I)
    .endif
  .endrepeat
  .byte 0
.endmacro
msg1:   scr "PREPARING REU TABLES..."
msg2:   scr "THIS VERSION NEEDS A 512K+ REU"
        .res ($100-(*&$FF))&$FF
bank0:  .incbin "t_bank0.bin"
bank0_end:
depth:  .incbin "t_depth.bin"
qtab:   .incbin "t_q.bin"
cidx:   .incbin "t_cidx.bin"
curve:  .incbin "t_curve.bin"
acc:    .res 512
out:    .res 512
game:   .incbin "t_game.bin"
game_end:
        .assert game_end < $CF00, error, "too big"
