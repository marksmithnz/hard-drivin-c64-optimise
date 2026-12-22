; In-game REU code. Replaces draw_backdrop_buf0/buf1 ($ACDB-$AE54).
        .setcpu "6502"
STATUS=$DF00
CMD=$DF01
C64LO=$DF02
C64HI=$DF03
REULO=$DF04
REUMID=$DF05
REUBANK=$DF06
LENLO=$DF07
LENHI=$DF08
FETCH=$B1                       ; execute now, autoload, REU -> C64
FLAG=$047C                      ; selects one of two depth tables (0 or $80)
        .org $ACDB
; --- backdrop: 15 rows of 256 bytes, one DMA each. Entered with $01=$35 ---
reu_backdrop:
        ldy #0                  ; ground pattern page: 0=blank 1=AA,55 2=55,AA
        lda $036A
        beq @gp
        iny
        asl a
        bcs @gp
        iny
@gp:    sty gpage+1
        lda #0
        sta REUBANK
        sta LENLO
        sta $DF09
        sta $DF0A
        lda #1
        sta LENHI
        ldx #14
row:    lda $D012               ; keep clear of the splits at $99, $B8 and 0:
        sec                     ; wait if one is due within 8 lines
        sbc #$91
        cmp #8
        bcc row
        sbc #$1F
        cmp #8
        bcc row
        sbc #$80
        cmp #8
        bcc row
        lda rowlo,x
        sta C64LO
        lda rowhi,x
        ora $C0D5               ; $00 or $20: which screen buffer
        sta C64HI
        cpx #8
        bcs gpage
        cpx #5
        bcc blank
        lda $034A               ; horizon hidden?
        bne blank
        lda $A6BC               ; heading: byte offset into the panorama
        sta REULO
        lda hpage-5,x
        bne go
blank:  lda #0
        beq go0
gpage:  lda #1                  ; operand set above
go0:    ldy #0
        sty REULO
go:     sta REUMID
        lda #FETCH
        sta CMD
        dex
        bpl row
        lda #$36                ; KERNAL back in, as the original did
        sta $01
        rts
hpage:  .byte 4,6,8
rowlo:
.repeat 15,I
        .byte <($4020+I*320)
.endrepeat
rowhi:
.repeat 15,I
        .byte >($4020+I*320)
.endrepeat

; --- 3D scaling by table ---
transform_reu:                  ; called in place of transform_world ($01=$36)
        lda #$52
        sta C64LO
        lda #0
        sta C64HI
        sta LENHI
        sta $DF09
        sta $DF0A
        lda #2
        sta LENLO
        jmp $319F

; $40/$41 = scale(Y, $92/$93), sign in $05E1. X kept.
scale_reu:
        lda #0
        sta $05E1
        lda $93
        bpl @pos
        lda #$80
        sta $05E1
        lda #0
        sec
        sbc $92
        sta $92
        lda #0
        sbc $93
        sta $93
@pos:   stx savex+1
        ldx $92
        lda $2921,x
        ldx $93
        clc
        adc $28E1,x
        tax                     ; X = 8-bit multiplier
        tya
        asl a
        sta REULO               ; stays loaded for the second fetch
        txa
        rol a
        sta REUMID
        lda #0
        rol a
        ldx FLAG
        beq @f0
        ora #2
@f0:    ora #4
        sta REUBANK             ; banks 4-7: 16x8 products
        lda #FETCH
        sta CMD
        lda $52
        sta $40
        lda $53
        sta $41
        lda $92
        and #$3F
        cpy #$80                ; carry = Y bit 7
        rol a
        sta REUMID
        lda #2
        cpx #0
        beq @f1
        lda #3
@f1:    sta REUBANK             ; banks 2-3: fine part
        lda #FETCH
        sta CMD
        lda $52
        clc
        adc $40
        sta $40
        lda $53
        adc $41
        sta $41
savex:  ldx #0
        rts

; $40/$41 = scale(Y, 12)
scale12_reu:
        tya
        asl a
        sta REULO
        lda FLAG
        beq @f
        lda #1
@f:     ora #$0A                ; table at $1400
        rol a
        sta REUMID
        lda #0
        sta REUBANK
        sta $05E1
        lda #FETCH
        sta CMD
        lda $52
        sta $40
        lda $53
        sta $41
        rts
; the last call of each segment must also leave the depth scale in $50/$51
scale12_last:
        jsr scale12_reu
        lda FLAG
        beq @f
        lda $736E,y
        sta $50
        lda $73AE,y
        sta $51
        rts
@f:     lda $543C,y
        sta $50
        lda #0
        cpy #$F3
        rol a
        sta $51
        rts
code_end:
        .assert code_end <= $AE55, error, "too big"
        .export reu_backdrop,transform_reu,scale_reu,scale12_reu,scale12_last,code_end
