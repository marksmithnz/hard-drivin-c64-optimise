; Span loop, rewritten. One pass per scanline. Same picture as the original.
; - the four screen pointers are reloaded only when an edge changes column or row
; - the end of the fill run is worked out with them, not on every line
        .setcpu "6502"
ROW      = $5A          ; pixel row 0-7
LEFTX    = $9D
RIGHTX   = $9C
LMASK    = $57
RMASK    = $EA
DITHER   = $99
FLIP     = $9A          ; now holds (pattern A eor pattern B)
        .org $0F14
span_loop:
        lda $CF
        ldy ROW
stepcall:
        jsr $FFFF               ; step both edges (operand patched)
        sty ROW
        lda DITHER
        eor FLIP
        sta DITHER
sw_row: lda span_loop           ; JMP when this line is above the view
        lda $DA
right_is:
        cmp #0
        bne new_right
r1:     lda $DC
left_is:
        cmp #0
        bne new_left
l1:
sw_right:
        lda span_loop           ; JMP when the span is off screen
sw_left:
        lda span_loop
        lda LEFTX
        cmp RIGHTX
        bne sw_cross
        ldy RMASK               ; both ends in one byte
        lda $52C0,y
        ldy LMASK
        sec
        sbc $5355,y
        tax
        eor #$FF
        sta $98
        txa
        and DITHER
        sta $DF
        ldy ROW
        lda ($C8),y
        and $98
        ora $DF
        ldx RMASK
        ora $52C5,x
        ldx LMASK
        ora $5350,x
put_one:
        sta ($C8),y
        jmp span_loop
new_right:
        sta right_is+1
        ldy #1
        lda ($DA),y
        sta $C4
        iny
        lda ($DA),y
        sta $C5
        lda $DA                 ; where the run of stores begins
        clc
        adc $96
        sta fill+1
        lda $DB
        adc #0
        sta fill+2
        jmp r1
new_left:
        sta left_is+1
        ldy #1
        lda ($DC),y
        sta $C8
        iny
        lda ($DC),y
        sta $C9
        jmp l1
sw_cross:
        lda span_loop           ; JMP when the edges have crossed
        ldx LMASK               ; left end
        ldy ROW                 ; old bits where the mask is 1, pattern elsewhere
        lda ($C8),y
        eor DITHER
        and $5355,x
        eor DITHER
        ora $5350,x
put_left:
        sta ($C8),y
        ldx RMASK               ; right end
        lda ($C4),y
        eor DITHER
        and $52CA,x
        eor DITHER
        ora $52C5,x
put_right:
        sta ($C4),y
        tya                     ; middle: X = row, run the unrolled stores
        tax
        ldy $97
        lda #$60
        sta ($DC),y
        lda DITHER
fill:   jsr $BDDB               ; start address set in new_right
        lda #$9D
        sta ($DC),y
        jmp span_loop
        .assert * <= $0FD5, error, "span too big"
