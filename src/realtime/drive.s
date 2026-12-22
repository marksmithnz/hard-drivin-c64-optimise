; Time-based driving. Stored in the REU, copied to $7410 at the start of every frame
; (over the horizon-copy code, which the REU backdrop made redundant).
        .setcpu "6502"
NOMINAL  = 12           ; 1/50 s ticks per "original" frame: sets the car's pace (4.2 a second)
MAXDT    = 20           ; frames slower than 2.5 fps run in slow motion
RATE     = $2B          ; steering: 1/256 notch per tick (centre to full lock in 0.5 s)
CENTRE   = $30          ; self-centring speed
LOOPSPEED = 20          ; loop: 1/8 steps per original frame (was 16 per drawn frame)
OFFROADT = 50           ; ticks per off-road second

SPEED    = $05D0        ; car speed 0-8 (the original also used this as distance per frame)
STEER    = $05E6        ; wheel notch: 4 = full right, 8 = straight, 12 = full left
LATERAL  = $05E5        ; sideways movement per frame
SIDE     = $05CE        ; the same, signed
HEADING  = $0476
STUNT    = $034A
JOY      = $035C
LIMIT    = $0ADB        ; operand of the frame limiter's compare

        .segment "RES"          ; resident at $AE55 (old steering routine)
        .org $AE55
irq_sample:                     ; every frame interrupt, 50 Hz
        inc tick
        lda $DC01
        and #$10                ; fire held = changing gear, not steering
        beq @out
        lda $DC01
        and #$04
        bne @a
        inc lcount
@a:     lda $DC01
        and #$08
        bne @out
        inc rcount
@out:   jmp $9DF4               ; the call this replaced (sound)
tick:   .byte 0
last:   .byte 0
lcount: .byte 0
rcount: .byte 0
steerlo:.byte $80               ; fraction of STEER
steerhi:.byte 8                 ; what we last wrote to STEER
acc:    .res 7                  ; remainders for scale
; points are added once per frame on the road; entered from $AAD2. Resident because
; race set-up also calls it, before the module is loaded.
score:  lda turns
        beq @x
        jmp $CA2F
@x:     rts
turns:  .byte 0
        .assert * <= $AE8E, error, "RES"

        .segment "STUB"
        .org $5F58              ; blank half of a gauge needle no speed reaches
load_module:
        jsr slowdown            ; returns A = 0
        sta $DF06
        lda #$10                ; also the low byte of the length: $310 bytes
        sta $DF07
        sta $DF02
        sta $DF04
        sta $DF05
        lda #$74
        sta $DF03
        lda #3
        sta $DF08
        lda #$B1
        sta $DF01
        jmp begin
border: .byte 0                 ; 1 while the beam is above or below the picture
hold:   .byte 1                 ; 1 = stay at 1 MHz (REU work, menus)
        .assert * <= $5F80, error, "STUB"

        .segment "MOD"
        .org $7410
begin:  lda #0
        sta $C0D6               ; frame limiter starts here
        lda tick                ; how long did the last frame take?
        tax
        sec
        sbc last
        stx last
        sta dtreal
        cmp #MAXDT
        bcc @ok
        lda #MAXDT
@ok:    sta dt
        lda LIMIT               ; alternate 2 and 3 ticks: 20 fps on average
        and #1
        eor #3
        sta LIMIT
        jmp release

; FPS counter: A = frames per second * 10. From 10 up, show two whole digits.
fpsfmt: lda $CBFA
        ldy #$30                ; decimal point
        cmp #100
        bcc @s
        ldy #$FF
@d:     iny
        sbc #10
        bcs @d
        tya
        ldy #0
@s:     sty $55D4
        rts

; X = remainder slot, A = amount per original frame. Returns amount for this frame.
scale:  sta mag
        lda #0
        sta quot
        ldy dt
        beq @z
        lda acc,x
@l:     clc
        adc mag
@s:     cmp #NOMINAL
        bcc @n
        sbc #NOMINAL
        inc quot
        bne @s
@n:     dey
        bne @l
        sta acc,x
@z:     lda quot
        rts

; replaces the call to gearbox_update
drive:  jsr steering
        lda #1
        ldx #0
        jsr scale
        sta turns
        lda SPEED
        ldx #1
        jsr scale
        cmp #12                 ; the bend tables stop at 11
        bcc @raw
        lda #11
@raw:   sta step
        lda #8                  ; traffic
        ldx #2
        jsr scale
        sta $A8AB
        sta $A8D4
        sta $3E95               ; falling, when too slow for the jump
        sta $3EA6
        ldy SPEED               ; climbing and landing on the bridge
        lda $3F25,y
        ldx #5
        jsr scale
        sta climb
        lda #LOOPSPEED          ; round the loop
        ldx #6
        jsr scale
        sta $3F43
        sta $3F54
        sta $3F68
        sta $3F79
        lda #<step              ; lap restart uses this frame's distance
        sta $2CF6
        lda #>step
        sta $2CF7
        lda SPEED
        pha
        lda $A62E               ; engine note
        pha
        lda $A62F
        pha
        jsr $2A21
        lda turns               ; speed may change only once per original frame
        bne @keep
        pla
        sta $A62F
        pla
        sta $A62E
        pla
        sta SPEED
        jmp @fix
@keep:  pla
        pla
        pla
@fix:   lda #<SPEED
        sta $2CF6
        lda #>SPEED
        sta $2CF7
        rts

steering:
        lda lcount              ; collect the taps since the last frame
        sta lt
        lda rcount
        sta rt
        lda #0
        sta lcount
        sta rcount
        lda STEER               ; did the game straighten the wheel (road edge, crash)?
        cmp steerhi
        beq @same
        sta steerhi
        lda #$80
        sta steerlo
        rts
@same:  lda $0349               ; no control during crashes and replays
        bmi @nj
        lda $05D6
        bne @nj
        lda lt
        cmp rt
        bcc @right
        bne @left
@nj:    jmp @none
@left:
        ldx lt                  ; left: towards 12
        jsr clampx
        lda steerhi
        cmp #8
        bcs @l
        jsr straight            ; opposite lock: go through centre at once
@l:     lda steerlo
        clc
        adc #RATE
        sta steerlo
        bcc @l1
        inc steerhi
@l1:    lda steerhi
        cmp #12
        bcc @l2
        lda #$80
        sta steerlo
        lda #12
        sta steerhi
        bne @store
@l2:    dex
        bne @l
        beq @atleast
@right: ldx rt
        jsr clampx
        lda steerhi
        cmp #9
        bcc @r
        jsr straight
@r:     lda steerlo
        sec
        sbc #RATE
        sta steerlo
        bcs @r1
        dec steerhi
@r1:    lda steerhi
        cmp #5
        bcs @r2
        lda #$80
        sta steerlo
        lda #4
        sta steerhi
        bne @store
@r2:    dex
        bne @r
        lda steerhi             ; the lightest tap still moves one notch
        cmp #8
        bne @store
        dec steerhi
        lda #$FF
        sta steerlo
        bne @store
@atleast:
        lda steerhi
        cmp #8
        bne @store
        inc steerhi
        lda #0
        sta steerlo
@store: lda steerhi
        sta STEER
        rts
@none:  ldx dt                  ; hands off: return to straight
        beq @store
@c:     lda steerhi
        cmp #8
        beq @centred
        bcs @cl
        lda steerlo
        clc
        adc #CENTRE
        sta steerlo
        bcc @cn
        inc steerhi
        jmp @cn
@cl:    lda steerlo
        sec
        sbc #CENTRE
        sta steerlo
        bcs @cn
        dec steerhi
@cn:    dex
        bne @c
        beq @store
@centred:
        lda #$80
        sta steerlo
        bne @store
straight:
        lda #8
        sta steerhi
        lda #$80
        sta steerlo
        rts
clampx: cpx #MAXDT
        bcc @ok
        ldx #MAXDT
@ok:    rts

; replaces the call to steering_and_speed
move:   lda LATERAL
        ldx #3
        jsr scale
        sta LATERAL
        ldx SIDE
        beq @s0
        bpl @s1
        eor #$FF
        clc
        adc #1
@s1:    sta SIDE
@s0:    lda HEADING
        ldx #4
        jsr scale
        sta HEADING
        jsr throttle
        lda #$7F                ; done: keep the original from doing it again
        sta JOY
        lda SPEED
        pha
        lda step
        sta SPEED               ; it reads this as distance for the frame
        jsr $3329
        pla
        sta SPEED
        rts

throttle:                       ; the original accelerator code, once per original frame
        ldx turns
        beq @done
@t:     lda JOY
        and #3
        cmp #3
        beq @done
        cmp #1
        beq @brake
        ldy $05E9
        inc $05CD
        lda $05CD
        cmp $339C,y
        bcc @next
        lda #0
        sta $05CD
        lda $05D3
        cmp #7
        bcs @next
        inc $05D3
        bne @next
@brake: dec $05CD
        bpl @next
        lda #3
        sta $05CD
        lda $05D3
        beq @next
        dec $05D3
@next:  dex
        bne @t
@done:  rts

; off-road countdown in real seconds; entered from $AB12
offroad:
        lda $05CC
        sec
        sbc dtreal
        beq @tick
        bcc @tick
        sta $05CC
        rts
@tick:  clc                     ; carry the leftover into the next second
        adc #OFFROADT
        bmi @r                  ; (after a very long pause)
        bne @k
@r:     lda #OFFROADT
@k:     sta $05CC
        jmp $AB1D

; loop progress: entered from $3439 with A = $05B8. The original waited for exactly $38
; to swap the scenery at the top; with finer steps, do it once on passing that point.
loopcheck:
        cmp #$57
        bcs @end
        cmp #$38
        bcc @no
        lda $0481
        beq @no
        lda #$38
        sta $05B8
        lda #$C0
        sta $034B
        jmp $3444
@no:    jmp $346F
@end:   jmp $3472

; ---- helpers for the polygon filler ----
setup_right:                    ; new edge: force the pointers to be reloaded
        jsr $2176
        ldx $DA
        inx
        stx RIGHTIS+1
        rts
setup_left:
        jsr $2200
        ldx $DC
        inx
        stx LEFTIS+1
        rts
offscreen:                      ; right edge off screen: $96 changes but $DA may not
        sta SWRIGHT
        ldx $DA
        inx
        stx RIGHTIS+1
        tax                     ; not zero: the caller branches on it
        rts

climb:  .byte 0
dt:     .byte 0
dtreal: .byte 0
mag:    .byte 0
quot:   .byte 0
step:   .byte 0
lt:     .byte 0
rt:     .byte 0
        .assert * <= $7720, error, "MOD"
        .export irq_sample,load_module,drive,move,offroad,step,tick,score

; ---------------------------------------------------------------------------
; C128 2 MHz mode ($D030 bit 0), only while the beam is off the picture.
; A plain C64 ignores the register.
FAST     = $D030
        .segment "LOW"
        .org $02A8
fast_on:                        ; interrupt at line 251, just below the picture
        lda #1
        sta border
        ldx hold
        bne @h
        sta FAST
@h:     lda #<$AFF2             ; next: the usual line 0 interrupt
        sta $AFF0
        lda #>$AFF2
        sta $AFF1
        lda #0
        beq tail
fast_off:                       ; line 45, just above it
        lda #0
        sta border
        sta FAST
        lda #<$B239             ; next: the usual line $99 interrupt
        sta $AFF0
        lda #>$B239
        sta $AFF1
        lda #$99
tail:   sta $D012
        jmp $AFE3
slowdown:                       ; before any REU transfer. Changes A only (returns 0)
        lda #1
        sta hold
        lsr a
        sta FAST
        rts
        .assert * <= $02E8, error, "LOW"

        .segment "LOW2"
        .org $02E9
release:                        ; after it. Interrupts off so the beam cannot catch us out
        php
        sei
        lda #0
        sta hold
        lda border
        sta FAST
        plp
        rts
first_scale:
        jsr slowdown
        jmp SCALE
        .assert * <= $0300, error, "LOW2"

        .segment "MAIN"         ; main loop, over the old mountain on/off switch
        .org $0AAD
        lda STUNT
        beq main_on
        jsr $3E05
        jmp main_on
restart:
        jsr slowdown
        jmp $7ADE
timeup: jsr slowdown
        jmp $7A1E
        nop
main_on:
        .assert * = $0AC5, error, "MAIN"

        .segment "BACK"
        .org $AC00
        jsr slowdown
        jsr BACKDROP
        jsr release
        jmp $AC0E
        .export fpsfmt,fast_on,fast_off,slowdown,release,first_scale,restart,timeup,loopcheck,setup_right,setup_left,offscreen,climb
