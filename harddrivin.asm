; Hard Drivin' (C64) - disassembly of an in-game RAM snapshot (PAL, stunt-track start)
; ca65 syntax.  Reassembles byte-identical to $0600-$FFFF of the snapshot.
; Data tables and buffers are .byte.  Self-modified code is shown as captured.
; "executed" code was seen running in the traces; the rest was reached by following
; branches and calls.  Anything neither reached is emitted as data.

        .setcpu "6502"
        .org $0600

left_mask          = $57
right_fill_offset  = $96
left_fill_offset   = $97
dither_a           = $99
dither_b           = $9A
right_col          = $9C
left_col           = $9D
char_row           = $9E
right_mask         = $EA

L_0600:
        lda $05E2                       ; 0600
        and #$07                        ; 0603
        tax                             ; 0605
        sta $0366                       ; 0606
        lda D_B2DB,x                    ; 0609
        sta $036A                       ; 060C
        sta $036B                       ; 060F
        lda D_B2E3,x                    ; 0612
        sta $036C                       ; 0615
        sta $036D                       ; 0618
        lda $034A                       ; 061B
        and #$7F                        ; 061E
        cmp #$09                        ; 0620
        bne L_062C                      ; 0622
        lda #$00                        ; 0624  (not seen running)
        sta $036A                       ; 0626  (not seen running)
        sta $036C                       ; 0629  (not seen running)
L_062C:
        lda $0362                       ; 062C
        and #$F8                        ; 062F
        ora $0366                       ; 0631
        sta $0362                       ; 0634
        lda $05E2                       ; 0637
        and #$F8                        ; 063A
        sta $90                         ; 063C
        lda #$00                        ; 063E
        sec                             ; 0640
        sbc $90                         ; 0641
        lsr a                           ; 0643
        lsr a                           ; 0644
        lsr a                           ; 0645
        tax                             ; 0646
        lda D_A65C,x                    ; 0647
        sta D_A6BC                      ; 064A
        lda D_A67C,x                    ; 064D
        sta D_A6DC                      ; 0650
        lda D_A69C,x                    ; 0653
        sta D_A6FC                      ; 0656
        txa                             ; 0659
        clc                             ; 065A
        adc #$01                        ; 065B
        and #$1F                        ; 065D
        tax                             ; 065F
        lda D_A65C,x                    ; 0660
        sta D_A6BD                      ; 0663
        lda D_A67C,x                    ; 0666
        sta D_A6DD                      ; 0669
        lda D_A69C,x                    ; 066C
        sta D_A6FD                      ; 066F
        txa                             ; 0672
        clc                             ; 0673
        adc #$01                        ; 0674
        and #$1F                        ; 0676
        tax                             ; 0678
        lda D_A65C,x                    ; 0679
        sta D_A6BE                      ; 067C
        lda D_A67C,x                    ; 067F
        sta D_A6DE                      ; 0682
        lda D_A69C,x                    ; 0685
        sta D_A6FE                      ; 0688
        txa                             ; 068B
        clc                             ; 068C
        adc #$01                        ; 068D
        and #$1F                        ; 068F
        tax                             ; 0691
        lda D_A65C,x                    ; 0692
        sta D_A6BF                      ; 0695
        lda D_A67C,x                    ; 0698
        sta D_A6DF                      ; 069B
        lda D_A69C,x                    ; 069E
        sta D_A6FF                      ; 06A1
        txa                             ; 06A4
        clc                             ; 06A5
        adc #$01                        ; 06A6
        and #$1F                        ; 06A8
        tax                             ; 06AA
        lda D_A65C,x                    ; 06AB
        sta D_A6C0                      ; 06AE
        lda D_A67C,x                    ; 06B1
        sta D_A6E0                      ; 06B4
        lda D_A69C,x                    ; 06B7
        sta D_A700                      ; 06BA
        txa                             ; 06BD
        clc                             ; 06BE
        adc #$01                        ; 06BF
        and #$1F                        ; 06C1
        tax                             ; 06C3
        lda D_A65C,x                    ; 06C4
        sta D_A6C1                      ; 06C7
        lda D_A67C,x                    ; 06CA
        sta D_A6E1                      ; 06CD
        lda D_A69C,x                    ; 06D0
        sta D_A701                      ; 06D3
        txa                             ; 06D6
        clc                             ; 06D7
        adc #$01                        ; 06D8
        and #$1F                        ; 06DA
        tax                             ; 06DC
        lda D_A65C,x                    ; 06DD
        sta D_A6C2                      ; 06E0
        lda D_A67C,x                    ; 06E3
        sta D_A6E2                      ; 06E6
        lda D_A69C,x                    ; 06E9
        sta D_A702                      ; 06EC
        txa                             ; 06EF
        clc                             ; 06F0
        adc #$01                        ; 06F1
        and #$1F                        ; 06F3
        tax                             ; 06F5
        lda D_A65C,x                    ; 06F6
        sta D_A6C3                      ; 06F9
        lda D_A67C,x                    ; 06FC
        sta D_A6E3                      ; 06FF
        lda D_A69C,x                    ; 0702
        sta D_A703                      ; 0705
        txa                             ; 0708
        clc                             ; 0709
        adc #$01                        ; 070A
        and #$1F                        ; 070C
        tax                             ; 070E
        lda D_A65C,x                    ; 070F
        sta D_A6C4                      ; 0712
        lda D_A67C,x                    ; 0715
        sta D_A6E4                      ; 0718
        lda D_A69C,x                    ; 071B
        sta D_A704                      ; 071E
        txa                             ; 0721
        clc                             ; 0722
        adc #$01                        ; 0723
        and #$1F                        ; 0725
        tax                             ; 0727
        lda D_A65C,x                    ; 0728
        sta D_A6C5                      ; 072B
        lda D_A67C,x                    ; 072E
        sta D_A6E5                      ; 0731
        lda D_A69C,x                    ; 0734
        sta D_A705                      ; 0737
        txa                             ; 073A
        clc                             ; 073B
        adc #$01                        ; 073C
        and #$1F                        ; 073E
        tax                             ; 0740
        lda D_A65C,x                    ; 0741
        sta D_A6C6                      ; 0744
        lda D_A67C,x                    ; 0747
        sta D_A6E6                      ; 074A
        lda D_A69C,x                    ; 074D
        sta D_A706                      ; 0750
        txa                             ; 0753
        clc                             ; 0754
        adc #$01                        ; 0755
        and #$1F                        ; 0757
        tax                             ; 0759
        lda D_A65C,x                    ; 075A
        sta D_A6C7                      ; 075D
        lda D_A67C,x                    ; 0760
        sta D_A6E7                      ; 0763
        lda D_A69C,x                    ; 0766
        sta D_A707                      ; 0769
        txa                             ; 076C
        clc                             ; 076D
        adc #$01                        ; 076E
        and #$1F                        ; 0770
        tax                             ; 0772
        lda D_A65C,x                    ; 0773
        sta D_A6C8                      ; 0776
        lda D_A67C,x                    ; 0779
        sta D_A6E8                      ; 077C
        lda D_A69C,x                    ; 077F
        sta D_A708                      ; 0782
        txa                             ; 0785
        clc                             ; 0786
        adc #$01                        ; 0787
        and #$1F                        ; 0789
        tax                             ; 078B
        lda D_A65C,x                    ; 078C
        sta D_A6C9                      ; 078F
        lda D_A67C,x                    ; 0792
        sta D_A6E9                      ; 0795
        lda D_A69C,x                    ; 0798
        sta D_A709                      ; 079B
        txa                             ; 079E
        clc                             ; 079F
        adc #$01                        ; 07A0
        and #$1F                        ; 07A2
        tax                             ; 07A4
        lda D_A65C,x                    ; 07A5
        sta D_A6CA                      ; 07A8
        lda D_A67C,x                    ; 07AB
        sta D_A6EA                      ; 07AE
        lda D_A69C,x                    ; 07B1
        sta D_A70A                      ; 07B4
        txa                             ; 07B7
        clc                             ; 07B8
        adc #$01                        ; 07B9
        and #$1F                        ; 07BB
        tax                             ; 07BD
        lda D_A65C,x                    ; 07BE
        sta D_A6CB                      ; 07C1
        lda D_A67C,x                    ; 07C4
        sta D_A6EB                      ; 07C7
        lda D_A69C,x                    ; 07CA
        sta D_A70B                      ; 07CD
        txa                             ; 07D0
        clc                             ; 07D1
        adc #$01                        ; 07D2
        and #$1F                        ; 07D4
        tax                             ; 07D6
        lda D_A65C,x                    ; 07D7
        sta D_A6CC                      ; 07DA
        lda D_A67C,x                    ; 07DD
        sta D_A6EC                      ; 07E0
        lda D_A69C,x                    ; 07E3
        sta D_A70C                      ; 07E6
        txa                             ; 07E9
        clc                             ; 07EA
        adc #$01                        ; 07EB
        and #$1F                        ; 07ED
        tax                             ; 07EF
        lda D_A65C,x                    ; 07F0
        sta D_A6CD                      ; 07F3
        lda D_A67C,x                    ; 07F6
        sta D_A6ED                      ; 07F9
        lda D_A69C,x                    ; 07FC
        sta D_A70D                      ; 07FF
        txa                             ; 0802
        clc                             ; 0803
        adc #$01                        ; 0804
        and #$1F                        ; 0806
        tax                             ; 0808
        lda D_A65C,x                    ; 0809
        sta D_A6CE                      ; 080C
        lda D_A67C,x                    ; 080F
        sta D_A6EE                      ; 0812
        lda D_A69C,x                    ; 0815
        sta D_A70E                      ; 0818
        txa                             ; 081B
        clc                             ; 081C
        adc #$01                        ; 081D
        and #$1F                        ; 081F
        tax                             ; 0821
        lda D_A65C,x                    ; 0822
        sta D_A6CF                      ; 0825
        lda D_A67C,x                    ; 0828
        sta D_A6EF                      ; 082B
        lda D_A69C,x                    ; 082E
        sta D_A70F                      ; 0831
        txa                             ; 0834
        clc                             ; 0835
        adc #$01                        ; 0836
        and #$1F                        ; 0838
        tax                             ; 083A
        lda D_A65C,x                    ; 083B
        sta D_A6D0                      ; 083E
        lda D_A67C,x                    ; 0841
        sta D_A6F0                      ; 0844
        lda D_A69C,x                    ; 0847
        sta D_A710                      ; 084A
        txa                             ; 084D
        clc                             ; 084E
        adc #$01                        ; 084F
        and #$1F                        ; 0851
        tax                             ; 0853
        lda D_A65C,x                    ; 0854
        sta D_A6D1                      ; 0857
        lda D_A67C,x                    ; 085A
        sta D_A6F1                      ; 085D
        lda D_A69C,x                    ; 0860
        sta D_A711                      ; 0863
        txa                             ; 0866
        clc                             ; 0867
        adc #$01                        ; 0868
        and #$1F                        ; 086A
        tax                             ; 086C
        lda D_A65C,x                    ; 086D
        sta D_A6D2                      ; 0870
        lda D_A67C,x                    ; 0873
        sta D_A6F2                      ; 0876
        lda D_A69C,x                    ; 0879
        sta D_A712                      ; 087C
        txa                             ; 087F
        clc                             ; 0880
        adc #$01                        ; 0881
        and #$1F                        ; 0883
        tax                             ; 0885
        lda D_A65C,x                    ; 0886
        sta D_A6D3                      ; 0889
        lda D_A67C,x                    ; 088C
        sta D_A6F3                      ; 088F
        lda D_A69C,x                    ; 0892
        sta D_A713                      ; 0895
        txa                             ; 0898
        clc                             ; 0899
        adc #$01                        ; 089A
        and #$1F                        ; 089C
        tax                             ; 089E
        lda D_A65C,x                    ; 089F
        sta D_A6D4                      ; 08A2
        lda D_A67C,x                    ; 08A5
        sta D_A6F4                      ; 08A8
        lda D_A69C,x                    ; 08AB
        sta D_A714                      ; 08AE
        txa                             ; 08B1
        clc                             ; 08B2
        adc #$01                        ; 08B3
        and #$1F                        ; 08B5
        tax                             ; 08B7
        lda D_A65C,x                    ; 08B8
        sta D_A6D5                      ; 08BB
        lda D_A67C,x                    ; 08BE
        sta D_A6F5                      ; 08C1
        lda D_A69C,x                    ; 08C4
        sta D_A715                      ; 08C7
        txa                             ; 08CA
        clc                             ; 08CB
        adc #$01                        ; 08CC
        and #$1F                        ; 08CE
        tax                             ; 08D0
        lda D_A65C,x                    ; 08D1
        sta D_A6D6                      ; 08D4
        lda D_A67C,x                    ; 08D7
        sta D_A6F6                      ; 08DA
        lda D_A69C,x                    ; 08DD
        sta D_A716                      ; 08E0
        txa                             ; 08E3
        clc                             ; 08E4
        adc #$01                        ; 08E5
        and #$1F                        ; 08E7
        tax                             ; 08E9
        lda D_A65C,x                    ; 08EA
        sta D_A6D7                      ; 08ED
        lda D_A67C,x                    ; 08F0
        sta D_A6F7                      ; 08F3
        lda D_A69C,x                    ; 08F6
        sta D_A717                      ; 08F9
        txa                             ; 08FC
        clc                             ; 08FD
        adc #$01                        ; 08FE
        and #$1F                        ; 0900
        tax                             ; 0902
        lda D_A65C,x                    ; 0903
        sta D_A6D8                      ; 0906
        lda D_A67C,x                    ; 0909
        sta D_A6F8                      ; 090C
        lda D_A69C,x                    ; 090F
        sta D_A718                      ; 0912
        txa                             ; 0915
        clc                             ; 0916
        adc #$01                        ; 0917
        and #$1F                        ; 0919
        tax                             ; 091B
        lda D_A65C,x                    ; 091C
        sta D_A6D9                      ; 091F
        lda D_A67C,x                    ; 0922
        sta D_A6F9                      ; 0925
        lda D_A69C,x                    ; 0928
        sta D_A719                      ; 092B
        txa                             ; 092E
        clc                             ; 092F
        adc #$01                        ; 0930
        and #$1F                        ; 0932
        tax                             ; 0934
        lda D_A65C,x                    ; 0935
        sta D_A6DA                      ; 0938
        lda D_A67C,x                    ; 093B
        sta D_A6FA                      ; 093E
        lda D_A69C,x                    ; 0941
        sta D_A71A                      ; 0944
        txa                             ; 0947
        clc                             ; 0948
        adc #$01                        ; 0949
        and #$1F                        ; 094B
        tax                             ; 094D
        lda D_A65C,x                    ; 094E
        sta D_A6DB                      ; 0951
        lda D_A67C,x                    ; 0954
        sta D_A6FB                      ; 0957
        lda D_A69C,x                    ; 095A
        sta D_A71B                      ; 095D
        rts                             ; 0960
L_0961:
        ldx #$00                        ; 0961
L_0963:
        lda $0502,x                     ; 0963
        cmp #$11                        ; 0966
        beq L_097D                      ; 0968
        cmp #$13                        ; 096A
        beq L_097D                      ; 096C
        cmp #$09                        ; 096E
        beq L_097D                      ; 0970
        txa                             ; 0972
        clc                             ; 0973
        adc #$08                        ; 0974
        tax                             ; 0976
        cpx #$40                        ; 0977
        bcc L_0963                      ; 0979
        lda #$FF                        ; 097B
L_097D:
        sta $05DE                       ; 097D
        ldx #$00                        ; 0980
L_0982:
        lda $0485,x                     ; 0982
        bmi L_0995                      ; 0985
        ldy $0484,x                     ; 0987
        cpy #$F3                        ; 098A
        bcs L_0995                      ; 098C
        lda D_543C,y                    ; 098E
        cmp #$0C                        ; 0991
        bcc L_09B9                      ; 0993
L_0995:
        lda $0483,x                     ; 0995
        cmp #$7F                        ; 0998
        beq L_09B9                      ; 099A
        cmp $048B,x                     ; 099C
        bne L_09C8                      ; 099F
        lda $0482,x                     ; 09A1
        cmp $048A,x                     ; 09A4
        bne L_09C8                      ; 09A7
        lda $0486,x                     ; 09A9
        cmp $048E,x                     ; 09AC
        bne L_09C8                      ; 09AF
        lda $0487,x                     ; 09B1
        cmp $048F,x                     ; 09B4
        bne L_09C8                      ; 09B7
L_09B9:
        txa                             ; 09B9
        clc                             ; 09BA
        adc #$10                        ; 09BB
        tax                             ; 09BD
        cmp #$80                        ; 09BE
        bne L_0982                      ; 09C0
        lda #$00                        ; 09C2
        sta $05DF                       ; 09C4
        rts                             ; 09C7
L_09C8:
        lda #$01                        ; 09C8  (not seen running)
        sta $05DF                       ; 09CA  (not seen running)
        rts                             ; 09CD  (not seen running)
L_09CE:
        lda #$36                        ; 09CE  (not seen running)
        sta $01                         ; 09D0  (not seen running)
        lda D_91E0                      ; 09D2  (not seen running)
        ldx #$00                        ; 09D5  (not seen running)
        txa                             ; 09D7  (not seen running)
L_09D8:
        sta D_C9C1,x                    ; 09D8  (not seen running)
        inx                             ; 09DB  (not seen running)
        cpx #$08                        ; 09DC  (not seen running)
        bne L_09D8                      ; 09DE  (not seen running)
game_start:
        lda #$00                        ; 09E0  (not seen running)
        sta D_9E41                      ; 09E2  (not seen running)
        jsr L_7ADE                      ; 09E5  (not seen running)
        jsr L_AEB1                      ; 09E8  (not seen running)
        jsr L_1C20                      ; 09EB  (not seen running)
        lda #$02                        ; 09EE  (not seen running)
        sta $0341                       ; 09F0  (not seen running)
        cli                             ; 09F3  (not seen running)
        lda #$D0                        ; 09F4  (not seen running)
        sta D_A62E                      ; 09F6  (not seen running)
        lda #$07                        ; 09F9  (not seen running)
        sta D_A62F                      ; 09FB  (not seen running)
        lda #$03                        ; 09FE  (not seen running)
        sta D_9E41                      ; 0A00  (not seen running)

; One pass = one rendered frame (input, physics, 3D, draw, flip).
main_loop:
        lda D_7AE4                      ; 0A03
        ora D_7AE5                      ; 0A06
        ora D_7AE6                      ; 0A09
        bne L_0A11                      ; 0A0C
        jmp L_7A1E                      ; 0A0E  (not seen running)
L_0A11:
        lda #$7F                        ; 0A11
        sta $035C                       ; 0A13
        lda $05D7                       ; 0A16
        clc                             ; 0A19
        adc $05D5                       ; 0A1A
        sta $05D7                       ; 0A1D
        lda #$00                        ; 0A20
        adc #$00                        ; 0A22
        sta $05D8                       ; 0A24
        lda #$00                        ; 0A27
        sta D_C0D6                      ; 0A29
        lda $0349                       ; 0A2C
        bmi L_0A51                      ; 0A2F
        lda $05D6                       ; 0A31
        beq L_0A4B                      ; 0A34
        lda $05B8                       ; 0A36  (not seen running)
        bne L_0A51                      ; 0A39  (not seen running)
        jsr L_1EFA                      ; 0A3B  (not seen running)
        ldx #$00                        ; 0A3E  (not seen running)
L_0A40:
        lda D_C0D6                      ; 0A40  (not seen running)
        cmp #$78                        ; 0A43  (not seen running)
        bcc L_0A40                      ; 0A45  (not seen running)
        sei                             ; 0A47  (not seen running)
        jmp game_start                  ; 0A48  (not seen running)
L_0A4B:
        lda $02E8                       ; 0A4B
        sta $035C                       ; 0A4E
L_0A51:
        lda $05E6                       ; 0A51
        cmp #$08                        ; 0A54
        beq L_0A8C                      ; 0A56
        bcc L_0A6C                      ; 0A58  (not seen running)
        lda $035B                       ; 0A5A  (not seen running)
        bpl L_0A8C                      ; 0A5D  (not seen running)
        cmp #$FF                        ; 0A5F  (not seen running)
        bcc L_0A7A                      ; 0A61  (not seen running)
        lda $035A                       ; 0A63  (not seen running)
        cmp #$E0                        ; 0A66  (not seen running)
        bcs L_0A8C                      ; 0A68  (not seen running)
        bcc L_0A7A                      ; 0A6A  (not seen running)
L_0A6C:
        lda $035B                       ; 0A6C  (not seen running)
        bmi L_0A8C                      ; 0A6F  (not seen running)
        bne L_0A7A                      ; 0A71  (not seen running)
        lda $035A                       ; 0A73  (not seen running)
        cmp #$20                        ; 0A76  (not seen running)
        bcc L_0A8C                      ; 0A78  (not seen running)
L_0A7A:
        lda #$01                        ; 0A7A  (not seen running)
        sta $0367                       ; 0A7C  (not seen running)
        lda #$08                        ; 0A7F  (not seen running)
        sta $05E6                       ; 0A81  (not seen running)
        lda $035C                       ; 0A84  (not seen running)
        ora #$0C                        ; 0A87  (not seen running)
        sta $035C                       ; 0A89  (not seen running)
L_0A8C:
        jsr L_1E5A                      ; 0A8C
        jsr L_1DE1                      ; 0A8F
        jsr L_0961                      ; 0A92
        jsr L_0961                      ; 0A95
        jsr L_0600                      ; 0A98
        jsr draw_backdrop               ; 0A9B
        jsr L_2409                      ; 0A9E
        jsr gearbox_update              ; 0AA1
        jsr L_2441                      ; 0AA4
        jsr L_A7CA                      ; 0AA7
        jsr steering_and_speed          ; 0AAA
        lda #$EA                        ; 0AAD
        sta copy_horizon_buf0           ; 0AAF
        sta copy_horizon_buf1           ; 0AB2
        lda $034A                       ; 0AB5
        beq L_0AC5                      ; 0AB8
        jsr L_3E05                      ; 0ABA  (not seen running)
        lda #$60                        ; 0ABD  (not seen running)
        sta copy_horizon_buf0           ; 0ABF  (not seen running)
        sta copy_horizon_buf1           ; 0AC2  (not seen running)
L_0AC5:
        jsr L_CAF0                      ; 0AC5
        jsr transform_world             ; 0AC8
        jsr draw_sorted_objects         ; 0ACB
        jsr L_AB0C                      ; 0ACE
        jsr L_1A5D                      ; 0AD1
        jsr L_AA95                      ; 0AD4

; Frames last at least 5 ticks of $C0D6 (incremented by the raster IRQ): max 10 fps on PAL.
wait_min_frame_time:
        lda D_C0D6                      ; 0AD7
        cmp #$05                        ; 0ADA
        bcc wait_min_frame_time         ; 0ADC
        jsr wait_raster_ff              ; 0ADE
        lda D_C0D5                      ; 0AE1
        eor #$20                        ; 0AE4
        sta D_C0D5                      ; 0AE6
        dec $0341                       ; 0AE9
        lda $0341                       ; 0AEC
        bne L_0B05                      ; 0AEF
        lda D_D011                      ; 0AF1  (not seen running)
        and #$7F                        ; 0AF4  (not seen running)
        ora #$10                        ; 0AF6  (not seen running)
        sta D_D011                      ; 0AF8  (not seen running)
        lda #$AD                        ; 0AFB  (not seen running)
        sta L_B13F                      ; 0AFD  (not seen running)
        lda #$EA                        ; 0B00  (not seen running)
        sta L_7AA6                      ; 0B02  (not seen running)
L_0B05:
        lda $0362                       ; 0B05
        sta $0363                       ; 0B08
        lda $0364                       ; 0B0B
        eor #$08                        ; 0B0E
        sta $0364                       ; 0B10

; $D018 flip between the two display buffers.
flip_buffers:
        sta D_D018                      ; 0B13
        lda $0368                       ; 0B16
        ora $0369                       ; 0B19
        bne L_0B21                      ; 0B1C
        jmp game_start                  ; 0B1E  (not seen running)
L_0B21:
        jmp main_loop                   ; 0B21

; Sets up one 3D object: model type in $05C1, vertices loaded and offset.
draw_object:
        lda #$00                        ; 0B24
        sta $01                         ; 0B26
        lda $0365                       ; 0B28
        cmp #$30                        ; 0B2B
        bcc L_0B34                      ; 0B2D
        lda #$2F                        ; 0B2F  (not seen running)
        sta $0365                       ; 0B31  (not seen running)
L_0B34:
        lda $034B                       ; 0B34
        sta $90                         ; 0B37
        lda $034C                       ; 0B39
        sta $91                         ; 0B3C
        lda $05C1                       ; 0B3E
        cmp #$09                        ; 0B41
        beq L_0B57                      ; 0B43
        cmp #$13                        ; 0B45
        beq L_0B57                      ; 0B47
        cmp #$11                        ; 0B49
        beq L_0B57                      ; 0B4B
        lda $034D                       ; 0B4D
        sta $90                         ; 0B50
        lda $034E                       ; 0B52
        sta $91                         ; 0B55
L_0B57:
        lda $43                         ; 0B57
        clc                             ; 0B59
        adc $91                         ; 0B5A
        sta $43                         ; 0B5C
        lda $42                         ; 0B5E
        clc                             ; 0B60
        adc $90                         ; 0B61
        sta $42                         ; 0B63
        lda $43                         ; 0B65
        adc #$00                        ; 0B67
        sta $43                         ; 0B69
        lda $40                         ; 0B6B
        sec                             ; 0B6D
        sbc $0366                       ; 0B6E
        bcs L_0B75                      ; 0B71
        dec $41                         ; 0B73  (not seen running)
L_0B75:
        clc                             ; 0B75
        adc #$08                        ; 0B76
        sta $40                         ; 0B78
        bcc L_0B7E                      ; 0B7A
        inc $41                         ; 0B7C
L_0B7E:
        lda #$EA                        ; 0B7E
        ldx $05C1                       ; 0B80
        cpx #$0E                        ; 0B83
        beq L_0B8B                      ; 0B85
        cpx #$01                        ; 0B87
        bne L_0B8D                      ; 0B89
L_0B8B:
        lda #$4A                        ; 0B8B
L_0B8D:
        sta L_0C6D                      ; 0B8D
        sta L_0CC0                      ; 0B90
        sta L_0D10                      ; 0B93
        sta L_0D63                      ; 0B96
        lda D_C999,x                    ; 0B99
        sta L_0CB4+1                    ; 0B9C
        sta L_0D57+1                    ; 0B9F
        lda $05C1                       ; 0BA2
        clc                             ; 0BA5
        rol a                           ; 0BA6
        tax                             ; 0BA7
        lda D_53D6,x                    ; 0BA8
        sta $90                         ; 0BAB
        lda D_53D7,x                    ; 0BAD
        clc                             ; 0BB0
        adc #$C0                        ; 0BB1
        sta $91                         ; 0BB3
        lda $0365                       ; 0BB5
        clc                             ; 0BB8
        rol a                           ; 0BB9
        tay                             ; 0BBA
        lda ($90),y                     ; 0BBB
        sta $30                         ; 0BBD
        iny                             ; 0BBF
        lda ($90),y                     ; 0BC0
        and #$3F                        ; 0BC2
        clc                             ; 0BC4
        adc #$C0                        ; 0BC5
        sta $31                         ; 0BC7
        lda ($90),y                     ; 0BC9
        and #$80                        ; 0BCB
        sta $0474                       ; 0BCD
        lda ($90),y                     ; 0BD0
        ldy #$2C                        ; 0BD2
        and #$40                        ; 0BD4
        clc                             ; 0BD6
        rol a                           ; 0BD7
        rol a                           ; 0BD8
        rol a                           ; 0BD9
        sta $0361                       ; 0BDA
        beq L_0BE1                      ; 0BDD
        ldy #$4C                        ; 0BDF
L_0BE1:
        sty L_0C75                      ; 0BE1
        sty L_0CCF                      ; 0BE4
        sty L_0D18                      ; 0BE7
        sty L_0D72                      ; 0BEA
        ldy #$00                        ; 0BED
        ldx #$00                        ; 0BEF
        lda ($30),y                     ; 0BF1
        sta $05C8                       ; 0BF3
        iny                             ; 0BF6
        lda ($30),y                     ; 0BF7
        sta $05C9                       ; 0BF9
        jsr swap_vertex_order           ; 0BFC
        iny                             ; 0BFF
        lda ($30),y                     ; 0C00
        sta $05CA                       ; 0C02
        iny                             ; 0C05
        lda ($30),y                     ; 0C06
        sta $05CB                       ; 0C08
        iny                             ; 0C0B
        lda ($30),y                     ; 0C0C
        sta L_0DC7+1                    ; 0C0E
        iny                             ; 0C11
        lda ($30),y                     ; 0C12
        clc                             ; 0C14
        adc #$C0                        ; 0C15
        sta L_0DCB+1                    ; 0C17
        lda $50                         ; 0C1A
        and #$3F                        ; 0C1C
        sta $38                         ; 0C1E
        lda $05C1                       ; 0C20
        cmp #$02                        ; 0C23
        bne L_0C2A                      ; 0C25
        jmp L_0DA2                      ; 0C27
L_0C2A:
        ldx $50                         ; 0C2A
        lda D_2921,x                    ; 0C2C
        ldx $51                         ; 0C2F
        clc                             ; 0C31
        adc D_28E1,x                    ; 0C32
        clc                             ; 0C35
        adc #$90                        ; 0C36
        sta $53                         ; 0C38
        sta $55                         ; 0C3A
        ldy #$00                        ; 0C3C
        sty $C6                         ; 0C3E
        sty $52                         ; 0C40
        lda #$80                        ; 0C42
        sta $54                         ; 0C44
        ldx $38                         ; 0C46
        lda D_28A1,x                    ; 0C48
        sta $91                         ; 0C4B
        lda D_2861,x                    ; 0C4D
        sta $90                         ; 0C50
        ldx #$00                        ; 0C52
        lda $30                         ; 0C54
        clc                             ; 0C56
        adc #$06                        ; 0C57
        sta $30                         ; 0C59
        bcc L_0C5F                      ; 0C5B
        inc $31                         ; 0C5D  (not seen running)
L_0C5F:
        tya                             ; 0C5F
        pha                             ; 0C60
        lda ($30),y                     ; 0C61
        php                             ; 0C63
        cmp #$80                        ; 0C64
        bcc L_0C6D                      ; 0C66
        eor #$FF                        ; 0C68
        clc                             ; 0C6A
        adc #$01                        ; 0C6B
L_0C6D:
        nop                             ; 0C6D
        nop                             ; 0C6E
        tay                             ; 0C6F
        plp                             ; 0C70
        bmi L_0C8B                      ; 0C71
        lda ($54),y                     ; 0C73
L_0C75:
        jmp L_0C92                      ; 0C75
        sta $03EE,x                     ; 0C78
        lda ($52),y                     ; 0C7B
        clc                             ; 0C7D
        adc ($90),y                     ; 0C7E
        sta $036E,x                     ; 0C80
        bcc L_0CA8                      ; 0C83
        inc $03EE,x                     ; 0C85
        jmp L_0CA8                      ; 0C88
L_0C8B:
        lda ($54),y                     ; 0C8B
        ora #$80                        ; 0C8D
        jmp L_0C75                      ; 0C8F
L_0C92:
        eor #$80                        ; 0C92
        sta $042E,x                     ; 0C94
        lda ($52),y                     ; 0C97
        clc                             ; 0C99
        adc ($90),y                     ; 0C9A
        sta $03AE,x                     ; 0C9C
        bcc L_0CA8                      ; 0C9F
        inc $042E,x                     ; 0CA1  (not seen running)
        jmp L_0CA8                      ; 0CA4  (not seen running)
        .byte $28  ; 0CA7
L_0CA8:
        pla                             ; 0CA8
        tay                             ; 0CA9
        iny                             ; 0CAA
        tya                             ; 0CAB
        pha                             ; 0CAC
        lda ($30),y                     ; 0CAD
        cmp #$80                        ; 0CAF
        beq L_0CFD                      ; 0CB1
        clc                             ; 0CB3
L_0CB4:
        adc #$00                        ; 0CB4
        php                             ; 0CB6
        cmp #$80                        ; 0CB7
        bcc L_0CC0                      ; 0CB9
        eor #$FF                        ; 0CBB
        clc                             ; 0CBD
        adc #$01                        ; 0CBE
L_0CC0:
        nop                             ; 0CC0
        nop                             ; 0CC1
        tay                             ; 0CC2
        plp                             ; 0CC3
        bpl L_0CCD                      ; 0CC4
        lda ($54),y                     ; 0CC6
        ora #$80                        ; 0CC8
        jmp L_0CCF                      ; 0CCA
L_0CCD:
        lda ($54),y                     ; 0CCD
L_0CCF:
        jmp L_0CE5                      ; 0CCF
        sta $03EF,x                     ; 0CD2
        lda ($52),y                     ; 0CD5
        clc                             ; 0CD7
        adc ($90),y                     ; 0CD8
        sta $036F,x                     ; 0CDA
        bcc L_0CF5                      ; 0CDD
        inc $03EF,x                     ; 0CDF  (not seen running)
        jmp L_0CF5                      ; 0CE2  (not seen running)
L_0CE5:
        sta $042F,x                     ; 0CE5
        lda ($52),y                     ; 0CE8
        clc                             ; 0CEA
        adc ($90),y                     ; 0CEB
        sta $03AF,x                     ; 0CED
        bcc L_0CF5                      ; 0CF0
        inc $042F,x                     ; 0CF2  (not seen running)
L_0CF5:
        pla                             ; 0CF5
        tay                             ; 0CF6
        iny                             ; 0CF7
        inx                             ; 0CF8
        inx                             ; 0CF9
        jmp L_0C5F                      ; 0CFA
L_0CFD:
        pla                             ; 0CFD
        tay                             ; 0CFE
        ldx #$00                        ; 0CFF
        iny                             ; 0D01
L_0D02:
        tya                             ; 0D02
        pha                             ; 0D03
        lda ($30),y                     ; 0D04
        php                             ; 0D06
        cmp #$80                        ; 0D07
        bcc L_0D10                      ; 0D09
        eor #$FF                        ; 0D0B
        clc                             ; 0D0D
        adc #$01                        ; 0D0E
L_0D10:
        nop                             ; 0D10
        nop                             ; 0D11
        tay                             ; 0D12
        plp                             ; 0D13
        bmi L_0D2E                      ; 0D14
        lda ($54),y                     ; 0D16
L_0D18:
        jmp L_0D35                      ; 0D18
        sta $042E,x                     ; 0D1B
        lda ($52),y                     ; 0D1E
        clc                             ; 0D20
        adc ($90),y                     ; 0D21
        sta $03AE,x                     ; 0D23
        bcc L_0D4B                      ; 0D26
        inc $042E,x                     ; 0D28  (not seen running)
        jmp L_0D4B                      ; 0D2B  (not seen running)
L_0D2E:
        lda ($54),y                     ; 0D2E
        ora #$80                        ; 0D30
        jmp L_0D18                      ; 0D32
L_0D35:
        eor #$80                        ; 0D35
        sta $03EE,x                     ; 0D37
        lda ($52),y                     ; 0D3A
        clc                             ; 0D3C
        adc ($90),y                     ; 0D3D
        sta $036E,x                     ; 0D3F
        bcc L_0D4B                      ; 0D42
        inc $03EE,x                     ; 0D44  (not seen running)
        jmp L_0D4B                      ; 0D47  (not seen running)
        .byte $28  ; 0D4A
L_0D4B:
        pla                             ; 0D4B
        tay                             ; 0D4C
        iny                             ; 0D4D
        tya                             ; 0D4E
        pha                             ; 0D4F
        lda ($30),y                     ; 0D50
        cmp #$80                        ; 0D52
        beq L_0DA0                      ; 0D54
        clc                             ; 0D56
L_0D57:
        adc #$00                        ; 0D57
        php                             ; 0D59
        cmp #$80                        ; 0D5A
        bcc L_0D63                      ; 0D5C
        eor #$FF                        ; 0D5E
        clc                             ; 0D60
        adc #$01                        ; 0D61
L_0D63:
        nop                             ; 0D63
        nop                             ; 0D64
        tay                             ; 0D65
        plp                             ; 0D66
        bpl L_0D70                      ; 0D67
        lda ($54),y                     ; 0D69
        ora #$80                        ; 0D6B
        jmp L_0D72                      ; 0D6D
L_0D70:
        lda ($54),y                     ; 0D70
L_0D72:
        jmp L_0D88                      ; 0D72
        .byte $9D,$2F,$04,$B1,$52,$18,$71,$90,$9D,$AF,$03,$90,$16,$FE,$2F,$04  ; 0D75
        .byte $4C,$98,$0D  ; 0D85
L_0D88:
        sta $03EF,x                     ; 0D88
        lda ($52),y                     ; 0D8B
        clc                             ; 0D8D
        adc ($90),y                     ; 0D8E
        sta $036F,x                     ; 0D90
        bcc L_0D98                      ; 0D93
        inc $03EF,x                     ; 0D95  (not seen running)
L_0D98:
        pla                             ; 0D98
        tay                             ; 0D99
        iny                             ; 0D9A
        inx                             ; 0D9B
        inx                             ; 0D9C
        jmp L_0D02                      ; 0D9D
L_0DA0:
        pla                             ; 0DA0
        tay                             ; 0DA1
L_0DA2:
        jsr setup_clip_points           ; 0DA2
        lda $05B6                       ; 0DA5
        sta $05B2                       ; 0DA8
        lda $91                         ; 0DAB
        sta $05B3                       ; 0DAD
        lda $05B7                       ; 0DB0
        sta $05B4                       ; 0DB3
        lda $93                         ; 0DB6
        sta $05B5                       ; 0DB8
        bmi L_0DF6                      ; 0DBB
        lda $91                         ; 0DBD
        bmi L_0DC3                      ; 0DBF
        bne L_0DF6                      ; 0DC1
L_0DC3:
        ldx #$00                        ; 0DC3
        iny                             ; 0DC5
        iny                             ; 0DC6
L_0DC7:
        lda #$94                        ; 0DC7
        sta $3A                         ; 0DC9
L_0DCB:
        lda #$EF                        ; 0DCB
        sta $3B                         ; 0DCD
        sta $3D                         ; 0DCF
L_0DD1:
        ldy #$03                        ; 0DD1
        sty right_fill_offset           ; 0DD3
        ldy #$00                        ; 0DD5
        lda #$08                        ; 0DD7
        sty left_fill_offset            ; 0DD9
        sty $0475                       ; 0DDB
        sty left_fill_offset            ; 0DDE
        lda #$91                        ; 0DE0
        sta L_0FA6                      ; 0DE2
        sta L_0F72                      ; 0DE5
        sta L_0F8F                      ; 0DE8
        lda #$AD                        ; 0DEB
        sta span_left_edge              ; 0DED
        lda ($3A),y                     ; 0DF0
        cmp #$80                        ; 0DF2
        bcc L_0DFB                      ; 0DF4
L_0DF6:
        lda #$36                        ; 0DF6
        sta $01                         ; 0DF8
        rts                             ; 0DFA
L_0DFB:
        pha                             ; 0DFB
        and #$40                        ; 0DFC
        beq L_0E03                      ; 0DFE
        inc $0475                       ; 0E00
L_0E03:
        pla                             ; 0E03
        and #$3F                        ; 0E04
        tax                             ; 0E06
        lda D_1A4F,x                    ; 0E07
        sta dither_a                    ; 0E0A
        lda D_1A56,x                    ; 0E0C
        sta dither_b                    ; 0E0F
        iny                             ; 0E11
        lda ($3A),y                     ; 0E12
        pha                             ; 0E14
        iny                             ; 0E15
        lda ($3A),y                     ; 0E16
        sta L_0E72+1                    ; 0E18
        iny                             ; 0E1B
        lda ($3A),y                     ; 0E1C
        sta $05C8                       ; 0E1E
        iny                             ; 0E21
        lda ($3A),y                     ; 0E22
        sta $05C9                       ; 0E24
        jsr swap_vertex_order           ; 0E27
        iny                             ; 0E2A
        lda ($3A),y                     ; 0E2B
        sta $05CA                       ; 0E2D
        iny                             ; 0E30
        lda ($3A),y                     ; 0E31
        sta $05CB                       ; 0E33
        jsr setup_clip_points           ; 0E36
        lda $3A                         ; 0E39
        clc                             ; 0E3B
        adc #$07                        ; 0E3C
        sta $3A                         ; 0E3E
        bcc L_0E44                      ; 0E40
        inc $3B                         ; 0E42
L_0E44:
        lda $3B                         ; 0E44
        sta $3D                         ; 0E46
        pla                             ; 0E48
        clc                             ; 0E49
        adc $3A                         ; 0E4A
        sta $3C                         ; 0E4C
        bcc L_0E52                      ; 0E4E
        inc $3D                         ; 0E50  (not seen running)
L_0E52:
        lda $93                         ; 0E52
        bmi L_0E69                      ; 0E54
        lda $91                         ; 0E56
        bmi L_0E5C                      ; 0E58
        bne L_0E69                      ; 0E5A
L_0E5C:
        lda $0474                       ; 0E5C
        beq draw_face_and_advance       ; 0E5F
        lda $0475                       ; 0E61
        bne L_0E69                      ; 0E64
draw_face_and_advance:
        jsr draw_face                   ; 0E66
L_0E69:
        inc $C1                         ; 0E69
        lda $3D                         ; 0E6B
        sta $3B                         ; 0E6D
        lda $3C                         ; 0E6F
        clc                             ; 0E71
L_0E72:
        adc #$03                        ; 0E72
        sta $3A                         ; 0E74
        bcc L_0E7A                      ; 0E76
        inc $3B                         ; 0E78  (not seen running)
L_0E7A:
        jmp L_0DD1                      ; 0E7A

; Fill one face: set up both edges, then run span_loop once per scanline.
draw_face:
        lda #$01                        ; 0E7D
        sta $C0                         ; 0E7F
        sta $C1                         ; 0E81
        ldy #$00                        ; 0E83
        jsr fetch_vertex_right          ; 0E85
        tax                             ; 0E88
        jsr project_x_right             ; 0E89
        lda $036E,x                     ; 0E8C
        sta $9F                         ; 0E8F
        lda $03EE,x                     ; 0E91
        sta $A3                         ; 0E94
        bpl L_0EA1                      ; 0E96
        lda $40                         ; 0E98
        sec                             ; 0E9A
        sbc $036E,x                     ; 0E9B
        jmp L_0EA7                      ; 0E9E
L_0EA1:
        lda $40                         ; 0EA1
        clc                             ; 0EA3
        adc $036E,x                     ; 0EA4
L_0EA7:
        sta $F0                         ; 0EA7
        jsr project_y                   ; 0EA9
        lda $036F,x                     ; 0EAC
        sta $A1                         ; 0EAF
        lda $03EF,x                     ; 0EB1
        sta $A5                         ; 0EB4
        bpl L_0EC1                      ; 0EB6
        lda $42                         ; 0EB8
        sec                             ; 0EBA
        sbc $036F,x                     ; 0EBB
        jmp L_0EC7                      ; 0EBE
L_0EC1:
        lda $42                         ; 0EC1
        clc                             ; 0EC3
        adc $036F,x                     ; 0EC4
L_0EC7:
        sta $F1                         ; 0EC7
        jsr fetch_vertex_left           ; 0EC9
        tax                             ; 0ECC
        jsr project_x_left              ; 0ECD
        lda $036E,x                     ; 0ED0
        sta $A0                         ; 0ED3
        lda $03EE,x                     ; 0ED5
        sta $A4                         ; 0ED8
        bpl L_0EE5                      ; 0EDA
        lda $40                         ; 0EDC
        sec                             ; 0EDE
        sbc $036E,x                     ; 0EDF
        jmp L_0EEB                      ; 0EE2
L_0EE5:
        lda $40                         ; 0EE5
        clc                             ; 0EE7
        adc $036E,x                     ; 0EE8
L_0EEB:
        sta $F2                         ; 0EEB
        lda $036F,x                     ; 0EED
        sta $A2                         ; 0EF0
        lda $03EF,x                     ; 0EF2
        sta $A6                         ; 0EF5
        bpl L_0F02                      ; 0EF7
        lda $42                         ; 0EF9
        sec                             ; 0EFB
        sbc $036F,x                     ; 0EFC
        jmp L_0F08                      ; 0EFF
L_0F02:
        lda $42                         ; 0F02
        clc                             ; 0F04
        adc $036F,x                     ; 0F05
L_0F08:
        sta $F3                         ; 0F08
        lda #$00                        ; 0F0A
        sta $5B                         ; 0F0C
        jsr setup_right_edge            ; 0F0E
        jsr setup_left_edge             ; 0F11

; HOT: one iteration per scanline (~450 per frame in the measured scene).
; JSR operand at $0F19 is patched with one of the step_left_* routines.
; LDA $0F14 at $0F27/$0F3F/$0F42 are switches: opcode $AD = fall through,
; $4C = JMP $0F14 (skip drawing this line).  $99/$9A = two dither bytes.
; ($DA),($DC) point into the fill speedcode; its operands give screen addresses.
span_loop:
        lda $CF                         ; 0F14
        ldy $5A                         ; 0F16
L_0F18:
        jsr step_left_c                 ; 0F18
        sty $5A                         ; 0F1B
        lda dither_a                    ; 0F1D
        pha                             ; 0F1F
        lda dither_b                    ; 0F20
        sta dither_a                    ; 0F22
        pla                             ; 0F24
        sta dither_b                    ; 0F25
L_0F27:
        lda span_loop                   ; 0F27
        ldy #$01                        ; 0F2A
        lda ($DA),y                     ; 0F2C
        sta $C4                         ; 0F2E
        iny                             ; 0F30
        lda ($DA),y                     ; 0F31
        sta $C5                         ; 0F33
        dey                             ; 0F35
        lda ($DC),y                     ; 0F36
        sta $C8                         ; 0F38
        iny                             ; 0F3A
        lda ($DC),y                     ; 0F3B
        sta $C9                         ; 0F3D
L_0F3F:
        lda span_loop                   ; 0F3F
L_0F42:
        lda span_loop                   ; 0F42
        lda left_col                    ; 0F45
        eor right_col                   ; 0F47
        bne span_left_edge              ; 0F49
span_single_byte:
        ldy right_mask                  ; 0F4B
        lda D_52C0,y                    ; 0F4D
        ldy left_mask                   ; 0F50
        sec                             ; 0F52
        sbc D_5355,y                    ; 0F53
        pha                             ; 0F56
        eor #$FF                        ; 0F57
        sta $98                         ; 0F59
        pla                             ; 0F5B
        and dither_a                    ; 0F5C
        sta $DF                         ; 0F5E
        ldy $5A                         ; 0F60
        lda ($C8),y                     ; 0F62
        and $98                         ; 0F64
        ora $DF                         ; 0F66
        ldx right_mask                  ; 0F68
        ora D_52C5,x                    ; 0F6A
        ldx left_mask                   ; 0F6D
        ora D_5350,x                    ; 0F6F
L_0F72:
        sta ($C8),y                     ; 0F72
        jmp span_loop                   ; 0F74

; Left partial byte, right partial byte, then the middle: plant an RTS in the
; STA abs,X speedcode, JSR into it, restore the STA opcode.
span_left_edge:
        lda L_0FD2                      ; 0F77
        ldx left_mask                   ; 0F7A
        lda D_534B,x                    ; 0F7C
        and dither_a                    ; 0F7F
        sta $90                         ; 0F81
        ldy $5A                         ; 0F83
        lda ($C8),y                     ; 0F85
        and D_5355,x                    ; 0F87
        ora $90                         ; 0F8A
        ora D_5350,x                    ; 0F8C
L_0F8F:
        sta ($C8),y                     ; 0F8F
        ldx right_mask                  ; 0F91
        lda D_52C0,x                    ; 0F93
        and dither_a                    ; 0F96
        sta $90                         ; 0F98
        ldy $5A                         ; 0F9A
        lda ($C4),y                     ; 0F9C
        and D_52CA,x                    ; 0F9E
        ora $90                         ; 0FA1
        ora D_52C5,x                    ; 0FA3
L_0FA6:
        sta ($C4),y                     ; 0FA6
        txa                             ; 0FA8
        pha                             ; 0FA9
        ldx $5A                         ; 0FAA
        ldy left_fill_offset            ; 0FAC
        lda #$60                        ; 0FAE
        sta ($DC),y                     ; 0FB0
        lda $DB                         ; 0FB2
        sta L_0FC9+2                    ; 0FB4
        lda $DA                         ; 0FB7
        clc                             ; 0FB9
        adc right_fill_offset           ; 0FBA
        sta L_0FC9+1                    ; 0FBC
        bcc L_0FC4                      ; 0FBF
        inc L_0FC9+2                    ; 0FC1
L_0FC4:
        lda #$FF                        ; 0FC4
        and dither_a                    ; 0FC6
        clc                             ; 0FC8
L_0FC9:
        jsr L_BDDB                      ; 0FC9
        lda #$9D                        ; 0FCC
        sta ($DC),y                     ; 0FCE
        pla                             ; 0FD0
        tax                             ; 0FD1
L_0FD2:
        jmp span_loop                   ; 0FD2
setup_right_edge:
        jsr right_screen_setup          ; 0FD5
        lda #$00                        ; 0FD8
        sta $CC                         ; 0FDA
        sta $49                         ; 0FDC
        ldy $C0                         ; 0FDE
        jsr fetch_vertex_right          ; 0FE0
        tay                             ; 0FE3
        lda $A5                         ; 0FE4
        and #$7F                        ; 0FE6
        sta $90                         ; 0FE8
        lda $A5                         ; 0FEA
        eor $03EF,y                     ; 0FEC
        bpl L_100A                      ; 0FEF
        lda $03EF,y                     ; 0FF1
        and #$7F                        ; 0FF4
        clc                             ; 0FF6
        adc $90                         ; 0FF7
        sta $E9                         ; 0FF9
        lda $036F,y                     ; 0FFB
        clc                             ; 0FFE
        adc $A1                         ; 0FFF
        sta $E8                         ; 1001
        bcc L_104D                      ; 1003
        inc $E9                         ; 1005  (not seen running)
        jmp L_104D                      ; 1007  (not seen running)
L_100A:
        lda $03EF,y                     ; 100A
        and #$7F                        ; 100D
        sta $91                         ; 100F
        cmp $90                         ; 1011
        bcc L_102D                      ; 1013
        beq L_1043                      ; 1015
L_1017:
        lda $91                         ; 1017
        sec                             ; 1019
        sbc $90                         ; 101A
        sta $E9                         ; 101C
        lda $036F,y                     ; 101E
        sec                             ; 1021
        sbc $A1                         ; 1022
        sta $E8                         ; 1024
        bcs L_104D                      ; 1026
        dec $E9                         ; 1028  (not seen running)
        jmp L_104D                      ; 102A  (not seen running)
L_102D:
        lda $90                         ; 102D
        sec                             ; 102F
        sbc $91                         ; 1030
        sta $E9                         ; 1032
        lda $A1                         ; 1034
        sec                             ; 1036
        sbc $036F,y                     ; 1037
        sta $E8                         ; 103A
        bcs L_104D                      ; 103C
        dec $E9                         ; 103E  (not seen running)
        jmp L_104D                      ; 1040  (not seen running)
L_1043:
        lda $036F,y                     ; 1043
        cmp $A1                         ; 1046
        bcc L_102D                      ; 1048
        jmp L_1017                      ; 104A
L_104D:
        lda $A3                         ; 104D
        and #$7F                        ; 104F
        sta $90                         ; 1051
        lda $A3                         ; 1053
        eor $03EE,y                     ; 1055
        bpl L_1077                      ; 1058
        lda $03EE,y                     ; 105A
        bpl L_1061                      ; 105D
        inc $CC                         ; 105F  (not seen running)
L_1061:
        and #$7F                        ; 1061
        clc                             ; 1063
        adc $90                         ; 1064
        sta $E7                         ; 1066
        lda $036E,y                     ; 1068
        clc                             ; 106B
        adc $9F                         ; 106C
        sta $E6                         ; 106E
        bcc L_10C7                      ; 1070
        inc $E7                         ; 1072  (not seen running)
        jmp L_10C7                      ; 1074  (not seen running)
L_1077:
        lda $03EE,y                     ; 1077
        and #$7F                        ; 107A
        sta $91                         ; 107C
        cmp $90                         ; 107E
        bcc L_109A                      ; 1080
        beq L_10B2                      ; 1082
L_1084:
        lda $91                         ; 1084
        sec                             ; 1086
        sbc $90                         ; 1087
        sta $E7                         ; 1089
        lda $036E,y                     ; 108B
        sec                             ; 108E
        sbc $9F                         ; 108F
        sta $E6                         ; 1091
        bcs L_10BC                      ; 1093
        dec $E7                         ; 1095
        jmp L_10BC                      ; 1097
L_109A:
        inc $CC                         ; 109A
        lda $90                         ; 109C
        sec                             ; 109E
        sbc $91                         ; 109F
        sta $E7                         ; 10A1
        lda $9F                         ; 10A3
        sec                             ; 10A5
        sbc $036E,y                     ; 10A6
        sta $E6                         ; 10A9
        bcs L_10BC                      ; 10AB
        dec $E7                         ; 10AD  (not seen running)
        jmp L_10BC                      ; 10AF  (not seen running)
L_10B2:
        lda $036E,y                     ; 10B2
        cmp $9F                         ; 10B5
        bcc L_109A                      ; 10B7
        jmp L_1084                      ; 10B9
L_10BC:
        lda $03EE,y                     ; 10BC
        bpl L_10C7                      ; 10BF
        lda $CC                         ; 10C1
        eor #$01                        ; 10C3
        sta $CC                         ; 10C5
L_10C7:
        lda #$00                        ; 10C7
        sta $0471                       ; 10C9
        sta $0472                       ; 10CC
        lda $E7                         ; 10CF
        cmp $E9                         ; 10D1
        beq L_10D9                      ; 10D3
        bcc L_10DF                      ; 10D5
        bcs L_10F8                      ; 10D7
L_10D9:
        lda $E6                         ; 10D9
        cmp $E8                         ; 10DB
        bcs L_10F8                      ; 10DD
L_10DF:
        sec                             ; 10DF
L_10E0:
        lda $E9                         ; 10E0
        beq L_1132                      ; 10E2
        rol $49                         ; 10E4  (not seen running)
        lsr $E7                         ; 10E6  (not seen running)
        ror $E6                         ; 10E8  (not seen running)
        rol $0471                       ; 10EA  (not seen running)
        lsr $E9                         ; 10ED  (not seen running)
        ror $E8                         ; 10EF  (not seen running)
        rol $0472                       ; 10F1  (not seen running)
        clc                             ; 10F4  (not seen running)
        jmp L_10E0                      ; 10F5  (not seen running)
L_10F8:
        sec                             ; 10F8
L_10F9:
        lda $E7                         ; 10F9
        beq L_1111                      ; 10FB
        rol $49                         ; 10FD
        lsr $E7                         ; 10FF
        ror $E6                         ; 1101
        rol $0471                       ; 1103
        lsr $E9                         ; 1106
        ror $E8                         ; 1108
        rol $0472                       ; 110A
        clc                             ; 110D
        jmp L_10F9                      ; 110E
L_1111:
        lda $0471                       ; 1111
        sta $0473                       ; 1114
        lda $E6                         ; 1117
        sta $E3                         ; 1119
        sta $4D                         ; 111B
        lsr a                           ; 111D
        sta $CE                         ; 111E
        lda $CC                         ; 1120
        clc                             ; 1122
        rol a                           ; 1123
        tax                             ; 1124
        lda D_1A3F,x                    ; 1125
        sta L_1155+1                    ; 1128
        lda D_1A40,x                    ; 112B
        sta L_1155+2                    ; 112E
        rts                             ; 1131
L_1132:
        lda $0472                       ; 1132
        sta $0473                       ; 1135
        lda $E8                         ; 1138
        sta $E3                         ; 113A
        sta $4D                         ; 113C
        lsr a                           ; 113E
        sta $CE                         ; 113F
        lda $CC                         ; 1141
        clc                             ; 1143
        rol a                           ; 1144
        tax                             ; 1145
        lda D_1A43,x                    ; 1146
        sta L_1155+1                    ; 1149
        lda D_1A44,x                    ; 114C
        sta L_1155+2                    ; 114F
        rts                             ; 1152
after_left_step:
        lda $CE                         ; 1153
L_1155:
        jmp step_right_d                ; 1155
setup_left_edge:
        jsr left_screen_setup           ; 1158
        lda #$00                        ; 115B
        sta $CD                         ; 115D
        sta $4A                         ; 115F
        ldy $C1                         ; 1161
        jsr fetch_vertex_left           ; 1163
        tay                             ; 1166
        lda $A6                         ; 1167
        and #$7F                        ; 1169
        sta $90                         ; 116B
        lda $A6                         ; 116D
        eor $03EF,y                     ; 116F
        bpl L_118D                      ; 1172
        lda $03EF,y                     ; 1174
        and #$7F                        ; 1177
        clc                             ; 1179
        adc $90                         ; 117A
        sta $F5                         ; 117C
        lda $036F,y                     ; 117E
        clc                             ; 1181
        adc $A2                         ; 1182
        sta $F4                         ; 1184
        bcc L_11D0                      ; 1186
        inc $F5                         ; 1188  (not seen running)
        jmp L_11D0                      ; 118A  (not seen running)
L_118D:
        lda $03EF,y                     ; 118D
        and #$7F                        ; 1190
        sta $91                         ; 1192
        cmp $90                         ; 1194
        bcc L_11B0                      ; 1196
        beq L_11C6                      ; 1198
L_119A:
        lda $91                         ; 119A
        sec                             ; 119C
        sbc $90                         ; 119D
        sta $F5                         ; 119F
        lda $036F,y                     ; 11A1
        sec                             ; 11A4
        sbc $A2                         ; 11A5
        sta $F4                         ; 11A7
        bcs L_11D0                      ; 11A9
        dec $F5                         ; 11AB  (not seen running)
        jmp L_11D0                      ; 11AD  (not seen running)
L_11B0:
        lda $90                         ; 11B0
        sec                             ; 11B2
        sbc $91                         ; 11B3
        sta $F5                         ; 11B5
        lda $A2                         ; 11B7
        sec                             ; 11B9
        sbc $036F,y                     ; 11BA
        sta $F4                         ; 11BD
        bcs L_11D0                      ; 11BF
        dec $F5                         ; 11C1  (not seen running)
        jmp L_11D0                      ; 11C3  (not seen running)
L_11C6:
        lda $036F,y                     ; 11C6
        cmp $A2                         ; 11C9
        bcc L_11B0                      ; 11CB
        jmp L_119A                      ; 11CD
L_11D0:
        lda $A4                         ; 11D0
        and #$7F                        ; 11D2
        sta $90                         ; 11D4
        lda $A4                         ; 11D6
        eor $03EE,y                     ; 11D8
        bpl L_11FA                      ; 11DB
        lda $03EE,y                     ; 11DD
        bpl L_11E4                      ; 11E0
        inc $CD                         ; 11E2
L_11E4:
        and #$7F                        ; 11E4
        clc                             ; 11E6
        adc $90                         ; 11E7
        sta $D9                         ; 11E9
        lda $036E,y                     ; 11EB
        clc                             ; 11EE
        adc $A0                         ; 11EF
        sta $D8                         ; 11F1
        bcc L_124A                      ; 11F3
        inc $D9                         ; 11F5  (not seen running)
        jmp L_124A                      ; 11F7  (not seen running)
L_11FA:
        lda $03EE,y                     ; 11FA
        and #$7F                        ; 11FD
        sta $91                         ; 11FF
        cmp $90                         ; 1201
        bcc L_121D                      ; 1203
        beq L_1235                      ; 1205
L_1207:
        lda $91                         ; 1207
        sec                             ; 1209
        sbc $90                         ; 120A
        sta $D9                         ; 120C
        lda $036E,y                     ; 120E
        sec                             ; 1211
        sbc $A0                         ; 1212
        sta $D8                         ; 1214
        bcs L_123F                      ; 1216
        dec $D9                         ; 1218
        jmp L_123F                      ; 121A
L_121D:
        inc $CD                         ; 121D
        lda $90                         ; 121F
        sec                             ; 1221
        sbc $91                         ; 1222
        sta $D9                         ; 1224
        lda $A0                         ; 1226
        sec                             ; 1228
        sbc $036E,y                     ; 1229
        sta $D8                         ; 122C
        bcs L_123F                      ; 122E
        dec $D9                         ; 1230  (not seen running)
        jmp L_123F                      ; 1232  (not seen running)
L_1235:
        lda $036E,y                     ; 1235
        cmp $A0                         ; 1238
        bcc L_121D                      ; 123A
        jmp L_1207                      ; 123C
L_123F:
        lda $03EE,y                     ; 123F
        bpl L_124A                      ; 1242
        lda $CD                         ; 1244
        eor #$01                        ; 1246
        sta $CD                         ; 1248
L_124A:
        lda #$00                        ; 124A
        sta $046E                       ; 124C
        sta $046F                       ; 124F
        lda $D9                         ; 1252
        cmp $F5                         ; 1254
        beq L_125C                      ; 1256
        bcc L_1262                      ; 1258
        bcs L_127B                      ; 125A
L_125C:
        lda $D8                         ; 125C
        cmp $F4                         ; 125E
        bcs L_127B                      ; 1260
L_1262:
        sec                             ; 1262
L_1263:
        lda $F5                         ; 1263
        beq L_12B5                      ; 1265
        rol $4A                         ; 1267  (not seen running)
        lsr $D9                         ; 1269  (not seen running)
        ror $D8                         ; 126B  (not seen running)
        rol $046E                       ; 126D  (not seen running)
        lsr $F5                         ; 1270  (not seen running)
        ror $F4                         ; 1272  (not seen running)
        rol $046F                       ; 1274  (not seen running)
        clc                             ; 1277  (not seen running)
        jmp L_1263                      ; 1278  (not seen running)
L_127B:
        sec                             ; 127B
L_127C:
        lda $D9                         ; 127C
        beq L_1294                      ; 127E
        rol $4A                         ; 1280
        lsr $D9                         ; 1282
        ror $D8                         ; 1284
        rol $046E                       ; 1286
        lsr $F5                         ; 1289
        ror $F4                         ; 128B
        rol $046F                       ; 128D
        clc                             ; 1290
        jmp L_127C                      ; 1291
L_1294:
        lda $046E                       ; 1294
        sta $0470                       ; 1297
        lda $D8                         ; 129A
        sta $EF                         ; 129C
        sta $4E                         ; 129E
        lsr a                           ; 12A0
        sta $CF                         ; 12A1
        lda $CD                         ; 12A3
        clc                             ; 12A5
        rol a                           ; 12A6
        tax                             ; 12A7
        lda D_1A47,x                    ; 12A8
        sta L_0F18+1                    ; 12AB
        lda D_1A48,x                    ; 12AE
        sta L_0F18+2                    ; 12B1
        rts                             ; 12B4
L_12B5:
        lda $046F                       ; 12B5
        sta $0470                       ; 12B8
        lda $F4                         ; 12BB
        sta $EF                         ; 12BD
        sta $4E                         ; 12BF
        lsr a                           ; 12C1
        sta $CF                         ; 12C2
        lda $CD                         ; 12C4
        clc                             ; 12C6
        rol a                           ; 12C7
        tax                             ; 12C8
        lda D_1A4B,x                    ; 12C9
        sta L_0F18+1                    ; 12CC
        lda D_1A4C,x                    ; 12CF
        sta L_0F18+2                    ; 12D2
        rts                             ; 12D5
step_right_a:
        ldx $E3                         ; 12D6
        bne L_12DD                      ; 12D8
        jsr next_right_segment          ; 12DA
L_12DD:
        dec $E3                         ; 12DD
        asl right_mask                  ; 12DF
        bcc L_1345                      ; 12E1
        lda #$01                        ; 12E3
        sta right_mask                  ; 12E5
        lda #$00                        ; 12E7
        sta right_fill_offset           ; 12E9
        dec right_col                   ; 12EB
        lda right_col                   ; 12ED
        bmi L_12F5                      ; 12EF
        cmp left_col                    ; 12F1
        bcs L_12FC                      ; 12F3
L_12F5:
        lda #$AD                        ; 12F5
        sta span_left_edge              ; 12F7
        bne L_1301                      ; 12FA
L_12FC:
        lda #$4C                        ; 12FC
        sta span_left_edge              ; 12FE
L_1301:
        lda right_col                   ; 1301
        cmp #$20                        ; 1303
        bcc L_132A                      ; 1305
        lda right_col                   ; 1307
        bpl L_1312                      ; 1309
        lda #$A5                        ; 130B
        sta L_0FA6                      ; 130D
        bne L_1317                      ; 1310
L_1312:
        lda #$91                        ; 1312  (not seen running)
        sta L_0FA6                      ; 1314  (not seen running)
L_1317:
        lda right_col                   ; 1317
        bmi L_131F                      ; 1319
        cmp #$20                        ; 131B  (not seen running)
        bcs L_1323                      ; 131D  (not seen running)
L_131F:
        lda #$AD                        ; 131F
        bne L_1325                      ; 1321
L_1323:
        lda #$4C                        ; 1323  (not seen running)
L_1325:
        sta L_0F3F                      ; 1325
        bne L_1343                      ; 1328
L_132A:
        lda #$91                        ; 132A
        sta L_0FA6                      ; 132C
        lda #$AD                        ; 132F
        sta L_0F3F                      ; 1331
        lda #$03                        ; 1334
        sta right_fill_offset           ; 1336
        lda $DA                         ; 1338
        sec                             ; 133A
        sbc #$03                        ; 133B
        sta $DA                         ; 133D
        bcs L_1343                      ; 133F
        dec $DB                         ; 1341  (not seen running)
L_1343:
        lda $CE                         ; 1343
L_1345:
        clc                             ; 1345
        adc $E8                         ; 1346
        sta $CE                         ; 1348
        bcs L_1350                      ; 134A
        cmp $E6                         ; 134C
        bcc L_138F                      ; 134E
L_1350:
        sec                             ; 1350
        sbc $E6                         ; 1351
        sta $CE                         ; 1353
        iny                             ; 1355
        lsr $EB                         ; 1356
        bcc L_1385                      ; 1358
        lda #$80                        ; 135A
        sta $EB                         ; 135C
        ldy #$00                        ; 135E
        inc char_row                    ; 1360
        lda char_row                    ; 1362
        bmi L_1386                      ; 1364
        cmp #$0F                        ; 1366
        bcs L_138C                      ; 1368
        lda $DC                         ; 136A
        clc                             ; 136C
        adc #$66                        ; 136D
        sta $DC                         ; 136F
        bcc L_1375                      ; 1371
        inc $DD                         ; 1373
L_1375:
        lda $DA                         ; 1375
        clc                             ; 1377
        adc #$66                        ; 1378
        sta $DA                         ; 137A
        bcc L_1380                      ; 137C
        inc $DB                         ; 137E
L_1380:
        lda #$AD                        ; 1380
        sta L_0F27                      ; 1382
L_1385:
        rts                             ; 1385
L_1386:
        lda #$4C                        ; 1386
        sta L_0F27                      ; 1388
        rts                             ; 138B
L_138C:
        jmp face_done                   ; 138C
L_138F:
        lda $CE                         ; 138F
        jmp step_right_a                ; 1391
step_right_b:
        ldx $E3                         ; 1394
        bne L_139B                      ; 1396
        jsr next_right_segment          ; 1398  (not seen running)
L_139B:
        dec $E3                         ; 139B
        lsr right_mask                  ; 139D
        bcc L_1406                      ; 139F
        lda #$80                        ; 13A1
        sta right_mask                  ; 13A3
        lda #$00                        ; 13A5
        sta right_fill_offset           ; 13A7
        inc right_col                   ; 13A9
        lda right_col                   ; 13AB
        bmi L_13B3                      ; 13AD
        cmp left_col                    ; 13AF
        bcs L_13BA                      ; 13B1
L_13B3:
        lda #$AD                        ; 13B3
        sta span_left_edge              ; 13B5
        bne L_13BF                      ; 13B8
L_13BA:
        lda #$4C                        ; 13BA
        sta span_left_edge              ; 13BC
L_13BF:
        lda right_col                   ; 13BF
        cmp #$20                        ; 13C1
        bcc L_13EB                      ; 13C3
        lda right_col                   ; 13C5
        bpl L_13D0                      ; 13C7
        lda #$A5                        ; 13C9
        sta L_0FA6                      ; 13CB
        bne L_13D5                      ; 13CE
L_13D0:
        lda #$91                        ; 13D0  (not seen running)
        sta L_0FA6                      ; 13D2  (not seen running)
L_13D5:
        lda right_col                   ; 13D5
        bmi L_13DD                      ; 13D7
        cmp #$20                        ; 13D9  (not seen running)
        bcs L_13E4                      ; 13DB  (not seen running)
L_13DD:
        lda #$AD                        ; 13DD
        sta L_0F3F                      ; 13DF
        bne L_1404                      ; 13E2
L_13E4:
        lda #$4C                        ; 13E4  (not seen running)
        sta L_0F3F                      ; 13E6  (not seen running)
        bne L_1404                      ; 13E9  (not seen running)
L_13EB:
        lda #$91                        ; 13EB
        sta L_0FA6                      ; 13ED
        lda #$AD                        ; 13F0
        sta L_0F3F                      ; 13F2
        lda #$03                        ; 13F5
        sta right_fill_offset           ; 13F7
        lda $DA                         ; 13F9
        clc                             ; 13FB
        adc #$03                        ; 13FC
        sta $DA                         ; 13FE
        bcc L_1404                      ; 1400
        inc $DB                         ; 1402  (not seen running)
L_1404:
        lda $CE                         ; 1404
L_1406:
        clc                             ; 1406
        adc $E8                         ; 1407
        sta $CE                         ; 1409
        bcs L_1411                      ; 140B
        cmp $E6                         ; 140D
        bcc L_1450                      ; 140F
L_1411:
        sec                             ; 1411
        sbc $E6                         ; 1412
        sta $CE                         ; 1414
        iny                             ; 1416
        lsr $EB                         ; 1417
        bcc L_1446                      ; 1419
        lda #$80                        ; 141B
        sta $EB                         ; 141D
        ldy #$00                        ; 141F
        inc char_row                    ; 1421
        lda char_row                    ; 1423
        bmi L_1447                      ; 1425
        cmp #$0F                        ; 1427
        bcs L_144D                      ; 1429
        lda $DC                         ; 142B
        clc                             ; 142D
        adc #$66                        ; 142E
        sta $DC                         ; 1430
        bcc L_1436                      ; 1432
        inc $DD                         ; 1434
L_1436:
        lda $DA                         ; 1436
        clc                             ; 1438
        adc #$66                        ; 1439
        sta $DA                         ; 143B
        bcc L_1441                      ; 143D
        inc $DB                         ; 143F
L_1441:
        lda #$AD                        ; 1441
        sta L_0F27                      ; 1443
L_1446:
        rts                             ; 1446
L_1447:
        lda #$4C                        ; 1447  (not seen running)
        sta L_0F27                      ; 1449  (not seen running)
        rts                             ; 144C  (not seen running)
L_144D:
        jmp face_done                   ; 144D
L_1450:
        lda $CE                         ; 1450
        jmp step_right_b                ; 1452
step_right_c:
        ldx $E3                         ; 1455
        bne L_145C                      ; 1457
        jsr next_right_segment          ; 1459
L_145C:
        dec $E3                         ; 145C
        clc                             ; 145E
        adc $E6                         ; 145F
        sta $CE                         ; 1461
        bcs L_1469                      ; 1463
        cmp $E8                         ; 1465
        bcc L_14D5                      ; 1467
L_1469:
        sec                             ; 1469
        sbc $E8                         ; 146A
        sta $CE                         ; 146C
        lsr right_mask                  ; 146E
        bcc L_14D5                      ; 1470
        lda #$80                        ; 1472
        sta right_mask                  ; 1474
        lda #$00                        ; 1476
        sta right_fill_offset           ; 1478
        inc right_col                   ; 147A
        lda right_col                   ; 147C
        bmi L_1484                      ; 147E
        cmp left_col                    ; 1480
        bcs L_148B                      ; 1482
L_1484:
        lda #$AD                        ; 1484
        sta span_left_edge              ; 1486
        bne L_1490                      ; 1489
L_148B:
        lda #$4C                        ; 148B
        sta span_left_edge              ; 148D
L_1490:
        lda right_col                   ; 1490
        cmp #$20                        ; 1492
        bcc L_14BC                      ; 1494
        lda right_col                   ; 1496
        bpl L_14A1                      ; 1498
        lda #$A5                        ; 149A
        sta L_0FA6                      ; 149C
        bne L_14A6                      ; 149F
L_14A1:
        lda #$91                        ; 14A1
        sta L_0FA6                      ; 14A3
L_14A6:
        lda right_col                   ; 14A6
        bmi L_14AE                      ; 14A8
        cmp #$20                        ; 14AA
        bcs L_14B5                      ; 14AC
L_14AE:
        lda #$AD                        ; 14AE
        sta L_0F3F                      ; 14B0
        bne L_14D5                      ; 14B3
L_14B5:
        lda #$4C                        ; 14B5
        sta L_0F3F                      ; 14B7
        bne L_14D5                      ; 14BA
L_14BC:
        lda #$91                        ; 14BC
        sta L_0FA6                      ; 14BE
        lda #$AD                        ; 14C1
        sta L_0F3F                      ; 14C3
        lda #$03                        ; 14C6
        sta right_fill_offset           ; 14C8
        lda $DA                         ; 14CA
        clc                             ; 14CC
        adc #$03                        ; 14CD
        sta $DA                         ; 14CF
        bcc L_14D5                      ; 14D1
        inc $DB                         ; 14D3  (not seen running)
L_14D5:
        iny                             ; 14D5
        lsr $EB                         ; 14D6
        bcc L_1505                      ; 14D8
        lda #$80                        ; 14DA
        sta $EB                         ; 14DC
        ldy #$00                        ; 14DE
        inc char_row                    ; 14E0
        lda char_row                    ; 14E2
        bmi L_1506                      ; 14E4
        cmp #$0F                        ; 14E6
        bcs L_150C                      ; 14E8
        lda $DC                         ; 14EA
        clc                             ; 14EC
        adc #$66                        ; 14ED
        sta $DC                         ; 14EF
        bcc L_14F5                      ; 14F1
        inc $DD                         ; 14F3
L_14F5:
        lda $DA                         ; 14F5
        clc                             ; 14F7
        adc #$66                        ; 14F8
        sta $DA                         ; 14FA
        bcc L_1500                      ; 14FC
        inc $DB                         ; 14FE
L_1500:
        lda #$AD                        ; 1500
        sta L_0F27                      ; 1502
L_1505:
        rts                             ; 1505
L_1506:
        lda #$4C                        ; 1506  (not seen running)
        sta L_0F27                      ; 1508  (not seen running)
        rts                             ; 150B  (not seen running)
L_150C:
        jmp face_done                   ; 150C
        .byte $A5,$CE,$4C,$55,$14  ; 150F
step_right_d:
        ldx $E3                         ; 1514
        bne L_151B                      ; 1516
        jsr next_right_segment          ; 1518
L_151B:
        dec $E3                         ; 151B
        clc                             ; 151D
        adc $E6                         ; 151E
        sta $CE                         ; 1520
        bcs L_1528                      ; 1522
        cmp $E8                         ; 1524
        bcc L_1594                      ; 1526
L_1528:
        sec                             ; 1528
        sbc $E8                         ; 1529
        sta $CE                         ; 152B
        asl right_mask                  ; 152D
        bcc L_1594                      ; 152F
        lda #$01                        ; 1531
        sta right_mask                  ; 1533
        lda #$00                        ; 1535
        sta right_fill_offset           ; 1537
        dec right_col                   ; 1539
        lda right_col                   ; 153B
        bmi L_1543                      ; 153D
        cmp left_col                    ; 153F
        bcs L_154A                      ; 1541
L_1543:
        lda #$AD                        ; 1543
        sta span_left_edge              ; 1545
        bne L_154F                      ; 1548
L_154A:
        lda #$4C                        ; 154A  (not seen running)
        sta span_left_edge              ; 154C  (not seen running)
L_154F:
        lda right_col                   ; 154F
        cmp #$20                        ; 1551
        bcc L_157B                      ; 1553
        lda right_col                   ; 1555
        bpl L_1560                      ; 1557
        lda #$A5                        ; 1559
        sta L_0FA6                      ; 155B
        bne L_1565                      ; 155E
L_1560:
        lda #$91                        ; 1560  (not seen running)
        sta L_0FA6                      ; 1562  (not seen running)
L_1565:
        lda right_col                   ; 1565
        bmi L_156D                      ; 1567
        cmp #$20                        ; 1569  (not seen running)
        bcs L_1574                      ; 156B  (not seen running)
L_156D:
        lda #$AD                        ; 156D
        sta L_0F3F                      ; 156F
        bne L_1594                      ; 1572
L_1574:
        lda #$4C                        ; 1574  (not seen running)
        sta L_0F3F                      ; 1576  (not seen running)
        bne L_1594                      ; 1579  (not seen running)
L_157B:
        lda #$91                        ; 157B
        sta L_0FA6                      ; 157D
        lda #$AD                        ; 1580
        sta L_0F3F                      ; 1582
        lda #$03                        ; 1585
        sta right_fill_offset           ; 1587
        lda $DA                         ; 1589
        sec                             ; 158B
        sbc #$03                        ; 158C
        sta $DA                         ; 158E
        bcs L_1594                      ; 1590
        dec $DB                         ; 1592  (not seen running)
L_1594:
        iny                             ; 1594
        lsr $EB                         ; 1595
        bcc L_15C4                      ; 1597
        lda #$80                        ; 1599
        sta $EB                         ; 159B
        ldy #$00                        ; 159D
        inc char_row                    ; 159F
        lda char_row                    ; 15A1
        bmi L_15C5                      ; 15A3
        cmp #$0F                        ; 15A5
        bcs L_15CB                      ; 15A7
        lda $DC                         ; 15A9
        clc                             ; 15AB
        adc #$66                        ; 15AC
        sta $DC                         ; 15AE
        bcc L_15B4                      ; 15B0
        inc $DD                         ; 15B2
L_15B4:
        lda $DA                         ; 15B4
        clc                             ; 15B6
        adc #$66                        ; 15B7
        sta $DA                         ; 15B9
        bcc L_15BF                      ; 15BB
        inc $DB                         ; 15BD
L_15BF:
        lda #$AD                        ; 15BF
        sta L_0F27                      ; 15C1
L_15C4:
        rts                             ; 15C4
L_15C5:
        lda #$4C                        ; 15C5
        sta L_0F27                      ; 15C7
        rts                             ; 15CA
L_15CB:
        jmp face_done                   ; 15CB
        .byte $A5,$CE,$4C,$14,$15  ; 15CE
step_left_b:
        ldx $EF                         ; 15D3
        bne L_15DA                      ; 15D5
        jsr next_left_segment           ; 15D7
L_15DA:
        dec $EF                         ; 15DA
        asl left_mask                   ; 15DC
        bcc L_1659                      ; 15DE
        lda #$01                        ; 15E0
        sta left_mask                   ; 15E2
        lda #$03                        ; 15E4
        sta left_fill_offset            ; 15E6
        dec left_col                    ; 15E8
        lda right_col                   ; 15EA
        bmi L_15F2                      ; 15EC
        cmp left_col                    ; 15EE
        bcs L_15F9                      ; 15F0
L_15F2:
        lda #$AD                        ; 15F2
        sta span_left_edge              ; 15F4
        bne L_15FE                      ; 15F7
L_15F9:
        lda #$4C                        ; 15F9
        sta span_left_edge              ; 15FB
L_15FE:
        lda left_col                    ; 15FE
        cmp #$20                        ; 1600
        bcc L_1630                      ; 1602
        lda left_col                    ; 1604
        bpl L_160F                      ; 1606
        lda #$4C                        ; 1608
        sta L_0F42                      ; 160A
        bne L_1614                      ; 160D
L_160F:
        lda #$AD                        ; 160F
        sta L_0F42                      ; 1611
L_1614:
        lda left_col                    ; 1614
        bmi L_161C                      ; 1616
        cmp #$20                        ; 1618
        bcs L_1626                      ; 161A
L_161C:
        lda #$91                        ; 161C
        sta L_0F72                      ; 161E
        sta L_0F8F                      ; 1621
        bne L_164C                      ; 1624
L_1626:
        lda #$A5                        ; 1626
        sta L_0F72                      ; 1628
        sta L_0F8F                      ; 162B
        bne L_164C                      ; 162E
L_1630:
        lda #$AD                        ; 1630
        sta L_0F42                      ; 1632
        lda #$91                        ; 1635
        sta L_0F72                      ; 1637
        sta L_0F8F                      ; 163A
        lda #$00                        ; 163D
        sta left_fill_offset            ; 163F
        lda $DC                         ; 1641
        sec                             ; 1643
        sbc #$03                        ; 1644
        sta $DC                         ; 1646
        bcs L_164C                      ; 1648
        dec $DD                         ; 164A
L_164C:
        lda $C8                         ; 164C
        sec                             ; 164E
        sbc #$08                        ; 164F
        sta $C8                         ; 1651
        bcs L_1657                      ; 1653
        dec $C9                         ; 1655
L_1657:
        lda $CF                         ; 1657
L_1659:
        clc                             ; 1659
        adc $F4                         ; 165A
        sta $CF                         ; 165C
        bcs L_1664                      ; 165E
        cmp $D8                         ; 1660
        bcc L_166C                      ; 1662
L_1664:
        sec                             ; 1664
        sbc $D8                         ; 1665
        sta $CF                         ; 1667
        jmp after_left_step             ; 1669
L_166C:
        lda $CF                         ; 166C
        jmp step_left_b                 ; 166E
step_left_a:
        ldx $EF                         ; 1671
        bne L_1678                      ; 1673
        jsr next_left_segment           ; 1675
L_1678:
        dec $EF                         ; 1678
        lsr left_mask                   ; 167A
        bcc L_16EC                      ; 167C
        lda #$80                        ; 167E
        sta left_mask                   ; 1680
        lda #$03                        ; 1682
        sta left_fill_offset            ; 1684
        inc left_col                    ; 1686
        lda right_col                   ; 1688
        bmi L_1690                      ; 168A
        cmp left_col                    ; 168C
        bcs L_1697                      ; 168E
L_1690:
        lda #$AD                        ; 1690
        sta span_left_edge              ; 1692
        bne L_169C                      ; 1695
L_1697:
        lda #$4C                        ; 1697  (not seen running)
        sta span_left_edge              ; 1699  (not seen running)
L_169C:
        lda left_col                    ; 169C
        cmp #$20                        ; 169E
        bcc L_16CE                      ; 16A0
        lda left_col                    ; 16A2
        bpl L_16AD                      ; 16A4
        lda #$4C                        ; 16A6
        sta L_0F42                      ; 16A8
        bne L_16B2                      ; 16AB
L_16AD:
        lda #$AD                        ; 16AD
        sta L_0F42                      ; 16AF
L_16B2:
        lda left_col                    ; 16B2
        bmi L_16BA                      ; 16B4
        cmp #$20                        ; 16B6
        bcs L_16C4                      ; 16B8
L_16BA:
        lda #$91                        ; 16BA
        sta L_0F72                      ; 16BC
        sta L_0F8F                      ; 16BF
        bne L_16EA                      ; 16C2
L_16C4:
        lda #$A5                        ; 16C4
        sta L_0F72                      ; 16C6
        sta L_0F8F                      ; 16C9
        bne L_16EA                      ; 16CC
L_16CE:
        lda #$AD                        ; 16CE
        sta L_0F42                      ; 16D0
        lda #$91                        ; 16D3
        sta L_0F72                      ; 16D5
        sta L_0F8F                      ; 16D8
        lda #$00                        ; 16DB
        sta left_fill_offset            ; 16DD
        lda $DC                         ; 16DF
        clc                             ; 16E1
        adc #$03                        ; 16E2
        sta $DC                         ; 16E4
        bcc L_16EA                      ; 16E6
        inc $DD                         ; 16E8
L_16EA:
        lda $CF                         ; 16EA
L_16EC:
        clc                             ; 16EC
        adc $F4                         ; 16ED
        sta $CF                         ; 16EF
        bcs L_16F7                      ; 16F1
        cmp $D8                         ; 16F3
        bcc L_16FF                      ; 16F5
L_16F7:
        sec                             ; 16F7
        sbc $D8                         ; 16F8
        sta $CF                         ; 16FA
        jmp after_left_step             ; 16FC
L_16FF:
        lda $CF                         ; 16FF
        jmp step_left_a                 ; 1701
step_left_c:
        ldx $EF                         ; 1704
        bne L_170B                      ; 1706
        jsr next_left_segment           ; 1708
L_170B:
        dec $EF                         ; 170B
        clc                             ; 170D
        adc $D8                         ; 170E
        sta $CF                         ; 1710
        bcs L_1718                      ; 1712
        cmp $F4                         ; 1714
        bcc L_178D                      ; 1716
L_1718:
        sec                             ; 1718
        sbc $F4                         ; 1719
        sta $CF                         ; 171B
        lsr left_mask                   ; 171D
        bcc L_178D                      ; 171F
        lda #$80                        ; 1721
        sta left_mask                   ; 1723
        lda #$03                        ; 1725
        sta left_fill_offset            ; 1727
        inc left_col                    ; 1729
        lda right_col                   ; 172B
        bmi L_1733                      ; 172D
        cmp left_col                    ; 172F
        bcs L_173A                      ; 1731
L_1733:
        lda #$AD                        ; 1733
        sta span_left_edge              ; 1735
        bne L_173F                      ; 1738
L_173A:
        lda #$4C                        ; 173A  (not seen running)
        sta span_left_edge              ; 173C  (not seen running)
L_173F:
        lda left_col                    ; 173F
        cmp #$20                        ; 1741
        bcc L_1771                      ; 1743
        lda left_col                    ; 1745
        bpl L_1750                      ; 1747
        lda #$4C                        ; 1749
        sta L_0F42                      ; 174B
        bne L_1755                      ; 174E
L_1750:
        lda #$AD                        ; 1750
        sta L_0F42                      ; 1752
L_1755:
        lda left_col                    ; 1755
        bmi L_175D                      ; 1757
        cmp #$20                        ; 1759
        bcs L_1767                      ; 175B
L_175D:
        lda #$91                        ; 175D
        sta L_0F72                      ; 175F
        sta L_0F8F                      ; 1762
        bne L_178D                      ; 1765
L_1767:
        lda #$A5                        ; 1767
        sta L_0F72                      ; 1769
        sta L_0F8F                      ; 176C
        bne L_178D                      ; 176F
L_1771:
        lda #$AD                        ; 1771
        sta L_0F42                      ; 1773
        lda #$91                        ; 1776
        sta L_0F72                      ; 1778
        sta L_0F8F                      ; 177B
        lda #$00                        ; 177E
        sta left_fill_offset            ; 1780
        lda $DC                         ; 1782
        clc                             ; 1784
        adc #$03                        ; 1785
        sta $DC                         ; 1787
        bcc L_178D                      ; 1789
        inc $DD                         ; 178B
L_178D:
        jmp after_left_step             ; 178D
        .byte $A5,$CF,$4C,$04,$17  ; 1790
step_left_d:
        ldx $EF                         ; 1795
        bne L_179C                      ; 1797
        jsr next_left_segment           ; 1799
L_179C:
        dec $EF                         ; 179C
        clc                             ; 179E
        adc $D8                         ; 179F
        sta $CF                         ; 17A1
        bcs L_17A9                      ; 17A3
        cmp $F4                         ; 17A5
        bcc L_181E                      ; 17A7
L_17A9:
        sec                             ; 17A9
        sbc $F4                         ; 17AA
        sta $CF                         ; 17AC
        asl left_mask                   ; 17AE
        bcc L_181E                      ; 17B0
        lda #$01                        ; 17B2
        sta left_mask                   ; 17B4
        lda #$03                        ; 17B6
        sta left_fill_offset            ; 17B8
        dec left_col                    ; 17BA
        lda right_col                   ; 17BC
        bmi L_17C4                      ; 17BE
        cmp left_col                    ; 17C0
        bcs L_17CB                      ; 17C2
L_17C4:
        lda #$AD                        ; 17C4
        sta span_left_edge              ; 17C6
        bne L_17D0                      ; 17C9
L_17CB:
        lda #$4C                        ; 17CB
        sta span_left_edge              ; 17CD
L_17D0:
        lda left_col                    ; 17D0
        cmp #$20                        ; 17D2
        bcc L_1802                      ; 17D4
        lda left_col                    ; 17D6
        bpl L_17E1                      ; 17D8
        lda #$4C                        ; 17DA
        sta L_0F42                      ; 17DC
        bne L_17E6                      ; 17DF
L_17E1:
        lda #$AD                        ; 17E1  (not seen running)
        sta L_0F42                      ; 17E3  (not seen running)
L_17E6:
        lda left_col                    ; 17E6
        bmi L_17EE                      ; 17E8
        cmp #$20                        ; 17EA  (not seen running)
        bcs L_17F8                      ; 17EC  (not seen running)
L_17EE:
        lda #$91                        ; 17EE
        sta L_0F72                      ; 17F0
        sta L_0F8F                      ; 17F3
        bne L_181E                      ; 17F6
L_17F8:
        lda #$A5                        ; 17F8  (not seen running)
        sta L_0F72                      ; 17FA  (not seen running)
        sta L_0F8F                      ; 17FD  (not seen running)
        bne L_181E                      ; 1800  (not seen running)
L_1802:
        lda #$AD                        ; 1802
        sta L_0F42                      ; 1804
        lda #$91                        ; 1807
        sta L_0F72                      ; 1809
        sta L_0F8F                      ; 180C
        lda #$00                        ; 180F
        sta left_fill_offset            ; 1811
        lda $DC                         ; 1813
        sec                             ; 1815
        sbc #$03                        ; 1816
        sta $DC                         ; 1818
        bcs L_181E                      ; 181A
        dec $DD                         ; 181C  (not seen running)
L_181E:
        jmp after_left_step             ; 181E
        .byte $A5,$CF,$4C,$95,$17  ; 1821
next_right_segment:
        ldx $49                         ; 1826
        beq L_184F                      ; 1828
        cpx #$01                        ; 182A  (not seen running)
        bne L_1846                      ; 182C  (not seen running)
        lda $E6                         ; 182E  (not seen running)
        clc                             ; 1830  (not seen running)
        adc $0471                       ; 1831  (not seen running)
        sta $E6                         ; 1834  (not seen running)
        lda $E8                         ; 1836  (not seen running)
        clc                             ; 1838  (not seen running)
        adc $0472                       ; 1839  (not seen running)
        sta $E8                         ; 183C  (not seen running)
        lda $4D                         ; 183E  (not seen running)
        clc                             ; 1840  (not seen running)
        adc $0473                       ; 1841  (not seen running)
        sta $4D                         ; 1844  (not seen running)
L_1846:
        dec $49                         ; 1846  (not seen running)
        lda $4D                         ; 1848  (not seen running)
        sta $E3                         ; 184A  (not seen running)
        lda $CE                         ; 184C  (not seen running)
        rts                             ; 184E  (not seen running)
L_184F:
        pla                             ; 184F
        pla                             ; 1850
L_1851:
        lda #$00                        ; 1851
        sta $49                         ; 1853
        ldy $C0                         ; 1855
        jsr fetch_vertex_right          ; 1857
        tay                             ; 185A
        tax                             ; 185B
        jsr project_x_right             ; 185C
        lda $036E,y                     ; 185F
        sta $9F                         ; 1862
        lda $03EE,y                     ; 1864
        sta $A3                         ; 1867
        bpl L_1874                      ; 1869
        lda $40                         ; 186B
        sec                             ; 186D
        sbc $036E,y                     ; 186E
        jmp L_187A                      ; 1871
L_1874:
        lda $40                         ; 1874
        clc                             ; 1876
        adc $036E,y                     ; 1877
L_187A:
        sta $F0                         ; 187A
        lda $036F,y                     ; 187C
        sta $A1                         ; 187F
        lda $03EF,y                     ; 1881
        sta $A5                         ; 1884
        bpl L_1891                      ; 1886
        lda $42                         ; 1888
        sec                             ; 188A
        sbc $036F,y                     ; 188B
        jmp L_1897                      ; 188E
L_1891:
        lda $42                         ; 1891
        clc                             ; 1893
        adc $036F,y                     ; 1894
L_1897:
        sta $F1                         ; 1897
        inc $C0                         ; 1899
        jsr setup_right_edge            ; 189B
        lda $5B                         ; 189E
        bne L_18AD                      ; 18A0
        lda $E8                         ; 18A2
        beq L_1851                      ; 18A4
        lda $CE                         ; 18A6
        ldy $5A                         ; 18A8
        jmp L_1155                      ; 18AA
L_18AD:
        pla                             ; 18AD
        pla                             ; 18AE
        rts                             ; 18AF
next_left_segment:
        ldx $4A                         ; 18B0
        beq L_18D9                      ; 18B2
        cpx #$01                        ; 18B4  (not seen running)
        bne L_18D0                      ; 18B6  (not seen running)
        lda $D8                         ; 18B8  (not seen running)
        clc                             ; 18BA  (not seen running)
        adc $046E                       ; 18BB  (not seen running)
        sta $D8                         ; 18BE  (not seen running)
        lda $F4                         ; 18C0  (not seen running)
        clc                             ; 18C2  (not seen running)
        adc $046F                       ; 18C3  (not seen running)
        sta $F4                         ; 18C6  (not seen running)
        lda $4E                         ; 18C8  (not seen running)
        clc                             ; 18CA  (not seen running)
        adc $0470                       ; 18CB  (not seen running)
        sta $4E                         ; 18CE  (not seen running)
L_18D0:
        dec $4A                         ; 18D0  (not seen running)
        lda $4E                         ; 18D2  (not seen running)
        sta $EF                         ; 18D4  (not seen running)
        lda $CF                         ; 18D6  (not seen running)
        rts                             ; 18D8  (not seen running)
L_18D9:
        pla                             ; 18D9
        pla                             ; 18DA
L_18DB:
        lda #$00                        ; 18DB
        sta $4A                         ; 18DD
        ldy $C1                         ; 18DF
        jsr fetch_vertex_left           ; 18E1
        tax                             ; 18E4
        tay                             ; 18E5
        jsr project_x_left              ; 18E6
        lda $036E,y                     ; 18E9
        sta $A0                         ; 18EC
        lda $03EE,y                     ; 18EE
        sta $A4                         ; 18F1
        bpl L_18FE                      ; 18F3
        lda $40                         ; 18F5
        sec                             ; 18F7
        sbc $036E,y                     ; 18F8
        jmp L_1904                      ; 18FB
L_18FE:
        lda $40                         ; 18FE
        clc                             ; 1900
        adc $036E,y                     ; 1901
L_1904:
        sta $F2                         ; 1904
        lda $036F,y                     ; 1906
        sta $A2                         ; 1909
        lda $03EF,y                     ; 190B
        sta $A6                         ; 190E
        bpl L_191B                      ; 1910
        lda $42                         ; 1912
        sec                             ; 1914
        sbc $036F,y                     ; 1915
        jmp L_1921                      ; 1918
L_191B:
        lda $42                         ; 191B
        clc                             ; 191D
        adc $036F,y                     ; 191E
L_1921:
        sta $F3                         ; 1921
        inc $C1                         ; 1923
        jsr setup_left_edge             ; 1925
        lda $5B                         ; 1928
        bne face_done                   ; 192A
        lda $F4                         ; 192C
        beq L_18DB                      ; 192E
        lda $CF                         ; 1930
        ldy $5A                         ; 1932
        jmp (L_0F18+1)                  ; 1934
face_done:
        pla                             ; 1937
        pla                             ; 1938
        rts                             ; 1939
setup_clip_points:
        lda $05C1                       ; 193A
        cmp #$02                        ; 193D
        bne L_1948                      ; 193F
        lda #$00                        ; 1941
        sta $91                         ; 1943
        sta $93                         ; 1945
        rts                             ; 1947
L_1948:
        ldx $05C8                       ; 1948
        lda $03EE,x                     ; 194B
        bmi L_1967                      ; 194E
        clc                             ; 1950
        adc $41                         ; 1951
        sta $91                         ; 1953
        lda $036E,x                     ; 1955
        clc                             ; 1958
        adc $40                         ; 1959
        sta $05B6                       ; 195B
        lda $91                         ; 195E
        adc #$00                        ; 1960
        sta $91                         ; 1962
        jmp L_1981                      ; 1964
L_1967:
        and #$7F                        ; 1967
        sta $90                         ; 1969
        lda $41                         ; 196B
        sec                             ; 196D
        sbc $90                         ; 196E
        sta $91                         ; 1970
        lda $40                         ; 1972
        sec                             ; 1974
        sbc $036E,x                     ; 1975
        sta $05B6                       ; 1978
        lda $91                         ; 197B
        sbc #$00                        ; 197D
        sta $91                         ; 197F
L_1981:
        ldx $05C9                       ; 1981
        lda $03EE,x                     ; 1984
        bmi L_19A0                      ; 1987
        clc                             ; 1989
        adc $41                         ; 198A
        sta $93                         ; 198C
        lda $036E,x                     ; 198E
        clc                             ; 1991
        adc $40                         ; 1992
        sta $05B7                       ; 1994
        lda $93                         ; 1997
        adc #$00                        ; 1999
        sta $93                         ; 199B
        jmp L_19BA                      ; 199D
L_19A0:
        and #$7F                        ; 19A0
        sta $92                         ; 19A2
        lda $41                         ; 19A4
        sec                             ; 19A6
        sbc $92                         ; 19A7
        sta $93                         ; 19A9
        lda $40                         ; 19AB
        sec                             ; 19AD
        sbc $036E,x                     ; 19AE
        sta $05B7                       ; 19B1
        lda $93                         ; 19B4
        sbc #$00                        ; 19B6
        sta $93                         ; 19B8
L_19BA:
        lda $05CA                       ; 19BA
        ldx $0361                       ; 19BD
        beq L_19C4                      ; 19C0
        eor #$40                        ; 19C2
L_19C4:
        tax                             ; 19C4
        lda $03EF,x                     ; 19C5
        bmi L_19DE                      ; 19C8
        clc                             ; 19CA
        adc $43                         ; 19CB
        sta $90                         ; 19CD
        lda $036F,x                     ; 19CF
        clc                             ; 19D2
        adc $42                         ; 19D3
        lda $90                         ; 19D5
        adc #$00                        ; 19D7
        sta $90                         ; 19D9
        jmp L_19F5                      ; 19DB
L_19DE:
        and #$7F                        ; 19DE
        sta $94                         ; 19E0
        lda $43                         ; 19E2
        sec                             ; 19E4
        sbc $94                         ; 19E5
        sta $90                         ; 19E7
        lda $42                         ; 19E9
        sec                             ; 19EB
        sbc $036F,x                     ; 19EC
        lda $90                         ; 19EF
        sbc #$00                        ; 19F1
        sta $90                         ; 19F3
L_19F5:
        lda $05CB                       ; 19F5
        ldx $0361                       ; 19F8
        beq L_19FF                      ; 19FB
        eor #$40                        ; 19FD
L_19FF:
        tax                             ; 19FF
        lda $03EF,x                     ; 1A00
        bmi L_1A19                      ; 1A03
        clc                             ; 1A05
        adc $43                         ; 1A06
        sta $92                         ; 1A08
        lda $036F,x                     ; 1A0A
        clc                             ; 1A0D
        adc $42                         ; 1A0E
        lda $92                         ; 1A10
        adc #$00                        ; 1A12
        sta $92                         ; 1A14
        jmp L_1A30                      ; 1A16
L_1A19:
        and #$7F                        ; 1A19
        sta $94                         ; 1A1B
        lda $43                         ; 1A1D
        sec                             ; 1A1F
        sbc $94                         ; 1A20
        sta $92                         ; 1A22
        lda $42                         ; 1A24
        sec                             ; 1A26
        sbc $036F,x                     ; 1A27
        lda $92                         ; 1A2A
        sbc #$00                        ; 1A2C
        sta $92                         ; 1A2E
L_1A30:
        lda $90                         ; 1A30
        bpl L_1A36                      ; 1A32
        sta $93                         ; 1A34
L_1A36:
        lda $92                         ; 1A36
        bmi L_1A3E                      ; 1A38
        beq L_1A3E                      ; 1A3A
        sta $91                         ; 1A3C  (not seen running)
L_1A3E:
        rts                             ; 1A3E
D_1A3F:
        .byte $94  ; 1A3F
D_1A40:
        .byte $13,$D6,$12  ; 1A40
D_1A43:
        .byte $55  ; 1A43
D_1A44:
        .byte $14,$14,$15  ; 1A44
D_1A47:
        .byte $71  ; 1A47
D_1A48:
        .byte $16,$D3,$15  ; 1A48
D_1A4B:
        .byte $04  ; 1A4B
D_1A4C:
        .byte $17,$95,$17  ; 1A4C
D_1A4F:
        .byte $FF,$77,$55,$00,$00,$CC,$00  ; 1A4F
D_1A56:
        .byte $FF,$DD,$AA,$00,$00,$33,$FF  ; 1A56
L_1A5D:
        lda $05EA                       ; 1A5D
        eor #$01                        ; 1A60
        sta $05EA                       ; 1A62
        beq L_1A68                      ; 1A65
        rts                             ; 1A67
L_1A68:
        lda $05D0                       ; 1A68
        cmp $05D1                       ; 1A6B
        bne L_1A73                      ; 1A6E
        jmp L_1A7E                      ; 1A70
L_1A73:
        bcc L_1A7B                      ; 1A73  (not seen running)
        inc $05D1                       ; 1A75  (not seen running)
        jmp L_1A7E                      ; 1A78  (not seen running)
L_1A7B:
        dec $05D1                       ; 1A7B  (not seen running)
L_1A7E:
        lda $05D1                       ; 1A7E
        clc                             ; 1A81
        adc #$72                        ; 1A82
        sta $0347                       ; 1A84
        lda $05D3                       ; 1A87
        cmp $05D4                       ; 1A8A
        bne L_1A92                      ; 1A8D
        jmp L_1A9D                      ; 1A8F
L_1A92:
        bcc L_1A9A                      ; 1A92  (not seen running)
        inc $05D4                       ; 1A94  (not seen running)
        jmp L_1A9D                      ; 1A97  (not seen running)
L_1A9A:
        dec $05D4                       ; 1A9A  (not seen running)
L_1A9D:
        lda $05D4                       ; 1A9D
        clc                             ; 1AA0
        adc #$72                        ; 1AA1
        sta $0346                       ; 1AA3
        lda #$B4                        ; 1AA6
        sec                             ; 1AA8
        sbc $05E6                       ; 1AA9
        sta $05D2                       ; 1AAC
        rts                             ; 1AAF
D_1AB0:
        .byte $00  ; 1AB0
D_1AB1:
        .byte $78,$A9,$60,$8D,$A6,$7A,$A9,$4C,$8D,$3F,$B1,$A9,$AD,$8D,$C9,$AF  ; 1AB1
        .byte $A2,$00,$8E,$B0,$1A,$8E,$5B,$B2,$BD,$00,$52,$9D,$00,$4B,$BD,$00  ; 1AC1
        .byte $53,$9D,$00,$4C,$BD,$00,$54,$9D,$00,$48,$BD,$00,$55,$9D,$00,$49  ; 1AD1
        .byte $BD,$00,$56,$9D,$00,$4A,$E8,$D0,$DF,$A9,$35,$85,$01,$E0,$C8,$B0  ; 1AE1
        .byte $0E,$A9,$02,$9D,$E0,$55,$E0,$78,$B0,$05,$A9,$01,$9D,$00,$54,$E8  ; 1AF1
        .byte $D0,$EB,$A9,$02,$9D,$E0,$55,$E8,$E0,$28,$D0,$F6,$A9,$36,$85,$01  ; 1B01
        .byte $A9,$4C,$8D,$F2,$AF,$A9,$00,$9D,$00,$7E,$A9,$75,$9D,$80,$7D,$E8  ; 1B11
        .byte $D0,$F3,$20,$C0,$CB,$58,$A9,$0A,$8D,$F2,$B1,$A9,$06,$8D,$F7,$B1  ; 1B21
        .byte $A9,$35,$85,$01,$A9,$B4,$8D,$4F,$03,$A2,$01,$8E,$B4,$B1,$CA,$8E  ; 1B31
        .byte $50,$03,$A9,$20,$9D,$00,$54,$9D,$40,$54,$BD,$E8,$FA,$9D,$40,$55  ; 1B41
        .byte $BD,$E8,$FB,$E0,$40,$B0,$03,$9D,$40,$56,$BD,$00,$F7,$9D,$00,$40  ; 1B51
        .byte $BD,$00,$F8,$9D,$00,$41,$BD,$00,$F9,$9D,$00,$42,$BD,$00,$FA,$9D  ; 1B61
        .byte $00,$43,$E8,$D0,$CD,$A9,$36,$85,$01,$A2,$E2,$A0,$1F,$86,$90,$84  ; 1B71
        .byte $91,$20,$2E,$1F,$58,$A2,$00,$BD,$2B,$20,$30,$07,$9D,$09,$54,$E8  ; 1B81
        .byte $4C,$88,$1B,$A2,$44,$A0,$20,$20,$A2,$1E,$A2,$63,$A0,$20,$20,$CE  ; 1B91
        .byte $1E,$A2,$00,$A9,$20,$9D,$80,$56,$E8,$E0,$28,$D0,$F6,$20,$C0,$CB  ; 1BA1
        .byte $AD,$11,$D0,$09,$10,$8D,$11,$D0,$20,$CA,$1D,$20,$20,$1D,$A2,$4C  ; 1BB1
        .byte $AD,$77,$04,$D0,$02,$A2,$AD,$8E,$29,$2A,$A2,$A1,$A0,$20,$20,$A2  ; 1BC1
        .byte $1E,$A2,$82,$A0,$20,$20,$CE,$1E,$20,$20,$1D,$20,$CA,$1D,$20,$20  ; 1BD1
        .byte $1D,$AD,$77,$04,$8D,$FF,$3F,$AD,$11,$D0,$29,$EF,$8D,$11,$D0,$A2  ; 1BE1
        .byte $00,$BD,$00,$4B,$9D,$00,$52,$BD,$00,$4C,$9D,$00,$53,$BD,$00,$48  ; 1BF1
        .byte $9D,$00,$54,$BD,$00,$49,$9D,$00,$55,$BD,$00,$4A,$9D,$00,$56,$E8  ; 1C01
        .byte $D0,$DF,$A9,$01,$8D,$E4,$7A,$A9,$00,$8D,$E5,$7A,$8D,$E6,$7A  ; 1C11
L_1C20:
        lda #$38                        ; 1C20  (not seen running)
        sta $05F1                       ; 1C22  (not seen running)
        lda #$A6                        ; 1C25  (not seen running)
        sta $05ED                       ; 1C27  (not seen running)
        lda #$BE                        ; 1C2A  (not seen running)
        sta $05EE                       ; 1C2C  (not seen running)
        lda #$B4                        ; 1C2F  (not seen running)
        sta L_B25A+1                    ; 1C31  (not seen running)
        ldx #$58                        ; 1C34  (not seen running)
        stx $05EF                       ; 1C36  (not seen running)
        inx                             ; 1C39  (not seen running)
        stx $05F0                       ; 1C3A  (not seen running)
        lda #$FF                        ; 1C3D  (not seen running)
        sta D_B1B4                      ; 1C3F  (not seen running)
        lda #$AD                        ; 1C42  (not seen running)
        sta irq_split_top               ; 1C44  (not seen running)
        ldx #$00                        ; 1C47  (not seen running)
        txa                             ; 1C49  (not seen running)
L_1C4A:
        sta D_7C00,x                    ; 1C4A  (not seen running)
        sta D_7D00,x                    ; 1C4D  (not seen running)
        sta D_7E00,x                    ; 1C50  (not seen running)
        sta D_7F00,x                    ; 1C53  (not seen running)
        inx                             ; 1C56  (not seen running)
        bne L_1C4A                      ; 1C57  (not seen running)
        lda #$00                        ; 1C59  (not seen running)
        sta $90                         ; 1C5B  (not seen running)
        lda #$7C                        ; 1C5D  (not seen running)
        sta $91                         ; 1C5F  (not seen running)
        lda #$76                        ; 1C61  (not seen running)
        sta L_1C6E+1                    ; 1C63  (not seen running)
        ldx #$00                        ; 1C66  (not seen running)
L_1C68:
        txa                             ; 1C68  (not seen running)
        pha                             ; 1C69  (not seen running)
        ldy #$04                        ; 1C6A  (not seen running)
        ldx #$00                        ; 1C6C  (not seen running)
L_1C6E:
        lda #$00                        ; 1C6E  (not seen running)
        sta ($90),y                     ; 1C70  (not seen running)
        inx                             ; 1C72  (not seen running)
        iny                             ; 1C73  (not seen running)
        cpx #$20                        ; 1C74  (not seen running)
        bne L_1C6E                      ; 1C76  (not seen running)
        lda $90                         ; 1C78  (not seen running)
        clc                             ; 1C7A  (not seen running)
        adc #$28                        ; 1C7B  (not seen running)
        sta $90                         ; 1C7D  (not seen running)
        bcc L_1C83                      ; 1C7F  (not seen running)
        inc $91                         ; 1C81  (not seen running)
L_1C83:
        pla                             ; 1C83  (not seen running)
        tax                             ; 1C84  (not seen running)
        cpx #$0E                        ; 1C85  (not seen running)
        bcc L_1C94                      ; 1C87  (not seen running)
        lda #$00                        ; 1C89  (not seen running)
        sta L_1C6E+1                    ; 1C8B  (not seen running)
        sta $034F                       ; 1C8E  (not seen running)
        sta $0350                       ; 1C91  (not seen running)
L_1C94:
        inx                             ; 1C94  (not seen running)
        cpx #$11                        ; 1C95  (not seen running)
        bne L_1C68                      ; 1C97  (not seen running)
        rts                             ; 1C99  (not seen running)
L_1C9A:
        tax                             ; 1C9A
        ldy $0502,x                     ; 1C9B
        lda #$7F                        ; 1C9E
        sta $0502,x                     ; 1CA0
        cpy #$7F                        ; 1CA3
        beq L_1CD0                      ; 1CA5
        cpy #$00                        ; 1CA7
        beq L_1CD0                      ; 1CA9
        cpy #$03                        ; 1CAB
        beq L_1CD0                      ; 1CAD
        cpy #$09                        ; 1CAF
        beq L_1CD0                      ; 1CB1
        cpy #$11                        ; 1CB3
        beq L_1CD0                      ; 1CB5
        cpy #$13                        ; 1CB7
        beq L_1CD0                      ; 1CB9
        lda #$A0                        ; 1CBB
        ldy $0557,x                     ; 1CBD
        bmi L_1CC9                      ; 1CC0
        bne L_1CCB                      ; 1CC2
        ldy $0556,x                     ; 1CC4
        bmi L_1CCB                      ; 1CC7
L_1CC9:
        lda #$60                        ; 1CC9  (not seen running)
L_1CCB:
        jsr L_1CD9                      ; 1CCB
        bne L_1CD1                      ; 1CCE
L_1CD0:
        rts                             ; 1CD0
L_1CD1:
        lda #$01                        ; 1CD1  (not seen running)
        sta $05D6                       ; 1CD3  (not seen running)
        jmp L_349B                      ; 1CD6  (not seen running)
L_1CD9:
        sta $90                         ; 1CD9
        lda $0555,x                     ; 1CDB
        bmi L_1CFA                      ; 1CDE
        bne L_1CE9                      ; 1CE0
        lda $0554,x                     ; 1CE2  (not seen running)
        cmp $90                         ; 1CE5  (not seen running)
        bcc L_1CFA                      ; 1CE7  (not seen running)
L_1CE9:
        lda $0553,x                     ; 1CE9
        bmi L_1CF7                      ; 1CEC
        bne L_1CFA                      ; 1CEE
        lda $0552,x                     ; 1CF0
        cmp $90                         ; 1CF3
        bcs L_1CFA                      ; 1CF5
L_1CF7:
        lda #$01                        ; 1CF7  (not seen running)
        rts                             ; 1CF9  (not seen running)
L_1CFA:
        lda #$00                        ; 1CFA
        rts                             ; 1CFC
L_1CFD:
        lda $05B2                       ; 1CFD
        sta $04D2,x                     ; 1D00
        lda $05B3                       ; 1D03
        sta $04D3,x                     ; 1D06
        lda $05B4                       ; 1D09
        sta $04D4,x                     ; 1D0C
        lda $05B5                       ; 1D0F
        sta $04D5,x                     ; 1D12
        lda $40                         ; 1D15
        sta $04D6,x                     ; 1D17
        lda $41                         ; 1D1A
        sta $04D7,x                     ; 1D1C
        rts                             ; 1D1F
        .byte $AD,$50,$03,$D0,$1D,$AD,$4F,$03,$C9,$B4,$B0,$16,$A9,$00,$8D,$77  ; 1D20
        .byte $04,$A0,$09,$A2,$09,$20,$6F,$1F,$A0,$0A,$A2,$26,$20,$88,$1F,$4C  ; 1D30
        .byte $55,$1D,$A9,$01,$8D,$77,$04,$A0,$09,$A2,$09,$20,$88,$1F,$A0,$0A  ; 1D40
        .byte $A2,$26,$20,$6F,$1F,$AD,$E8,$02,$29,$0C,$C9,$08,$F0,$20,$C9,$04  ; 1D50
        .byte $D0,$32,$AD,$50,$03,$F0,$07,$AD,$4F,$03,$C9,$40,$B0,$26,$EE,$4F  ; 1D60
        .byte $03,$D0,$21,$AD,$50,$03,$49,$01,$8D,$50,$03,$4C,$94,$1D,$AD,$50  ; 1D70
        .byte $03,$D0,$07,$AD,$4F,$03,$C9,$1A,$90,$03,$CE,$4F,$03,$AD,$4F,$03  ; 1D80
        .byte $C9,$FF,$F0,$DF,$20,$C0,$CB,$AD,$E8,$02,$29,$10,$D0,$82,$60  ; 1D90
L_1D9F:
        txa                             ; 1D9F  (not seen running)
        pha                             ; 1DA0  (not seen running)
        jsr L_1DD5                      ; 1DA1  (not seen running)
        lda D_3FFF                      ; 1DA4  (not seen running)
        beq L_1DBC                      ; 1DA7  (not seen running)
        lda D_C9F3,x                    ; 1DA9  (not seen running)
        sta $90                         ; 1DAC  (not seen running)
        sta $05BD                       ; 1DAE  (not seen running)
        lda D_C9F4,x                    ; 1DB1  (not seen running)
L_1DB4:
        sta $05BE                       ; 1DB4  (not seen running)
        sta $91                         ; 1DB7  (not seen running)
        pla                             ; 1DB9  (not seen running)
        tax                             ; 1DBA  (not seen running)
        rts                             ; 1DBB  (not seen running)
L_1DBC:
        lda D_CA76,x                    ; 1DBC  (not seen running)
        sta $05BD                       ; 1DBF  (not seen running)
        sta $90                         ; 1DC2  (not seen running)
        lda D_CA77,x                    ; 1DC4  (not seen running)
        jmp L_1DB4                      ; 1DC7  (not seen running)
        .byte $20,$C0,$CB,$AD,$E8,$02,$29,$10,$F0,$F6,$60  ; 1DCA
L_1DD5:
        lda D_1AB0                      ; 1DD5
        clc                             ; 1DD8
        rol a                           ; 1DD9
        sta $90                         ; 1DDA
        rol a                           ; 1DDC
        adc $90                         ; 1DDD
        tax                             ; 1DDF
        rts                             ; 1DE0
L_1DE1:
        lda $05BD                       ; 1DE1
        cmp #$F8                        ; 1DE4
        bne L_1E16                      ; 1DE6
        lda $05BE                       ; 1DE8  (not seen running)
        cmp #$C6                        ; 1DEB  (not seen running)
        bne L_1E16                      ; 1DED  (not seen running)
L_1DEF:
        lda $05EC                       ; 1DEF  (not seen running)
        bne L_1E29                      ; 1DF2  (not seen running)
        inc $05EC                       ; 1DF4  (not seen running)
        jsr L_7AA6                      ; 1DF7  (not seen running)
        lda #$04                        ; 1DFA  (not seen running)
        sta D_7AE4                      ; 1DFC  (not seen running)
        lda #$00                        ; 1DFF  (not seen running)
        sta D_7AE5                      ; 1E01  (not seen running)
        sta D_7AE6                      ; 1E04  (not seen running)
        sta D_C9C1                      ; 1E07  (not seen running)
        sta D_C9C2                      ; 1E0A  (not seen running)
        sta D_C9C3                      ; 1E0D  (not seen running)
        sta D_C9C4                      ; 1E10  (not seen running)
        jmp L_1E29                      ; 1E13  (not seen running)
L_1E16:
        lda $05BD                       ; 1E16
        cmp #$A7                        ; 1E19
        bne L_1E24                      ; 1E1B
        lda $05BE                       ; 1E1D  (not seen running)
        cmp #$C1                        ; 1E20  (not seen running)
        beq L_1DEF                      ; 1E22  (not seen running)
L_1E24:
        lda #$00                        ; 1E24
        sta $05EC                       ; 1E26
L_1E29:
        jsr L_1DD5                      ; 1E29
        lda D_C9FB,x                    ; 1E2C
        pha                             ; 1E2F
        ldy D_C9FC,x                    ; 1E30
        lda D_3FFF                      ; 1E33
        bne L_1E40                      ; 1E36
        pla                             ; 1E38  (not seen running)
        lda D_CA7E,x                    ; 1E39  (not seen running)
        pha                             ; 1E3C  (not seen running)
        ldy D_CA7F,x                    ; 1E3D  (not seen running)
L_1E40:
        pla                             ; 1E40
        sta $90                         ; 1E41
        sty $91                         ; 1E43
        lda $91                         ; 1E45
        cmp $05BE                       ; 1E47
        bcc L_1E56                      ; 1E4A
        bne L_1E55                      ; 1E4C
        lda $90                         ; 1E4E
        cmp $05BD                       ; 1E50
        bcc L_1E56                      ; 1E53
L_1E55:
        rts                             ; 1E55
L_1E56:
        inc D_1AB0                      ; 1E56  (not seen running)
        rts                             ; 1E59  (not seen running)
L_1E5A:
        lda #$0A                        ; 1E5A
        ldx $05E9                       ; 1E5C
        cpx #$01                        ; 1E5F
        bne L_1E65                      ; 1E61
        lda #$0E                        ; 1E63
L_1E65:
        sta D_DB1C                      ; 1E65
        sta D_DB1D                      ; 1E68
        lda #$0A                        ; 1E6B
        ldx $05E9                       ; 1E6D
        cpx #$02                        ; 1E70
        bne L_1E76                      ; 1E72
        lda #$0E                        ; 1E74  (not seen running)
L_1E76:
        sta D_DB94                      ; 1E76
        sta D_DB95                      ; 1E79
        sta D_DBBC                      ; 1E7C
        sta D_DBBD                      ; 1E7F
        lda #$0A                        ; 1E82
        ldx $05E9                       ; 1E84
        cpx #$03                        ; 1E87
        bne L_1E8D                      ; 1E89
        lda #$0E                        ; 1E8B  (not seen running)
L_1E8D:
        sta D_DB1E                      ; 1E8D
        lda #$0A                        ; 1E90
        ldx $05E9                       ; 1E92
        cpx #$04                        ; 1E95
        bne L_1E9B                      ; 1E97
        lda #$0E                        ; 1E99  (not seen running)
L_1E9B:
        sta D_DB96                      ; 1E9B
        sta D_DBBE                      ; 1E9E
        rts                             ; 1EA1
        .byte $86,$E2,$84,$E3,$A0,$00,$A2,$00,$B1,$E2,$30,$F3,$9D,$A0,$54,$98  ; 1EA2
        .byte $48,$18,$69,$0B,$A8,$B1,$E2,$9D,$C8,$54,$68,$48,$18,$69,$15,$A8  ; 1EB2
        .byte $B1,$E2,$9D,$F0,$54,$68,$A8,$C8,$E8,$4C,$AA,$1E,$86,$E2,$84,$E3  ; 1EC2
        .byte $A2,$00,$A0,$00,$B1,$E2,$30,$C7,$9D,$BD,$54,$98,$48,$18,$69,$0B  ; 1ED2
        .byte $A8,$B1,$E2,$9D,$E5,$54,$68,$48,$18,$69,$15,$A8,$B1,$E2,$9D,$0D  ; 1EE2
        .byte $55,$68,$A8,$C8,$E8,$4C,$D6,$1E  ; 1EF2
L_1EFA:
        jsr L_A474                      ; 1EFA  (not seen running)
        lda #$01                        ; 1EFD  (not seen running)
        sta D_9E41                      ; 1EFF  (not seen running)
        lda #$00                        ; 1F02  (not seen running)
        sta $43                         ; 1F04  (not seen running)
        sta $41                         ; 1F06  (not seen running)
        sta $51                         ; 1F08  (not seen running)
        sta $0365                       ; 1F0A  (not seen running)
        sta $05CF                       ; 1F0D  (not seen running)
        sta $05D0                       ; 1F10  (not seen running)
        lda #$80                        ; 1F13  (not seen running)
        sta $40                         ; 1F15  (not seen running)
        lda #$40                        ; 1F17  (not seen running)
        sta $42                         ; 1F19  (not seen running)
        sta $50                         ; 1F1B  (not seen running)
        lda #$12                        ; 1F1D  (not seen running)
        sta $05C1                       ; 1F1F  (not seen running)
        jsr draw_object                 ; 1F22  (not seen running)
        lda $0364                       ; 1F25  (not seen running)
        eor #$08                        ; 1F28  (not seen running)
        sta $0364                       ; 1F2A  (not seen running)
        rts                             ; 1F2D  (not seen running)
        .byte $A2,$00,$BD,$CE,$20,$85,$FA,$BD,$E2,$20,$85,$FB,$8A,$A8,$B1,$90  ; 1F2E
        .byte $A8,$B9,$F6,$1F,$8D,$CD,$1F,$8A,$48,$A2,$00,$A0,$00,$AD,$CD,$1F  ; 1F3E
        .byte $91,$FA,$C8,$C0,$08,$D0,$F6,$A5,$FA,$18,$69,$28,$85,$FA,$A5,$FB  ; 1F4E
        .byte $69,$00,$85,$FB,$E8,$E0,$04,$D0,$E2,$68,$AA,$E8,$E0,$14,$D0,$C2  ; 1F5E
        .byte $60,$A9,$7A,$85,$90,$A9,$77,$85,$91,$A9,$7C,$85,$92,$A9,$78,$85  ; 1F6E
        .byte $93,$A9,$79,$85,$94,$A9,$7B,$4C,$94,$1F,$A9,$20,$85,$90,$85,$91  ; 1F7E
        .byte $85,$92,$85,$93,$85,$94,$85,$95,$A5,$90,$9D,$79,$54,$A5,$91,$9D  ; 1F8E
        .byte $A1,$54,$9D,$C9,$54,$9D,$F1,$54,$A5,$92,$9D,$19,$55,$A5,$93,$9D  ; 1F9E
        .byte $78,$54,$9D,$18,$55,$CA,$88,$D0,$F4,$A5,$94,$9D,$78,$54,$A5,$95  ; 1FAE
        .byte $9D,$18,$55,$A5,$91,$9D,$A0,$54,$9D,$C8,$54,$9D,$F0,$54,$60,$0D  ; 1FBE
        .byte $01,$03,$04,$03,$05,$06,$0A,$0B,$0D,$0E,$07,$09,$0C,$0F,$10,$08  ; 1FCE
        .byte $08,$08,$08,$08,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$12,$11  ; 1FDE
        .byte $11,$11,$13,$12,$11,$11,$11,$13,$09,$0E,$0E,$0E,$0E,$0E,$0A,$0A  ; 1FEE
        .byte $09,$0F,$0A,$0F,$0F,$0F,$0F,$0F,$0E,$0A,$0F,$0D,$01,$00,$05,$0A  ; 1FFE
        .byte $0F,$14,$19,$1E,$23,$28,$2D,$32,$37,$3C,$41,$46,$4B,$50,$55,$5A  ; 200E
        .byte $5F,$64,$69,$6E,$73,$78,$7D,$82,$87,$8C,$91,$96,$9B,$66,$69,$6F  ; 201E
        .byte $6F,$72,$68,$20,$73,$71,$65,$6E,$72,$6D,$6A,$72,$72,$6A,$6F,$6E  ; 202E
        .byte $20,$73,$75,$70,$68,$FF,$20,$20,$20,$20,$65,$74,$73,$6F,$20,$20  ; 203E
        .byte $FF,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$6E,$6F,$20,$66  ; 204E
        .byte $6C,$74,$73,$66,$69,$20,$20,$20,$72,$73,$6A,$66,$6B,$20,$20,$FF  ; 205E
        .byte $20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$74,$72,$68,$20,$66,$6C  ; 206E
        .byte $74,$73,$66,$69,$20,$72,$73,$65,$71,$73,$20,$6F,$6E,$20,$FF,$20  ; 207E
        .byte $20,$20,$20,$72,$70,$68,$68,$67,$20,$20,$20,$20,$20,$73,$71,$65  ; 208E
        .byte $66,$6B,$20,$20,$72,$73,$65,$71,$73,$20,$6F,$6E,$20,$FF,$20,$72  ; 209E
        .byte $73,$74,$6E,$73,$20,$20,$20,$20,$20,$73,$71,$65,$66,$6B,$20,$20  ; 20AE
        .byte $20,$20,$00,$06,$0C,$12,$18,$1E,$40,$50,$46,$50,$84,$51,$C2,$52  ; 20BE
        .byte $00,$08,$10,$18,$20,$A0,$A8,$B0,$B8,$C0,$40,$48,$50,$58,$60,$E0  ; 20CE
        .byte $E8,$F0,$F8,$00,$D8,$D8,$D8,$D8,$D8,$D8,$D8,$D8,$D8,$D8,$D9,$D9  ; 20DE
        .byte $D9,$D9,$D9,$D9,$D9,$D9,$D9,$DA  ; 20EE
D_20F6:
        .byte $00,$00,$00,$55,$00,$33,$AB,$49,$00,$C7,$9A,$74,$55,$3B,$25,$11  ; 20F6
        .byte $00,$F1,$E4,$D8,$CD,$C3,$BA,$B2,$AB,$A4,$9E,$98,$92,$8D,$89,$84  ; 2106
        .byte $80,$7C,$78,$75,$72,$6F,$6C,$69,$66,$64,$62,$5F,$5D,$5B,$59,$57  ; 2116
        .byte $55,$54,$52,$50,$4F,$4D,$4C,$4A,$49,$48,$47,$45,$44,$43,$42,$41  ; 2126
D_2136:
        .byte $00,$10,$08,$05,$04,$03,$02,$02,$02,$01,$01,$01,$01,$01,$01,$01  ; 2136
        .byte $01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 2146
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 2156
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 2166
right_screen_setup:
        lda char_row                    ; 2176
        cmp #$0F                        ; 2178
        bcc L_2182                      ; 217A
        ldy D_C0D5                      ; 217C
        jmp L_218C                      ; 217F
L_2182:
        lda $F1                         ; 2182
        and #$F8                        ; 2184
        lsr a                           ; 2186
        lsr a                           ; 2187
        ora D_C0D5                      ; 2188
        tay                             ; 218B
L_218C:
        lda D_B3D3,y                    ; 218C
        sta $DB                         ; 218F
        lda right_col                   ; 2191
        bmi L_21AD                      ; 2193
        cmp #$20                        ; 2195
        bcc L_21C1                      ; 2197
        lda #$A5                        ; 2199
        sta L_0FA6                      ; 219B
        lda D_B3D2,y                    ; 219E
        clc                             ; 21A1
        adc #$60                        ; 21A2
        sta $DA                         ; 21A4
        bcc L_21AA                      ; 21A6
        inc $DB                         ; 21A8  (not seen running)
L_21AA:
        jmp L_21D8                      ; 21AA
L_21AD:
        lda #$A5                        ; 21AD
        sta L_0FA6                      ; 21AF
        lda D_B3D2,y                    ; 21B2
        sec                             ; 21B5
        sbc #$03                        ; 21B6
        sta $DA                         ; 21B8
        bcs L_21BE                      ; 21BA
        dec $DB                         ; 21BC  (not seen running)
L_21BE:
        jmp L_21D8                      ; 21BE
L_21C1:
        lda $F0                         ; 21C1
        and #$F8                        ; 21C3
        lsr a                           ; 21C5
        lsr a                           ; 21C6
        lsr a                           ; 21C7
        sta L_21CD+1                    ; 21C8
        clc                             ; 21CB
        rol a                           ; 21CC
L_21CD:
        adc #$11                        ; 21CD
        adc D_B3D2,y                    ; 21CF
        sta $DA                         ; 21D2
        bcc L_21D8                      ; 21D4
        inc $DB                         ; 21D6
L_21D8:
        lda $F0                         ; 21D8
        and #$07                        ; 21DA
        tay                             ; 21DC
        lda D_B3CA,y                    ; 21DD
        sta right_mask                  ; 21E0
        lda $F1                         ; 21E2
        and #$07                        ; 21E4
        sta $59                         ; 21E6
        tay                             ; 21E8
        lda D_B3CA,y                    ; 21E9
        sta $EB                         ; 21EC
        lda char_row                    ; 21EE
        cmp #$0F                        ; 21F0
        bcc L_21FF                      ; 21F2
        lda $DA                         ; 21F4
        sec                             ; 21F6
        sbc #$66                        ; 21F7
        sta $DA                         ; 21F9
        bcs L_21FF                      ; 21FB
        dec $DB                         ; 21FD
L_21FF:
        rts                             ; 21FF
left_screen_setup:
        lda char_row                    ; 2200
        cmp #$0F                        ; 2202
        bcc L_220C                      ; 2204
        ldy D_C0D5                      ; 2206
        jmp L_2216                      ; 2209
L_220C:
        lda $F3                         ; 220C
        and #$F8                        ; 220E
        lsr a                           ; 2210
        lsr a                           ; 2211
        ora D_C0D5                      ; 2212
        tay                             ; 2215
L_2216:
        lda D_B3D3,y                    ; 2216
        sta $DD                         ; 2219
        lda left_col                    ; 221B
        bmi L_2237                      ; 221D
        cmp #$20                        ; 221F
        bcc L_224B                      ; 2221
        lda #$A5                        ; 2223
        sta L_0F8F                      ; 2225
        lda D_B3D2,y                    ; 2228
        clc                             ; 222B
        adc #$60                        ; 222C
        sta $DC                         ; 222E
        bcc L_2234                      ; 2230
        inc $DD                         ; 2232
L_2234:
        jmp L_2262                      ; 2234
L_2237:
        lda #$A5                        ; 2237
        sta L_0F8F                      ; 2239
        lda D_B3D2,y                    ; 223C
        sec                             ; 223F
        sbc #$03                        ; 2240
        sta $DC                         ; 2242
        bcs L_2248                      ; 2244
        dec $DD                         ; 2246  (not seen running)
L_2248:
        jmp L_2262                      ; 2248
L_224B:
        lda $F2                         ; 224B
        and #$F8                        ; 224D
        lsr a                           ; 224F
        lsr a                           ; 2250
        lsr a                           ; 2251
        sta L_2257+1                    ; 2252
        clc                             ; 2255
        rol a                           ; 2256
L_2257:
        adc #$11                        ; 2257
        adc D_B3D2,y                    ; 2259
        sta $DC                         ; 225C
        bcc L_2262                      ; 225E
        inc $DD                         ; 2260
L_2262:
        lda $F2                         ; 2262
        and #$07                        ; 2264
        tay                             ; 2266
        lda D_B3CA,y                    ; 2267
        sta left_mask                   ; 226A
        lda $F3                         ; 226C
        and #$07                        ; 226E
        sta $5A                         ; 2270
        tay                             ; 2272
        lda D_B3CA,y                    ; 2273
        sta $58                         ; 2276
        lda char_row                    ; 2278
        cmp #$0F                        ; 227A
        bcc L_2289                      ; 227C
        lda $DC                         ; 227E
        sec                             ; 2280
        sbc #$66                        ; 2281
        sta $DC                         ; 2283
        bcs L_2289                      ; 2285
        dec $DD                         ; 2287
L_2289:
        rts                             ; 2289
fetch_vertex_right:
        lda $0361                       ; 228A
        bne L_2296                      ; 228D
        lda ($3A),y                     ; 228F
        cmp #$80                        ; 2291
        bcs L_22B4                      ; 2293
        rts                             ; 2295
L_2296:
        lda ($3C),y                     ; 2296
        cmp #$80                        ; 2298
        bcs L_22B4                      ; 229A
        eor #$40                        ; 229C
        rts                             ; 229E
fetch_vertex_left:
        lda $0361                       ; 229F
        bne L_22AB                      ; 22A2
        lda ($3C),y                     ; 22A4
        cmp #$80                        ; 22A6
        bcs L_22B4                      ; 22A8
        rts                             ; 22AA
L_22AB:
        lda ($3A),y                     ; 22AB
        cmp #$80                        ; 22AD
        bcs L_22B4                      ; 22AF
        eor #$40                        ; 22B1
        rts                             ; 22B3
L_22B4:
        inc $5B                         ; 22B4
        rts                             ; 22B6
project_x_right:
        lda $03EE,x                     ; 22B7
        bpl L_22D6                      ; 22BA
        and #$7F                        ; 22BC
        sta $93                         ; 22BE
        lda $41                         ; 22C0
        sec                             ; 22C2
        sbc $93                         ; 22C3
        sta $93                         ; 22C5
        lda $40                         ; 22C7
        sec                             ; 22C9
        sbc $036E,x                     ; 22CA
        sta $92                         ; 22CD
        bcs L_22D3                      ; 22CF
        dec $93                         ; 22D1
L_22D3:
        jmp L_22E7                      ; 22D3
L_22D6:
        clc                             ; 22D6
        adc $41                         ; 22D7
        sta $93                         ; 22D9
        lda $40                         ; 22DB
        clc                             ; 22DD
        adc $036E,x                     ; 22DE
        sta $92                         ; 22E1
        bcc L_22E7                      ; 22E3
        inc $93                         ; 22E5
L_22E7:
        lda $93                         ; 22E7
        bmi L_22FD                      ; 22E9
        clc                             ; 22EB
        rol a                           ; 22EC
        rol a                           ; 22ED
        rol a                           ; 22EE
        rol a                           ; 22EF
        rol a                           ; 22F0
        sta right_col                   ; 22F1
        lda $92                         ; 22F3
        lsr a                           ; 22F5
        lsr a                           ; 22F6
        lsr a                           ; 22F7
        ora right_col                   ; 22F8
        jmp L_2317                      ; 22FA
L_22FD:
        eor #$FF                        ; 22FD
        clc                             ; 22FF
        rol a                           ; 2300
        rol a                           ; 2301
        rol a                           ; 2302
        rol a                           ; 2303
        rol a                           ; 2304
        eor #$FF                        ; 2305
        sta right_col                   ; 2307
        lda $92                         ; 2309
        eor #$FF                        ; 230B
        lsr a                           ; 230D
        lsr a                           ; 230E
        lsr a                           ; 230F
        sta $90                         ; 2310
        lda right_col                   ; 2312
        sec                             ; 2314
        sbc $90                         ; 2315
L_2317:
        sta right_col                   ; 2317
        bmi L_2325                      ; 2319
        cmp #$20                        ; 231B
        bcc L_2325                      ; 231D
        lda #$4C                        ; 231F
        sta L_0F3F                      ; 2321
        rts                             ; 2324
L_2325:
        lda #$AD                        ; 2325
        sta L_0F3F                      ; 2327
        rts                             ; 232A
project_x_left:
        lda $03EE,x                     ; 232B
        bpl L_234A                      ; 232E
        and #$7F                        ; 2330
        sta $93                         ; 2332
        lda $41                         ; 2334
        sec                             ; 2336
        sbc $93                         ; 2337
        sta $93                         ; 2339
        lda $40                         ; 233B
        sec                             ; 233D
        sbc $036E,x                     ; 233E
        sta $92                         ; 2341
        bcs L_2347                      ; 2343
        dec $93                         ; 2345
L_2347:
        jmp L_235B                      ; 2347
L_234A:
        clc                             ; 234A
        adc $41                         ; 234B
        sta $93                         ; 234D
        lda $40                         ; 234F
        clc                             ; 2351
        adc $036E,x                     ; 2352
        sta $92                         ; 2355
        bcc L_235B                      ; 2357
        inc $93                         ; 2359
L_235B:
        lda $93                         ; 235B
        bmi L_2371                      ; 235D
        clc                             ; 235F
        rol a                           ; 2360
        rol a                           ; 2361
        rol a                           ; 2362
        rol a                           ; 2363
        rol a                           ; 2364
        sta left_col                    ; 2365
        lda $92                         ; 2367
        lsr a                           ; 2369
        lsr a                           ; 236A
        lsr a                           ; 236B
        ora left_col                    ; 236C
        jmp L_238B                      ; 236E
L_2371:
        eor #$FF                        ; 2371
        clc                             ; 2373
        rol a                           ; 2374
        rol a                           ; 2375
        rol a                           ; 2376
        rol a                           ; 2377
        rol a                           ; 2378
        eor #$FF                        ; 2379
        sta left_col                    ; 237B
        lda $92                         ; 237D
        eor #$FF                        ; 237F
        lsr a                           ; 2381
        lsr a                           ; 2382
        lsr a                           ; 2383
        sta $90                         ; 2384
        lda left_col                    ; 2386
        sec                             ; 2388
        sbc $90                         ; 2389
L_238B:
        sta left_col                    ; 238B
        bpl L_2393                      ; 238D
        lda #$4C                        ; 238F
        bne L_2395                      ; 2391
L_2393:
        lda #$AD                        ; 2393
L_2395:
        sta L_0F42                      ; 2395
        rts                             ; 2398
project_y:
        lda $03EF,x                     ; 2399
        bmi L_23B2                      ; 239C
        clc                             ; 239E
        adc $43                         ; 239F
        sta $93                         ; 23A1
        lda $036F,x                     ; 23A3
        clc                             ; 23A6
        adc $42                         ; 23A7
        sta $92                         ; 23A9
        bcc L_23C9                      ; 23AB
        inc $93                         ; 23AD  (not seen running)
        jmp L_23C9                      ; 23AF  (not seen running)
L_23B2:
        and #$7F                        ; 23B2
        sta $93                         ; 23B4
        lda $43                         ; 23B6
        sec                             ; 23B8
        sbc $93                         ; 23B9
        sta $93                         ; 23BB
        lda $42                         ; 23BD
        sec                             ; 23BF
        sbc $036F,x                     ; 23C0
        sta $92                         ; 23C3
        bcs L_23C9                      ; 23C5
        dec $93                         ; 23C7
L_23C9:
        lda $93                         ; 23C9
        bmi L_23DF                      ; 23CB
        clc                             ; 23CD
        rol a                           ; 23CE
        rol a                           ; 23CF
        rol a                           ; 23D0
        rol a                           ; 23D1
        rol a                           ; 23D2
        sta char_row                    ; 23D3
        lda $92                         ; 23D5
        lsr a                           ; 23D7
        lsr a                           ; 23D8
        lsr a                           ; 23D9
        ora char_row                    ; 23DA
        jmp L_23F9                      ; 23DC
L_23DF:
        eor #$FF                        ; 23DF
        clc                             ; 23E1
        rol a                           ; 23E2
        rol a                           ; 23E3
        rol a                           ; 23E4
        rol a                           ; 23E5
        rol a                           ; 23E6
        eor #$FF                        ; 23E7
        sta char_row                    ; 23E9
        lda $92                         ; 23EB
        eor #$FF                        ; 23ED
        lsr a                           ; 23EF
        lsr a                           ; 23F0
        lsr a                           ; 23F1
        sta $90                         ; 23F2
        lda char_row                    ; 23F4
        sec                             ; 23F6
        sbc $90                         ; 23F7
L_23F9:
        sta char_row                    ; 23F9
        cmp #$0F                        ; 23FB
        bcc L_2403                      ; 23FD
        lda #$4C                        ; 23FF
        bne L_2405                      ; 2401
L_2403:
        lda #$AD                        ; 2403
L_2405:
        sta L_0F27                      ; 2405
        rts                             ; 2408
L_2409:
        jsr D_EA87                      ; 2409
        lda $C5                         ; 240C
        cmp #$3F                        ; 240E
        beq L_2413                      ; 2410
        rts                             ; 2412
L_2413:
        jsr L_7ADE                      ; 2413  (not seen running)
        lda #$01                        ; 2416  (not seen running)
        sta $05F2                       ; 2418  (not seen running)
L_241B:
        jsr D_EA87                      ; 241B  (not seen running)
        lda $C5                         ; 241E  (not seen running)
        cmp #$3F                        ; 2420  (not seen running)
        beq L_241B                      ; 2422  (not seen running)
L_2424:
        jsr D_EA87                      ; 2424  (not seen running)
        lda $C5                         ; 2427  (not seen running)
        cmp #$3F                        ; 2429  (not seen running)
        bne L_2424                      ; 242B  (not seen running)
L_242D:
        jsr D_EA87                      ; 242D  (not seen running)
        lda $C5                         ; 2430  (not seen running)
        cmp #$3F                        ; 2432  (not seen running)
        beq L_242D                      ; 2434  (not seen running)
        lda #$03                        ; 2436  (not seen running)
        sta D_9E41                      ; 2438  (not seen running)
        lda #$00                        ; 243B  (not seen running)
        sta $05F2                       ; 243D  (not seen running)
        rts                             ; 2440  (not seen running)
L_2441:
        rts                             ; 2441
        .byte $B0,$04,$A9,$AD,$D0,$02,$A9,$4C,$8D,$DD,$24,$A2,$00,$8E,$69,$25  ; 2442
        .byte $A9,$4C,$8D,$74,$25,$8D,$CB,$24,$BD,$42,$05,$C9,$7F,$F0,$13,$BC  ; 2452
        .byte $48,$05,$C0,$F3,$B0,$0C,$B9,$3C,$54,$C9,$0C,$B0,$05,$A9,$7F,$9D  ; 2462
        .byte $42,$05,$8A,$18,$69,$08,$AA,$E0,$10,$90,$DD,$A9,$60,$8D,$41,$24  ; 2472
L_2482:
        jsr L_AB76                      ; 2482  (not seen running)
        lda #$80                        ; 2485  (not seen running)
        sta $0332                       ; 2487  (not seen running)
        lda #$00                        ; 248A  (not seen running)
        sta $047B                       ; 248C  (not seen running)
        lda $035A                       ; 248F  (not seen running)
        sta $92                         ; 2492  (not seen running)
        ldx $035B                       ; 2494  (not seen running)
        stx $93                         ; 2497  (not seen running)
        bpl L_24B4                      ; 2499  (not seen running)
        lda #$00                        ; 249B  (not seen running)
        sta $0332                       ; 249D  (not seen running)
        lda #$00                        ; 24A0  (not seen running)
        sec                             ; 24A2  (not seen running)
        sbc $93                         ; 24A3  (not seen running)
        sta $93                         ; 24A5  (not seen running)
        lda #$00                        ; 24A7  (not seen running)
        sec                             ; 24A9  (not seen running)
        sbc $92                         ; 24AA  (not seen running)
        sta $92                         ; 24AC  (not seen running)
        lda $93                         ; 24AE  (not seen running)
        sbc #$00                        ; 24B0  (not seen running)
        sta $93                         ; 24B2  (not seen running)
L_24B4:
        lda D_736E                      ; 24B4  (not seen running)
        sta $50                         ; 24B7  (not seen running)
        lda D_73AE                      ; 24B9  (not seen running)
        sta $51                         ; 24BC  (not seen running)
        jsr L_3114                      ; 24BE  (not seen running)
        lda $40                         ; 24C1  (not seen running)
        sta $0330                       ; 24C3  (not seen running)
        lda $41                         ; 24C6  (not seen running)
        sta $0331                       ; 24C8  (not seen running)
L_24CB:
        jmp L_24DD                      ; 24CB  (not seen running)
        .byte $AD,$7F,$04,$8D,$5A,$03,$AD,$80,$04,$8D,$5B,$03,$4C,$27,$25  ; 24CE
L_24DD:
        lda D_2505                      ; 24DD  (not seen running)
        lda $035A                       ; 24E0  (not seen running)
        sec                             ; 24E3  (not seen running)
        sbc #$01                        ; 24E4  (not seen running)
        sta $035A                       ; 24E6  (not seen running)
        lda $035B                       ; 24E9  (not seen running)
        sbc #$00                        ; 24EC  (not seen running)
        sta $035B                       ; 24EE  (not seen running)
        lda $034F                       ; 24F1  (not seen running)
        clc                             ; 24F4  (not seen running)
        adc #$52                        ; 24F5  (not seen running)
        sta $034F                       ; 24F7  (not seen running)
        lda $0350                       ; 24FA  (not seen running)
        adc #$00                        ; 24FD  (not seen running)
        sta $0350                       ; 24FF  (not seen running)
        jmp L_2527                      ; 2502  (not seen running)
D_2505:
        .byte $AD,$5A,$03,$18,$69,$01,$8D,$5A,$03,$AD,$5B,$03,$69,$00,$8D,$5B  ; 2505
        .byte $03,$AD,$4F,$03,$38,$E9,$52,$8D,$4F,$03,$AD,$50,$03,$E9,$00,$8D  ; 2515
        .byte $50,$03  ; 2525
L_2527:
        lda #$80                        ; 2527  (not seen running)
        sta $033C                       ; 2529  (not seen running)
        lda $035A                       ; 252C  (not seen running)
        sta $50                         ; 252F  (not seen running)
        ldx $035B                       ; 2531  (not seen running)
        stx $51                         ; 2534  (not seen running)
        bpl L_2551                      ; 2536  (not seen running)
        lda #$00                        ; 2538  (not seen running)
        sta $033C                       ; 253A  (not seen running)
        lda #$00                        ; 253D  (not seen running)
        sec                             ; 253F  (not seen running)
        sbc $51                         ; 2540  (not seen running)
        sta $51                         ; 2542  (not seen running)
        lda #$00                        ; 2544  (not seen running)
        sec                             ; 2546  (not seen running)
        sbc $50                         ; 2547  (not seen running)
        sta $50                         ; 2549  (not seen running)
        lda $51                         ; 254B  (not seen running)
        sbc #$00                        ; 254D  (not seen running)
        sta $51                         ; 254F  (not seen running)
L_2551:
        lda D_736E                      ; 2551  (not seen running)
        sta $92                         ; 2554  (not seen running)
        lda D_73AE                      ; 2556  (not seen running)
        sta $93                         ; 2559  (not seen running)
        jsr L_3114                      ; 255B  (not seen running)
        lda $40                         ; 255E  (not seen running)
        sta $033D                       ; 2560  (not seen running)
        lda $41                         ; 2563  (not seen running)
        sta $033E                       ; 2565  (not seen running)
L_2568:
        ldx #$00                        ; 2568  (not seen running)
L_256A:
        lda $0483,x                     ; 256A  (not seen running)
        cpx #$80                        ; 256D  (not seen running)
        bcc L_257E                      ; 256F  (not seen running)
        lda $0482,x                     ; 2571  (not seen running)
L_2574:
        jmp L_257E                      ; 2574  (not seen running)
        .byte $CD,$DE,$05,$F0,$15,$D0,$04  ; 2577
L_257E:
        cmp #$7F                        ; 257E  (not seen running)
        bne L_2591                      ; 2580  (not seen running)
        txa                             ; 2582  (not seen running)
        cpx #$80                        ; 2583  (not seen running)
        bcs L_258A                      ; 2585  (not seen running)
        clc                             ; 2587  (not seen running)
        adc #$08                        ; 2588  (not seen running)
L_258A:
        clc                             ; 258A  (not seen running)
        adc #$04                        ; 258B  (not seen running)
        tax                             ; 258D  (not seen running)
        jmp L_2709                      ; 258E  (not seen running)
L_2591:
        lda #$00                        ; 2591  (not seen running)
        sta $0333                       ; 2593  (not seen running)
        cpx #$80                        ; 2596  (not seen running)
        bcc L_25A5                      ; 2598  (not seen running)
        lda $0484,x                     ; 259A  (not seen running)
        sta $92                         ; 259D  (not seen running)
        ldy $0485,x                     ; 259F  (not seen running)
        jmp L_25AD                      ; 25A2  (not seen running)
L_25A5:
        lda $0482,x                     ; 25A5  (not seen running)
        sta $92                         ; 25A8  (not seen running)
        ldy $0483,x                     ; 25AA  (not seen running)
L_25AD:
        lda #$00                        ; 25AD  (not seen running)
        sta $05DB                       ; 25AF  (not seen running)
        sty $93                         ; 25B2  (not seen running)
        cpy #$80                        ; 25B4  (not seen running)
        bcc L_25D4                      ; 25B6  (not seen running)
        lda #$80                        ; 25B8  (not seen running)
        sta $0333                       ; 25BA  (not seen running)
        inc $05DB                       ; 25BD  (not seen running)
        lda #$00                        ; 25C0  (not seen running)
        sec                             ; 25C2  (not seen running)
        sbc $93                         ; 25C3  (not seen running)
        sta $93                         ; 25C5  (not seen running)
        lda #$00                        ; 25C7  (not seen running)
        sec                             ; 25C9  (not seen running)
        sbc $92                         ; 25CA  (not seen running)
        sta $92                         ; 25CC  (not seen running)
        lda $93                         ; 25CE  (not seen running)
        sbc #$00                        ; 25D0  (not seen running)
        sta $93                         ; 25D2  (not seen running)
L_25D4:
        lda $0483,x                     ; 25D4  (not seen running)
        sta $0365                       ; 25D7  (not seen running)
        lda $93                         ; 25DA  (not seen running)
        pha                             ; 25DC  (not seen running)
        ora #$9C                        ; 25DD  (not seen running)
        sta $93                         ; 25DF  (not seen running)
        ldy #$00                        ; 25E1  (not seen running)
        lda ($92),y                     ; 25E3  (not seen running)
        sta $05DA                       ; 25E5  (not seen running)
        pla                             ; 25E8  (not seen running)
        sta $93                         ; 25E9  (not seen running)
        ldy $0488,x                     ; 25EB  (not seen running)
        cpx #$80                        ; 25EE  (not seen running)
        bcs L_2616                      ; 25F0  (not seen running)
        ldy $0484,x                     ; 25F2  (not seen running)
        txa                             ; 25F5  (not seen running)
        and #$0F                        ; 25F6  (not seen running)
        cmp #$08                        ; 25F8  (not seen running)
        bcc L_2616                      ; 25FA  (not seen running)
        sty $90                         ; 25FC  (not seen running)
        txa                             ; 25FE  (not seen running)
        and #$F0                        ; 25FF  (not seen running)
        tay                             ; 2601  (not seen running)
        lda $0485,y                     ; 2602  (not seen running)
        ldy $90                         ; 2605  (not seen running)
        cmp #$80                        ; 2607  (not seen running)
        bcc L_2616                      ; 2609  (not seen running)
        lda D_736E,y                    ; 260B  (not seen running)
        sta $50                         ; 260E  (not seen running)
        lda D_73AE,y                    ; 2610  (not seen running)
        jmp L_2621                      ; 2613  (not seen running)
L_2616:
        lda D_543C,y                    ; 2616  (not seen running)
        sta $50                         ; 2619  (not seen running)
        cpy #$F3                        ; 261B  (not seen running)
        lda #$00                        ; 261D  (not seen running)
        adc #$00                        ; 261F  (not seen running)
L_2621:
        sta $51                         ; 2621  (not seen running)
        sta $033B                       ; 2623  (not seen running)
        lda $50                         ; 2626  (not seen running)
        sta $033A                       ; 2628  (not seen running)
        jsr L_3114                      ; 262B  (not seen running)
        lda $40                         ; 262E  (not seen running)
        sta $0334                       ; 2630  (not seen running)
        lda $41                         ; 2633  (not seen running)
        sta $0335                       ; 2635  (not seen running)
        lda $0332                       ; 2638  (not seen running)
        sta $0336                       ; 263B  (not seen running)
        lda $0330                       ; 263E  (not seen running)
        sta $0337                       ; 2641  (not seen running)
        lda $0331                       ; 2644  (not seen running)
        sta $0338                       ; 2647  (not seen running)
        jsr L_2716                      ; 264A  (not seen running)
        lda $0339                       ; 264D  (not seen running)
        sta $0333                       ; 2650  (not seen running)
        lda $52                         ; 2653  (not seen running)
        sta $0334                       ; 2655  (not seen running)
        lda $53                         ; 2658  (not seen running)
        sta $0335                       ; 265A  (not seen running)
        lda $033C                       ; 265D  (not seen running)
        sta $0336                       ; 2660  (not seen running)
        lda $033D                       ; 2663  (not seen running)
        sta $0337                       ; 2666  (not seen running)
        lda $033E                       ; 2669  (not seen running)
        sta $0338                       ; 266C  (not seen running)
        jsr L_278D                      ; 266F  (not seen running)
        jsr L_2802                      ; 2672  (not seen running)
        lda #$00                        ; 2675  (not seen running)
        sta $05DC                       ; 2677  (not seen running)
        lda $52                         ; 267A  (not seen running)
        sta $92                         ; 267C  (not seen running)
        lda $53                         ; 267E  (not seen running)
        ora #$9C                        ; 2680  (not seen running)
        sta $93                         ; 2682  (not seen running)
        lda $0339                       ; 2684  (not seen running)
        bpl L_26A0                      ; 2687  (not seen running)
        inc $05DC                       ; 2689  (not seen running)
        lda #$00                        ; 268C  (not seen running)
        sec                             ; 268E  (not seen running)
        sbc $53                         ; 268F  (not seen running)
        sta $53                         ; 2691  (not seen running)
        lda #$00                        ; 2693  (not seen running)
        sec                             ; 2695  (not seen running)
        sbc $52                         ; 2696  (not seen running)
        sta $52                         ; 2698  (not seen running)
        lda $53                         ; 269A  (not seen running)
        sbc #$00                        ; 269C  (not seen running)
        sta $53                         ; 269E  (not seen running)
L_26A0:
        cpx #$80                        ; 26A0  (not seen running)
        bcc L_26FF                      ; 26A2  (not seen running)
        lda $52                         ; 26A4  (not seen running)
        pha                             ; 26A6  (not seen running)
        jsr L_283C                      ; 26A7  (not seen running)
        lda $52                         ; 26AA  (not seen running)
        sta $90                         ; 26AC  (not seen running)
        lda $05DC                       ; 26AE  (not seen running)
        sta $05DB                       ; 26B1  (not seen running)
        ldy #$00                        ; 26B4  (not seen running)
        lda ($92),y                     ; 26B6  (not seen running)
        sta $05DA                       ; 26B8  (not seen running)
        jsr L_283C                      ; 26BB  (not seen running)
        lda $52                         ; 26BE  (not seen running)
        sta $91                         ; 26C0  (not seen running)
        cmp $90                         ; 26C2  (not seen running)
        bcs L_26D9                      ; 26C4  (not seen running)
        lda $90                         ; 26C6  (not seen running)
        sec                             ; 26C8  (not seen running)
        sbc $91                         ; 26C9  (not seen running)
        sta $05DA                       ; 26CB  (not seen running)
        lda #$01                        ; 26CE  (not seen running)
        sta $05DB                       ; 26D0  (not seen running)
        jsr L_283C                      ; 26D3  (not seen running)
        jmp L_26E9                      ; 26D6  (not seen running)
L_26D9:
        lda $91                         ; 26D9  (not seen running)
        sec                             ; 26DB  (not seen running)
        sbc $90                         ; 26DC  (not seen running)
        sta $05DA                       ; 26DE  (not seen running)
        lda #$00                        ; 26E1  (not seen running)
        sta $05DB                       ; 26E3  (not seen running)
        jsr L_283C                      ; 26E6  (not seen running)
L_26E9:
        lda $52                         ; 26E9  (not seen running)
        sta $0483,x                     ; 26EB  (not seen running)
        pla                             ; 26EE  (not seen running)
        sta $0484,x                     ; 26EF  (not seen running)
        lda $53                         ; 26F2  (not seen running)
        sta $0485,x                     ; 26F4  (not seen running)
        txa                             ; 26F7  (not seen running)
        clc                             ; 26F8  (not seen running)
        adc #$04                        ; 26F9  (not seen running)
        tax                             ; 26FB  (not seen running)
        jmp L_2709                      ; 26FC  (not seen running)
L_26FF:
        lda $52                         ; 26FF  (not seen running)
        sta $0482,x                     ; 2701  (not seen running)
        lda $53                         ; 2704  (not seen running)
        sta $0483,x                     ; 2706  (not seen running)
L_2709:
        txa                             ; 2709  (not seen running)
        clc                             ; 270A  (not seen running)
        adc #$04                        ; 270B  (not seen running)
        tax                             ; 270D  (not seen running)
        cpx #$D0                        ; 270E  (not seen running)
        bcs L_2715                      ; 2710  (not seen running)
        jmp L_256A                      ; 2712  (not seen running)
L_2715:
        rts                             ; 2715  (not seen running)
L_2716:
        lda $0333                       ; 2716  (not seen running)
        eor $0336                       ; 2719  (not seen running)
        bpl L_276E                      ; 271C  (not seen running)
        lda $0335                       ; 271E  (not seen running)
        cmp $0338                       ; 2721  (not seen running)
        bcc L_274F                      ; 2724  (not seen running)
        beq L_2747                      ; 2726  (not seen running)
L_2728:
        lda $0336                       ; 2728  (not seen running)
        sta $0339                       ; 272B  (not seen running)
        lda $0338                       ; 272E  (not seen running)
        sec                             ; 2731  (not seen running)
        sbc $0335                       ; 2732  (not seen running)
        sta $53                         ; 2735  (not seen running)
        lda $0337                       ; 2737  (not seen running)
        sec                             ; 273A  (not seen running)
        sbc $0334                       ; 273B  (not seen running)
        sta $52                         ; 273E  (not seen running)
        lda $53                         ; 2740  (not seen running)
        sbc #$00                        ; 2742  (not seen running)
        sta $53                         ; 2744  (not seen running)
        rts                             ; 2746  (not seen running)
L_2747:
        lda $0334                       ; 2747  (not seen running)
        cmp $0337                       ; 274A  (not seen running)
        bcc L_2728                      ; 274D  (not seen running)
L_274F:
        lda $0333                       ; 274F  (not seen running)
        sta $0339                       ; 2752  (not seen running)
        lda $0335                       ; 2755  (not seen running)
        sec                             ; 2758  (not seen running)
        sbc $0338                       ; 2759  (not seen running)
        sta $53                         ; 275C  (not seen running)
        lda $0334                       ; 275E  (not seen running)
        sec                             ; 2761  (not seen running)
        sbc $0337                       ; 2762  (not seen running)
        sta $52                         ; 2765  (not seen running)
        lda $53                         ; 2767  (not seen running)
        sbc #$00                        ; 2769  (not seen running)
        sta $53                         ; 276B  (not seen running)
        rts                             ; 276D  (not seen running)
L_276E:
        lda $0333                       ; 276E  (not seen running)
        sta $0339                       ; 2771  (not seen running)
        lda $0335                       ; 2774  (not seen running)
        clc                             ; 2777  (not seen running)
        adc $0338                       ; 2778  (not seen running)
        sta $53                         ; 277B  (not seen running)
        lda $0334                       ; 277D  (not seen running)
        clc                             ; 2780  (not seen running)
        adc $0337                       ; 2781  (not seen running)
        sta $52                         ; 2784  (not seen running)
        lda $53                         ; 2786  (not seen running)
        adc #$00                        ; 2788  (not seen running)
        sta $53                         ; 278A  (not seen running)
        rts                             ; 278C  (not seen running)
L_278D:
        lda $0333                       ; 278D  (not seen running)
        bpl L_27AC                      ; 2790  (not seen running)
        lda #$00                        ; 2792  (not seen running)
        sec                             ; 2794  (not seen running)
        sbc $0335                       ; 2795  (not seen running)
        sta $0335                       ; 2798  (not seen running)
        lda #$00                        ; 279B  (not seen running)
        sec                             ; 279D  (not seen running)
        sbc $0334                       ; 279E  (not seen running)
        sta $0334                       ; 27A1  (not seen running)
        lda $0335                       ; 27A4  (not seen running)
        sbc #$00                        ; 27A7  (not seen running)
        sta $0335                       ; 27A9  (not seen running)
L_27AC:
        lda $0336                       ; 27AC  (not seen running)
        bmi L_27CC                      ; 27AF  (not seen running)
        lda $0335                       ; 27B1  (not seen running)
        sec                             ; 27B4  (not seen running)
        sbc $0338                       ; 27B5  (not seen running)
        sta $53                         ; 27B8  (not seen running)
        lda $0334                       ; 27BA  (not seen running)
        sec                             ; 27BD  (not seen running)
        sbc $0337                       ; 27BE  (not seen running)
        sta $52                         ; 27C1  (not seen running)
        lda $53                         ; 27C3  (not seen running)
        sbc #$00                        ; 27C5  (not seen running)
        sta $53                         ; 27C7  (not seen running)
        jmp L_27E4                      ; 27C9  (not seen running)
L_27CC:
        lda $0335                       ; 27CC  (not seen running)
        clc                             ; 27CF  (not seen running)
        adc $0338                       ; 27D0  (not seen running)
        sta $53                         ; 27D3  (not seen running)
        lda $0334                       ; 27D5  (not seen running)
        clc                             ; 27D8  (not seen running)
        adc $0337                       ; 27D9  (not seen running)
        sta $52                         ; 27DC  (not seen running)
        lda $53                         ; 27DE  (not seen running)
        adc #$00                        ; 27E0  (not seen running)
        sta $53                         ; 27E2  (not seen running)
L_27E4:
        lda $53                         ; 27E4  (not seen running)
        and #$80                        ; 27E6  (not seen running)
        sta $0339                       ; 27E8  (not seen running)
        bpl L_2801                      ; 27EB  (not seen running)
        lda #$00                        ; 27ED  (not seen running)
        sec                             ; 27EF  (not seen running)
        sbc $53                         ; 27F0  (not seen running)
        sta $53                         ; 27F2  (not seen running)
        lda #$00                        ; 27F4  (not seen running)
        sec                             ; 27F6  (not seen running)
        sbc $52                         ; 27F7  (not seen running)
        sta $52                         ; 27F9  (not seen running)
        lda $53                         ; 27FB  (not seen running)
        sbc #$00                        ; 27FD  (not seen running)
        sta $53                         ; 27FF  (not seen running)
L_2801:
        rts                             ; 2801  (not seen running)
L_2802:
        lda $033B                       ; 2802  (not seen running)
        bne L_280E                      ; 2805  (not seen running)
        lda $033A                       ; 2807  (not seen running)
        cmp #$40                        ; 280A  (not seen running)
        bcc L_281B                      ; 280C  (not seen running)
L_280E:
        lsr $53                         ; 280E  (not seen running)
        ror $52                         ; 2810  (not seen running)
        lsr $033B                       ; 2812  (not seen running)
        ror $033A                       ; 2815  (not seen running)
        jmp L_2802                      ; 2818  (not seen running)
L_281B:
        lda $52                         ; 281B  (not seen running)
        sta $92                         ; 281D  (not seen running)
        lda $53                         ; 281F  (not seen running)
        sta $93                         ; 2821  (not seen running)
        ldy $033A                       ; 2823  (not seen running)
        lda D_20F6,y                    ; 2826  (not seen running)
        sta $50                         ; 2829  (not seen running)
        lda D_2136,y                    ; 282B  (not seen running)
        sta $51                         ; 282E  (not seen running)
        jsr L_3114                      ; 2830  (not seen running)
        lda $40                         ; 2833  (not seen running)
        sta $52                         ; 2835  (not seen running)
        lda $41                         ; 2837  (not seen running)
        sta $53                         ; 2839  (not seen running)
        rts                             ; 283B  (not seen running)
L_283C:
        lda $05DB                       ; 283C  (not seen running)
        beq L_2852                      ; 283F  (not seen running)
        lda $0365                       ; 2841  (not seen running)
        clc                             ; 2844  (not seen running)
        adc $05DA                       ; 2845  (not seen running)
        cmp #$30                        ; 2848  (not seen running)
        bcc L_284F                      ; 284A  (not seen running)
        sec                             ; 284C  (not seen running)
        sbc #$30                        ; 284D  (not seen running)
L_284F:
        sta $52                         ; 284F  (not seen running)
        rts                             ; 2851  (not seen running)
L_2852:
        lda $0365                       ; 2852  (not seen running)
        sec                             ; 2855  (not seen running)
        sbc $05DA                       ; 2856  (not seen running)
        bcs L_285E                      ; 2859  (not seen running)
        clc                             ; 285B  (not seen running)
        adc #$30                        ; 285C  (not seen running)
L_285E:
        sta $52                         ; 285E  (not seen running)
        rts                             ; 2860  (not seen running)
D_2861:
        .byte $00,$00,$80,$80,$00,$00,$80,$80,$00,$00,$80,$80,$00,$00,$80,$80  ; 2861
        .byte $00,$00,$80,$80,$00,$00,$80,$80,$00,$00,$80,$80,$00,$00,$80,$80  ; 2871
        .byte $00,$00,$80,$80,$00,$00,$80,$80,$00,$00,$80,$80,$00,$00,$80,$80  ; 2881
        .byte $00,$00,$80,$80,$00,$00,$80,$80,$00,$00,$80,$80,$00,$00,$80,$80  ; 2891
D_28A1:
        .byte $80,$80,$80,$80,$81,$81,$81,$81,$82,$82,$82,$82,$83,$83,$83,$83  ; 28A1
        .byte $84,$84,$84,$84,$85,$85,$85,$85,$86,$86,$86,$86,$87,$87,$87,$87  ; 28B1
        .byte $88,$88,$88,$88,$89,$89,$89,$89,$8A,$8A,$8A,$8A,$8B,$8B,$8B,$8B  ; 28C1
        .byte $8C,$8C,$8C,$8C,$8D,$8D,$8D,$8D,$8E,$8E,$8E,$8E,$8F,$8F,$8F,$8F  ; 28D1
D_28E1:
        .byte $00,$04,$08,$0C,$10,$14,$18,$1C,$20,$24,$28,$2C,$30,$34,$38,$3C  ; 28E1
        .byte $40,$44,$48,$4C,$50,$54,$58,$5C,$60,$64,$68,$6C,$70,$74,$78,$7C  ; 28F1
        .byte $80,$84,$88,$8C,$90,$94,$98,$9C,$A0,$A4,$A8,$AC,$B0,$B4,$B8,$BC  ; 2901
        .byte $C0,$C4,$C8,$CC,$D0,$D4,$D8,$DC,$E0,$E4,$E8,$EC,$F0,$F4,$F8,$FC  ; 2911
D_2921:
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 2921
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 2931
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 2941
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 2951
        .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01  ; 2961
        .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01  ; 2971
        .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01  ; 2981
        .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01  ; 2991
        .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02  ; 29A1
        .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02  ; 29B1
        .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02  ; 29C1
        .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02  ; 29D1
        .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03  ; 29E1
        .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03  ; 29F1
        .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03  ; 2A01
        .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03  ; 2A11
gearbox_update:
        lda #$00                        ; 2A21
        sta $0367                       ; 2A23
L_2A26:
        lda L_2AB1                      ; 2A26
        jmp L_2A56                      ; 2A29
        .byte $AD,$D3,$05,$CD,$A0,$33,$90,$04,$A9,$04,$D0,$18,$CD,$9F,$33,$90  ; 2A2C
        .byte $04,$A9,$03,$D0,$0F,$CD,$9E,$33,$90,$04,$A9,$02,$D0,$06,$C9,$00  ; 2A3C
        .byte $F0,$02,$A9,$01,$8D,$E9,$05,$4C,$B1,$2A  ; 2A4C
L_2A56:
        lda $035C                       ; 2A56
        and #$10                        ; 2A59
        bne L_2AB1                      ; 2A5B
        lda $035C                       ; 2A5D  (not seen running)
        and #$0F                        ; 2A60  (not seen running)
        cmp #$0A                        ; 2A62  (not seen running)
        bne L_2A6A                      ; 2A64  (not seen running)
        lda #$01                        ; 2A66  (not seen running)
        bne L_2A80                      ; 2A68  (not seen running)
L_2A6A:
        cmp #$09                        ; 2A6A  (not seen running)
        bne L_2A72                      ; 2A6C  (not seen running)
        lda #$02                        ; 2A6E  (not seen running)
        bne L_2A80                      ; 2A70  (not seen running)
L_2A72:
        cmp #$06                        ; 2A72  (not seen running)
        bne L_2A7A                      ; 2A74  (not seen running)
        lda #$03                        ; 2A76  (not seen running)
        bne L_2A80                      ; 2A78  (not seen running)
L_2A7A:
        cmp #$05                        ; 2A7A  (not seen running)
        bne L_2AAC                      ; 2A7C  (not seen running)
        lda #$04                        ; 2A7E  (not seen running)
L_2A80:
        sta $05E9                       ; 2A80  (not seen running)
        lda $05D3                       ; 2A83  (not seen running)
        pha                             ; 2A86  (not seen running)
        sec                             ; 2A87  (not seen running)
        sbc #$02                        ; 2A88  (not seen running)
        bcs L_2A8E                      ; 2A8A  (not seen running)
        lda #$00                        ; 2A8C  (not seen running)
L_2A8E:
        sta $05D3                       ; 2A8E  (not seen running)
        jsr L_1A68                      ; 2A91  (not seen running)
        jsr L_1A68                      ; 2A94  (not seen running)
        pla                             ; 2A97  (not seen running)
        sta $05D3                       ; 2A98  (not seen running)
        ldy $05E9                       ; 2A9B  (not seen running)
        lda $05CF                       ; 2A9E  (not seen running)
        cmp D_3397,y                    ; 2AA1  (not seen running)
        bcc L_2AAC                      ; 2AA4  (not seen running)
        lda D_3397,y                    ; 2AA6  (not seen running)
L_2AA9:
        sta $05CF                       ; 2AA9  (not seen running)
L_2AAC:
        lda #$7F                        ; 2AAC  (not seen running)
        sta $035C                       ; 2AAE  (not seen running)
L_2AB1:
        ldx $05CF                       ; 2AB1
        lda $0348                       ; 2AB4
        cmp #$FF                        ; 2AB7
        bne L_2ACF                      ; 2AB9
        ldx #$00                        ; 2ABB  (not seen running)
        lda $05CF                       ; 2ABD  (not seen running)
        beq L_2AC7                      ; 2AC0  (not seen running)
        ldx #$03                        ; 2AC2  (not seen running)
        jmp L_2ACF                      ; 2AC4  (not seen running)
L_2AC7:
        lda $05D8                       ; 2AC7  (not seen running)
        beq L_2ACF                      ; 2ACA  (not seen running)
        ldx $05CF                       ; 2ACC  (not seen running)
L_2ACF:
        lda $05E6                       ; 2ACF
        cmp #$08                        ; 2AD2
        beq L_2AE6                      ; 2AD4
        cpx #$06                        ; 2AD6  (not seen running)
        bcc L_2AE6                      ; 2AD8  (not seen running)
        ldx #$06                        ; 2ADA  (not seen running)
        lda #$02                        ; 2ADC  (not seen running)
        sta D_9E41                      ; 2ADE  (not seen running)
        sta $05E7                       ; 2AE1  (not seen running)
        bne L_2AFC                      ; 2AE4  (not seen running)
L_2AE6:
        lda $05E7                       ; 2AE6
        beq L_2AFC                      ; 2AE9
        lda #$00                        ; 2AEB  (not seen running)
        sta $05E7                       ; 2AED  (not seen running)
        txa                             ; 2AF0  (not seen running)
        pha                             ; 2AF1  (not seen running)
        jsr L_A3D9                      ; 2AF2  (not seen running)
        lda #$03                        ; 2AF5  (not seen running)
        sta D_9E41                      ; 2AF7  (not seen running)
        pla                             ; 2AFA  (not seen running)
        tax                             ; 2AFB  (not seen running)
L_2AFC:
        txa                             ; 2AFC
        lsr a                           ; 2AFD
        cmp $05D0                       ; 2AFE
        beq L_2B30                      ; 2B01
        bcc L_2B1C                      ; 2B03  (not seen running)
        inc $05D0                       ; 2B05  (not seen running)
        lda D_A62E                      ; 2B08  (not seen running)
        clc                             ; 2B0B  (not seen running)
        adc #$64                        ; 2B0C  (not seen running)
        sta D_A62E                      ; 2B0E  (not seen running)
        lda D_A62F                      ; 2B11  (not seen running)
        adc #$00                        ; 2B14  (not seen running)
        sta D_A62F                      ; 2B16  (not seen running)
        jmp L_2B30                      ; 2B19  (not seen running)
L_2B1C:
        lda D_A62E                      ; 2B1C  (not seen running)
        sec                             ; 2B1F  (not seen running)
        sbc #$64                        ; 2B20  (not seen running)
        sta D_A62E                      ; 2B22  (not seen running)
        lda D_A62F                      ; 2B25  (not seen running)
        sbc #$00                        ; 2B28  (not seen running)
        sta D_A62F                      ; 2B2A  (not seen running)
        dec $05D0                       ; 2B2D  (not seen running)
L_2B30:
        ldx #$00                        ; 2B30
        ldy $05E6                       ; 2B32
        cpy #$08                        ; 2B35
        beq L_2B3C                      ; 2B37
        ldx $05D0                       ; 2B39  (not seen running)
L_2B3C:
        lda D_5422,y                    ; 2B3C
        sta $0476                       ; 2B3F
        lda D_5400,y                    ; 2B42
        clc                             ; 2B45
        adc D_5432,x                    ; 2B46
        sta $05E5                       ; 2B49
        lda D_5411,y                    ; 2B4C
        bmi L_2B58                      ; 2B4F
        clc                             ; 2B51
        adc D_5432,x                    ; 2B52
        jmp L_2B5C                      ; 2B55
L_2B58:
        sec                             ; 2B58  (not seen running)
        sbc D_5432,x                    ; 2B59  (not seen running)
L_2B5C:
        ldy $05D0                       ; 2B5C
        bne L_2B63                      ; 2B5F
        lda #$00                        ; 2B61  (not seen running)
L_2B63:
        sta $05CE                       ; 2B63
        lda $047A                       ; 2B66
        bne L_2B84                      ; 2B69
        inc $047A                       ; 2B6B
        lda $05B9                       ; 2B6E
        beq L_2B84                      ; 2B71
        lda $0353                       ; 2B73
        sec                             ; 2B76
        sbc #$32                        ; 2B77
        sta $0353                       ; 2B79
        lda $0354                       ; 2B7C
        sbc #$00                        ; 2B7F
        sta $0354                       ; 2B81
L_2B84:
        lda $05BD                       ; 2B84
        sta $90                         ; 2B87
        lda $05BE                       ; 2B89
        sta $91                         ; 2B8C
        ldx #$00                        ; 2B8E
        ldy #$00                        ; 2B90
        lda ($90),y                     ; 2B92
        bpl L_2BB7                      ; 2B94
        lda D_3FFF                      ; 2B96  (not seen running)
        eor #$01                        ; 2B99  (not seen running)
        sta D_3FFF                      ; 2B9B  (not seen running)
        lda #$00                        ; 2B9E  (not seen running)
        sta D_1AB0                      ; 2BA0  (not seen running)
        jsr L_1D9F                      ; 2BA3  (not seen running)
        lda $0357                       ; 2BA6  (not seen running)
        sta $0353                       ; 2BA9  (not seen running)
        sta $0355                       ; 2BAC  (not seen running)
        lda #$00                        ; 2BAF  (not seen running)
        sta $0354                       ; 2BB1  (not seen running)
        sta $0356                       ; 2BB4  (not seen running)
L_2BB7:
        lda $0350                       ; 2BB7
        tay                             ; 2BBA
        and #$80                        ; 2BBB
        sta $05E0                       ; 2BBD
        lda $0350                       ; 2BC0
        sta $0359                       ; 2BC3
        bpl L_2BE5                      ; 2BC6
        lda #$00                        ; 2BC8  (not seen running)
        sec                             ; 2BCA  (not seen running)
        sbc $0350                       ; 2BCB  (not seen running)
        sta $0359                       ; 2BCE  (not seen running)
        lda #$00                        ; 2BD1  (not seen running)
        sec                             ; 2BD3  (not seen running)
        sbc $034F                       ; 2BD4  (not seen running)
        sta $0358                       ; 2BD7  (not seen running)
        lda $0359                       ; 2BDA  (not seen running)
        sbc #$00                        ; 2BDD  (not seen running)
        sta $0359                       ; 2BDF  (not seen running)
        jmp L_2BEB                      ; 2BE2  (not seen running)
L_2BE5:
        lda $034F                       ; 2BE5
        sta $0358                       ; 2BE8
L_2BEB:
        ldy #$03                        ; 2BEB
        lda ($90),y                     ; 2BED
        sta $31                         ; 2BEF
        dey                             ; 2BF1
        lda ($90),y                     ; 2BF2
        sta $30                         ; 2BF4
        lda $05E0                       ; 2BF6
        bpl L_2C12                      ; 2BF9
        lda $31                         ; 2BFB  (not seen running)
        clc                             ; 2BFD  (not seen running)
        adc $0359                       ; 2BFE  (not seen running)
        sta $31                         ; 2C01  (not seen running)
        lda $30                         ; 2C03  (not seen running)
        clc                             ; 2C05  (not seen running)
        adc $0358                       ; 2C06  (not seen running)
        sta $30                         ; 2C09  (not seen running)
        bcc L_2C26                      ; 2C0B  (not seen running)
        inc $31                         ; 2C0D  (not seen running)
        jmp L_2C26                      ; 2C0F  (not seen running)
L_2C12:
        lda $31                         ; 2C12
        sec                             ; 2C14
        sbc $0359                       ; 2C15
        sta $31                         ; 2C18
        lda $30                         ; 2C1A
        sec                             ; 2C1C
        sbc $0358                       ; 2C1D
        sta $30                         ; 2C20
        bcs L_2C26                      ; 2C22
        dec $31                         ; 2C24  (not seen running)
L_2C26:
        ldy #$07                        ; 2C26
        lda ($90),y                     ; 2C28
        cmp $0354                       ; 2C2A
        bcc L_2C3C                      ; 2C2D
        beq L_2C33                      ; 2C2F
        bcs L_2C55                      ; 2C31
L_2C33:
        ldy #$06                        ; 2C33
        lda ($90),y                     ; 2C35
        cmp $0353                       ; 2C37
        bcs L_2C55                      ; 2C3A
L_2C3C:
        ldy #$07                        ; 2C3C  (not seen running)
        lda $0354                       ; 2C3E  (not seen running)
        sec                             ; 2C41  (not seen running)
        sbc ($90),y                     ; 2C42  (not seen running)
        sta $33                         ; 2C44  (not seen running)
        lda $0353                       ; 2C46  (not seen running)
        sec                             ; 2C49  (not seen running)
        sbc ($90),y                     ; 2C4A  (not seen running)
        sta $32                         ; 2C4C  (not seen running)
        bcs L_2C6D                      ; 2C4E  (not seen running)
        dec $33                         ; 2C50  (not seen running)
        jmp L_2C6D                      ; 2C52  (not seen running)
L_2C55:
        ldy #$07                        ; 2C55
        lda ($90),y                     ; 2C57
        sec                             ; 2C59
        sbc $0354                       ; 2C5A
        sta $33                         ; 2C5D
        ldy #$06                        ; 2C5F
        lda ($90),y                     ; 2C61
        sec                             ; 2C63
        sbc $0353                       ; 2C64
        sta $32                         ; 2C67
        bcs L_2C6D                      ; 2C69
        dec $33                         ; 2C6B
L_2C6D:
        lda $33                         ; 2C6D
        beq L_2C72                      ; 2C6F
        rts                             ; 2C71
L_2C72:
        lda $05BD                       ; 2C72
        clc                             ; 2C75
        adc #$08                        ; 2C76
        sta $05BD                       ; 2C78
        bcc L_2C80                      ; 2C7B
        inc $05BE                       ; 2C7D  (not seen running)
L_2C80:
        ldx #$80                        ; 2C80
        ldy #$00                        ; 2C82
        lda ($90),y                     ; 2C84
        sta $0339                       ; 2C86
        and #$1F                        ; 2C89
        cmp #$02                        ; 2C8B
        beq L_2C92                      ; 2C8D
        jmp L_2DB9                      ; 2C8F  (not seen running)
L_2C92:
        lda $0339                       ; 2C92
        and #$60                        ; 2C95
        sta $0339                       ; 2C97
        ldx #$00                        ; 2C9A
        lda $0478                       ; 2C9C
        cmp #$03                        ; 2C9F
        bne L_2CB8                      ; 2CA1
L_2CA3:
        lda $0483,x                     ; 2CA3
        cmp #$7F                        ; 2CA6
        beq L_2CB2                      ; 2CA8
        txa                             ; 2CAA
        clc                             ; 2CAB
        adc #$10                        ; 2CAC
        tax                             ; 2CAE
        bpl L_2CA3                      ; 2CAF
        rts                             ; 2CB1  (not seen running)
L_2CB2:
        txa                             ; 2CB2
        ora #$0C                        ; 2CB3
        sta $0479                       ; 2CB5
L_2CB8:
        lda $0478                       ; 2CB8
        sec                             ; 2CBB
        sbc #$01                        ; 2CBC
        and #$03                        ; 2CBE
        sta $0478                       ; 2CC0
        ldx $0479                       ; 2CC3
        lda $30                         ; 2CC6
        sta $0482,x                     ; 2CC8
        lda $31                         ; 2CCB
        sta $0483,x                     ; 2CCD
        txa                             ; 2CD0
        and #$0F                        ; 2CD1
        cmp #$0C                        ; 2CD3
        beq L_2CE9                      ; 2CD5
        cmp #$04                        ; 2CD7
        beq L_2CE1                      ; 2CD9
        lda $0488,x                     ; 2CDB
        jmp L_2CF1                      ; 2CDE
L_2CE1:
        lda #$FF                        ; 2CE1
        sec                             ; 2CE3
        sbc $32                         ; 2CE4
        jmp L_2CF1                      ; 2CE6
L_2CE9:
        lda #$FF                        ; 2CE9
        sec                             ; 2CEB
        sbc $32                         ; 2CEC
        clc                             ; 2CEE
        adc #$02                        ; 2CEF
L_2CF1:
        sta $0484,x                     ; 2CF1
        clc                             ; 2CF4
        adc $05D0                       ; 2CF5
        sta $0357                       ; 2CF8
        ldy #$01                        ; 2CFB
        lda ($90),y                     ; 2CFD
        pha                             ; 2CFF
        and #$3F                        ; 2D00
        eor $05BC                       ; 2D02
        sta $0485,x                     ; 2D05
        pla                             ; 2D08
        bpl L_2D5A                      ; 2D09
        lda $05BC                       ; 2D0B
        eor #$02                        ; 2D0E
        sta $05BC                       ; 2D10
        ldy #$04                        ; 2D13
        lda ($90),y                     ; 2D15
        cmp $05B9                       ; 2D17
        bcc L_2D46                      ; 2D1A
        lda #$00                        ; 2D1C
        sta $047A                       ; 2D1E
        lda $05B9                       ; 2D21
        beq L_2D32                      ; 2D24
        lda $0353                       ; 2D26
        sta $05BA                       ; 2D29
        lda $0354                       ; 2D2C
        sta $05BB                       ; 2D2F
L_2D32:
        inc $05B9                       ; 2D32
        lda $05BD                       ; 2D35
        sec                             ; 2D38
        sbc #$20                        ; 2D39
        sta $05BD                       ; 2D3B
        bcs L_2D43                      ; 2D3E
        dec $05BE                       ; 2D40  (not seen running)
L_2D43:
        jmp L_2D5A                      ; 2D43
L_2D46:
        lda #$00                        ; 2D46  (not seen running)
        sta $05B9                       ; 2D48  (not seen running)
        sta $05BC                       ; 2D4B  (not seen running)
        lda $05BA                       ; 2D4E  (not seen running)
        sta $0353                       ; 2D51  (not seen running)
        lda $05BB                       ; 2D54  (not seen running)
        sta $0354                       ; 2D57  (not seen running)
L_2D5A:
        lda $0339                       ; 2D5A
        beq L_2D6A                      ; 2D5D
        ldy #$38                        ; 2D5F  (not seen running)
        cmp #$60                        ; 2D61  (not seen running)
        beq L_2D67                      ; 2D63  (not seen running)
        ldy #$18                        ; 2D65  (not seen running)
L_2D67:
        sty L_2441                      ; 2D67  (not seen running)
L_2D6A:
        dex                             ; 2D6A
        dex                             ; 2D6B
        dex                             ; 2D6C
        dex                             ; 2D6D
        stx $0479                       ; 2D6E
        txa                             ; 2D71
        and #$0F                        ; 2D72
        cmp #$0C                        ; 2D74
        bne L_2DB8                      ; 2D76
        lda $0340                       ; 2D78
        beq L_2DA5                      ; 2D7B
        lda #$00                        ; 2D7D  (not seen running)
        sta $0340                       ; 2D7F  (not seen running)
        txa                             ; 2D82  (not seen running)
        clc                             ; 2D83  (not seen running)
        adc #$04                        ; 2D84  (not seen running)
        tay                             ; 2D86  (not seen running)
        ldx $033F                       ; 2D87  (not seen running)
        lda $0482,x                     ; 2D8A  (not seen running)
        sta $048A,y                     ; 2D8D  (not seen running)
        lda $0483,x                     ; 2D90  (not seen running)
        sta $048B,y                     ; 2D93  (not seen running)
        lda $0486,x                     ; 2D96  (not seen running)
        sta $048E,y                     ; 2D99  (not seen running)
        lda $0487,x                     ; 2D9C  (not seen running)
        sta $048F,y                     ; 2D9F  (not seen running)
        jmp L_2DB8                      ; 2DA2  (not seen running)
L_2DA5:
        lda $0339                       ; 2DA5
        beq L_2DB8                      ; 2DA8
        txa                             ; 2DAA  (not seen running)
        clc                             ; 2DAB  (not seen running)
        adc #$04                        ; 2DAC  (not seen running)
        and #$F0                        ; 2DAE  (not seen running)
        sta $033F                       ; 2DB0  (not seen running)
        lda #$01                        ; 2DB3  (not seen running)
        sta $0340                       ; 2DB5  (not seen running)
L_2DB8:
        rts                             ; 2DB8
L_2DB9:
        lda $0482,x                     ; 2DB9  (not seen running)
        cmp #$7F                        ; 2DBC  (not seen running)
        beq L_2DC3                      ; 2DBE  (not seen running)
        jmp L_2E07                      ; 2DC0  (not seen running)
L_2DC3:
        lda #$FF                        ; 2DC3  (not seen running)
        sec                             ; 2DC5  (not seen running)
        sbc $32                         ; 2DC6  (not seen running)
        sta $0488,x                     ; 2DC8  (not seen running)
        lda #$00                        ; 2DCB  (not seen running)
        sta $0489,x                     ; 2DCD  (not seen running)
        lda ($90),y                     ; 2DD0  (not seen running)
        sta $0482,x                     ; 2DD2  (not seen running)
        iny                             ; 2DD5  (not seen running)
        lda ($90),y                     ; 2DD6  (not seen running)
        sta $0483,x                     ; 2DD8  (not seen running)
        iny                             ; 2DDB  (not seen running)
        lda $30                         ; 2DDC  (not seen running)
        sta $0484,x                     ; 2DDE  (not seen running)
        iny                             ; 2DE1  (not seen running)
        lda $31                         ; 2DE2  (not seen running)
        sta $0485,x                     ; 2DE4  (not seen running)
        iny                             ; 2DE7  (not seen running)
        lda ($90),y                     ; 2DE8  (not seen running)
        sta $0486,x                     ; 2DEA  (not seen running)
        iny                             ; 2DED  (not seen running)
        lda ($90),y                     ; 2DEE  (not seen running)
        sta $0487,x                     ; 2DF0  (not seen running)
        ldy #$0F                        ; 2DF3  (not seen running)
L_2DF5:
        lda $05A2,y                     ; 2DF5  (not seen running)
        cmp #$7F                        ; 2DF8  (not seen running)
        beq L_2E02                      ; 2DFA  (not seen running)
        dey                             ; 2DFC  (not seen running)
        cpy #$08                        ; 2DFD  (not seen running)
        bne L_2DF5                      ; 2DFF  (not seen running)
        rts                             ; 2E01  (not seen running)
L_2E02:
        txa                             ; 2E02  (not seen running)
        sta $05A2,y                     ; 2E03  (not seen running)
        rts                             ; 2E06  (not seen running)
L_2E07:
        txa                             ; 2E07  (not seen running)
        clc                             ; 2E08  (not seen running)
        adc #$08                        ; 2E09  (not seen running)
        tax                             ; 2E0B  (not seen running)
        and #$3F                        ; 2E0C  (not seen running)
        beq L_2E13                      ; 2E0E  (not seen running)
        jmp L_2DB9                      ; 2E10  (not seen running)
L_2E13:
        rts                             ; 2E13  (not seen running)

; Walks the object list at $05A2 and draws back to front.
draw_sorted_objects:
        ldx #$08                        ; 2E14
L_2E16:
        lda $05A2,x                     ; 2E16
        cmp #$7F                        ; 2E19
        beq L_2E34                      ; 2E1B
        sta $90                         ; 2E1D
        txa                             ; 2E1F
        pha                             ; 2E20
        tya                             ; 2E21
        pha                             ; 2E22
        txa                             ; 2E23
        tay                             ; 2E24
        lda $90                         ; 2E25
        pha                             ; 2E27
        jsr L_2E73                      ; 2E28
        pla                             ; 2E2B
        tax                             ; 2E2C
        jsr L_1CFD                      ; 2E2D
        pla                             ; 2E30
        tay                             ; 2E31
        pla                             ; 2E32
        tax                             ; 2E33
L_2E34:
        inx                             ; 2E34
        cpx #$10                        ; 2E35
        bne L_2E16                      ; 2E37
        lda $0542                       ; 2E39
        cmp #$7F                        ; 2E3C
        beq L_2E4C                      ; 2E3E
        lda $0549                       ; 2E40
        cmp #$80                        ; 2E43
        bcs L_2E4C                      ; 2E45
        ldx #$C0                        ; 2E47
        stx $05C2                       ; 2E49
L_2E4C:
        lda $054A                       ; 2E4C
        cmp #$7F                        ; 2E4F
        beq L_2E5F                      ; 2E51
        lda $0551                       ; 2E53
        cmp #$80                        ; 2E56
        bcs L_2E5F                      ; 2E58
        ldx #$C8                        ; 2E5A
        stx $05C3                       ; 2E5C
L_2E5F:
        jsr L_A870                      ; 2E5F
        lda $0549                       ; 2E62
        and #$7F                        ; 2E65
        sta $0549                       ; 2E67
        lda $0551                       ; 2E6A
        and #$7F                        ; 2E6D
        sta $0551                       ; 2E6F
        rts                             ; 2E72
L_2E73:
        tax                             ; 2E73
        lda $0482,x                     ; 2E74
        cmp #$7F                        ; 2E77
        beq L_2E7E                      ; 2E79
        jmp L_2ED1                      ; 2E7B
L_2E7E:
        dey                             ; 2E7E
        cpy #$07                        ; 2E7F
        beq L_2ECB                      ; 2E81
        lda $05A2,y                     ; 2E83
        sta $05A3,y                     ; 2E86
        dey                             ; 2E89
        cpy #$07                        ; 2E8A
        beq L_2ECB                      ; 2E8C
        lda $05A2,y                     ; 2E8E
        sta $05A3,y                     ; 2E91
        dey                             ; 2E94
        cpy #$07                        ; 2E95
        beq L_2ECB                      ; 2E97
        lda $05A2,y                     ; 2E99
        sta $05A3,y                     ; 2E9C
        dey                             ; 2E9F
        cpy #$07                        ; 2EA0
        beq L_2ECB                      ; 2EA2
        lda $05A2,y                     ; 2EA4
        sta $05A3,y                     ; 2EA7
        dey                             ; 2EAA
        cpy #$07                        ; 2EAB
        beq L_2ECB                      ; 2EAD
        lda $05A2,y                     ; 2EAF
        sta $05A3,y                     ; 2EB2
        dey                             ; 2EB5
        cpy #$07                        ; 2EB6
        beq L_2ECB                      ; 2EB8
        lda $05A2,y                     ; 2EBA
        sta $05A3,y                     ; 2EBD
        dey                             ; 2EC0
        cpy #$07                        ; 2EC1
        beq L_2ECB                      ; 2EC3
        lda $05A2,y                     ; 2EC5
        sta $05A3,y                     ; 2EC8
L_2ECB:
        lda #$7F                        ; 2ECB
        sta $05AA                       ; 2ECD
        rts                             ; 2ED0
L_2ED1:
        lda $0488,x                     ; 2ED1
        cmp $0548                       ; 2ED4
        bcc L_2EF1                      ; 2ED7
        lda $0542                       ; 2ED9
        cmp #$7F                        ; 2EDC
        beq L_2EF1                      ; 2EDE
        lda $0549                       ; 2EE0
        cmp #$80                        ; 2EE3
        bcs L_2EF1                      ; 2EE5
        ora #$80                        ; 2EE7
        sta $0549                       ; 2EE9
        lda #$C0                        ; 2EEC
        sta $05C2                       ; 2EEE
L_2EF1:
        lda $0488,x                     ; 2EF1
        cmp $0550                       ; 2EF4
        bcc L_2F11                      ; 2EF7
        lda $054A                       ; 2EF9
        cmp #$7F                        ; 2EFC
        beq L_2F11                      ; 2EFE
        lda $0551                       ; 2F00
        cmp #$80                        ; 2F03
        bcs L_2F11                      ; 2F05
        ora #$80                        ; 2F07
        sta $0551                       ; 2F09
        lda #$C8                        ; 2F0C
        sta $05C3                       ; 2F0E
L_2F11:
        jsr L_A870                      ; 2F11
L_2F14:
        lda $0482,x                     ; 2F14
        sta $05C1                       ; 2F17
        lda $0483,x                     ; 2F1A
        sta $0365                       ; 2F1D
        lda $0485,x                     ; 2F20
        sta $41                         ; 2F23
        sta $93                         ; 2F25
        bpl L_2F4B                      ; 2F27
        lda #$01                        ; 2F29
        sta $05DB                       ; 2F2B
        lda #$00                        ; 2F2E
        sec                             ; 2F30
        sbc $0485,x                     ; 2F31
        sta $41                         ; 2F34
        lda #$00                        ; 2F36
        sec                             ; 2F38
        sbc $0484,x                     ; 2F39
        sta $40                         ; 2F3C
        sta $92                         ; 2F3E
        lda $41                         ; 2F40
        sbc #$00                        ; 2F42
        sta $41                         ; 2F44
        sta $93                         ; 2F46
        jmp L_2F57                      ; 2F48
L_2F4B:
        lda #$00                        ; 2F4B
        sta $05DB                       ; 2F4D
        lda $0484,x                     ; 2F50
        sta $40                         ; 2F53
        sta $92                         ; 2F55
L_2F57:
        lda $93                         ; 2F57
        pha                             ; 2F59
        ora #$9C                        ; 2F5A
        sta $93                         ; 2F5C
        ldy #$00                        ; 2F5E
        lda ($92),y                     ; 2F60
        cmp #$30                        ; 2F62
        bcc L_2F68                      ; 2F64
        lda #$2F                        ; 2F66  (not seen running)
L_2F68:
        sta $05DA                       ; 2F68
        pla                             ; 2F6B
        sta $93                         ; 2F6C
        lda $0352                       ; 2F6E
        cmp $0487,x                     ; 2F71
        beq L_2F7B                      ; 2F74
        bcs L_2F83                      ; 2F76  (not seen running)
        jmp L_2FA1                      ; 2F78  (not seen running)
L_2F7B:
        lda $0351                       ; 2F7B
        cmp $0486,x                     ; 2F7E
        bcc L_2FA1                      ; 2F81
L_2F83:
        lda #$01                        ; 2F83  (not seen running)
        sta $05DD                       ; 2F85  (not seen running)
        lda $0352                       ; 2F88  (not seen running)
        sec                             ; 2F8B  (not seen running)
        sbc $0487,x                     ; 2F8C  (not seen running)
        sta $39                         ; 2F8F  (not seen running)
        lda $0351                       ; 2F91  (not seen running)
        sec                             ; 2F94  (not seen running)
        sbc $0486,x                     ; 2F95  (not seen running)
        sta $38                         ; 2F98  (not seen running)
        bcs L_2F9E                      ; 2F9A  (not seen running)
        dec $39                         ; 2F9C  (not seen running)
L_2F9E:
        jmp L_2FBC                      ; 2F9E  (not seen running)
L_2FA1:
        lda #$00                        ; 2FA1
        sta $05DD                       ; 2FA3
        lda $0487,x                     ; 2FA6
        sec                             ; 2FA9
        sbc $0352                       ; 2FAA
        sta $39                         ; 2FAD
        lda $0486,x                     ; 2FAF
        sec                             ; 2FB2
        sbc $0351                       ; 2FB3
        sta $38                         ; 2FB6
        bcs L_2FBC                      ; 2FB8
        dec $39                         ; 2FBA  (not seen running)
L_2FBC:
        lda $05DD                       ; 2FBC
        bne L_2FD8                      ; 2FBF
        lda $0352                       ; 2FC1
        clc                             ; 2FC4
        adc $39                         ; 2FC5
        sta $43                         ; 2FC7
        lda $0351                       ; 2FC9
        clc                             ; 2FCC
        adc $38                         ; 2FCD
        sta $42                         ; 2FCF
        bcc L_2FEC                      ; 2FD1
        inc $43                         ; 2FD3  (not seen running)
        jmp L_2FEC                      ; 2FD5  (not seen running)
L_2FD8:
        lda $0352                       ; 2FD8  (not seen running)
        sec                             ; 2FDB  (not seen running)
        sbc $39                         ; 2FDC  (not seen running)
        sta $43                         ; 2FDE  (not seen running)
        lda $0351                       ; 2FE0  (not seen running)
        sec                             ; 2FE3  (not seen running)
        sbc $38                         ; 2FE4  (not seen running)
        sta $42                         ; 2FE6  (not seen running)
        bcs L_2FEC                      ; 2FE8  (not seen running)
        dec $43                         ; 2FEA  (not seen running)
L_2FEC:
        lda #$00                        ; 2FEC
        sec                             ; 2FEE
        sbc $43                         ; 2FEF
        sta $43                         ; 2FF1
        lda #$AF                        ; 2FF3
        sec                             ; 2FF5
        sbc $42                         ; 2FF6
        sta $42                         ; 2FF8
        bcs L_2FFE                      ; 2FFA
        dec $43                         ; 2FFC  (not seen running)
L_2FFE:
        ldy $0488,x                     ; 2FFE
        tya                             ; 3001
        pha                             ; 3002
        jsr L_30ED                      ; 3003
        lda $05DB                       ; 3006
        beq L_3033                      ; 3009
        lda $035E                       ; 300B
        sec                             ; 300E
        sbc $41                         ; 300F
        sta $41                         ; 3011
        lda $035D                       ; 3013
        sec                             ; 3016
        sbc $40                         ; 3017
        sta $40                         ; 3019
        bcs L_301F                      ; 301B
        dec $41                         ; 301D
L_301F:
        lda $0365                       ; 301F
        clc                             ; 3022
        adc $05DA                       ; 3023
        cmp #$30                        ; 3026
        bcc L_302D                      ; 3028
        sec                             ; 302A  (not seen running)
        sbc #$30                        ; 302B  (not seen running)
L_302D:
        sta $0365                       ; 302D
        jmp L_3056                      ; 3030
L_3033:
        lda $035E                       ; 3033
        clc                             ; 3036
        adc $41                         ; 3037
        sta $41                         ; 3039
        lda $035D                       ; 303B
        clc                             ; 303E
        adc $40                         ; 303F
        sta $40                         ; 3041
        bcc L_3047                      ; 3043
        inc $41                         ; 3045
L_3047:
        lda $0365                       ; 3047
        sec                             ; 304A
        sbc $05DA                       ; 304B
        bcs L_3053                      ; 304E
        clc                             ; 3050
        adc #$30                        ; 3051
L_3053:
        sta $0365                       ; 3053
L_3056:
        pla                             ; 3056
        tay                             ; 3057
        cpy #$F3                        ; 3058
        lda #$00                        ; 305A
        adc #$00                        ; 305C
        sta $51                         ; 305E
        lda D_543C,y                    ; 3060
        sta $50                         ; 3063
        lda $51                         ; 3065
        bne L_306F                      ; 3067
        lda $50                         ; 3069
        cmp #$0C                        ; 306B
        bcc L_30C6                      ; 306D
L_306F:
        ldx $05C1                       ; 306F
        cpx #$09                        ; 3072
        bne L_3080                      ; 3074
        lda $40                         ; 3076  (not seen running)
        sta $0342                       ; 3078  (not seen running)
        lda $41                         ; 307B  (not seen running)
        sta $0343                       ; 307D  (not seen running)
L_3080:
        cpx #$13                        ; 3080
        bne L_3090                      ; 3082
        cpx $034A                       ; 3084  (not seen running)
        beq L_30A5                      ; 3087  (not seen running)
        lda $0349                       ; 3089  (not seen running)
        cmp #$02                        ; 308C  (not seen running)
        bcc L_30C6                      ; 308E  (not seen running)
L_3090:
        cpx #$11                        ; 3090
        bne L_30B2                      ; 3092
        lda $40                         ; 3094  (not seen running)
        sta $0344                       ; 3096  (not seen running)
        lda $41                         ; 3099  (not seen running)
        sta $0345                       ; 309B  (not seen running)
        lda $034A                       ; 309E  (not seen running)
        cmp #$11                        ; 30A1  (not seen running)
        bne L_30B2                      ; 30A3  (not seen running)
L_30A5:
        ldy $05B8                       ; 30A5  (not seen running)
        lda D_736E,y                    ; 30A8  (not seen running)
        sta $50                         ; 30AB  (not seen running)
        lda D_73AE,y                    ; 30AD  (not seen running)
        sta $51                         ; 30B0  (not seen running)
L_30B2:
        lda $50                         ; 30B2
        clc                             ; 30B4
        adc D_C9AD,x                    ; 30B5
        sta $50                         ; 30B8
        lda $51                         ; 30BA
        adc #$00                        ; 30BC
        sta $51                         ; 30BE
        lda $0365                       ; 30C0
        jmp draw_object                 ; 30C3
L_30C6:
        rts                             ; 30C6
signed_scale:
        lda #$00                        ; 30C7
        sta $05E1                       ; 30C9
        lda $93                         ; 30CC
        bpl L_30ED                      ; 30CE
        tya                             ; 30D0
        pha                             ; 30D1
        lda #$80                        ; 30D2
        sta $05E1                       ; 30D4
        lda #$00                        ; 30D7
        sec                             ; 30D9
        sbc $93                         ; 30DA
        sta $93                         ; 30DC
        lda #$00                        ; 30DE
        sec                             ; 30E0
        sbc $92                         ; 30E1
        sta $92                         ; 30E3
        lda $93                         ; 30E5
        sbc #$00                        ; 30E7
        sta $93                         ; 30E9
        pla                             ; 30EB
        tay                             ; 30EC
L_30ED:
        lda #$00                        ; 30ED
        sta $40                         ; 30EF
        sta $41                         ; 30F1
        lda $047C                       ; 30F3
        beq L_3105                      ; 30F6
        lda D_736E,y                    ; 30F8
        sta $50                         ; 30FB
        lda D_73AE,y                    ; 30FD
        sta $51                         ; 3100
        jmp L_3114                      ; 3102
L_3105:
        lda D_543C,y                    ; 3105
        sta $50                         ; 3108
        lda #$00                        ; 310A
        cpy #$F3                        ; 310C
        bcc L_3112                      ; 310E
        lda #$01                        ; 3110
L_3112:
        sta $51                         ; 3112
L_3114:
        txa                             ; 3114
        pha                             ; 3115
        ldx $92                         ; 3116
        lda D_2921,x                    ; 3118
        ldx $93                         ; 311B
        clc                             ; 311D
        adc D_28E1,x                    ; 311E
        sta $56                         ; 3121
        lda $50                         ; 3123
        sta $54                         ; 3125
        lda $51                         ; 3127
        sta $55                         ; 3129
        jsr mul8x16                     ; 312B
        lda $52                         ; 312E
        sta $05E3                       ; 3130
        lda $53                         ; 3133
        sta $05E4                       ; 3135
        lda $92                         ; 3138
        and #$3F                        ; 313A
        sta $92                         ; 313C
        jsr perspective_scale           ; 313E
        lda $93                         ; 3141
        clc                             ; 3143
        adc $05E4                       ; 3144
        sta $41                         ; 3147
        lda $92                         ; 3149
        clc                             ; 314B
        adc $05E3                       ; 314C
        sta $40                         ; 314F
        bcc L_3155                      ; 3151
        inc $41                         ; 3153
L_3155:
        pla                             ; 3155
        tax                             ; 3156
        rts                             ; 3157
perspective_scale:
        lda $51                         ; 3158
        ora $50                         ; 315A
        bne L_3163                      ; 315C
        sta $92                         ; 315E
        sta $93                         ; 3160
        rts                             ; 3162
L_3163:
        lda $50                         ; 3163
        and #$3F                        ; 3165
        sta $38                         ; 3167
        ldx $50                         ; 3169
        lda D_2921,x                    ; 316B
        ldx $51                         ; 316E
        clc                             ; 3170
        adc D_28E1,x                    ; 3171
        sta $54                         ; 3174
        lda #$00                        ; 3176
        sta $55                         ; 3178
        lda $92                         ; 317A
        sta $56                         ; 317C
        jsr mul8x16                     ; 317E
        ldx $38                         ; 3181
        lda D_28A1,x                    ; 3183
        sta $91                         ; 3186
        lda D_2861,x                    ; 3188
        sta $90                         ; 318B
        ldy $92                         ; 318D
        lda $53                         ; 318F
        sta $93                         ; 3191
        lda $52                         ; 3193
        clc                             ; 3195
        adc ($90),y                     ; 3196
        sta $92                         ; 3198
        bcc L_319E                      ; 319A
        inc $93                         ; 319C
L_319E:
        rts                             ; 319E
transform_world:
        lda $035D                       ; 319F
        sta $035F                       ; 31A2
        lda $035E                       ; 31A5
        bmi L_31BB                      ; 31A8
        cmp #$05                        ; 31AA
        bcc L_31CC                      ; 31AC
        lda #$04                        ; 31AE  (not seen running)
        sta $0360                       ; 31B0  (not seen running)
        lda #$FF                        ; 31B3  (not seen running)
        sta $035F                       ; 31B5  (not seen running)
        jmp L_31D2                      ; 31B8  (not seen running)
L_31BB:
        cmp #$FB                        ; 31BB  (not seen running)
        bcs L_31CC                      ; 31BD  (not seen running)
        lda #$FC                        ; 31BF  (not seen running)
        sta $0360                       ; 31C1  (not seen running)
        lda #$00                        ; 31C4  (not seen running)
        sta $035F                       ; 31C6  (not seen running)
        jmp L_31D2                      ; 31C9  (not seen running)
L_31CC:
        lda $035E                       ; 31CC
        sta $0360                       ; 31CF
L_31D2:
        ldx #$00                        ; 31D2
L_31D4:
        lda $0483,x                     ; 31D4
        cmp #$7F                        ; 31D7
        bne L_31DE                      ; 31D9
L_31DB:
        jmp L_331C                      ; 31DB
L_31DE:
        ldy $0484,x                     ; 31DE
        cpy #$F3                        ; 31E1
        bcs L_31EC                      ; 31E3
        lda D_543C,y                    ; 31E5
        cmp #$0C                        ; 31E8
        bcc L_31DB                      ; 31EA
L_31EC:
        lda #$00                        ; 31EC
        sta $047C                       ; 31EE
        ldy $0484,x                     ; 31F1
        lda $0482,x                     ; 31F4
        sta $92                         ; 31F7
        lda $0483,x                     ; 31F9
        sta $93                         ; 31FC
        jsr signed_scale                ; 31FE
        lda $40                         ; 3201
        sta $036E                       ; 3203
        lda $41                         ; 3206
        ora $05E1                       ; 3208
        sta $03EE                       ; 320B
        ldy $0484,x                     ; 320E
        lda #$0C                        ; 3211
        sta $92                         ; 3213
        lda #$00                        ; 3215
        sta $93                         ; 3217
        jsr signed_scale                ; 3219
        lda $40                         ; 321C
        sta $036F                       ; 321E
        lda $41                         ; 3221
        ora $05E1                       ; 3223
        sta $03EF                       ; 3226
        ldy $0488,x                     ; 3229
        lda $0486,x                     ; 322C
        sta $92                         ; 322F
        lda $0487,x                     ; 3231
        sta $93                         ; 3234
        jsr signed_scale                ; 3236
        lda $40                         ; 3239
        sta $03AE                       ; 323B
        lda $41                         ; 323E
        ora $05E1                       ; 3240
        sta $042E                       ; 3243
        ldy $0488,x                     ; 3246
        lda #$0C                        ; 3249
        sta $92                         ; 324B
        lda #$00                        ; 324D
        sta $93                         ; 324F
        jsr signed_scale                ; 3251
        lda $40                         ; 3254
        sta $03AF                       ; 3256
        lda $41                         ; 3259
        ora $05E1                       ; 325B
        sta $042F                       ; 325E
        lda $0485,x                     ; 3261
        and #$80                        ; 3264
        sta $047C                       ; 3266
        ldy $048C,x                     ; 3269
        lda $048A,x                     ; 326C
        sta $92                         ; 326F
        lda $048B,x                     ; 3271
        sta $93                         ; 3274
        jsr signed_scale                ; 3276
        lda $40                         ; 3279
        sta $0370                       ; 327B
        lda $41                         ; 327E
        ora $05E1                       ; 3280
        sta $03F0                       ; 3283
        ldy $048C,x                     ; 3286
        lda #$0C                        ; 3289
        sta $92                         ; 328B
        lda #$00                        ; 328D
        sta $93                         ; 328F
        jsr signed_scale                ; 3291
        lda $40                         ; 3294
        sta $0371                       ; 3296
        lda $41                         ; 3299
        ora $05E1                       ; 329B
        sta $03F1                       ; 329E
        ldy $0490,x                     ; 32A1
        lda $048E,x                     ; 32A4
        sta $92                         ; 32A7
        lda $048F,x                     ; 32A9
        sta $93                         ; 32AC
        jsr signed_scale                ; 32AE
        lda $40                         ; 32B1
        sta $03B0                       ; 32B3
        lda $41                         ; 32B6
        ora $05E1                       ; 32B8
        sta $0430                       ; 32BB
        ldy $0490,x                     ; 32BE
        lda #$0C                        ; 32C1
        sta $92                         ; 32C3
        lda #$00                        ; 32C5
        sta $93                         ; 32C7
        jsr signed_scale                ; 32C9
        lda $40                         ; 32CC
        sta $03B1                       ; 32CE
        lda $41                         ; 32D1
        ora $05E1                       ; 32D3
        sta $0431                       ; 32D6
        lda #$00                        ; 32D9
        sta $047C                       ; 32DB
        lda $0485,x                     ; 32DE
        pha                             ; 32E1
        and #$20                        ; 32E2
        beq L_32F3                      ; 32E4
        lda $05DE                       ; 32E6  (not seen running)
        bmi L_32F3                      ; 32E9  (not seen running)
        cmp #$11                        ; 32EB  (not seen running)
        bne L_32F3                      ; 32ED  (not seen running)
        pla                             ; 32EF  (not seen running)
        jmp L_331C                      ; 32F0  (not seen running)
L_32F3:
        pla                             ; 32F3
        and #$0F                        ; 32F4
        sta D_CC0A                      ; 32F6
        lda #$02                        ; 32F9
        sta $05C1                       ; 32FB
        lda #$00                        ; 32FE
        sta $0365                       ; 3300
        lda $035F                       ; 3303
        sta $40                         ; 3306
        lda $0360                       ; 3308
        sta $41                         ; 330B
        lda #$42                        ; 330D
        sta $42                         ; 330F
        lda #$00                        ; 3311
        sta $43                         ; 3313
        txa                             ; 3315
        pha                             ; 3316
        jsr draw_object                 ; 3317
        pla                             ; 331A
        tax                             ; 331B
L_331C:
        txa                             ; 331C
        clc                             ; 331D
        adc #$10                        ; 331E
        tax                             ; 3320
        cpx #$80                        ; 3321
        bcs L_3328                      ; 3323
        jmp L_31D4                      ; 3325
L_3328:
        rts                             ; 3328
steering_and_speed:
        lda $05E9                       ; 3329
        clc                             ; 332C
        rol a                           ; 332D
        rol a                           ; 332E
        rol a                           ; 332F
        clc                             ; 3330
        adc $05D3                       ; 3331
        tay                             ; 3334
        lda D_C9CB,y                    ; 3335
        sta $05CF                       ; 3338
        lda $0367                       ; 333B
        bne L_3343                      ; 333E
        jsr L_AE55                      ; 3340
L_3343:
        lda $035A                       ; 3343
        ora $035B                       ; 3346
        beq L_3361                      ; 3349
        lda $047B                       ; 334B  (not seen running)
        clc                             ; 334E  (not seen running)
        adc $05D0                       ; 334F  (not seen running)
        sta L_335C+1                    ; 3352  (not seen running)
        cmp #$40                        ; 3355  (not seen running)
        bcc L_3361                      ; 3357  (not seen running)
        jsr L_AB76                      ; 3359  (not seen running)
L_335C:
        lda #$00                        ; 335C  (not seen running)
        sec                             ; 335E  (not seen running)
        sbc #$40                        ; 335F  (not seen running)
L_3361:
        sta $047B                       ; 3361
        lda $035C                       ; 3364
        and #$03                        ; 3367
        cmp #$03                        ; 3369
        bne L_3373                      ; 336B
        jmp L_33B3                      ; 336D  (not seen running)
L_3370:
        jmp L_342A                      ; 3370
L_3373:
        cmp #$01                        ; 3373
        beq L_33A1                      ; 3375
        ldy $05E9                       ; 3377
        inc $05CD                       ; 337A
        lda $05CD                       ; 337D
        cmp D_339C,y                    ; 3380
        bcc L_33B3                      ; 3383
        lda #$00                        ; 3385
        sta $05CD                       ; 3387
        lda $05D3                       ; 338A
        cmp #$07                        ; 338D
        bcs L_3394                      ; 338F
        inc $05D3                       ; 3391  (not seen running)
L_3394:
        jmp L_33B3                      ; 3394
D_3397:
        .byte $00,$05,$08,$0C,$0E  ; 3397
D_339C:
        .byte $00,$02,$03,$04  ; 339C
D_33A0:
        .byte $06  ; 33A0
L_33A1:
        dec $05CD                       ; 33A1  (not seen running)
        bpl L_33B3                      ; 33A4  (not seen running)
        lda #$03                        ; 33A6  (not seen running)
        sta $05CD                       ; 33A8  (not seen running)
        lda $05D3                       ; 33AB  (not seen running)
        beq L_33B3                      ; 33AE  (not seen running)
        dec $05D3                       ; 33B0  (not seen running)
L_33B3:
        lda $05CE                       ; 33B3
        beq L_3370                      ; 33B6
        bmi L_33F5                      ; 33B8  (not seen running)
        jsr L_AB76                      ; 33BA  (not seen running)
        lda #$00                        ; 33BD  (not seen running)
        sta $047B                       ; 33BF  (not seen running)
        lda $0367                       ; 33C2  (not seen running)
        bne L_33EF                      ; 33C5  (not seen running)
        lda $035A                       ; 33C7  (not seen running)
        clc                             ; 33CA  (not seen running)
        adc $05E5                       ; 33CB  (not seen running)
        php                             ; 33CE  (not seen running)
        clc                             ; 33CF  (not seen running)
        adc ($52),y                     ; 33D0  (not seen running)
        sta $035A                       ; 33D2  (not seen running)
        lda $035B                       ; 33D5  (not seen running)
        adc #$00                        ; 33D8  (not seen running)
        plp                             ; 33DA  (not seen running)
        adc #$00                        ; 33DB  (not seen running)
        sta $035B                       ; 33DD  (not seen running)
        lda $05CE                       ; 33E0  (not seen running)
        beq L_33EF                      ; 33E3  (not seen running)
        lda $05E2                       ; 33E5  (not seen running)
        sec                             ; 33E8  (not seen running)
        sbc $0476                       ; 33E9  (not seen running)
        sta $05E2                       ; 33EC  (not seen running)
L_33EF:
        jmp L_342A                      ; 33EF  (not seen running)
        .byte $4C,$6E,$37  ; 33F2
L_33F5:
        jsr L_AB76                      ; 33F5  (not seen running)
        lda #$00                        ; 33F8  (not seen running)
        sta $047B                       ; 33FA  (not seen running)
        lda $0367                       ; 33FD  (not seen running)
        bne L_342A                      ; 3400  (not seen running)
        lda $035A                       ; 3402  (not seen running)
        sec                             ; 3405  (not seen running)
        sbc $05E5                       ; 3406  (not seen running)
        php                             ; 3409  (not seen running)
        sec                             ; 340A  (not seen running)
        sbc ($52),y                     ; 340B  (not seen running)
        sta $035A                       ; 340D  (not seen running)
        lda $035B                       ; 3410  (not seen running)
        sbc #$00                        ; 3413  (not seen running)
        plp                             ; 3415  (not seen running)
        sbc #$00                        ; 3416  (not seen running)
        sta $035B                       ; 3418  (not seen running)
        lda $05CE                       ; 341B  (not seen running)
        beq L_342A                      ; 341E  (not seen running)
        lda $05E2                       ; 3420  (not seen running)
        clc                             ; 3423  (not seen running)
        adc $0476                       ; 3424  (not seen running)
        sta $05E2                       ; 3427  (not seen running)
L_342A:
        lda $034A                       ; 342A
        and #$7F                        ; 342D
        cmp #$09                        ; 342F
        beq L_3436                      ; 3431
        jmp L_34BB                      ; 3433
L_3436:
        lda $05B8                       ; 3436  (not seen running)
        cmp #$57                        ; 3439  (not seen running)
        bcc L_3440                      ; 343B  (not seen running)
        jmp L_3472                      ; 343D  (not seen running)
L_3440:
        cmp #$38                        ; 3440  (not seen running)
        bne L_346F                      ; 3442  (not seen running)
        lda #$00                        ; 3444  (not seen running)
        sta $0481                       ; 3446  (not seen running)
        lda $047D                       ; 3449  (not seen running)
        sta $034F                       ; 344C  (not seen running)
        lda $047E                       ; 344F  (not seen running)
        sta $0350                       ; 3452  (not seen running)
        lda #$80                        ; 3455  (not seen running)
        sta L_2568+1                    ; 3457  (not seen running)
        lda #$2C                        ; 345A  (not seen running)
        sta L_2574                      ; 345C  (not seen running)
        sta L_24CB                      ; 345F  (not seen running)
        jsr L_2482                      ; 3462  (not seen running)
        lda #$08                        ; 3465  (not seen running)
        sta $034D                       ; 3467  (not seen running)
        lda #$FF                        ; 346A  (not seen running)
        sta $034E                       ; 346C  (not seen running)
L_346F:
        jmp L_34B8                      ; 346F  (not seen running)
L_3472:
        jsr L_349B                      ; 3472  (not seen running)
        lda #$61                        ; 3475  (not seen running)
        sta D_53E8                      ; 3477  (not seen running)
        lda #$28                        ; 347A  (not seen running)
        sta D_53E9                      ; 347C  (not seen running)
        jmp L_3771                      ; 347F  (not seen running)
L_3482:
        ldx #$00                        ; 3482  (not seen running)
L_3484:
        lda $0502,x                     ; 3484  (not seen running)
        cmp $05DE                       ; 3487  (not seen running)
        bne L_3491                      ; 348A  (not seen running)
        lda #$7F                        ; 348C  (not seen running)
        sta $0502,x                     ; 348E  (not seen running)
L_3491:
        txa                             ; 3491  (not seen running)
        clc                             ; 3492  (not seen running)
        adc #$08                        ; 3493  (not seen running)
        tax                             ; 3495  (not seen running)
        cpx #$40                        ; 3496  (not seen running)
        bne L_3484                      ; 3498  (not seen running)
        rts                             ; 349A  (not seen running)
L_349B:
        lda #$00                        ; 349B  (not seen running)
        sta $034A                       ; 349D  (not seen running)
        sta $05B8                       ; 34A0  (not seen running)
        sta $034B                       ; 34A3  (not seen running)
        sta $034C                       ; 34A6  (not seen running)
        sta $034D                       ; 34A9  (not seen running)
        sta $034E                       ; 34AC  (not seen running)
        sta $0349                       ; 34AF  (not seen running)
        jsr L_3482                      ; 34B2  (not seen running)
        jmp L_AAC3                      ; 34B5  (not seen running)
L_34B8:
        jmp L_3771                      ; 34B8  (not seen running)
L_34BB:
        lda $0353                       ; 34BB
        clc                             ; 34BE
        adc $05D0                       ; 34BF
        sta $0353                       ; 34C2
        lda $0354                       ; 34C5
        adc #$00                        ; 34C8
        sta $0354                       ; 34CA
        lda $0355                       ; 34CD
        clc                             ; 34D0
        adc $05D0                       ; 34D1
        sta $0355                       ; 34D4
        lda $0356                       ; 34D7
        adc #$00                        ; 34DA
        sta $0356                       ; 34DC
        lda $0488                       ; 34DF
        clc                             ; 34E2
        adc $05D0                       ; 34E3
        bcc L_34ED                      ; 34E6
        ldy #$7F                        ; 34E8
        sty $0483                       ; 34EA
L_34ED:
        sta $0488                       ; 34ED
        sta $0484                       ; 34F0
        lda $0490                       ; 34F3
        clc                             ; 34F6
        adc $05D0                       ; 34F7
        bcc L_3506                      ; 34FA
        pha                             ; 34FC  (not seen running)
        lda $0485                       ; 34FD  (not seen running)
        ora #$80                        ; 3500  (not seen running)
        sta $0485                       ; 3502  (not seen running)
        pla                             ; 3505  (not seen running)
L_3506:
        sta $0490                       ; 3506
        sta $048C                       ; 3509
        lda $0498                       ; 350C
        clc                             ; 350F
        adc $05D0                       ; 3510
        bcc L_351A                      ; 3513
        ldy #$7F                        ; 3515  (not seen running)
        sty $0493                       ; 3517  (not seen running)
L_351A:
        sta $0498                       ; 351A
        sta $0494                       ; 351D
        lda $04A0                       ; 3520
        clc                             ; 3523
        adc $05D0                       ; 3524
        bcc L_3533                      ; 3527
        pha                             ; 3529
        lda $0495                       ; 352A
        ora #$80                        ; 352D
        sta $0495                       ; 352F
        pla                             ; 3532
L_3533:
        sta $04A0                       ; 3533
        sta $049C                       ; 3536
        lda $04A8                       ; 3539
        clc                             ; 353C
        adc $05D0                       ; 353D
        bcc L_3547                      ; 3540
        ldy #$7F                        ; 3542  (not seen running)
        sty $04A3                       ; 3544  (not seen running)
L_3547:
        sta $04A8                       ; 3547
        sta $04A4                       ; 354A
        lda $04B0                       ; 354D
        clc                             ; 3550
        adc $05D0                       ; 3551
        bcc L_3560                      ; 3554
        pha                             ; 3556  (not seen running)
        lda $04A5                       ; 3557  (not seen running)
        ora #$80                        ; 355A  (not seen running)
        sta $04A5                       ; 355C  (not seen running)
        pla                             ; 355F  (not seen running)
L_3560:
        sta $04B0                       ; 3560
        sta $04AC                       ; 3563
        lda $04B8                       ; 3566
        clc                             ; 3569
        adc $05D0                       ; 356A
        bcc L_3574                      ; 356D
        ldy #$7F                        ; 356F  (not seen running)
        sty $04B3                       ; 3571  (not seen running)
L_3574:
        sta $04B8                       ; 3574
        sta $04B4                       ; 3577
        lda $04C0                       ; 357A
        clc                             ; 357D
        adc $05D0                       ; 357E
        bcc L_358D                      ; 3581
        pha                             ; 3583  (not seen running)
        lda $04B5                       ; 3584  (not seen running)
        ora #$80                        ; 3587  (not seen running)
        sta $04B5                       ; 3589  (not seen running)
        pla                             ; 358C  (not seen running)
L_358D:
        sta $04C0                       ; 358D
        sta $04BC                       ; 3590
        lda $04C8                       ; 3593
        clc                             ; 3596
        adc $05D0                       ; 3597
        bcc L_35A1                      ; 359A
        ldy #$7F                        ; 359C  (not seen running)
        sty $04C3                       ; 359E  (not seen running)
L_35A1:
        sta $04C8                       ; 35A1
        sta $04C4                       ; 35A4
        lda $04D0                       ; 35A7
        clc                             ; 35AA
        adc $05D0                       ; 35AB
        bcc L_35BA                      ; 35AE
        pha                             ; 35B0  (not seen running)
        lda $04C5                       ; 35B1  (not seen running)
        ora #$80                        ; 35B4  (not seen running)
        sta $04C5                       ; 35B6  (not seen running)
        pla                             ; 35B9  (not seen running)
L_35BA:
        sta $04D0                       ; 35BA
        sta $04CC                       ; 35BD
        lda $04D8                       ; 35C0
        clc                             ; 35C3
        adc $05D0                       ; 35C4
        bcc L_35CE                      ; 35C7
        ldy #$7F                        ; 35C9  (not seen running)
        sty $04D3                       ; 35CB  (not seen running)
L_35CE:
        sta $04D8                       ; 35CE
        sta $04D4                       ; 35D1
        lda $04E0                       ; 35D4
        clc                             ; 35D7
        adc $05D0                       ; 35D8
        bcc L_35E7                      ; 35DB
        pha                             ; 35DD  (not seen running)
        lda $04D5                       ; 35DE  (not seen running)
        ora #$80                        ; 35E1  (not seen running)
        sta $04D5                       ; 35E3  (not seen running)
        pla                             ; 35E6  (not seen running)
L_35E7:
        sta $04E0                       ; 35E7
        sta $04DC                       ; 35EA
        lda $04E8                       ; 35ED
        clc                             ; 35F0
        adc $05D0                       ; 35F1
        bcc L_35FB                      ; 35F4
        ldy #$7F                        ; 35F6  (not seen running)
        sty $04E3                       ; 35F8  (not seen running)
L_35FB:
        sta $04E8                       ; 35FB
        sta $04E4                       ; 35FE
        lda $04F0                       ; 3601
        clc                             ; 3604
        adc $05D0                       ; 3605
        bcc L_3614                      ; 3608
        pha                             ; 360A  (not seen running)
        lda $04E5                       ; 360B  (not seen running)
        ora #$80                        ; 360E  (not seen running)
        sta $04E5                       ; 3610  (not seen running)
        pla                             ; 3613  (not seen running)
L_3614:
        sta $04F0                       ; 3614
        sta $04EC                       ; 3617
        lda $04F8                       ; 361A
        clc                             ; 361D
        adc $05D0                       ; 361E
        bcc L_3628                      ; 3621
        ldy #$7F                        ; 3623
        sty $04F3                       ; 3625
L_3628:
        sta $04F8                       ; 3628
        sta $04F4                       ; 362B
        lda $0500                       ; 362E
        clc                             ; 3631
        adc $05D0                       ; 3632
        bcc L_3641                      ; 3635
        pha                             ; 3637
        lda $04F5                       ; 3638
        ora #$80                        ; 363B
        sta $04F5                       ; 363D
        pla                             ; 3640
L_3641:
        sta $0500                       ; 3641
        sta $04FC                       ; 3644
        lda $0548                       ; 3647
        clc                             ; 364A
        adc $05D0                       ; 364B
        sta $0548                       ; 364E
        bcc L_3658                      ; 3651
        lda #$40                        ; 3653  (not seen running)
        jsr L_1C9A                      ; 3655  (not seen running)
L_3658:
        lda $0550                       ; 3658
        clc                             ; 365B
        adc $05D0                       ; 365C
        sta $0550                       ; 365F
        bcc L_3669                      ; 3662
        lda #$48                        ; 3664  (not seen running)
        jsr L_1C9A                      ; 3666  (not seen running)
L_3669:
        lda $0508                       ; 3669
        clc                             ; 366C
        adc $05D0                       ; 366D
        bcc L_3687                      ; 3670
        lda $0502                       ; 3672
        cmp $05DE                       ; 3675
        bne L_3682                      ; 3678
        sta $034A                       ; 367A  (not seen running)
        lda #$FF                        ; 367D  (not seen running)
        jmp L_3687                      ; 367F  (not seen running)
L_3682:
        lda #$00                        ; 3682
        jsr L_1C9A                      ; 3684
L_3687:
        sta $0508                       ; 3687
        lda $0510                       ; 368A
        clc                             ; 368D
        adc $05D0                       ; 368E
        bcc L_36A8                      ; 3691
        lda $050A                       ; 3693  (not seen running)
        cmp $05DE                       ; 3696  (not seen running)
        bne L_36A3                      ; 3699  (not seen running)
        sta $034A                       ; 369B  (not seen running)
        lda #$FF                        ; 369E  (not seen running)
        jmp L_36A8                      ; 36A0  (not seen running)
L_36A3:
        lda #$08                        ; 36A3  (not seen running)
        jsr L_1C9A                      ; 36A5  (not seen running)
L_36A8:
        sta $0510                       ; 36A8
        lda $0518                       ; 36AB
        clc                             ; 36AE
        adc $05D0                       ; 36AF
        bcc L_36C9                      ; 36B2
        lda $0512                       ; 36B4  (not seen running)
        cmp $05DE                       ; 36B7  (not seen running)
        bne L_36C4                      ; 36BA  (not seen running)
        sta $034A                       ; 36BC  (not seen running)
        lda #$FF                        ; 36BF  (not seen running)
        jmp L_36C9                      ; 36C1  (not seen running)
L_36C4:
        lda #$10                        ; 36C4  (not seen running)
        jsr L_1C9A                      ; 36C6  (not seen running)
L_36C9:
        sta $0518                       ; 36C9
        lda $0520                       ; 36CC
        clc                             ; 36CF
        adc $05D0                       ; 36D0
        bcc L_36EA                      ; 36D3
        lda $051A                       ; 36D5  (not seen running)
        cmp $05DE                       ; 36D8  (not seen running)
        bne L_36E5                      ; 36DB  (not seen running)
        sta $034A                       ; 36DD  (not seen running)
        lda #$FF                        ; 36E0  (not seen running)
        jmp L_36EA                      ; 36E2  (not seen running)
L_36E5:
        lda #$18                        ; 36E5  (not seen running)
        jsr L_1C9A                      ; 36E7  (not seen running)
L_36EA:
        sta $0520                       ; 36EA
        lda $0528                       ; 36ED
        clc                             ; 36F0
        adc $05D0                       ; 36F1
        bcc L_370B                      ; 36F4
        lda $0522                       ; 36F6
        cmp $05DE                       ; 36F9
        bne L_3706                      ; 36FC
        sta $034A                       ; 36FE  (not seen running)
        lda #$FF                        ; 3701  (not seen running)
        jmp L_370B                      ; 3703  (not seen running)
L_3706:
        lda #$20                        ; 3706
        jsr L_1C9A                      ; 3708
L_370B:
        sta $0528                       ; 370B
        lda $0530                       ; 370E
        clc                             ; 3711
        adc $05D0                       ; 3712
        bcc L_372C                      ; 3715
        lda $052A                       ; 3717
        cmp $05DE                       ; 371A
        bne L_3727                      ; 371D
        sta $034A                       ; 371F  (not seen running)
        lda #$FF                        ; 3722  (not seen running)
        jmp L_372C                      ; 3724  (not seen running)
L_3727:
        lda #$28                        ; 3727
        jsr L_1C9A                      ; 3729
L_372C:
        sta $0530                       ; 372C
        lda $0538                       ; 372F
        clc                             ; 3732
        adc $05D0                       ; 3733
        bcc L_374D                      ; 3736
        lda $0532                       ; 3738
        cmp $05DE                       ; 373B
        bne L_3748                      ; 373E
        sta $034A                       ; 3740  (not seen running)
        lda #$FF                        ; 3743  (not seen running)
        jmp L_374D                      ; 3745  (not seen running)
L_3748:
        lda #$30                        ; 3748
        jsr L_1C9A                      ; 374A
L_374D:
        sta $0538                       ; 374D
        lda $0540                       ; 3750
        clc                             ; 3753
        adc $05D0                       ; 3754
        bcc L_376E                      ; 3757
        lda $053A                       ; 3759
        cmp $05DE                       ; 375C
        bne L_3769                      ; 375F
        sta $034A                       ; 3761  (not seen running)
        lda #$FF                        ; 3764  (not seen running)
        jmp L_376E                      ; 3766  (not seen running)
L_3769:
        lda #$38                        ; 3769
        jsr L_1C9A                      ; 376B
L_376E:
        sta $0540                       ; 376E
L_3771:
        lda $05CE                       ; 3771
        bpl L_3779                      ; 3774
        jmp L_3793                      ; 3776  (not seen running)
L_3779:
        lda $05CE                       ; 3779
        sta $90                         ; 377C
        lda $034F                       ; 377E
        sec                             ; 3781
        sbc $05CE                       ; 3782
        sta $034F                       ; 3785
        bcs L_378D                      ; 3788
        dec $0350                       ; 378A  (not seen running)
L_378D:
        jsr L_37AD                      ; 378D
        jmp L_37AC                      ; 3790
L_3793:
        lda #$00                        ; 3793  (not seen running)
        sec                             ; 3795  (not seen running)
        sbc $05CE                       ; 3796  (not seen running)
        sta $90                         ; 3799  (not seen running)
        lda $034F                       ; 379B  (not seen running)
        clc                             ; 379E  (not seen running)
        adc $90                         ; 379F  (not seen running)
        sta $034F                       ; 37A1  (not seen running)
        bcc L_37A9                      ; 37A4  (not seen running)
        inc $0350                       ; 37A6  (not seen running)
L_37A9:
        jsr L_3AD9                      ; 37A9  (not seen running)
L_37AC:
        rts                             ; 37AC
L_37AD:
        lda $0481                       ; 37AD
        beq L_37D6                      ; 37B0
        ldx #$00                        ; 37B2  (not seen running)
L_37B4:
        lda $0502,x                     ; 37B4  (not seen running)
        cmp #$09                        ; 37B7  (not seen running)
        bne L_37CC                      ; 37B9  (not seen running)
        lda $0504,x                     ; 37BB  (not seen running)
        clc                             ; 37BE  (not seen running)
        adc $90                         ; 37BF  (not seen running)
        sta $0504,x                     ; 37C1  (not seen running)
        lda $0505,x                     ; 37C4  (not seen running)
        adc #$00                        ; 37C7  (not seen running)
        sta $0505,x                     ; 37C9  (not seen running)
L_37CC:
        txa                             ; 37CC  (not seen running)
        clc                             ; 37CD  (not seen running)
        adc #$08                        ; 37CE  (not seen running)
        tax                             ; 37D0  (not seen running)
        cpx #$40                        ; 37D1  (not seen running)
        bcc L_37B4                      ; 37D3  (not seen running)
        rts                             ; 37D5  (not seen running)
L_37D6:
        lda $0483                       ; 37D6
        cmp #$7F                        ; 37D9
        beq L_37EE                      ; 37DB
        lda $0482                       ; 37DD
        clc                             ; 37E0
        adc $90                         ; 37E1
        sta $0482                       ; 37E3
        lda $0483                       ; 37E6
        adc #$00                        ; 37E9
        sta $0483                       ; 37EB
L_37EE:
        lda $0486                       ; 37EE
        clc                             ; 37F1
        adc $90                         ; 37F2
        sta $0486                       ; 37F4
        lda $0487                       ; 37F7
        adc #$00                        ; 37FA
        sta $0487                       ; 37FC
        lda $048A                       ; 37FF
        clc                             ; 3802
        adc $90                         ; 3803
        sta $048A                       ; 3805
        lda $048B                       ; 3808
        adc #$00                        ; 380B
        sta $048B                       ; 380D
        lda $048E                       ; 3810
        clc                             ; 3813
        adc $90                         ; 3814
        sta $048E                       ; 3816
        lda $048F                       ; 3819
        adc #$00                        ; 381C
        sta $048F                       ; 381E
        lda $0493                       ; 3821
        cmp #$7F                        ; 3824
        beq L_3839                      ; 3826
        lda $0492                       ; 3828
        clc                             ; 382B
        adc $90                         ; 382C
        sta $0492                       ; 382E
        lda $0493                       ; 3831
        adc #$00                        ; 3834
        sta $0493                       ; 3836
L_3839:
        lda $0496                       ; 3839
        clc                             ; 383C
        adc $90                         ; 383D
        sta $0496                       ; 383F
        lda $0497                       ; 3842
        adc #$00                        ; 3845
        sta $0497                       ; 3847
        lda $049A                       ; 384A
        clc                             ; 384D
        adc $90                         ; 384E
        sta $049A                       ; 3850
        lda $049B                       ; 3853
        adc #$00                        ; 3856
        sta $049B                       ; 3858
        lda $049E                       ; 385B
        clc                             ; 385E
        adc $90                         ; 385F
        sta $049E                       ; 3861
        lda $049F                       ; 3864
        adc #$00                        ; 3867
        sta $049F                       ; 3869
        lda $04A3                       ; 386C
        cmp #$7F                        ; 386F
        beq L_3884                      ; 3871
        lda $04A2                       ; 3873
        clc                             ; 3876
        adc $90                         ; 3877
        sta $04A2                       ; 3879
        lda $04A3                       ; 387C
        adc #$00                        ; 387F
        sta $04A3                       ; 3881
L_3884:
        lda $04A6                       ; 3884
        clc                             ; 3887
        adc $90                         ; 3888
        sta $04A6                       ; 388A
        lda $04A7                       ; 388D
        adc #$00                        ; 3890
        sta $04A7                       ; 3892
        lda $04AA                       ; 3895
        clc                             ; 3898
        adc $90                         ; 3899
        sta $04AA                       ; 389B
        lda $04AB                       ; 389E
        adc #$00                        ; 38A1
        sta $04AB                       ; 38A3
        lda $04AE                       ; 38A6
        clc                             ; 38A9
        adc $90                         ; 38AA
        sta $04AE                       ; 38AC
        lda $04AF                       ; 38AF
        adc #$00                        ; 38B2
        sta $04AF                       ; 38B4
        lda $04B3                       ; 38B7
        cmp #$7F                        ; 38BA
        beq L_38CF                      ; 38BC
        lda $04B2                       ; 38BE
        clc                             ; 38C1
        adc $90                         ; 38C2
        sta $04B2                       ; 38C4
        lda $04B3                       ; 38C7
        adc #$00                        ; 38CA
        sta $04B3                       ; 38CC
L_38CF:
        lda $04B6                       ; 38CF
        clc                             ; 38D2
        adc $90                         ; 38D3
        sta $04B6                       ; 38D5
        lda $04B7                       ; 38D8
        adc #$00                        ; 38DB
        sta $04B7                       ; 38DD
        lda $04BA                       ; 38E0
        clc                             ; 38E3
        adc $90                         ; 38E4
        sta $04BA                       ; 38E6
        lda $04BB                       ; 38E9
        adc #$00                        ; 38EC
        sta $04BB                       ; 38EE
        lda $04BE                       ; 38F1
        clc                             ; 38F4
        adc $90                         ; 38F5
        sta $04BE                       ; 38F7
        lda $04BF                       ; 38FA
        adc #$00                        ; 38FD
        sta $04BF                       ; 38FF
        lda $04C3                       ; 3902
        cmp #$7F                        ; 3905
        beq L_391A                      ; 3907
        lda $04C2                       ; 3909
        clc                             ; 390C
        adc $90                         ; 390D
        sta $04C2                       ; 390F
        lda $04C3                       ; 3912
        adc #$00                        ; 3915
        sta $04C3                       ; 3917
L_391A:
        lda $04C6                       ; 391A
        clc                             ; 391D
        adc $90                         ; 391E
        sta $04C6                       ; 3920
        lda $04C7                       ; 3923
        adc #$00                        ; 3926
        sta $04C7                       ; 3928
        lda $04CA                       ; 392B
        clc                             ; 392E
        adc $90                         ; 392F
        sta $04CA                       ; 3931
        lda $04CB                       ; 3934
        adc #$00                        ; 3937
        sta $04CB                       ; 3939
        lda $04CE                       ; 393C
        clc                             ; 393F
        adc $90                         ; 3940
        sta $04CE                       ; 3942
        lda $04CF                       ; 3945
        adc #$00                        ; 3948
        sta $04CF                       ; 394A
        lda $04D3                       ; 394D
        cmp #$7F                        ; 3950
        beq L_3965                      ; 3952
        lda $04D2                       ; 3954
        clc                             ; 3957
        adc $90                         ; 3958
        sta $04D2                       ; 395A
        lda $04D3                       ; 395D
        adc #$00                        ; 3960
        sta $04D3                       ; 3962
L_3965:
        lda $04D6                       ; 3965
        clc                             ; 3968
        adc $90                         ; 3969
        sta $04D6                       ; 396B
        lda $04D7                       ; 396E
        adc #$00                        ; 3971
        sta $04D7                       ; 3973
        lda $04DA                       ; 3976
        clc                             ; 3979
        adc $90                         ; 397A
        sta $04DA                       ; 397C
        lda $04DB                       ; 397F
        adc #$00                        ; 3982
        sta $04DB                       ; 3984
        lda $04DE                       ; 3987
        clc                             ; 398A
        adc $90                         ; 398B
        sta $04DE                       ; 398D
        lda $04DF                       ; 3990
        adc #$00                        ; 3993
        sta $04DF                       ; 3995
        lda $04E3                       ; 3998
        cmp #$7F                        ; 399B
        beq L_39B0                      ; 399D
        lda $04E2                       ; 399F
        clc                             ; 39A2
        adc $90                         ; 39A3
        sta $04E2                       ; 39A5
        lda $04E3                       ; 39A8
        adc #$00                        ; 39AB
        sta $04E3                       ; 39AD
L_39B0:
        lda $04E6                       ; 39B0
        clc                             ; 39B3
        adc $90                         ; 39B4
        sta $04E6                       ; 39B6
        lda $04E7                       ; 39B9
        adc #$00                        ; 39BC
        sta $04E7                       ; 39BE
        lda $04EA                       ; 39C1
        clc                             ; 39C4
        adc $90                         ; 39C5
        sta $04EA                       ; 39C7
        lda $04EB                       ; 39CA
        adc #$00                        ; 39CD
        sta $04EB                       ; 39CF
        lda $04EE                       ; 39D2
        clc                             ; 39D5
        adc $90                         ; 39D6
        sta $04EE                       ; 39D8
        lda $04EF                       ; 39DB
        adc #$00                        ; 39DE
        sta $04EF                       ; 39E0
        lda $04F3                       ; 39E3
        cmp #$7F                        ; 39E6
        beq L_39FB                      ; 39E8
        lda $04F2                       ; 39EA  (not seen running)
        clc                             ; 39ED  (not seen running)
        adc $90                         ; 39EE  (not seen running)
        sta $04F2                       ; 39F0  (not seen running)
        lda $04F3                       ; 39F3  (not seen running)
        adc #$00                        ; 39F6  (not seen running)
        sta $04F3                       ; 39F8  (not seen running)
L_39FB:
        lda $04F6                       ; 39FB
        clc                             ; 39FE
        adc $90                         ; 39FF
        sta $04F6                       ; 3A01
        lda $04F7                       ; 3A04
        adc #$00                        ; 3A07
        sta $04F7                       ; 3A09
        lda $04FA                       ; 3A0C
        clc                             ; 3A0F
        adc $90                         ; 3A10
        sta $04FA                       ; 3A12
        lda $04FB                       ; 3A15
        adc #$00                        ; 3A18
        sta $04FB                       ; 3A1A
        lda $04FE                       ; 3A1D
        clc                             ; 3A20
        adc $90                         ; 3A21
        sta $04FE                       ; 3A23
        lda $04FF                       ; 3A26
        adc #$00                        ; 3A29
        sta $04FF                       ; 3A2B
        lda $0544                       ; 3A2E
        clc                             ; 3A31
        adc $90                         ; 3A32
        sta $0544                       ; 3A34
        lda $0545                       ; 3A37
        adc #$00                        ; 3A3A
        sta $0545                       ; 3A3C
        lda $054C                       ; 3A3F
        clc                             ; 3A42
        adc $90                         ; 3A43
        sta $054C                       ; 3A45
        lda $054D                       ; 3A48
        adc #$00                        ; 3A4B
        sta $054D                       ; 3A4D
        lda $0504                       ; 3A50
        clc                             ; 3A53
        adc $90                         ; 3A54
        sta $0504                       ; 3A56
        lda $0505                       ; 3A59
        adc #$00                        ; 3A5C
        sta $0505                       ; 3A5E
        lda $050C                       ; 3A61
        clc                             ; 3A64
        adc $90                         ; 3A65
        sta $050C                       ; 3A67
        lda $050D                       ; 3A6A
        adc #$00                        ; 3A6D
        sta $050D                       ; 3A6F
        lda $0514                       ; 3A72
        clc                             ; 3A75
        adc $90                         ; 3A76
        sta $0514                       ; 3A78
        lda $0515                       ; 3A7B
        adc #$00                        ; 3A7E
        sta $0515                       ; 3A80
        lda $051C                       ; 3A83
        clc                             ; 3A86
        adc $90                         ; 3A87
        sta $051C                       ; 3A89
        lda $051D                       ; 3A8C
        adc #$00                        ; 3A8F
        sta $051D                       ; 3A91
        lda $0524                       ; 3A94
        clc                             ; 3A97
        adc $90                         ; 3A98
        sta $0524                       ; 3A9A
        lda $0525                       ; 3A9D
        adc #$00                        ; 3AA0
        sta $0525                       ; 3AA2
        lda $052C                       ; 3AA5
        clc                             ; 3AA8
        adc $90                         ; 3AA9
        sta $052C                       ; 3AAB
        lda $052D                       ; 3AAE
        adc #$00                        ; 3AB1
        sta $052D                       ; 3AB3
        lda $0534                       ; 3AB6
        clc                             ; 3AB9
        adc $90                         ; 3ABA
        sta $0534                       ; 3ABC
        lda $0535                       ; 3ABF
        adc #$00                        ; 3AC2
        sta $0535                       ; 3AC4
        lda $053C                       ; 3AC7
        clc                             ; 3ACA
        adc $90                         ; 3ACB
        sta $053C                       ; 3ACD
        lda $053D                       ; 3AD0
        adc #$00                        ; 3AD3
        sta $053D                       ; 3AD5
        rts                             ; 3AD8
L_3AD9:
        lda $0481                       ; 3AD9  (not seen running)
        beq L_3B02                      ; 3ADC  (not seen running)
        ldx #$00                        ; 3ADE  (not seen running)
L_3AE0:
        lda $0502,x                     ; 3AE0  (not seen running)
        cmp #$09                        ; 3AE3  (not seen running)
        bne L_3AF8                      ; 3AE5  (not seen running)
        lda $0504,x                     ; 3AE7  (not seen running)
        sec                             ; 3AEA  (not seen running)
        sbc $90                         ; 3AEB  (not seen running)
        sta $0504,x                     ; 3AED  (not seen running)
        lda $0505,x                     ; 3AF0  (not seen running)
        sbc #$00                        ; 3AF3  (not seen running)
        sta $0505,x                     ; 3AF5  (not seen running)
L_3AF8:
        txa                             ; 3AF8  (not seen running)
        clc                             ; 3AF9  (not seen running)
        adc #$08                        ; 3AFA  (not seen running)
        tax                             ; 3AFC  (not seen running)
        cpx #$40                        ; 3AFD  (not seen running)
        bcc L_3AE0                      ; 3AFF  (not seen running)
        rts                             ; 3B01  (not seen running)
L_3B02:
        lda $0483                       ; 3B02  (not seen running)
        cmp #$7F                        ; 3B05  (not seen running)
        beq L_3B1A                      ; 3B07  (not seen running)
        lda $0482                       ; 3B09  (not seen running)
        sec                             ; 3B0C  (not seen running)
        sbc $90                         ; 3B0D  (not seen running)
        sta $0482                       ; 3B0F  (not seen running)
        lda $0483                       ; 3B12  (not seen running)
        sbc #$00                        ; 3B15  (not seen running)
        sta $0483                       ; 3B17  (not seen running)
L_3B1A:
        lda $0486                       ; 3B1A  (not seen running)
        sec                             ; 3B1D  (not seen running)
        sbc $90                         ; 3B1E  (not seen running)
        sta $0486                       ; 3B20  (not seen running)
        lda $0487                       ; 3B23  (not seen running)
        sbc #$00                        ; 3B26  (not seen running)
        sta $0487                       ; 3B28  (not seen running)
        lda $048A                       ; 3B2B  (not seen running)
        sec                             ; 3B2E  (not seen running)
        sbc $90                         ; 3B2F  (not seen running)
        sta $048A                       ; 3B31  (not seen running)
        lda $048B                       ; 3B34  (not seen running)
        sbc #$00                        ; 3B37  (not seen running)
        sta $048B                       ; 3B39  (not seen running)
        lda $048E                       ; 3B3C  (not seen running)
        sec                             ; 3B3F  (not seen running)
        sbc $90                         ; 3B40  (not seen running)
        sta $048E                       ; 3B42  (not seen running)
        lda $048F                       ; 3B45  (not seen running)
        sbc #$00                        ; 3B48  (not seen running)
        sta $048F                       ; 3B4A  (not seen running)
        lda $0493                       ; 3B4D  (not seen running)
        cmp #$7F                        ; 3B50  (not seen running)
        beq L_3B65                      ; 3B52  (not seen running)
        lda $0492                       ; 3B54  (not seen running)
        sec                             ; 3B57  (not seen running)
        sbc $90                         ; 3B58  (not seen running)
        sta $0492                       ; 3B5A  (not seen running)
        lda $0493                       ; 3B5D  (not seen running)
        sbc #$00                        ; 3B60  (not seen running)
        sta $0493                       ; 3B62  (not seen running)
L_3B65:
        lda $0496                       ; 3B65  (not seen running)
        sec                             ; 3B68  (not seen running)
        sbc $90                         ; 3B69  (not seen running)
        sta $0496                       ; 3B6B  (not seen running)
        lda $0497                       ; 3B6E  (not seen running)
        sbc #$00                        ; 3B71  (not seen running)
        sta $0497                       ; 3B73  (not seen running)
        lda $049A                       ; 3B76  (not seen running)
        sec                             ; 3B79  (not seen running)
        sbc $90                         ; 3B7A  (not seen running)
        sta $049A                       ; 3B7C  (not seen running)
        lda $049B                       ; 3B7F  (not seen running)
        sbc #$00                        ; 3B82  (not seen running)
        sta $049B                       ; 3B84  (not seen running)
        lda $049E                       ; 3B87  (not seen running)
        sec                             ; 3B8A  (not seen running)
        sbc $90                         ; 3B8B  (not seen running)
        sta $049E                       ; 3B8D  (not seen running)
        lda $049F                       ; 3B90  (not seen running)
        sbc #$00                        ; 3B93  (not seen running)
        sta $049F                       ; 3B95  (not seen running)
        lda $04A3                       ; 3B98  (not seen running)
        cmp #$7F                        ; 3B9B  (not seen running)
        beq L_3BB0                      ; 3B9D  (not seen running)
        lda $04A2                       ; 3B9F  (not seen running)
        sec                             ; 3BA2  (not seen running)
        sbc $90                         ; 3BA3  (not seen running)
        sta $04A2                       ; 3BA5  (not seen running)
        lda $04A3                       ; 3BA8  (not seen running)
        sbc #$00                        ; 3BAB  (not seen running)
        sta $04A3                       ; 3BAD  (not seen running)
L_3BB0:
        lda $04A6                       ; 3BB0  (not seen running)
        sec                             ; 3BB3  (not seen running)
        sbc $90                         ; 3BB4  (not seen running)
        sta $04A6                       ; 3BB6  (not seen running)
        lda $04A7                       ; 3BB9  (not seen running)
        sbc #$00                        ; 3BBC  (not seen running)
        sta $04A7                       ; 3BBE  (not seen running)
        lda $04AA                       ; 3BC1  (not seen running)
        sec                             ; 3BC4  (not seen running)
        sbc $90                         ; 3BC5  (not seen running)
        sta $04AA                       ; 3BC7  (not seen running)
        lda $04AB                       ; 3BCA  (not seen running)
        sbc #$00                        ; 3BCD  (not seen running)
        sta $04AB                       ; 3BCF  (not seen running)
        lda $04AE                       ; 3BD2  (not seen running)
        sec                             ; 3BD5  (not seen running)
        sbc $90                         ; 3BD6  (not seen running)
        sta $04AE                       ; 3BD8  (not seen running)
        lda $04AF                       ; 3BDB  (not seen running)
        sbc #$00                        ; 3BDE  (not seen running)
        sta $04AF                       ; 3BE0  (not seen running)
        lda $04B3                       ; 3BE3  (not seen running)
        cmp #$7F                        ; 3BE6  (not seen running)
        beq L_3BFB                      ; 3BE8  (not seen running)
        lda $04B2                       ; 3BEA  (not seen running)
        sec                             ; 3BED  (not seen running)
        sbc $90                         ; 3BEE  (not seen running)
        sta $04B2                       ; 3BF0  (not seen running)
        lda $04B3                       ; 3BF3  (not seen running)
        sbc #$00                        ; 3BF6  (not seen running)
        sta $04B3                       ; 3BF8  (not seen running)
L_3BFB:
        lda $04B6                       ; 3BFB  (not seen running)
        sec                             ; 3BFE  (not seen running)
        sbc $90                         ; 3BFF  (not seen running)
        sta $04B6                       ; 3C01  (not seen running)
        lda $04B7                       ; 3C04  (not seen running)
        sbc #$00                        ; 3C07  (not seen running)
        sta $04B7                       ; 3C09  (not seen running)
        lda $04BA                       ; 3C0C  (not seen running)
        sec                             ; 3C0F  (not seen running)
        sbc $90                         ; 3C10  (not seen running)
        sta $04BA                       ; 3C12  (not seen running)
        lda $04BB                       ; 3C15  (not seen running)
        sbc #$00                        ; 3C18  (not seen running)
        sta $04BB                       ; 3C1A  (not seen running)
        lda $04BE                       ; 3C1D  (not seen running)
        sec                             ; 3C20  (not seen running)
        sbc $90                         ; 3C21  (not seen running)
        sta $04BE                       ; 3C23  (not seen running)
        lda $04BF                       ; 3C26  (not seen running)
        sbc #$00                        ; 3C29  (not seen running)
        sta $04BF                       ; 3C2B  (not seen running)
        lda $04C3                       ; 3C2E  (not seen running)
        cmp #$7F                        ; 3C31  (not seen running)
        beq L_3C46                      ; 3C33  (not seen running)
        lda $04C2                       ; 3C35  (not seen running)
        sec                             ; 3C38  (not seen running)
        sbc $90                         ; 3C39  (not seen running)
        sta $04C2                       ; 3C3B  (not seen running)
        lda $04C3                       ; 3C3E  (not seen running)
        sbc #$00                        ; 3C41  (not seen running)
        sta $04C3                       ; 3C43  (not seen running)
L_3C46:
        lda $04C6                       ; 3C46  (not seen running)
        sec                             ; 3C49  (not seen running)
        sbc $90                         ; 3C4A  (not seen running)
        sta $04C6                       ; 3C4C  (not seen running)
        lda $04C7                       ; 3C4F  (not seen running)
        sbc #$00                        ; 3C52  (not seen running)
        sta $04C7                       ; 3C54  (not seen running)
        lda $04CA                       ; 3C57  (not seen running)
        sec                             ; 3C5A  (not seen running)
        sbc $90                         ; 3C5B  (not seen running)
        sta $04CA                       ; 3C5D  (not seen running)
        lda $04CB                       ; 3C60  (not seen running)
        sbc #$00                        ; 3C63  (not seen running)
        sta $04CB                       ; 3C65  (not seen running)
        lda $04CE                       ; 3C68  (not seen running)
        sec                             ; 3C6B  (not seen running)
        sbc $90                         ; 3C6C  (not seen running)
        sta $04CE                       ; 3C6E  (not seen running)
        lda $04CF                       ; 3C71  (not seen running)
        sbc #$00                        ; 3C74  (not seen running)
        sta $04CF                       ; 3C76  (not seen running)
        lda $04D3                       ; 3C79  (not seen running)
        cmp #$7F                        ; 3C7C  (not seen running)
        beq L_3C91                      ; 3C7E  (not seen running)
        lda $04D2                       ; 3C80  (not seen running)
        sec                             ; 3C83  (not seen running)
        sbc $90                         ; 3C84  (not seen running)
        sta $04D2                       ; 3C86  (not seen running)
        lda $04D3                       ; 3C89  (not seen running)
        sbc #$00                        ; 3C8C  (not seen running)
        sta $04D3                       ; 3C8E  (not seen running)
L_3C91:
        lda $04D6                       ; 3C91  (not seen running)
        sec                             ; 3C94  (not seen running)
        sbc $90                         ; 3C95  (not seen running)
        sta $04D6                       ; 3C97  (not seen running)
        lda $04D7                       ; 3C9A  (not seen running)
        sbc #$00                        ; 3C9D  (not seen running)
        sta $04D7                       ; 3C9F  (not seen running)
        lda $04DA                       ; 3CA2  (not seen running)
        sec                             ; 3CA5  (not seen running)
        sbc $90                         ; 3CA6  (not seen running)
        sta $04DA                       ; 3CA8  (not seen running)
        lda $04DB                       ; 3CAB  (not seen running)
        sbc #$00                        ; 3CAE  (not seen running)
        sta $04DB                       ; 3CB0  (not seen running)
        lda $04DE                       ; 3CB3  (not seen running)
        sec                             ; 3CB6  (not seen running)
        sbc $90                         ; 3CB7  (not seen running)
        sta $04DE                       ; 3CB9  (not seen running)
        lda $04DF                       ; 3CBC  (not seen running)
        sbc #$00                        ; 3CBF  (not seen running)
        sta $04DF                       ; 3CC1  (not seen running)
        lda $04E3                       ; 3CC4  (not seen running)
        cmp #$7F                        ; 3CC7  (not seen running)
        beq L_3CDC                      ; 3CC9  (not seen running)
        lda $04E2                       ; 3CCB  (not seen running)
        sec                             ; 3CCE  (not seen running)
        sbc $90                         ; 3CCF  (not seen running)
        sta $04E2                       ; 3CD1  (not seen running)
        lda $04E3                       ; 3CD4  (not seen running)
        sbc #$00                        ; 3CD7  (not seen running)
        sta $04E3                       ; 3CD9  (not seen running)
L_3CDC:
        lda $04E6                       ; 3CDC  (not seen running)
        sec                             ; 3CDF  (not seen running)
        sbc $90                         ; 3CE0  (not seen running)
        sta $04E6                       ; 3CE2  (not seen running)
        lda $04E7                       ; 3CE5  (not seen running)
        sbc #$00                        ; 3CE8  (not seen running)
        sta $04E7                       ; 3CEA  (not seen running)
        lda $04EA                       ; 3CED  (not seen running)
        sec                             ; 3CF0  (not seen running)
        sbc $90                         ; 3CF1  (not seen running)
        sta $04EA                       ; 3CF3  (not seen running)
        lda $04EB                       ; 3CF6  (not seen running)
        sbc #$00                        ; 3CF9  (not seen running)
        sta $04EB                       ; 3CFB  (not seen running)
        lda $04EE                       ; 3CFE  (not seen running)
        sec                             ; 3D01  (not seen running)
        sbc $90                         ; 3D02  (not seen running)
        sta $04EE                       ; 3D04  (not seen running)
        lda $04EF                       ; 3D07  (not seen running)
        sbc #$00                        ; 3D0A  (not seen running)
        sta $04EF                       ; 3D0C  (not seen running)
        lda $04F3                       ; 3D0F  (not seen running)
        cmp #$7F                        ; 3D12  (not seen running)
        beq L_3D27                      ; 3D14  (not seen running)
        lda $04F2                       ; 3D16  (not seen running)
        sec                             ; 3D19  (not seen running)
        sbc $90                         ; 3D1A  (not seen running)
        sta $04F2                       ; 3D1C  (not seen running)
        lda $04F3                       ; 3D1F  (not seen running)
        sbc #$00                        ; 3D22  (not seen running)
        sta $04F3                       ; 3D24  (not seen running)
L_3D27:
        lda $04F6                       ; 3D27  (not seen running)
        sec                             ; 3D2A  (not seen running)
        sbc $90                         ; 3D2B  (not seen running)
        sta $04F6                       ; 3D2D  (not seen running)
        lda $04F7                       ; 3D30  (not seen running)
        sbc #$00                        ; 3D33  (not seen running)
        sta $04F7                       ; 3D35  (not seen running)
        lda $04FA                       ; 3D38  (not seen running)
        sec                             ; 3D3B  (not seen running)
        sbc $90                         ; 3D3C  (not seen running)
        sta $04FA                       ; 3D3E  (not seen running)
        lda $04FB                       ; 3D41  (not seen running)
        sbc #$00                        ; 3D44  (not seen running)
        sta $04FB                       ; 3D46  (not seen running)
        lda $04FE                       ; 3D49  (not seen running)
        sec                             ; 3D4C  (not seen running)
        sbc $90                         ; 3D4D  (not seen running)
        sta $04FE                       ; 3D4F  (not seen running)
        lda $04FF                       ; 3D52  (not seen running)
        sbc #$00                        ; 3D55  (not seen running)
        sta $04FF                       ; 3D57  (not seen running)
        lda $0544                       ; 3D5A  (not seen running)
        sec                             ; 3D5D  (not seen running)
        sbc $90                         ; 3D5E  (not seen running)
        sta $0544                       ; 3D60  (not seen running)
        lda $0545                       ; 3D63  (not seen running)
        sbc #$00                        ; 3D66  (not seen running)
        sta $0545                       ; 3D68  (not seen running)
        lda $054C                       ; 3D6B  (not seen running)
        sec                             ; 3D6E  (not seen running)
        sbc $90                         ; 3D6F  (not seen running)
        sta $054C                       ; 3D71  (not seen running)
        lda $054D                       ; 3D74  (not seen running)
        sbc #$00                        ; 3D77  (not seen running)
        sta $054D                       ; 3D79  (not seen running)
        lda $0504                       ; 3D7C  (not seen running)
        sec                             ; 3D7F  (not seen running)
        sbc $90                         ; 3D80  (not seen running)
        sta $0504                       ; 3D82  (not seen running)
        lda $0505                       ; 3D85  (not seen running)
        sbc #$00                        ; 3D88  (not seen running)
        sta $0505                       ; 3D8A  (not seen running)
        lda $050C                       ; 3D8D  (not seen running)
        sec                             ; 3D90  (not seen running)
        sbc $90                         ; 3D91  (not seen running)
        sta $050C                       ; 3D93  (not seen running)
        lda $050D                       ; 3D96  (not seen running)
        sbc #$00                        ; 3D99  (not seen running)
        sta $050D                       ; 3D9B  (not seen running)
        lda $0514                       ; 3D9E  (not seen running)
        sec                             ; 3DA1  (not seen running)
        sbc $90                         ; 3DA2  (not seen running)
        sta $0514                       ; 3DA4  (not seen running)
        lda $0515                       ; 3DA7  (not seen running)
        sbc #$00                        ; 3DAA  (not seen running)
        sta $0515                       ; 3DAC  (not seen running)
        lda $051C                       ; 3DAF  (not seen running)
        sec                             ; 3DB2  (not seen running)
        sbc $90                         ; 3DB3  (not seen running)
        sta $051C                       ; 3DB5  (not seen running)
        lda $051D                       ; 3DB8  (not seen running)
        sbc #$00                        ; 3DBB  (not seen running)
        sta $051D                       ; 3DBD  (not seen running)
        lda $0524                       ; 3DC0  (not seen running)
        sec                             ; 3DC3  (not seen running)
        sbc $90                         ; 3DC4  (not seen running)
        sta $0524                       ; 3DC6  (not seen running)
        lda $0525                       ; 3DC9  (not seen running)
        sbc #$00                        ; 3DCC  (not seen running)
        sta $0525                       ; 3DCE  (not seen running)
        lda $052C                       ; 3DD1  (not seen running)
        sec                             ; 3DD4  (not seen running)
        sbc $90                         ; 3DD5  (not seen running)
        sta $052C                       ; 3DD7  (not seen running)
        lda $052D                       ; 3DDA  (not seen running)
        sbc #$00                        ; 3DDD  (not seen running)
        sta $052D                       ; 3DDF  (not seen running)
        lda $0534                       ; 3DE2  (not seen running)
        sec                             ; 3DE5  (not seen running)
        sbc $90                         ; 3DE6  (not seen running)
        sta $0534                       ; 3DE8  (not seen running)
        lda $0535                       ; 3DEB  (not seen running)
        sbc #$00                        ; 3DEE  (not seen running)
        sta $0535                       ; 3DF0  (not seen running)
        lda $053C                       ; 3DF3  (not seen running)
        sec                             ; 3DF6  (not seen running)
        sbc $90                         ; 3DF7  (not seen running)
        sta $053C                       ; 3DF9  (not seen running)
        lda $053D                       ; 3DFC  (not seen running)
        sbc #$00                        ; 3DFF  (not seen running)
        sta $053D                       ; 3E01  (not seen running)
        rts                             ; 3E04  (not seen running)
L_3E05:
        and #$7F                        ; 3E05  (not seen running)
        cmp #$09                        ; 3E07  (not seen running)
        bne L_3E0E                      ; 3E09  (not seen running)
        jmp L_3F2D                      ; 3E0B  (not seen running)
L_3E0E:
        lda $0349                       ; 3E0E  (not seen running)
        bne L_3E19                      ; 3E11  (not seen running)
        jmp L_3EF9                      ; 3E13  (not seen running)
L_3E16:
        jmp L_3EB3                      ; 3E16  (not seen running)
L_3E19:
        bpl L_3E16                      ; 3E19  (not seen running)
        cmp #$FF                        ; 3E1B  (not seen running)
        beq L_3E46                      ; 3E1D  (not seen running)
        ldy $05D0                       ; 3E1F  (not seen running)
        lda $034D                       ; 3E22  (not seen running)
        sec                             ; 3E25  (not seen running)
        sbc D_3F25,y                    ; 3E26  (not seen running)
        sta $034D                       ; 3E29  (not seen running)
        lda $034E                       ; 3E2C  (not seen running)
        sbc #$00                        ; 3E2F  (not seen running)
        sta $034E                       ; 3E31  (not seen running)
        bcs L_3E43                      ; 3E34  (not seen running)
        cmp #$FF                        ; 3E36  (not seen running)
        bne L_3E43                      ; 3E38  (not seen running)
        dec $0349                       ; 3E3A  (not seen running)
        jsr L_AA95                      ; 3E3D  (not seen running)
        jmp L_349B                      ; 3E40  (not seen running)
L_3E43:
        jmp L_3EC8                      ; 3E43  (not seen running)
L_3E46:
        lda $034A                       ; 3E46  (not seen running)
        cmp #$13                        ; 3E49  (not seen running)
        bne L_3E7C                      ; 3E4B  (not seen running)
        lda #$00                        ; 3E4D  (not seen running)
        sta $05B8                       ; 3E4F  (not seen running)
        lda $05D0                       ; 3E52  (not seen running)
        cmp #$06                        ; 3E55  (not seen running)
        bcc L_3E79                      ; 3E57  (not seen running)
        lda #$A8                        ; 3E59  (not seen running)
        sta $034B                       ; 3E5B  (not seen running)
        sta $034D                       ; 3E5E  (not seen running)
        lda #$00                        ; 3E61  (not seen running)
        sta $034C                       ; 3E63  (not seen running)
        sta $034E                       ; 3E66  (not seen running)
        lda D_736E                      ; 3E69  (not seen running)
        sta $50                         ; 3E6C  (not seen running)
        lda D_73AE                      ; 3E6E  (not seen running)
        sta $51                         ; 3E71  (not seen running)
        lda #$FE                        ; 3E73  (not seen running)
        sta $0349                       ; 3E75  (not seen running)
        rts                             ; 3E78  (not seen running)
L_3E79:
        jmp L_3FA4                      ; 3E79  (not seen running)
L_3E7C:
        ldy $05D0                       ; 3E7C  (not seen running)
        cpy #$06                        ; 3E7F  (not seen running)
        bcc L_3E90                      ; 3E81  (not seen running)
        lda $034C                       ; 3E83  (not seen running)
        bne L_3E8F                      ; 3E86  (not seen running)
        lda $034B                       ; 3E88  (not seen running)
        cmp #$A0                        ; 3E8B  (not seen running)
        bcc L_3E90                      ; 3E8D  (not seen running)
L_3E8F:
        rts                             ; 3E8F  (not seen running)
L_3E90:
        lda $034B                       ; 3E90  (not seen running)
        sec                             ; 3E93  (not seen running)
        sbc #$08                        ; 3E94  (not seen running)
        sta $034B                       ; 3E96  (not seen running)
        lda $034C                       ; 3E99  (not seen running)
        sbc #$00                        ; 3E9C  (not seen running)
        sta $034C                       ; 3E9E  (not seen running)
        lda $034D                       ; 3EA1  (not seen running)
        sec                             ; 3EA4  (not seen running)
        sbc #$08                        ; 3EA5  (not seen running)
        sta $034D                       ; 3EA7  (not seen running)
        lda $034E                       ; 3EAA  (not seen running)
        sbc #$00                        ; 3EAD  (not seen running)
        sta $034E                       ; 3EAF  (not seen running)
        rts                             ; 3EB2  (not seen running)
L_3EB3:
        ldy $05D0                       ; 3EB3  (not seen running)
        lda $034D                       ; 3EB6  (not seen running)
        clc                             ; 3EB9  (not seen running)
        adc D_3F25,y                    ; 3EBA  (not seen running)
        sta $034D                       ; 3EBD  (not seen running)
        lda $034E                       ; 3EC0  (not seen running)
        adc #$00                        ; 3EC3  (not seen running)
        sta $034E                       ; 3EC5  (not seen running)
L_3EC8:
        ldy $05D0                       ; 3EC8  (not seen running)
        lda $034B                       ; 3ECB  (not seen running)
        clc                             ; 3ECE  (not seen running)
        adc D_3F25,y                    ; 3ECF  (not seen running)
        sta $034B                       ; 3ED2  (not seen running)
        lda $034C                       ; 3ED5  (not seen running)
        adc #$00                        ; 3ED8  (not seen running)
        sta $034C                       ; 3EDA  (not seen running)
        lda $05B8                       ; 3EDD  (not seen running)
        clc                             ; 3EE0  (not seen running)
        adc $05D0                       ; 3EE1  (not seen running)
        cmp #$22                        ; 3EE4  (not seen running)
        bcs L_3EEC                      ; 3EE6  (not seen running)
        sta $05B8                       ; 3EE8  (not seen running)
        rts                             ; 3EEB  (not seen running)
L_3EEC:
        lda #$FF                        ; 3EEC  (not seen running)
        sta $0349                       ; 3EEE  (not seen running)
        lda #$08                        ; 3EF1  (not seen running)
        sta $05E6                       ; 3EF3  (not seen running)
        jmp L_3482                      ; 3EF6  (not seen running)
L_3EF9:
        lda $0345                       ; 3EF9  (not seen running)
        bmi L_3F0E                      ; 3EFC  (not seen running)
        beq L_3F19                      ; 3EFE  (not seen running)
        cmp #$02                        ; 3F00  (not seen running)
        bcs L_3F22                      ; 3F02  (not seen running)
        lda $0344                       ; 3F04  (not seen running)
        cmp #$70                        ; 3F07  (not seen running)
        bcs L_3F22                      ; 3F09  (not seen running)
        jmp L_3F19                      ; 3F0B  (not seen running)
L_3F0E:
        cmp #$FF                        ; 3F0E  (not seen running)
        bcc L_3F22                      ; 3F10  (not seen running)
        lda $0344                       ; 3F12  (not seen running)
        cmp #$D8                        ; 3F15  (not seen running)
        bcc L_3F22                      ; 3F17  (not seen running)
L_3F19:
        inc $0349                       ; 3F19  (not seen running)
        lda #$00                        ; 3F1C  (not seen running)
        sta $05B8                       ; 3F1E  (not seen running)
        rts                             ; 3F21  (not seen running)
L_3F22:
        jmp L_3FA4                      ; 3F22  (not seen running)
D_3F25:
        .byte $00,$0B,$0F,$13,$17,$1B,$1F,$23  ; 3F25
L_3F2D:
        lda $034A                       ; 3F2D  (not seen running)
        bpl L_3F9D                      ; 3F30  (not seen running)
        lda $05D6                       ; 3F32  (not seen running)
        beq L_3F63                      ; 3F35  (not seen running)
        lda $05B8                       ; 3F37  (not seen running)
        cmp #$38                        ; 3F3A  (not seen running)
        bcs L_3F63                      ; 3F3C  (not seen running)
        lda $034B                       ; 3F3E  (not seen running)
        sec                             ; 3F41  (not seen running)
        sbc #$10                        ; 3F42  (not seen running)
        sta $034B                       ; 3F44  (not seen running)
        lda $034C                       ; 3F47  (not seen running)
        sbc #$00                        ; 3F4A  (not seen running)
        sta $034C                       ; 3F4C  (not seen running)
        lda $034D                       ; 3F4F  (not seen running)
        sec                             ; 3F52  (not seen running)
        sbc #$10                        ; 3F53  (not seen running)
        sta $034D                       ; 3F55  (not seen running)
        lda $034E                       ; 3F58  (not seen running)
        sbc #$00                        ; 3F5B  (not seen running)
        sta $034E                       ; 3F5D  (not seen running)
        jmp L_3F85                      ; 3F60  (not seen running)
L_3F63:
        lda $034B                       ; 3F63  (not seen running)
        clc                             ; 3F66  (not seen running)
        adc #$10                        ; 3F67  (not seen running)
        sta $034B                       ; 3F69  (not seen running)
        lda $034C                       ; 3F6C  (not seen running)
        adc #$00                        ; 3F6F  (not seen running)
        sta $034C                       ; 3F71  (not seen running)
        lda $034D                       ; 3F74  (not seen running)
        clc                             ; 3F77  (not seen running)
        adc #$10                        ; 3F78  (not seen running)
        sta $034D                       ; 3F7A  (not seen running)
        lda $034E                       ; 3F7D  (not seen running)
        adc #$00                        ; 3F80  (not seen running)
        sta $034E                       ; 3F82  (not seen running)
L_3F85:
        lda $034C                       ; 3F85  (not seen running)
        clc                             ; 3F88  (not seen running)
        ror a                           ; 3F89  (not seen running)
        ror a                           ; 3F8A  (not seen running)
        ror a                           ; 3F8B  (not seen running)
        ror a                           ; 3F8C  (not seen running)
        sta $05B8                       ; 3F8D  (not seen running)
        lda $034B                       ; 3F90  (not seen running)
        lsr a                           ; 3F93  (not seen running)
        lsr a                           ; 3F94  (not seen running)
        lsr a                           ; 3F95  (not seen running)
        ora $05B8                       ; 3F96  (not seen running)
        sta $05B8                       ; 3F99  (not seen running)
        rts                             ; 3F9C  (not seen running)
L_3F9D:
        lda $0343                       ; 3F9D  (not seen running)
        beq L_3FAD                      ; 3FA0  (not seen running)
        bpl L_3FAD                      ; 3FA2  (not seen running)
L_3FA4:
        jsr L_349B                      ; 3FA4  (not seen running)
        lda #$01                        ; 3FA7  (not seen running)
        sta $05D6                       ; 3FA9  (not seen running)
        rts                             ; 3FAC  (not seen running)
L_3FAD:
        lda $0343                       ; 3FAD  (not seen running)
        bne L_3FBC                      ; 3FB0  (not seen running)
        lda $0342                       ; 3FB2  (not seen running)
        cmp #$B8                        ; 3FB5  (not seen running)
        bcc L_3FA4                      ; 3FB7  (not seen running)
        jmp L_3FCA                      ; 3FB9  (not seen running)
L_3FBC:
        lda $0343                       ; 3FBC  (not seen running)
        cmp #$02                        ; 3FBF  (not seen running)
        bcs L_3FA4                      ; 3FC1  (not seen running)
        lda $0342                       ; 3FC3  (not seen running)
        cmp #$40                        ; 3FC6  (not seen running)
        bcs L_3FA4                      ; 3FC8  (not seen running)
L_3FCA:
        lda $034A                       ; 3FCA  (not seen running)
        ora #$80                        ; 3FCD  (not seen running)
        sta $034A                       ; 3FCF  (not seen running)
        lda #$00                        ; 3FD2  (not seen running)
        sta $05B8                       ; 3FD4  (not seen running)
        lda #$7C                        ; 3FD7  (not seen running)
        sta D_53E8                      ; 3FD9  (not seen running)
        lda #$29                        ; 3FDC  (not seen running)
        sta D_53E9                      ; 3FDE  (not seen running)
        lda $035A                       ; 3FE1  (not seen running)
        sta $047F                       ; 3FE4  (not seen running)
        lda $035B                       ; 3FE7  (not seen running)
        sta $0480                       ; 3FEA  (not seen running)
        lda $034F                       ; 3FED  (not seen running)
        sta $047D                       ; 3FF0  (not seen running)
        lda $0350                       ; 3FF3  (not seen running)
        sta $047E                       ; 3FF6  (not seen running)
        lda #$01                        ; 3FF9  (not seen running)
        sta $0481                       ; 3FFB  (not seen running)
        rts                             ; 3FFE  (not seen running)
D_3FFF:
        .byte $01,$00,$00,$40,$40,$F0,$D4,$D4,$54,$00,$00,$00,$E8,$02,$40,$40  ; 3FFF
        .byte $70,$7D,$75,$75,$55,$75,$75,$55,$55,$00,$00,$00,$00,$00,$00,$40  ; 400F
        .byte $90  ; 401F
D_4020:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4020
D_4028:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4028
D_4030:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4030
D_4038:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4038
D_4040:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4040
D_4048:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4048
D_4050:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4050
D_4058:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4058
D_4060:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4060
D_4068:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4068
D_4070:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4070
D_4078:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4078
D_4080:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4080
D_4088:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4088
D_4090:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4090
D_4098:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4098
D_40A0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 40A0
D_40A8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 40A8
D_40B0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 40B0
D_40B8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 40B8
D_40C0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 40C0
D_40C8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 40C8
D_40D0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 40D0
D_40D8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 40D8
D_40E0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 40E0
D_40E8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 40E8
D_40F0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 40F0
D_40F8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 40F8
D_4100:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4100
D_4108:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4108
D_4110:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4110
D_4118:
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$A0,$5A,$55,$A5,$6A,$A6,$AA  ; 4118
        .byte $00,$00,$80,$68,$56,$95,$69,$A6,$6A,$AA,$A5,$9A,$AA,$AA,$A0,$80  ; 4128
        .byte $AA,$99,$AA,$AA,$A0,$02,$28,$80,$9A,$AA,$AA,$80,$0A,$A0,$00,$00  ; 4138
        .byte $65,$AA,$AA,$00,$AA,$00,$00,$00,$74,$5C,$74,$5C,$70,$D0,$70,$D0  ; 4148
        .byte $A6,$AA,$AA,$02,$A0,$0A,$00,$00  ; 4158
D_4160:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4160
D_4168:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4168
D_4170:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4170
D_4178:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4178
D_4180:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4180
D_4188:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4188
D_4190:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4190
D_4198:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4198
D_41A0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 41A0
D_41A8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 41A8
D_41B0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 41B0
D_41B8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 41B8
D_41C0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 41C0
D_41C8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 41C8
D_41D0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 41D0
D_41D8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 41D8
D_41E0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 41E0
D_41E8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 41E8
D_41F0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 41F0
D_41F8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 41F8
D_4200:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4200
D_4208:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4208
D_4210:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4210
D_4218:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4218
D_4220:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4220
D_4228:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4228
D_4230:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4230
D_4238:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4238
D_4240:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4240
D_4248:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4248
D_4250:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4250
D_4258:
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$FC,$FE,$FE,$BE,$BE,$BE,$BE,$BE  ; 4258
        .byte $EA,$FF,$FE,$FF,$FF,$FF,$2A,$00,$AE,$BE,$AE,$FE,$FE,$FE,$AA,$00  ; 4268
        .byte $1D,$35,$1D,$35,$0D,$07,$0D,$07,$D7,$75,$D5,$75,$D5,$75,$D5,$35  ; 4278
        .byte $00,$01,$01,$01,$0F,$17,$17,$15,$00,$00,$00,$00,$00,$01,$01,$0D  ; 4288
        .byte $7D,$5D,$5D,$55,$5D,$5D,$55,$55  ; 4298
D_42A0:
        .byte $00,$00,$00,$00,$00,$00,$01,$02  ; 42A0
D_42A8:
        .byte $00,$00,$00,$00,$00,$00,$C0,$D4  ; 42A8
D_42B0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 42B0
D_42B8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 42B8
D_42C0:
        .byte $00,$00,$00,$00,$00,$01,$01,$01  ; 42C0
D_42C8:
        .byte $00,$00,$00,$E0,$F8,$FE,$7E,$FE  ; 42C8
D_42D0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 42D0
D_42D8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 42D8
D_42E0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 42E0
D_42E8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 42E8
D_42F0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 42F0
D_42F8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 42F8
D_4300:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4300
D_4308:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4308
D_4310:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4310
D_4318:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4318
D_4320:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4320
D_4328:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4328
D_4330:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4330
D_4338:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4338
D_4340:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4340
D_4348:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4348
D_4350:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4350
D_4358:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4358
D_4360:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4360
D_4368:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4368
D_4370:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4370
D_4378:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4378
D_4380:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4380
D_4388:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4388
D_4390:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4390
D_4398:
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$E7,$42,$42,$42,$42,$66,$3C,$00  ; 4398
        .byte $EE,$44,$44,$28,$10,$10,$38,$00,$00,$00,$00,$00,$00,$00,$60,$60  ; 43A8
        .byte $18,$18,$18,$18,$18,$18,$18,$18,$00,$00,$00,$FF,$FF,$00,$00,$00  ; 43B8
        .byte $00,$00,$00,$1F,$1F,$18,$18,$18,$00,$00,$00,$F8,$F8,$18,$18,$18  ; 43C8
        .byte $18,$18,$18,$1F,$1F,$00,$00,$00  ; 43D8
D_43E0:
        .byte $03,$02,$07,$04,$07,$0C,$0B,$0C  ; 43E0
D_43E8:
        .byte $6A,$F5,$3A,$CD,$36,$CD,$32,$CD  ; 43E8
D_43F0:
        .byte $80,$58,$AB,$55,$AA,$55,$AA,$55  ; 43F0
D_43F8:
        .byte $00,$00,$00,$50,$AB,$55,$AA,$55  ; 43F8
D_4400:
        .byte $01,$01,$01,$01,$00,$60,$AA,$55  ; 4400
D_4408:
        .byte $7E,$FE,$7E,$FE,$FE,$7E,$3E,$4E  ; 4408
D_4410:
        .byte $00,$00,$00,$00,$00,$01,$0F,$3D  ; 4410
D_4418:
        .byte $00,$00,$01,$05,$37,$DD,$77,$DD  ; 4418
D_4420:
        .byte $00,$38,$74,$E4,$42,$82,$81,$01  ; 4420
D_4428:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4428
D_4430:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4430
D_4438:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4438
D_4440:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4440
D_4448:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4448
D_4450:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4450
D_4458:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4458
D_4460:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4460
D_4468:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4468
D_4470:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4470
D_4478:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4478
D_4480:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4480
D_4488:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4488
D_4490:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4490
D_4498:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4498
D_44A0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 44A0
D_44A8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 44A8
D_44B0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 44B0
D_44B8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 44B8
D_44C0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 44C0
D_44C8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 44C8
D_44D0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 44D0
D_44D8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$0F,$D1,$F8,$90,$03,$4C,$B2,$44  ; 44D8
        .byte $A0,$01,$28,$69,$00,$91,$F6,$60,$A0,$10,$B1,$F8,$D0,$01,$60,$AA  ; 44E8
        .byte $A0,$11,$B1,$F8,$F0,$06,$38,$E9,$01,$91,$F8,$60,$A0,$13,$B1,$F8  ; 44F8
        .byte $F0,$06,$38,$E9,$01,$91,$F8,$60,$A0,$14,$B1,$F8,$88,$91,$F8,$18  ; 4508
        .byte $8A,$6A,$90,$1D,$49,$80,$AA,$A0  ; 4518
D_4520:
        .byte $13,$1C,$13,$2C,$33,$2C,$73,$4C  ; 4520
D_4528:
        .byte $33,$CC,$33,$CC,$33,$CC,$33,$CC  ; 4528
D_4530:
        .byte $AA,$D5,$6A,$F5,$3A,$DF,$37,$DD  ; 4530
D_4538:
        .byte $AA,$55,$AA,$55,$AA,$55,$7A,$DD  ; 4538
D_4540:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$F5  ; 4540
D_4548:
        .byte $AF,$57,$AB,$55,$AB,$55,$AA,$55  ; 4548
D_4550:
        .byte $77,$DD,$77,$DD,$77,$DD,$F7,$DD  ; 4550
D_4558:
        .byte $76,$DC,$74,$D8,$70,$E0,$60,$C0  ; 4558
D_4560:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4560
D_4568:
        .byte $80,$80,$40,$40,$20,$20,$10,$10  ; 4568
D_4570:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4570
D_4578:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4578
D_4580:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4580
D_4588:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4588
D_4590:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4590
D_4598:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4598
D_45A0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 45A0
D_45A8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 45A8
D_45B0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 45B0
D_45B8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 45B8
D_45C0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 45C0
D_45C8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 45C8
D_45D0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 45D0
D_45D8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 45D8
D_45E0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 45E0
D_45E8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 45E8
D_45F0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 45F0
D_45F8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 45F8
D_4600:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4600
D_4608:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4608
D_4610:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4610
D_4618:
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$FE,$48,$EE,$FE,$00,$D0,$03,$EE  ; 4618
        .byte $FF,$00,$B1,$FE,$48,$EE,$FE,$00,$D0,$03,$EE,$FF,$00,$B1,$FE,$EE  ; 4628
        .byte $FE,$00,$D0,$03,$EE,$FF,$00,$A0,$0F,$91,$F8,$88,$68,$91,$F8,$88  ; 4638
        .byte $68,$91,$F8,$88,$68,$91,$F8,$4C,$51,$43,$EE,$FE,$00,$D0,$03,$EE  ; 4648
        .byte $FF,$00,$A0,$0C,$A9,$00,$91,$F8  ; 4658
D_4660:
        .byte $73,$CC,$B3,$CC,$33,$CC,$33,$CC  ; 4660
D_4668:
        .byte $33,$CC,$33,$CC,$33,$CC,$33,$CC  ; 4668
D_4670:
        .byte $37,$DD,$37,$DD,$37,$DD,$37,$DD  ; 4670
D_4678:
        .byte $77,$DD,$77,$DD,$77,$DD,$77,$DD  ; 4678
D_4680:
        .byte $77,$DD,$77,$DD,$77,$DD,$77,$DD  ; 4680
D_4688:
        .byte $AA,$DF,$77,$DD,$77,$DD,$77,$DD  ; 4688
D_4690:
        .byte $F7,$55,$6A,$D5,$6A,$D5,$6A,$D5  ; 4690
D_4698:
        .byte $F8,$7F,$FF,$7F,$FF,$7F,$FF,$7F  ; 4698
D_46A0:
        .byte $00,$C0,$FE,$FF,$FF,$FF,$FF,$FF  ; 46A0
D_46A8:
        .byte $08,$08,$04,$F6,$FE,$FD,$FD,$FF  ; 46A8
D_46B0:
        .byte $00,$00,$00,$00,$E0,$70,$BE,$7F  ; 46B0
D_46B8:
        .byte $00,$00,$00,$00,$00,$00,$00,$80  ; 46B8
D_46C0:
        .byte $00,$00,$00,$00,$00,$00,$03,$1F  ; 46C0
D_46C8:
        .byte $00,$00,$00,$01,$0F,$7F,$FF,$F8  ; 46C8
D_46D0:
        .byte $00,$03,$1F,$FE,$FF,$BF,$3F,$7B  ; 46D0
D_46D8:
        .byte $00,$00,$C0,$E0,$38,$DC,$FF,$FC  ; 46D8
D_46E0:
        .byte $00,$00,$00,$00,$00,$00,$00,$FE  ; 46E0
D_46E8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 46E8
D_46F0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 46F0
D_46F8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 46F8
D_4700:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4700
D_4708:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4708
D_4710:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4710
D_4718:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4718
D_4720:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4720
D_4728:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4728
D_4730:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4730
D_4738:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4738
D_4740:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4740
D_4748:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4748
D_4750:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4750
D_4758:
        .byte $00,$00,$00,$00,$00,$00,$01,$07,$00,$D0,$03,$EE,$FF,$00,$B1,$FE  ; 4758
        .byte $8D,$B9,$48,$EE,$FE,$00,$D0,$03,$EE,$FF,$00,$B1,$FE,$8D,$BA,$48  ; 4768
        .byte $AD,$03,$49,$29,$FE,$8D,$03,$49,$EE,$FE,$00,$D0,$03,$EE,$FF,$00  ; 4778
        .byte $60,$A2,$E4,$A9,$00,$A8,$99,$00,$D4,$C8,$E8,$D0,$F9,$60,$A2,$B8  ; 4788
        .byte $A9,$00,$A8,$99,$71,$48,$C8,$E8  ; 4798
D_47A0:
        .byte $33,$CC,$33,$CC,$33,$CC,$33,$CC  ; 47A0
D_47A8:
        .byte $33,$CC,$33,$CC,$33,$CC,$33,$CC  ; 47A8
D_47B0:
        .byte $37,$DD,$37,$DD,$37,$DD,$37,$DD  ; 47B0
D_47B8:
        .byte $77,$DD,$77,$DD,$77,$80,$80,$80  ; 47B8
D_47C0:
        .byte $77,$DD,$77,$DD,$77,$3D,$00,$00  ; 47C0
D_47C8:
        .byte $77,$DD,$77,$DD,$77,$DD,$0F,$0D  ; 47C8
D_47D0:
        .byte $6A,$D5,$6A,$D5,$6A,$D5,$6A,$D5  ; 47D0
D_47D8:
        .byte $FF,$7F,$FF,$7F,$FF,$7F,$FF,$7F  ; 47D8
D_47E0:
        .byte $FF,$FF,$C3,$C0,$C0,$C0,$C0,$C0  ; 47E0
D_47E8:
        .byte $FD,$FF,$FD,$1F,$1D,$1F,$1D,$1D  ; 47E8
D_47F0:
        .byte $DA,$7D,$D6,$7F,$DF,$7F,$DD,$70  ; 47F0
D_47F8:
        .byte $C0,$F8,$D5,$0D,$9B,$FE,$EF,$7E  ; 47F8
D_4800:
        .byte $7F,$FC,$E0,$8E,$97,$3F,$EF,$67  ; 4800
D_4808:
        .byte $70,$78,$31,$03,$07,$57,$A1,$F1  ; 4808
D_4810:
        .byte $77,$F7,$FF,$DE,$CF,$CF,$D7,$BB  ; 4810
D_4818:
        .byte $1E,$0F,$EF,$8F,$CF,$C3,$E1,$F8  ; 4818
D_4820:
        .byte $7E,$2D,$B6,$D6,$F1,$EF,$F7,$7F  ; 4820
D_4828:
        .byte $80,$E0,$F8,$7D,$FF,$FE,$F7,$E7  ; 4828
D_4830:
        .byte $00,$00,$00,$C0,$C0,$D8,$FE,$FF  ; 4830
D_4838:
        .byte $00,$00,$00,$00,$00,$00,$C0,$70  ; 4838
D_4840:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4840
D_4848:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4848
D_4850:
        .byte $00,$00,$00,$00,$0C,$1F,$37,$C7  ; 4850
D_4858:
        .byte $00,$00,$00,$00,$00,$00,$FC,$23  ; 4858
D_4860:
        .byte $00,$00,$00,$00,$00,$00,$00,$FF  ; 4860
D_4868:
        .byte $00,$00,$00,$00,$00,$00,$80,$FF  ; 4868
D_4870:
        .byte $00,$00,$00,$00,$00,$0C,$FF,$E7  ; 4870
D_4878:
        .byte $00,$00,$00,$00,$00,$00,$00,$80  ; 4878
D_4880:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4880
D_4888:
        .byte $00,$00,$00,$00,$00,$01,$07,$1F  ; 4888
D_4890:
        .byte $00,$00,$0F,$7F,$EF,$DE,$82,$F1  ; 4890
D_4898:
        .byte $1B,$7F,$FF,$AE,$89,$1F,$FE,$FF,$09,$09,$09,$09,$0A,$0A,$0A,$0A  ; 4898
        .byte $0B,$0B,$0B,$0B,$0C,$0C,$0C,$0D,$0D,$0D,$0D,$0E,$0E,$0E,$0F,$0F  ; 48A8
        .byte $10,$10,$10,$11,$11,$12,$12,$12,$13,$13,$14,$14,$15,$15,$16,$16  ; 48B8
        .byte $17,$17,$18,$18,$19,$1A,$1A,$1B,$1B,$1C,$1D,$1D,$1E,$1F,$20,$20  ; 48C8
        .byte $21,$22,$23,$24,$25,$25,$26,$27  ; 48D8
D_48E0:
        .byte $33,$D0,$30,$D0,$30,$D0,$30,$D0  ; 48E0
D_48E8:
        .byte $13,$1C,$13,$1C,$13,$1C,$13,$1C  ; 48E8
D_48F0:
        .byte $37,$DD,$37,$DD,$37,$DD,$37,$DD  ; 48F0
D_48F8:
        .byte $80,$80,$80,$80,$80,$80,$80,$80  ; 48F8
D_4900:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4900
D_4908:
        .byte $0F,$0D,$0F,$0D,$0F,$0D,$0F,$0D  ; 4908
D_4910:
        .byte $6A,$D5,$6A,$D5,$6A,$D5,$6A,$D5  ; 4910
D_4918:
        .byte $FF,$7F,$FF,$7F,$FF,$7F,$FF,$7F  ; 4918
D_4920:
        .byte $C0,$C0,$C0,$C0,$C0,$C0,$C0,$C0  ; 4920
D_4928:
        .byte $1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C  ; 4928
D_4930:
        .byte $51,$7C,$50,$7A,$5A,$7D,$54,$7A  ; 4930
D_4938:
        .byte $0F,$01,$6F,$AA,$01,$FF,$AA,$00  ; 4938
D_4940:
        .byte $7B,$1C,$FF,$45,$10,$A2,$B6,$00  ; 4940
D_4948:
        .byte $FC,$FE,$75,$22,$04,$F5,$FD,$00  ; 4948
D_4950:
        .byte $CB,$E7,$53,$54,$A9,$7D,$B6,$00  ; 4950
D_4958:
        .byte $9C,$8C,$AA,$80,$EE,$FC,$CE,$00  ; 4958
D_4960:
        .byte $7F,$DF,$9B,$40,$81,$DB,$66,$00  ; 4960
D_4968:
        .byte $CF,$FF,$DB,$08,$00,$DD,$67,$00  ; 4968
D_4970:
        .byte $FC,$FE,$D7,$99,$48,$6E,$FF,$00  ; 4970
D_4978:
        .byte $38,$AC,$7C,$62,$52,$92,$FF,$00  ; 4978
D_4980:
        .byte $00,$00,$00,$01,$C2,$7F,$FF,$00  ; 4980
D_4988:
        .byte $0B,$3F,$5E,$BC,$27,$FC,$FF,$00  ; 4988
D_4990:
        .byte $0C,$90,$63,$EF,$DC,$32,$FF,$00  ; 4990
D_4998:
        .byte $C8,$5E,$7F,$3F,$65,$3F,$FF,$01  ; 4998
D_49A0:
        .byte $BF,$17,$13,$09,$98,$A1,$FF,$10  ; 49A0
D_49A8:
        .byte $E0,$F3,$F8,$FE,$41,$10,$FF,$00  ; 49A8
D_49B0:
        .byte $03,$78,$F0,$14,$69,$00,$FF,$00  ; 49B0
D_49B8:
        .byte $E0,$FF,$1F,$73,$4C,$01,$FF,$00  ; 49B8
D_49C0:
        .byte $07,$1B,$7F,$E4,$D2,$FF,$FC,$00  ; 49C0
D_49C8:
        .byte $FF,$FF,$E7,$4A,$59,$13,$00,$00  ; 49C8
D_49D0:
        .byte $E3,$F9,$F7,$81,$48,$71,$00,$00  ; 49D0
D_49D8:
        .byte $FF,$BF,$EE,$00,$A4,$FC,$0D,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 49D8
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 49E8
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$79,$F7,$C3,$CD,$86  ; 49F8
        .byte $03,$CD,$86,$03,$CD,$E7,$83,$CD,$86,$03,$79,$86,$03,$00,$00,$00  ; 4A08
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4A18
D_4A20:
        .byte $30,$D0,$33,$CC,$33,$CC,$33,$CC  ; 4A20
D_4A28:
        .byte $13,$1C,$33,$CC,$33,$CC,$33,$CC  ; 4A28
D_4A30:
        .byte $37,$DD,$37,$DD,$37,$DD,$37,$DD  ; 4A30
D_4A38:
        .byte $80,$80,$80,$80,$80,$80,$87,$DD  ; 4A38
D_4A40:
        .byte $00,$00,$00,$00,$00,$01,$77,$DD  ; 4A40
D_4A48:
        .byte $0F,$0D,$0F,$0D,$0F,$DD,$77,$DD  ; 4A48
D_4A50:
        .byte $6A,$D5,$6A,$D5,$6A,$D5,$6A,$D5  ; 4A50
D_4A58:
        .byte $FF,$7F,$FF,$7F,$FF,$7F,$FF,$7F  ; 4A58
D_4A60:
        .byte $C0,$C0,$C0,$C0,$C0,$C0,$C0,$C0  ; 4A60
D_4A68:
        .byte $1C,$1C,$1C,$1F,$1D,$1F,$1D,$1F  ; 4A68
D_4A70:
        .byte $5A,$75,$5A,$75,$DA,$75,$DA,$D5  ; 4A70
D_4A78:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 4A78
D_4A80:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 4A80
D_4A88:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 4A88
D_4A90:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 4A90
D_4A98:
        .byte $AA,$55,$AA,$55,$AA,$55,$B0,$00  ; 4A98
D_4AA0:
        .byte $AA,$55,$AA,$55,$AA,$55,$00,$00  ; 4AA0
D_4AA8:
        .byte $BD,$57,$BD,$57,$BD,$50,$1E,$10  ; 4AA8
D_4AB0:
        .byte $AA,$75,$DA,$75,$DA,$15,$76,$10  ; 4AB0
D_4AB8:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 4AB8
D_4AC0:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 4AC0
D_4AC8:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 4AC8
D_4AD0:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 4AD0
D_4AD8:
        .byte $AB,$55,$AB,$55,$AB,$55,$AA,$55  ; 4AD8
D_4AE0:
        .byte $1A,$15,$1A,$15,$6A,$55,$EA,$55  ; 4AE0
D_4AE8:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 4AE8
D_4AF0:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 4AF0
D_4AF8:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 4AF8
D_4B00:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 4B00
D_4B08:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 4B08
D_4B10:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 4B10
D_4B18:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55,$00,$00,$00,$00,$00,$00,$00,$00  ; 4B18
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 4B28
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 4B38
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 4B48
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4B58
D_4B60:
        .byte $B3,$5C,$AB,$55,$AA,$55,$AA,$55  ; 4B60
D_4B68:
        .byte $33,$CC,$33,$5C,$AB,$55,$AA,$55  ; 4B68
D_4B70:
        .byte $37,$DD,$37,$DD,$37,$7D,$AA,$55  ; 4B70
D_4B78:
        .byte $77,$DD,$77,$DD,$77,$D5,$AA,$55  ; 4B78
D_4B80:
        .byte $77,$DD,$77,$DD,$6A,$55,$AA,$55  ; 4B80
D_4B88:
        .byte $77,$DD,$77,$DD,$AA,$55,$AA,$55  ; 4B88
D_4B90:
        .byte $6A,$D5,$6A,$55,$AA,$55,$AA,$55  ; 4B90
D_4B98:
        .byte $FF,$7F,$FF,$7F,$AA,$55,$AA,$55  ; 4B98
D_4BA0:
        .byte $C0,$C0,$C3,$55,$AA,$55,$AA,$55  ; 4BA0
D_4BA8:
        .byte $1E,$1D,$AA,$55,$AA,$55,$AA,$55  ; 4BA8
D_4BB0:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 4BB0
D_4BB8:
        .byte $AA,$55,$AA,$55,$AA,$57,$B7,$DD  ; 4BB8
D_4BC0:
        .byte $AA,$55,$AA,$57,$B7,$DD,$77,$DD  ; 4BC0
D_4BC8:
        .byte $AA,$55,$B0,$DD,$77,$DD,$77,$DD  ; 4BC8
D_4BD0:
        .byte $B0,$00,$00,$DD,$77,$DD,$77,$DD  ; 4BD0
D_4BD8:
        .byte $00,$00,$00,$DD,$77,$DD,$77,$DD  ; 4BD8
D_4BE0:
        .byte $00,$00,$00,$DD,$77,$DD,$77,$DD  ; 4BE0
D_4BE8:
        .byte $10,$00,$00,$DD,$77,$DD,$77,$DD  ; 4BE8
D_4BF0:
        .byte $10,$00,$00,$DD,$77,$DD,$77,$DD  ; 4BF0
D_4BF8:
        .byte $06,$00,$00,$DD,$77,$DD,$77,$DD  ; 4BF8
D_4C00:
        .byte $AA,$55,$06,$DD,$77,$DD,$77,$DD  ; 4C00
D_4C08:
        .byte $AA,$55,$AA,$F5,$76,$DD,$77,$DD  ; 4C08
D_4C10:
        .byte $AA,$55,$AA,$55,$AA,$F5,$76,$DD  ; 4C10
D_4C18:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$D5  ; 4C18
D_4C20:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 4C20
D_4C28:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 4C28
D_4C30:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 4C30
D_4C38:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 4C38
D_4C40:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 4C40
D_4C48:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 4C48
D_4C50:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 4C50
D_4C58:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55,$10,$00,$00,$00,$00,$0F,$00,$00  ; 4C58
        .byte $00,$00,$00,$E0,$00,$00,$00,$00,$20,$00,$00,$00,$00,$1F,$00,$00  ; 4C68
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 4C78
        .byte $00,$00,$00,$C0,$00,$00,$00,$00,$40,$00,$00,$00,$00,$3F,$00,$00  ; 4C88
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4C98
D_4CA0:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 4CA0
D_4CA8:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 4CA8
D_4CB0:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 4CB0
D_4CB8:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 4CB8
D_4CC0:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 4CC0
D_4CC8:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 4CC8
D_4CD0:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$5D  ; 4CD0
D_4CD8:
        .byte $AA,$55,$AA,$55,$AA,$5D,$F7,$DD  ; 4CD8
D_4CE0:
        .byte $AA,$55,$AA,$55,$F7,$DD,$77,$DD  ; 4CE0
D_4CE8:
        .byte $AA,$55,$F7,$DD,$77,$DD,$77,$DD  ; 4CE8
D_4CF0:
        .byte $F7,$DD,$77,$DD,$77,$DD,$77,$DD  ; 4CF0
D_4CF8:
        .byte $77,$DD,$77,$DD,$77,$DD,$77,$DD  ; 4CF8
D_4D00:
        .byte $77,$DD,$77,$DD,$77,$DD,$77,$DD  ; 4D00
D_4D08:
        .byte $77,$DD,$77,$DD,$77,$DD,$77,$DD  ; 4D08
D_4D10:
        .byte $77,$DD,$77,$DD,$77,$DD,$77,$DD  ; 4D10
D_4D18:
        .byte $77,$DD,$77,$DD,$77,$DD,$77,$DD  ; 4D18
D_4D20:
        .byte $77,$DD,$77,$DD,$77,$DD,$77,$DD  ; 4D20
D_4D28:
        .byte $77,$DD,$77,$DD,$77,$DD,$77,$DD  ; 4D28
D_4D30:
        .byte $77,$DD,$77,$DD,$77,$DD,$77,$DD  ; 4D30
D_4D38:
        .byte $77,$DD,$77,$DD,$77,$DD,$77,$DD  ; 4D38
D_4D40:
        .byte $77,$DD,$77,$DD,$77,$DD,$77,$DD  ; 4D40
D_4D48:
        .byte $77,$DD,$77,$DD,$77,$DD,$77,$DD  ; 4D48
D_4D50:
        .byte $77,$DD,$77,$DD,$77,$DD,$77,$DD  ; 4D50
D_4D58:
        .byte $77,$DD,$77,$DD,$77,$DD,$77,$DD  ; 4D58
D_4D60:
        .byte $AA,$D5,$77,$DD,$77,$DD,$77,$DD  ; 4D60
D_4D68:
        .byte $AA,$55,$AA,$D5,$77,$DD,$77,$DD  ; 4D68
D_4D70:
        .byte $AA,$55,$AA,$55,$AA,$DD,$77,$DD  ; 4D70
D_4D78:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$DD  ; 4D78
D_4D80:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 4D80
D_4D88:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 4D88
D_4D90:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 4D90
D_4D98:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55,$28,$02,$2E,$02,$FE,$03,$16,$04  ; 4D98
        .byte $16,$04,$16,$02,$2E,$04,$16,$02,$2A,$04,$16,$02,$10,$04,$16,$02  ; 4DA8
        .byte $2A,$02,$2E,$02,$16,$04,$16,$04,$16,$02,$2E,$04,$16,$02,$16,$02  ; 4DB8
        .byte $3C,$02,$1E,$02,$36,$02,$24,$02,$3C,$02,$22,$02,$3A,$02,$FE,$0C  ; 4DC8
        .byte $FE,$03,$FE,$06,$0A,$05,$09,$C8  ; 4DD8
D_4DE0:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 4DE0
D_4DE8:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 4DE8
D_4DF0:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$60  ; 4DF0
D_4DF8:
        .byte $AA,$55,$AA,$55,$AA,$60,$00,$00  ; 4DF8
D_4E00:
        .byte $AA,$55,$AB,$50,$00,$00,$00,$00  ; 4E00
D_4E08:
        .byte $AB,$50,$00,$00,$00,$00,$00,$00  ; 4E08
D_4E10:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4E10
D_4E18:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4E18
D_4E20:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4E20
D_4E28:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4E28
D_4E30:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4E30
D_4E38:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4E38
D_4E40:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4E40
D_4E48:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4E48
D_4E50:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4E50
D_4E58:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4E58
D_4E60:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4E60
D_4E68:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4E68
D_4E70:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4E70
D_4E78:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4E78
D_4E80:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4E80
D_4E88:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4E88
D_4E90:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4E90
D_4E98:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4E98
D_4EA0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4EA0
D_4EA8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4EA8
D_4EB0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4EB0
D_4EB8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4EB8
D_4EC0:
        .byte $6A,$05,$00,$00,$00,$00,$00,$00  ; 4EC0
D_4EC8:
        .byte $AA,$55,$6A,$05,$00,$00,$00,$00  ; 4EC8
D_4ED0:
        .byte $AA,$55,$AA,$55,$2A,$03,$00,$00  ; 4ED0
D_4ED8:
        .byte $AA,$55,$AA,$55,$AA,$55,$2A,$03,$5E,$02,$62,$02,$66,$02,$5E,$02  ; 4ED8
        .byte $62,$02,$66,$02,$5E,$02,$62,$02,$66,$02,$5E,$02,$62,$02,$FE,$1B  ; 4EE8
        .byte $DD,$4C,$54,$04,$54,$04,$54,$02,$54,$02,$54,$04,$54,$02,$54,$04  ; 4EF8
        .byte $5E,$EC,$00,$EA,$FE,$1B,$CE,$4C,$40,$10,$FE,$1B,$A2,$4C,$6C,$02  ; 4F08
        .byte $5E,$02,$62,$02,$6C,$02,$5E,$02  ; 4F18
D_4F20:
        .byte $AA,$55,$AC,$40,$00,$00,$00,$00  ; 4F20
D_4F28:
        .byte $AA,$40,$00,$00,$00,$00,$00,$00  ; 4F28
D_4F30:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4F30
D_4F38:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4F38
D_4F40:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4F40
D_4F48:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4F48
D_4F50:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4F50
D_4F58:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4F58
D_4F60:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4F60
D_4F68:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4F68
D_4F70:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4F70
D_4F78:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4F78
D_4F80:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4F80
D_4F88:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4F88
D_4F90:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4F90
D_4F98:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4F98
D_4FA0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4FA0
D_4FA8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4FA8
D_4FB0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4FB0
D_4FB8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4FB8
D_4FC0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4FC0
D_4FC8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4FC8
D_4FD0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4FD0
D_4FD8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4FD8
D_4FE0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4FE0
D_4FE8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4FE8
D_4FF0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4FF0
wait_vblank:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 4FF8
D_5000:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 5000
D_5008:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 5008
D_5010:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 5010
D_5018:
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$FC,$FC,$2C,$2C,$FC,$FC,$FC,$2C  ; 5018
        .byte $FC,$28,$28,$FC,$28,$28,$28,$28,$28,$28,$28,$82,$82,$28,$28,$28  ; 5028
        .byte $28,$F8,$28,$28,$28,$28,$28,$28,$28,$28,$28,$28,$28,$28,$28,$28  ; 5038
        .byte $28,$28,$28,$28,$28,$28,$28,$28,$FC,$28,$28,$F8,$28,$FC,$F8,$F8  ; 5048
        .byte $28,$28,$82,$82,$27,$28,$28,$FC  ; 5058
D_5060:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 5060
D_5068:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 5068
D_5070:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 5070
D_5078:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 5078
D_5080:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 5080
D_5088:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 5088
D_5090:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 5090
D_5098:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 5098
D_50A0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 50A0
D_50A8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 50A8
D_50B0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 50B0
D_50B8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 50B8
D_50C0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 50C0
D_50C8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 50C8
D_50D0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 50D0
D_50D8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 50D8
D_50E0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 50E0
D_50E8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 50E8
D_50F0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 50F0
D_50F8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 50F8
D_5100:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 5100
D_5108:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 5108
D_5110:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 5110
D_5118:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 5118
D_5120:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 5120
D_5128:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 5128
D_5130:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 5130
D_5138:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 5138
D_5140:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 5140
D_5148:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 5148
D_5150:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 5150
D_5158:
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$2E,$2E,$2E,$EC,$EC,$EC,$EC,$EC  ; 5158
        .byte $5C,$5C,$5C,$5C,$FC,$FC,$FC,$FC,$21,$21,$21,$21,$1C,$C2,$C2,$C2  ; 5168
        .byte $01,$10,$1C,$1C,$1C,$10,$10,$01,$10,$21,$21,$21,$21,$21,$12,$12  ; 5178
        .byte $12,$12,$12,$2E,$EC,$EC,$EC,$EC,$FC,$5C,$FC,$FC,$FC,$FC,$2C,$21  ; 5188
        .byte $21,$21,$FC,$1C,$12,$C0,$1C,$FC  ; 5198
D_51A0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 51A0
D_51A8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 51A8
D_51B0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 51B0
D_51B8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 51B8
D_51C0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 51C0
D_51C8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 51C8
D_51D0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 51D0
D_51D8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 51D8
D_51E0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 51E0
D_51E8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 51E8
D_51F0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 51F0
D_51F8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 51F8
D_5200:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 5200
D_5208:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 5208
D_5210:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 5210
D_5218:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 5218
D_5220:
        .byte $00,$00,$00,$00,$00,$00,$00  ; 5220
D_5227:
        .byte $00  ; 5227
D_5228:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 5228
D_5230:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 5230
D_5238:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 5238
D_5240:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 5240
D_5248:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 5248
D_5250:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 5250
D_5258:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 5258
D_5260:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 5260
D_5268:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 5268
D_5270:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 5270
D_5278:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 5278
D_5280:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 5280
D_5288:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 5288
D_5290:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 5290
D_5298:
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$BC,$BC,$BC,$FC,$FC,$FC,$FC,$FC  ; 5298
        .byte $FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$BC,$BC,$BC,$BC,$BC,$BC,$BC,$BC  ; 52A8
        .byte $B7,$B7,$BC,$BC,$BC,$CB,$CB,$CB  ; 52B8
D_52C0:
        .byte $00,$01,$03,$00,$07  ; 52C0
D_52C5:
        .byte $00,$01,$02,$0F,$04  ; 52C5
D_52CA:
        .byte $00,$FE,$FC,$08,$F8,$00,$1F,$00,$F0,$00,$00,$10,$00,$00,$00,$00  ; 52CA
        .byte $E0,$00,$00,$00,$00,$00,$3F,$00,$00,$00,$00,$20,$00,$00,$00,$00  ; 52DA
        .byte $C0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 52EA
        .byte $00,$00,$00,$00,$00,$00,$7F,$00,$00,$00,$00,$40,$00,$00,$00,$00  ; 52FA
        .byte $80,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 530A
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 531A
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 532A
        .byte $00,$00,$00,$00,$00,$00,$FF,$00,$00,$00,$00,$80,$00,$00,$00,$00  ; 533A
        .byte $00  ; 534A
D_534B:
        .byte $00,$FF,$FE,$00,$FC  ; 534B
D_5350:
        .byte $00,$01,$02,$F8,$04  ; 5350
D_5355:
        .byte $00,$00,$01,$08,$03,$00,$F0,$00,$07,$00,$00,$10,$00,$00,$00,$00  ; 5355
        .byte $0F,$00,$00,$00,$00,$00,$E0,$00,$00,$00,$00,$20,$00,$00,$00,$00  ; 5365
        .byte $1F,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 5375
        .byte $00,$00,$00,$00,$00,$00,$C0,$00,$00,$00,$00,$40,$00,$00,$00,$00  ; 5385
        .byte $3F,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 5395
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 53A5
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 53B5
        .byte $00,$00,$00,$00,$00,$00,$80,$00,$00,$00,$00,$80,$00,$00,$00,$00  ; 53C5
        .byte $7F  ; 53D5
D_53D6:
        .byte $1A  ; 53D6
D_53D7:
        .byte $16,$3E,$1A,$19,$0C,$7A,$16,$32,$12,$8C,$10,$AE,$1B,$18,$22,$1F  ; 53D7
        .byte $27  ; 53E7
D_53E8:
        .byte $61  ; 53E8
D_53E9:
        .byte $28,$56,$2C,$08,$2E,$68,$2E,$00,$00,$C8,$31,$5A,$32,$3E,$1A,$44  ; 53E9
        .byte $34,$5B,$35,$F6,$35,$20,$20  ; 53F9
D_5400:
        .byte $04,$04,$04,$04,$04,$03,$02,$01,$00,$01,$02,$03,$04,$04,$04,$04  ; 5400
        .byte $04  ; 5410
D_5411:
        .byte $04,$04,$04,$04,$04,$03,$02,$01,$00,$FF,$FE,$FD,$FC,$FC,$FC,$FC  ; 5411
        .byte $FC  ; 5421
D_5422:
        .byte $18,$16,$14,$12,$10,$0E,$0C,$0A,$08,$0A,$0C,$0E,$10,$12,$14,$16  ; 5422
D_5432:
        .byte $00,$01,$01,$02,$03,$04,$05,$06,$07,$08  ; 5432
D_543C:
        .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02  ; 543C
        .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02  ; 544C
        .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$03  ; 545C
        .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$04,$04  ; 546C
        .byte $04,$04,$04,$04,$04,$04,$04,$04,$05,$05,$05,$05,$05,$05,$05,$05  ; 547C
        .byte $05,$06,$06,$06,$06,$06,$06,$06,$07,$07,$07,$07,$07,$07,$08,$08  ; 548C
        .byte $08,$08,$08,$09,$09,$09,$09,$09,$0A,$0A,$0A,$0A,$0B,$0B,$0B,$0B  ; 549C
        .byte $0C,$0C,$0C,$0D,$0D,$0D,$0D,$0E,$0E,$0E,$0F,$0F,$10,$10,$10,$11  ; 54AC
        .byte $11,$12,$12,$12,$13,$13,$14,$14,$15,$15,$16,$16,$17,$17,$18,$18  ; 54BC
        .byte $19,$1A,$1A,$1B,$1B,$1C,$1D,$1D,$1E,$1F,$20,$20,$21,$22,$23,$24  ; 54CC
        .byte $25,$25,$26,$27,$28,$29,$2A,$2B,$2C,$2D,$2E,$2F,$31,$32,$33,$34  ; 54DC
        .byte $35,$37,$38,$39,$3B,$3C,$3E,$3F,$41,$42,$44,$45,$47,$49,$4A,$4C  ; 54EC
        .byte $4E,$50,$52,$54,$56,$58,$5A,$5C,$5E,$61,$63,$65,$68,$6A,$6D,$6F  ; 54FC
        .byte $72,$75,$78,$7A,$7D,$80,$83,$87,$8A,$8D,$91,$94,$98,$9B,$9F,$A3  ; 550C
        .byte $A7,$AB,$AF,$B3,$B7,$BC,$C0,$C5,$C9,$CE,$D3,$D8,$DD,$E3,$E8,$EE  ; 551C
        .byte $F4,$F9,$FF,$05,$0C,$12,$19,$1F,$26,$2D,$35,$3C,$44,$4B,$53,$5C  ; 552C
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 553C
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 554C
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 555C
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 556C
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 557C
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 558C
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 559C
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 55AC
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 55BC
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 55CC
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 55DC
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 55EC
        .byte $00,$00,$00,$00,$00,$00,$00,$79,$F7,$C3,$CD,$86,$03,$CD,$86,$03  ; 55FC
        .byte $CD,$E7,$83,$CD,$86,$03,$79,$86,$03,$00,$00,$00,$00,$00,$00,$00  ; 560C
        .byte $00,$00,$00,$00,$00,$00,$7E,$D8,$00,$18,$DD,$00,$18,$DF,$00,$18  ; 561C
        .byte $DA,$00,$18,$DA,$00,$18,$D8,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 562C
        .byte $00,$00,$00,$05,$00,$00,$00,$E3,$C7,$9E,$36,$6C,$D9,$36,$6C,$D9  ; 563C
        .byte $E6,$6F,$D9,$36,$6C,$D9,$33,$CC,$DE,$00,$00,$00,$00,$00,$00,$00  ; 564C
        .byte $00,$00,$00,$00,$00,$DF,$00,$00,$D8,$00,$00,$D8,$00,$00,$DE,$00  ; 565C
        .byte $00,$D8,$00,$00,$DF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 566C
        .byte $00,$00,$00,$93,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20  ; 567C
        .byte $20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20  ; 568C
        .byte $20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$01,$02,$02,$02  ; 569C
        .byte $02,$02,$02,$02,$02,$45,$02,$46,$44,$02,$02,$02,$02,$02,$14,$14  ; 56AC
        .byte $14,$25,$02,$02,$02,$02,$02,$46,$45,$02,$46,$44,$02,$02,$02,$14  ; 56BC
        .byte $02,$02,$02,$26  ; 56CC
D_56D0:
        .byte $5C,$D0,$D1,$D2,$E1,$E2,$E0,$20,$47,$37,$32,$35,$38,$1A,$2E,$2F  ; 56D0
        .byte $1B,$1C,$15,$23,$24,$2D,$2E,$2F,$1B,$1C,$1A,$18,$37,$32,$35,$1F  ; 56E0
        .byte $49,$3D,$3C,$64,$62,$63,$62,$66,$5C,$0C,$0C,$0C,$0C,$0C,$0C,$0C  ; 56F0
        .byte $6F,$2A,$2B,$29,$05,$30,$78,$7C,$7D,$21,$22,$17,$3B,$30,$31,$85  ; 5700
        .byte $20,$21,$22,$18,$2A,$2B,$29,$1F,$2C,$13,$12,$64,$5A,$5B,$61,$66  ; 5710
        .byte $5C,$D3,$D4  ; 5720
D_5723:
        .byte $20  ; 5723
D_5724:
        .byte $E0  ; 5724
D_5725:
        .byte $20  ; 5725
D_5726:
        .byte $E5  ; 5726
D_5727:
        .byte $E7,$6E,$4C,$43,$4D,$68,$33,$7B,$20,$20,$7E,$27,$51,$3E,$33,$20  ; 5727
        .byte $20,$86,$87,$27,$51,$4C,$28,$4D,$1F,$11,$10,$0F,$64,$60,$5F,$57  ; 5737
        .byte $66,$5C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$6F,$37,$32,$35,$68,$76,$7A  ; 5747
        .byte $20,$20,$7F,$67,$51,$75,$76,$83,$84,$20,$20,$67,$51,$37,$32,$35  ; 5757
        .byte $1F,$0E,$0D,$0B,$64,$60,$58,$57,$66,$5C,$D8,$D9,$DA  ; 5767
D_5774:
        .byte $E3  ; 5774
D_5775:
        .byte $20  ; 5775
D_5776:
        .byte $E3  ; 5776
D_5777:
        .byte $E0,$6E,$2A,$2B,$29,$05,$77,$79,$20,$82,$80,$4B,$16,$19,$77,$78  ; 5777
        .byte $88,$89,$4E,$4B,$18,$2A,$2B,$29,$1F,$0A,$09,$08,$64,$56,$55,$54  ; 5787
        .byte $66,$5C,$DB,$DC,$DD,$DE,$DF,$20,$20,$6E,$4C,$52,$4D,$6C,$1A,$6B  ; 5797
        .byte $6A,$42,$41,$40,$3F,$3A,$39,$6B,$6A,$42,$41,$1A,$50,$4C,$34,$4D  ; 57A7
        .byte $1F,$07,$06,$04,$00,$53,$4F,$03,$66,$5D,$5E,$5E,$5E,$5E,$5E,$5E  ; 57B7
        .byte $5E,$72,$71,$72,$73,$74,$72,$72,$72,$5E,$5E,$69,$69,$69,$69,$5E  ; 57C7
        .byte $5E,$5E,$5E,$5E,$6D,$71,$5E,$73,$74,$5E,$5E,$5E,$69,$5E,$5E,$5E  ; 57D7
        .byte $65,$E9,$01,$85,$FC,$B0,$02,$C6,$FD,$A0,$00,$A9,$3E,$91,$FC,$C8  ; 57E7
        .byte $A9  ; 57F7
D_57F8:
        .byte $79  ; 57F8
D_57F9:
        .byte $73  ; 57F9
D_57FA:
        .byte $7F,$7B,$7A,$7B,$7C,$7B,$00,$00,$00,$51,$52,$52,$51,$51,$0F,$3F  ; 57FA
        .byte $3F,$FF,$CC,$F0,$C2,$C9,$FF,$FF,$FF,$33,$CC,$00,$AA,$55,$AB,$FB  ; 580A
        .byte $FC,$00,$01,$55,$55,$55,$AF,$BB,$FF,$FF,$FE,$A9,$55,$55,$15,$15  ; 581A
        .byte $15,$15,$15,$15,$15,$15,$FB,$EB,$FF,$FF,$FF,$AA,$55,$55,$EA,$EE  ; 582A
        .byte $FF,$FF,$BF,$6A,$55,$55,$FB,$FB,$BB,$FF,$55,$FF,$AF,$BB,$AE,$BE  ; 583A
        .byte $AE,$FF,$55,$FF,$EB,$FB,$E7,$EB,$EB,$FF,$55,$FF,$EE,$EE,$BA,$BA  ; 584A
        .byte $BB,$BB,$FF,$55,$FF,$EA,$AA,$55,$00,$00,$00,$00,$00,$00,$BB,$BA  ; 585A
        .byte $FA,$BB,$FF,$55,$FF,$AE,$AA,$EE,$EE,$EE,$FF,$55,$FF,$EB,$FF,$EB  ; 586A
        .byte $EB,$EB,$EF,$FF,$55,$FF,$FF,$EE,$EA,$EE,$EE,$FF,$55,$FF,$FF,$FB  ; 587A
        .byte $EE,$EA,$EE,$FF,$55,$FF,$55,$FF,$BF,$BF,$BF,$AF,$FF,$55,$55,$FF  ; 588A
        .byte $BB,$BB,$BB,$BB,$FF,$55,$FF,$FF,$FF,$33,$CC,$00,$00,$00,$8F,$4F  ; 589A
        .byte $6F,$50,$58,$54,$56,$15,$54,$54,$54,$58,$50,$60,$40,$80,$83,$43  ; 58AA
        .byte $61,$50,$58,$54,$54,$54,$54,$54,$54,$54,$54,$54,$54,$54,$55,$55  ; 58BA
        .byte $55,$95,$15,$25,$05,$09,$55,$55,$55,$55,$55,$55,$55,$55,$55,$55  ; 58CA
        .byte $01,$00,$A8,$02,$00,$00,$55,$55,$55,$15,$05,$81,$A0,$88,$56,$56  ; 58DA
        .byte $56,$56,$55,$54,$50,$40,$66,$A6,$66,$66,$50,$00,$00,$2A,$25,$25  ; 58EA
        .byte $25,$25,$25,$25,$25,$25,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02  ; 58FA
        .byte $00,$00,$00,$00,$00,$00,$15,$05,$05,$81,$01,$21,$20,$80,$FF,$FF  ; 590A
        .byte $FF,$00,$01,$03,$03,$02,$FF,$FF,$FF,$00,$00,$00,$02,$01,$FF,$FF  ; 591A
        .byte $FF,$33,$CC,$00,$02,$01,$F0,$FC,$FF,$33,$CF,$03,$03,$03,$08,$08  ; 592A
        .byte $00,$00,$02,$02,$02,$02,$62,$62,$18,$00,$55,$55,$55,$00,$F1,$01  ; 593A
        .byte $C1,$C1,$01,$01,$01,$01,$4F,$40,$43,$43,$40,$40,$40,$40,$00,$00  ; 594A
        .byte $00,$00,$C3,$C3,$00,$18,$55,$FF,$FA,$FB,$FB,$FA,$FF,$55,$C9,$C5  ; 595A
        .byte $E5,$15,$95,$55,$55,$54,$55,$55,$55,$54,$50,$42,$0A,$22,$55,$55  ; 596A
        .byte $40,$00,$2A,$80,$00,$00,$54,$50,$50,$42,$40,$48,$08,$02,$00,$82  ; 597A
        .byte $08,$0E,$09,$06,$00,$00,$55,$55,$00,$00,$AA,$AA,$82,$00,$20,$20  ; 598A
        .byte $00,$00,$80,$80,$80,$80,$00,$6A,$68,$60,$6A,$00,$55,$00,$56,$51  ; 599A
        .byte $59,$15,$05,$85,$F1,$F1,$20,$20,$08,$08,$08,$08,$08,$08,$95,$45  ; 59AA
        .byte $65,$54,$50,$52,$4F,$4F,$15,$11,$19,$15,$15,$15,$15,$15,$55,$55  ; 59BA
        .byte $FF,$BB,$AB,$BB,$BB,$BB,$01,$02,$FF,$EF,$BB,$AB,$BB,$BB,$09,$05  ; 59CA
        .byte $25,$15,$95,$55,$55,$55,$55,$55,$FD,$EF,$EF,$EF,$EB,$FF,$55,$55  ; 59DA
        .byte $FF,$BA,$BA,$BB,$AA,$FF,$55,$54,$54,$54,$54,$54,$54,$54,$00,$00  ; 59EA
        .byte $FF,$EB,$EF,$EB,$EF,$EB,$15,$56,$FF,$EB,$EE,$EB,$EE,$EB,$00,$20  ; 59FA
        .byte $01,$05,$15,$55,$55,$55,$00,$80,$80,$82,$A8,$01,$55,$55,$62,$68  ; 5A0A
        .byte $62,$00,$55,$55,$55,$00,$FF,$FF,$FF,$33,$CC,$00,$0A,$25,$FF,$FF  ; 5A1A
        .byte $FF,$33,$CC,$00,$0A,$25,$FF,$FF,$FF,$33,$CC,$00,$A0,$58,$14,$04  ; 5A2A
        .byte $04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$55,$55  ; 5A3A
        .byte $7F,$EB,$EF,$EB,$EF,$FF,$00,$2A,$95,$45,$65,$54,$50,$53,$08,$00  ; 5A4A
        .byte $21,$21,$01,$85,$05,$15,$40,$50,$50,$54,$50,$59,$15,$00,$01,$05  ; 5A5A
        .byte $05,$15,$05,$65,$54,$00,$00,$00,$00,$00,$02,$00,$00,$02,$F3,$B3  ; 5A6A
        .byte $C0,$00,$00,$55,$55,$55,$54,$54,$54,$54,$44,$64,$54,$54,$54,$14  ; 5A7A
        .byte $14,$14,$14,$14,$14,$14,$00,$6A,$18,$18,$18,$00,$55,$00,$3B,$3A  ; 5A8A
        .byte $0F,$00,$40,$55,$55,$55,$10,$10,$10,$10,$FC,$BF,$BF,$BB,$00,$00  ; 5A9A
        .byte $00,$00,$C0,$F3,$B3,$F3,$01,$01,$01,$01,$0F,$3A,$3F,$3E,$D0,$D0  ; 5AAA
        .byte $D0,$10,$10,$10,$10,$10,$EE,$EE,$EE,$3F,$00,$00,$00,$00,$00,$00  ; 5ABA
        .byte $00,$00,$00,$00,$00,$AA,$00,$0F,$3E,$3E,$3E,$3E,$3E,$0F,$00,$C0  ; 5ACA
        .byte $F3,$F3,$F3,$F3,$F3,$C0,$C4,$C4,$C4,$C4,$C4,$C4,$C4,$C4,$C5,$C1  ; 5ADA
        .byte $C0,$3F,$00,$00,$00,$00,$AA,$55,$00,$FF,$00,$00,$00,$00,$00,$00  ; 5AEA
        .byte $00,$00,$00,$3F,$EB,$EE,$01,$01,$01,$01,$01,$01,$01,$01,$00,$FC  ; 5AFA
        .byte $AF,$FB,$EF,$FB,$AF,$FC,$55,$55,$55,$41,$00,$00,$00,$00,$55,$55  ; 5B0A
        .byte $55,$00,$08,$22,$2A,$22,$51,$51,$51,$51,$51,$51,$51,$51,$83,$43  ; 5B1A
        .byte $03,$FC,$00,$00,$00,$00,$53,$53,$53,$53,$53,$53,$53,$53,$02,$02  ; 5B2A
        .byte $0A,$02,$02,$00,$00,$08,$14,$14,$14,$14,$14,$14,$14,$14,$FF,$00  ; 5B3A
        .byte $00,$FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$40,$55,$55,$00,$00  ; 5B4A
        .byte $40,$50,$54,$55,$55,$55,$15,$15,$15,$15,$11,$19,$15,$25,$94,$50  ; 5B5A
        .byte $00,$FF,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$A4,$54  ; 5B6A
        .byte $14,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$A4,$6A,$15  ; 5B7A
        .byte $00,$FF,$00,$00,$00,$00,$AA,$55,$00,$FF,$00,$00,$00,$00,$A9,$54  ; 5B8A
        .byte $00,$FF,$00,$00,$00,$00,$16,$05,$00,$FF,$00,$00,$00,$00,$54,$54  ; 5B9A
        .byte $54,$54,$54,$54,$54,$55,$80,$80,$A8,$80,$80,$00,$00,$20,$00,$00  ; 5BAA
        .byte $08,$40,$42,$50,$50,$54,$00,$80,$00,$00,$00,$00,$00,$00,$00,$10  ; 5BBA
        .byte $30,$10,$10,$38,$00,$00,$60,$90,$20,$40,$F0,$00,$00,$00,$60,$90  ; 5BCA
        .byte $20,$90,$60,$00,$00,$00,$40,$40,$50,$70,$10,$00,$00,$00,$0E,$08  ; 5BDA
        .byte $0C,$02,$0C,$00,$00,$00,$06,$08,$0E,$09,$06,$00,$00,$00,$0F,$01  ; 5BEA
        .byte $01,$02,$02,$00,$00,$00,$00,$0C,$12,$0C,$12,$0C,$00,$00,$00,$00  ; 5BFA
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$60,$90,$70,$10,$60,$71,$4A  ; 5C0A
        .byte $13,$22,$79,$00,$00,$00,$00,$80,$80,$80,$00,$00,$00,$00,$00,$30  ; 5C1A
        .byte $48,$58,$68,$30,$00,$00,$00,$02,$02,$02,$02,$02,$00,$00,$00,$22  ; 5C2A
        .byte $55,$77,$55,$22,$00,$00,$00,$09,$09,$09,$09,$08,$00,$00,$00,$06  ; 5C3A
        .byte $0B,$4D,$E9,$46,$00,$00,$52,$AC,$F2,$03,$88,$8C,$01,$50,$8C,$28  ; 5C4A
        .byte $D0,$8C,$29,$D0,$20,$3D,$50,$4C,$C9,$5B,$8D,$06,$50,$A9,$00,$85  ; 5C5A
        .byte $FE,$A0,$FF,$CC,$16,$50,$F0,$0C,$A5,$FE,$18,$6D,$15,$50,$85,$FE  ; 5C6A
        .byte $C8,$4C,$6D,$5C,$AD,$06,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 5C7A
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$20,$00,$00,$30,$00,$00,$78  ; 5C8A
        .byte $00,$00,$FC,$00,$00,$FE,$00,$01,$FC,$00,$03,$F0,$00,$03,$E0,$00  ; 5C9A
        .byte $07,$80,$00,$0F,$00,$00,$0C,$00,$00,$10,$00,$00,$00,$00,$00,$00  ; 5CAA
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 5CBA
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$08,$00,$00,$38,$00,$00,$FC  ; 5CCA
        .byte $00,$03,$FC,$00,$0F,$FC,$00,$3F,$FE,$00,$FF,$FE,$00,$00,$00,$00  ; 5CDA
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 5CEA
        .byte $00,$00,$00,$00,$00,$C9,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 5CFA
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$7F,$FE,$00,$1F,$FC  ; 5D0A
        .byte $00,$07,$FC,$00,$01,$FC,$00,$00,$78,$00,$00,$18,$00,$00,$00,$00  ; 5D1A
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 5D2A
        .byte $00,$00,$00,$00,$00,$C9,$00,$80,$00,$00,$C0,$00,$00,$C0,$00,$00  ; 5D3A
        .byte $E0,$00,$00,$F0,$00,$00,$F0,$00,$00,$F8,$00,$00,$F8,$00,$00,$FC  ; 5D4A
        .byte $00,$00,$FE,$00,$00,$FE,$00,$00,$FC,$00,$00,$C0,$00,$00,$00,$00  ; 5D5A
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 5D6A
        .byte $00,$00,$00,$00,$00,$5B,$00,$01,$00,$00,$03,$00,$00,$03,$00,$00  ; 5D7A
        .byte $07,$00,$00,$0F,$00,$00,$0F,$00,$00,$1F,$00,$00,$1F,$00,$00,$3F  ; 5D8A
        .byte $00,$00,$7F,$00,$00,$7F,$00,$00,$3F,$00,$00,$03,$00,$00,$00,$00  ; 5D9A
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 5DAA
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 5DBA
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$7F,$FE,$00,$3F  ; 5DCA
        .byte $F8,$00,$3F,$E0,$00,$3F,$80,$00,$1E,$00,$00,$18,$00,$00,$00,$00  ; 5DDA
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 5DEA
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 5DFA
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$10,$00,$00,$1C,$00,$00,$3F  ; 5E0A
        .byte $00,$00,$3F,$C0,$00,$3F,$F0,$00,$7F,$FC,$00,$7F,$FF,$00,$00,$00  ; 5E1A
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 5E2A
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 5E3A
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$00,$00,$0C,$00,$00,$1E  ; 5E4A
        .byte $00,$00,$3F,$00,$00,$7F,$00,$00,$3F,$80,$00,$0F,$C0,$00,$07,$C0  ; 5E5A
        .byte $00,$01,$E0,$00,$00,$F0,$00,$00,$30,$00,$00,$08,$00,$00,$00,$00  ; 5E6A
        .byte $00,$00,$00,$00,$00,$29,$00,$39,$42,$32,$0A,$71,$00,$00,$00,$99  ; 5E7A
        .byte $25,$25,$25,$99,$00,$00,$00,$9C,$50,$98,$50,$5C,$00,$00,$00,$23  ; 5E8A
        .byte $22,$23,$22,$3A,$00,$00,$00,$DE,$52,$DE,$50,$50,$00,$00,$00,$FA  ; 5E9A
        .byte $22,$22,$22,$22,$00,$00,$00,$DB,$AA,$AB,$8A,$8B,$00,$00,$00,$80  ; 5EAA
        .byte $00,$00,$00,$80,$00,$00,$00,$CE,$A8,$CC,$A8,$CE,$00,$00,$00,$EE  ; 5EBA
        .byte $A4,$E4,$A4,$A4,$00,$00,$00,$77,$25,$25,$25,$27,$00,$00,$00,$D2  ; 5ECA
        .byte $92,$9E,$92,$D2,$00,$00,$00,$E8,$A8,$E8,$A8,$AE,$00,$00,$00,$8E  ; 5EDA
        .byte $88,$8C,$88,$EE,$00,$00,$00,$93,$D4,$F5,$B4,$93,$00,$00,$00,$B8  ; 5EEA
        .byte $20,$B0,$A0,$B8,$00,$00,$00,$30,$48,$58,$68,$30,$00,$00,$00,$10  ; 5EFA
        .byte $30,$10,$10,$38,$00,$00,$00,$30,$48,$10,$20,$78,$00,$00,$00,$30  ; 5F0A
        .byte $48,$10,$48,$30,$00,$00,$00,$40,$40,$50,$78,$10,$00,$00,$00,$78  ; 5F1A
        .byte $40,$70,$08,$70,$00,$00,$00,$30,$40,$70,$48,$30,$00,$00,$00,$78  ; 5F2A
        .byte $08,$08,$10,$10,$00,$00,$00,$30,$48,$30,$48,$30,$00,$00,$00,$30  ; 5F3A
        .byte $48,$38,$08,$30,$00,$00,$00,$00,$30,$00,$30,$00,$00,$00,$00,$00  ; 5F4A
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 5F5A
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 5F6A
        .byte $00,$00,$00,$00,$00,$00,$03,$FF,$C0,$02,$00,$40,$02,$00,$40,$02  ; 5F7A
        .byte $00,$40,$02,$00,$40,$02,$00,$40,$02,$00,$40,$02,$00,$40,$FE,$00  ; 5F8A
        .byte $7F,$80,$00,$01,$40,$00,$02,$20,$00,$04,$10,$00,$08,$08,$00,$10  ; 5F9A
        .byte $04,$00,$20,$02,$00,$40,$01,$00,$80,$00,$81,$00,$00,$42,$00,$00  ; 5FAA
        .byte $24,$00,$00,$18,$00,$08,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 5FBA
        .byte $00,$00,$00,$30,$00,$00,$30,$00,$00,$30,$00,$00,$00,$00,$00,$00  ; 5FCA
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 5FDA
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 5FEA
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 5FFA
        .byte $3F,$DD,$F7,$DD,$F7,$FF,$00,$00,$FF,$DF,$77,$DF,$7C,$DC,$00,$00  ; 600A
        .byte $00,$03,$03,$03,$03,$03  ; 601A
D_6020:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6020
D_6028:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6028
D_6030:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6030
D_6038:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6038
D_6040:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6040
D_6048:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6048
D_6050:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6050
D_6058:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6058
D_6060:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6060
D_6068:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6068
D_6070:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6070
D_6078:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6078
D_6080:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6080
D_6088:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6088
D_6090:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6090
D_6098:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6098
D_60A0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 60A0
D_60A8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 60A8
D_60B0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 60B0
D_60B8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 60B8
D_60C0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 60C0
D_60C8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 60C8
D_60D0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 60D0
D_60D8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 60D8
D_60E0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 60E0
D_60E8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 60E8
D_60F0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 60F0
D_60F8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 60F8
D_6100:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6100
D_6108:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6108
D_6110:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6110
D_6118:
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 6118
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 6128
        .byte $FF,$D5,$D5,$D5,$D5,$F5,$0D,$03,$00,$00,$00,$00,$00,$00,$00,$00  ; 6138
        .byte $03,$03,$03,$03,$0D,$0D,$0D,$0D,$7C,$DC,$5C,$5C,$70,$70,$70,$70  ; 6148
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6158
D_6160:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6160
D_6168:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6168
D_6170:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6170
D_6178:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6178
D_6180:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6180
D_6188:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6188
D_6190:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6190
D_6198:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6198
D_61A0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 61A0
D_61A8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 61A8
D_61B0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 61B0
D_61B8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 61B8
D_61C0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 61C0
D_61C8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 61C8
D_61D0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 61D0
D_61D8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 61D8
D_61E0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 61E0
D_61E8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 61E8
D_61F0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 61F0
D_61F8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 61F8
D_6200:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6200
D_6208:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6208
D_6210:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6210
D_6218:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6218
D_6220:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6220
D_6228:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6228
D_6230:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6230
D_6238:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6238
D_6240:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6240
D_6248:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6248
D_6250:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6250
D_6258:
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$FF,$77,$DD,$77,$DD,$77,$FD,$0F  ; 6258
        .byte $FF,$77,$DD,$77,$DD,$77,$DF,$7C,$FF,$77,$DD,$77,$DD,$77,$FD,$0D  ; 6268
        .byte $FF,$77,$DF,$77,$DF,$77,$DF,$57,$00,$00,$00,$00,$00,$00,$00,$00  ; 6278
        .byte $0D,$0D,$0D,$0D,$35,$3A,$3A,$3A,$70,$70,$70,$70,$BF,$AA,$AA,$AA  ; 6288
        .byte $00,$00,$00,$00,$FF,$AA,$AA,$AA  ; 6298
D_62A0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 62A0
D_62A8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 62A8
D_62B0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 62B0
D_62B8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 62B8
D_62C0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 62C0
D_62C8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 62C8
D_62D0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 62D0
D_62D8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 62D8
D_62E0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 62E0
D_62E8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 62E8
D_62F0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 62F0
D_62F8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 62F8
D_6300:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6300
D_6308:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6308
D_6310:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6310
D_6318:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6318
D_6320:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6320
D_6328:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6328
D_6330:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6330
D_6338:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6338
D_6340:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6340
D_6348:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6348
D_6350:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6350
D_6358:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6358
D_6360:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6360
D_6368:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6368
D_6370:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6370
D_6378:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6378
D_6380:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6380
D_6388:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6388
D_6390:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6390
D_6398:
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$35,$39,$39,$35,$35,$36,$35,$FA  ; 6398
        .byte $70,$70,$70,$70,$70,$70,$B0,$C0,$0D,$0D,$0E,$0E,$0D,$0D,$0E,$3A  ; 63A8
        .byte $5C,$5C,$5C,$5C,$5C,$9C,$AC,$B0,$00,$00,$00,$00,$00,$00,$00,$00  ; 63B8
        .byte $3A,$36,$39,$36,$D9,$E6,$D9,$D6,$AA,$7F,$C0,$C0,$C0,$C0,$C0,$C0  ; 63C8
        .byte $AA,$FE,$03,$03,$03,$03,$03,$03  ; 63D8
D_63E0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 63E0
D_63E8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 63E8
D_63F0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 63F0
D_63F8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 63F8
D_6400:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6400
D_6408:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6408
D_6410:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6410
D_6418:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6418
D_6420:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6420
D_6428:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6428
D_6430:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6430
D_6438:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6438
D_6440:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6440
D_6448:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6448
D_6450:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6450
D_6458:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6458
D_6460:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6460
D_6468:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6468
D_6470:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6470
D_6478:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6478
D_6480:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6480
D_6488:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6488
D_6490:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6490
D_6498:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6498
D_64A0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 64A0
D_64A8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 64A8
D_64B0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 64B0
D_64B8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 64B8
D_64C0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 64C0
D_64C8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 64C8
D_64D0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 64D0
D_64D8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$EA,$EA,$EA,$EA,$E6,$D9,$E6,$9B  ; 64D8
        .byte $C0,$C0,$C0,$C0,$C0,$C0,$C0,$00,$3A,$3A,$3A,$3A,$3A,$36,$39,$E6  ; 64E8
        .byte $B0,$B0,$B0,$B0,$B0,$70,$B0,$C0,$00,$00,$00,$00,$0F,$35,$35,$35  ; 64F8
        .byte $D9,$E6,$DB,$E7,$DB,$57,$57,$57,$C0,$C0,$00,$00,$00,$03,$03,$03  ; 6508
        .byte $03,$03,$0E,$0D,$FE,$55,$55,$55  ; 6518
D_6520:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6520
D_6528:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6528
D_6530:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6530
D_6538:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6538
D_6540:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6540
D_6548:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6548
D_6550:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6550
D_6558:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6558
D_6560:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6560
D_6568:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6568
D_6570:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6570
D_6578:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6578
D_6580:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6580
D_6588:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6588
D_6590:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6590
D_6598:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6598
D_65A0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 65A0
D_65A8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 65A8
D_65B0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 65B0
D_65B8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 65B8
D_65C0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 65C0
D_65C8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 65C8
D_65D0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 65D0
D_65D8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 65D8
D_65E0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 65E0
D_65E8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 65E8
D_65F0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 65F0
D_65F8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 65F8
D_6600:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6600
D_6608:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6608
D_6610:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6610
D_6618:
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$67,$9B,$67,$9B,$67,$5C,$5C,$5C  ; 6618
        .byte $00,$00,$00,$00,$00,$3F,$D5,$D5,$D9,$E6,$D9,$E6,$D9,$57,$57,$57  ; 6628
        .byte $C0,$C0,$C0,$C0,$C0,$C0,$00,$00,$35,$3F,$00,$01,$04,$04,$05,$05  ; 6638
        .byte $57,$FF,$00,$50,$04,$44,$14,$04,$03,$03,$00,$00,$10,$51,$11,$10  ; 6648
        .byte $55,$FF,$00,$00,$50,$11,$10,$51  ; 6658
D_6660:
        .byte $00,$00,$01,$0F,$1F,$FF,$F7,$C6  ; 6660
D_6668:
        .byte $00,$00,$80,$80,$E0,$F1,$FD,$EE  ; 6668
D_6670:
        .byte $00,$03,$0F,$3B,$6F,$CF,$C5,$A0  ; 6670
D_6678:
        .byte $C0,$98,$EE,$C3,$E1,$F3,$F9,$F8  ; 6678
D_6680:
        .byte $00,$00,$00,$00,$80,$40,$C0,$B0  ; 6680
D_6688:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6688
D_6690:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6690
D_6698:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6698
D_66A0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 66A0
D_66A8:
        .byte $00,$00,$00,$00,$00,$01,$1E,$6E  ; 66A8
D_66B0:
        .byte $00,$00,$00,$00,$E0,$70,$FE,$FF  ; 66B0
D_66B8:
        .byte $00,$00,$00,$00,$00,$00,$00,$80  ; 66B8
D_66C0:
        .byte $00,$00,$00,$00,$00,$00,$03,$1F  ; 66C0
D_66C8:
        .byte $00,$00,$00,$01,$0F,$7F,$FF,$F8  ; 66C8
D_66D0:
        .byte $00,$03,$1F,$FE,$FF,$BF,$3F,$7B  ; 66D0
D_66D8:
        .byte $00,$00,$C0,$E0,$38,$DC,$FF,$FC  ; 66D8
D_66E0:
        .byte $00,$00,$00,$00,$00,$00,$00,$FE  ; 66E0
D_66E8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 66E8
D_66F0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 66F0
D_66F8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 66F8
D_6700:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6700
D_6708:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6708
D_6710:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6710
D_6718:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6718
D_6720:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6720
D_6728:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6728
D_6730:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6730
D_6738:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6738
D_6740:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6740
D_6748:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6748
D_6750:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6750
D_6758:
        .byte $00,$00,$00,$00,$00,$00,$01,$07,$5C,$5C,$FC,$00,$54,$44,$54,$50  ; 6758
        .byte $D5,$D5,$FF,$00,$41,$41,$41,$41,$57,$57,$FF,$00,$15,$11,$11,$11  ; 6768
        .byte $00,$00,$00,$00,$04,$11,$10,$11,$05,$04,$04,$01,$00,$00,$00,$00  ; 6778
        .byte $14,$44,$04,$50,$00,$00,$00,$00,$54,$00,$00,$00,$00,$00,$00,$00  ; 6788
        .byte $10,$00,$00,$00,$00,$00,$00,$00  ; 6798
D_67A0:
        .byte $C2,$90,$38,$7E,$FE,$FE,$61,$87  ; 67A0
D_67A8:
        .byte $6F,$4F,$07,$39,$0A,$79,$FF,$BF  ; 67A8
D_67B0:
        .byte $33,$95,$CF,$89,$CC,$40,$73,$5F  ; 67B0
D_67B8:
        .byte $FA,$FF,$FF,$F5,$F1,$E4,$B8,$0F  ; 67B8
D_67C0:
        .byte $68,$F8,$FC,$FD,$FF,$EF,$DB,$D8  ; 67C0
D_67C8:
        .byte $00,$07,$18,$70,$C7,$81,$F0,$FE  ; 67C8
D_67D0:
        .byte $80,$60,$7E,$1F,$CF,$9F,$71,$00  ; 67D0
D_67D8:
        .byte $00,$00,$00,$C0,$B6,$09,$93,$3F  ; 67D8
D_67E0:
        .byte $01,$02,$0D,$1F,$F6,$E2,$C4,$88  ; 67E0
D_67E8:
        .byte $87,$BF,$EF,$FA,$FF,$79,$F8,$7D  ; 67E8
D_67F0:
        .byte $CA,$DD,$36,$FF,$FF,$FF,$7D,$00  ; 67F0
D_67F8:
        .byte $C0,$F8,$D5,$0D,$9B,$FE,$EF,$7E  ; 67F8
D_6800:
        .byte $7F,$FC,$E0,$8E,$97,$3F,$EF,$67  ; 6800
D_6808:
        .byte $70,$78,$31,$03,$07,$57,$A1,$F1  ; 6808
D_6810:
        .byte $77,$F7,$FF,$DE,$CF,$CF,$D7,$BB  ; 6810
D_6818:
        .byte $1E,$0F,$EF,$8F,$CF,$C3,$E1,$F8  ; 6818
D_6820:
        .byte $7E,$2D,$B6,$D6,$F1,$EF,$F7,$7F  ; 6820
D_6828:
        .byte $80,$E0,$F8,$7D,$FF,$FE,$F7,$E7  ; 6828
D_6830:
        .byte $00,$00,$00,$C0,$C0,$D8,$FE,$FF  ; 6830
D_6838:
        .byte $00,$00,$00,$00,$00,$00,$C0,$70  ; 6838
D_6840:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6840
D_6848:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6848
D_6850:
        .byte $00,$00,$00,$00,$0C,$1F,$37,$C7  ; 6850
D_6858:
        .byte $00,$00,$00,$00,$00,$00,$FC,$23  ; 6858
D_6860:
        .byte $00,$00,$00,$00,$00,$00,$00,$FF  ; 6860
D_6868:
        .byte $00,$00,$00,$00,$00,$00,$80,$FF  ; 6868
D_6870:
        .byte $00,$00,$00,$00,$00,$0C,$FF,$E7  ; 6870
D_6878:
        .byte $00,$00,$00,$00,$00,$00,$00,$80  ; 6878
D_6880:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6880
D_6888:
        .byte $00,$00,$00,$00,$00,$01,$07,$1F  ; 6888
D_6890:
        .byte $00,$00,$0F,$7F,$EF,$DE,$82,$F1  ; 6890
D_6898:
        .byte $1B,$7F,$FF,$AE,$89,$1F,$FE,$FF,$44,$00,$00,$00,$00,$00,$00,$00  ; 6898
        .byte $41,$00,$00,$00,$00,$00,$00,$00,$11,$00,$00,$00,$00,$00,$00,$00  ; 68A8
        .byte $04,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 68B8
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 68C8
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 68D8
D_68E0:
        .byte $DE,$FF,$FD,$08,$00,$40,$1F,$00  ; 68E0
D_68E8:
        .byte $FE,$F4,$E7,$0A,$00,$00,$FB,$00  ; 68E8
D_68F0:
        .byte $9D,$7E,$FF,$8A,$80,$00,$C8,$00  ; 68F0
D_68F8:
        .byte $A7,$CF,$FF,$91,$04,$07,$7F,$00  ; 68F8
D_6900:
        .byte $FE,$FF,$FF,$52,$A0,$FE,$8F,$00  ; 6900
D_6908:
        .byte $FF,$7F,$DF,$90,$01,$00,$B2,$00  ; 6908
D_6910:
        .byte $84,$F1,$FD,$C8,$1B,$7F,$FF,$00  ; 6910
D_6918:
        .byte $7D,$F6,$F8,$A1,$28,$FF,$FF,$00  ; 6918
D_6920:
        .byte $02,$01,$90,$D5,$FF,$FF,$FF,$00  ; 6920
D_6928:
        .byte $7B,$2F,$01,$33,$E8,$F8,$FF,$00  ; 6928
D_6930:
        .byte $41,$CC,$00,$5A,$2A,$3D,$D4,$0A  ; 6930
D_6938:
        .byte $0F,$01,$6F,$AA,$01,$FF,$AA,$00  ; 6938
D_6940:
        .byte $7B,$1C,$FF,$45,$10,$A2,$B6,$00  ; 6940
D_6948:
        .byte $FC,$FE,$75,$22,$04,$F5,$FD,$00  ; 6948
D_6950:
        .byte $CB,$E7,$53,$54,$A9,$7D,$B6,$00  ; 6950
D_6958:
        .byte $9C,$8C,$AA,$80,$EE,$FC,$CE,$00  ; 6958
D_6960:
        .byte $7F,$DF,$9B,$40,$81,$DB,$66,$00  ; 6960
D_6968:
        .byte $CF,$FF,$DB,$08,$00,$DD,$67,$05  ; 6968
D_6970:
        .byte $FC,$FE,$D7,$99,$48,$6E,$FF,$C0  ; 6970
D_6978:
        .byte $38,$AC,$7C,$62,$52,$92,$FF,$00  ; 6978
D_6980:
        .byte $00,$00,$00,$01,$C2,$7F,$FF,$00  ; 6980
D_6988:
        .byte $0B,$3F,$5E,$BC,$27,$FC,$FF,$00  ; 6988
D_6990:
        .byte $0C,$90,$63,$EF,$DC,$32,$FF,$00  ; 6990
D_6998:
        .byte $C8,$5C,$7F,$3F,$65,$3F,$FF,$00  ; 6998
D_69A0:
        .byte $3F,$07,$03,$A1,$08,$81,$FF,$00  ; 69A0
D_69A8:
        .byte $E0,$F3,$F8,$FE,$41,$10,$FF,$00  ; 69A8
D_69B0:
        .byte $03,$78,$F0,$14,$69,$00,$FF,$00  ; 69B0
D_69B8:
        .byte $E0,$FF,$1F,$73,$4C,$01,$FF,$00  ; 69B8
D_69C0:
        .byte $07,$1B,$7F,$E4,$D2,$FF,$FC,$00  ; 69C0
D_69C8:
        .byte $FF,$FF,$E7,$4A,$59,$13,$00,$00  ; 69C8
D_69D0:
        .byte $E3,$F9,$F7,$81,$48,$71,$00,$00  ; 69D0
D_69D8:
        .byte $FF,$BF,$EE,$00,$A4,$FC,$0D,$00,$00,$00,$00,$11,$44,$45,$11,$54  ; 69D8
        .byte $00,$00,$04,$11,$44,$55,$04,$51,$00,$00,$00,$11,$44,$54,$45,$11  ; 69E8
        .byte $00,$00,$00,$11,$00,$10,$00,$11,$00,$00,$00,$00,$00,$00,$00,$00  ; 69F8
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 6A08
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6A18
D_6A20:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6A20
D_6A28:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6A28
D_6A30:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6A30
D_6A38:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6A38
D_6A40:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6A40
D_6A48:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6A48
D_6A50:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6A50
D_6A58:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6A58
D_6A60:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6A60
D_6A68:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6A68
D_6A70:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6A70
D_6A78:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6A78
D_6A80:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6A80
D_6A88:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6A88
D_6A90:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$54  ; 6A90
D_6A98:
        .byte $AA,$55,$AA,$55,$AA,$55,$C0,$00  ; 6A98
D_6AA0:
        .byte $AA,$55,$AA,$55,$AA,$55,$00,$00  ; 6AA0
D_6AA8:
        .byte $AF,$55,$AF,$55,$AF,$55,$07,$07  ; 6AA8
D_6AB0:
        .byte $76,$DF,$76,$DF,$77,$DD,$8F,$81  ; 6AB0
D_6AB8:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$15  ; 6AB8
D_6AC0:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6AC0
D_6AC8:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6AC8
D_6AD0:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6AD0
D_6AD8:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6AD8
D_6AE0:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6AE0
D_6AE8:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6AE8
D_6AF0:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6AF0
D_6AF8:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6AF8
D_6B00:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6B00
D_6B08:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6B08
D_6B10:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6B10
D_6B18:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55,$15,$04,$11,$55,$45,$11,$00,$11  ; 6B18
        .byte $55,$41,$10,$55,$44,$11,$44,$15,$44,$54,$40,$51,$44,$10,$44,$54  ; 6B28
        .byte $00,$00,$44,$00,$04,$00,$44,$11,$00,$00,$00,$00,$00,$00,$00,$00  ; 6B38
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 6B48
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6B58
D_6B60:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6B60
D_6B68:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6B68
D_6B70:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6B70
D_6B78:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6B78
D_6B80:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6B80
D_6B88:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6B88
D_6B90:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6B90
D_6B98:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6B98
D_6BA0:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6BA0
D_6BA8:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6BA8
D_6BB0:
        .byte $AA,$55,$AA,$55,$AA,$55,$AB,$5D  ; 6BB0
D_6BB8:
        .byte $AA,$55,$AA,$55,$AA,$5D,$77,$DD  ; 6BB8
D_6BC0:
        .byte $AA,$55,$AA,$5D,$F7,$DD,$77,$DD  ; 6BC0
D_6BC8:
        .byte $AA,$54,$C0,$DD,$77,$DD,$77,$DD  ; 6BC8
D_6BD0:
        .byte $C0,$00,$00,$DD,$77,$DD,$77,$DD  ; 6BD0
D_6BD8:
        .byte $00,$00,$00,$DD,$77,$DD,$77,$DD  ; 6BD8
D_6BE0:
        .byte $00,$00,$00,$DD,$77,$DD,$77,$DD  ; 6BE0
D_6BE8:
        .byte $04,$04,$06,$DD,$77,$DD,$77,$DD  ; 6BE8
D_6BF0:
        .byte $01,$01,$06,$DD,$77,$DD,$77,$DD  ; 6BF0
D_6BF8:
        .byte $01,$00,$00,$DD,$77,$DD,$77,$DD  ; 6BF8
D_6C00:
        .byte $AA,$15,$01,$DD,$77,$DD,$77,$DD  ; 6C00
D_6C08:
        .byte $AA,$55,$AA,$DD,$77,$DD,$77,$DD  ; 6C08
D_6C10:
        .byte $AA,$55,$AA,$55,$AA,$DD,$77,$DD  ; 6C10
D_6C18:
        .byte $AA,$55,$AA,$55,$AA,$55,$6A,$DD  ; 6C18
D_6C20:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6C20
D_6C28:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6C28
D_6C30:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6C30
D_6C38:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6C38
D_6C40:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6C40
D_6C48:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6C48
D_6C50:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6C50
D_6C58:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55,$55,$00,$55,$41,$15,$55,$55,$00  ; 6C58
        .byte $54,$01,$55,$55,$54,$40,$15,$45,$40,$10,$54,$54,$50,$55,$41,$44  ; 6C68
        .byte $00,$01,$44,$00,$11,$00,$50,$40,$00,$00,$00,$00,$00,$00,$00,$00  ; 6C78
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 6C88
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6C98
D_6CA0:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6CA0
D_6CA8:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6CA8
D_6CB0:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6CB0
D_6CB8:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6CB8
D_6CC0:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6CC0
D_6CC8:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6CC8
D_6CD0:
        .byte $AA,$55,$AA,$55,$AA,$55,$AF,$5D  ; 6CD0
D_6CD8:
        .byte $AA,$55,$AA,$55,$AB,$5D,$77,$DD  ; 6CD8
D_6CE0:
        .byte $AA,$55,$AB,$7D,$77,$DD,$77,$DD  ; 6CE0
D_6CE8:
        .byte $AB,$5D,$77,$DD,$77,$DD,$77,$DD  ; 6CE8
D_6CF0:
        .byte $77,$DD,$77,$DD,$77,$DD,$77,$DD  ; 6CF0
D_6CF8:
        .byte $77,$DD,$77,$DD,$77,$DD,$77,$DD  ; 6CF8
D_6D00:
        .byte $77,$DD,$77,$DD,$77,$DD,$77,$DD  ; 6D00
D_6D08:
        .byte $77,$DD,$77,$DD,$77,$DD,$77,$DD  ; 6D08
D_6D10:
        .byte $77,$DD,$77,$DD,$77,$DD,$77,$DD  ; 6D10
D_6D18:
        .byte $77,$DD,$77,$DD,$77,$DD,$77,$DD  ; 6D18
D_6D20:
        .byte $77,$DD,$77,$DD,$77,$DD,$77,$DD  ; 6D20
D_6D28:
        .byte $77,$DD,$77,$DD,$77,$DD,$77,$DD  ; 6D28
D_6D30:
        .byte $77,$DD,$77,$DD,$77,$DD,$77,$DD  ; 6D30
D_6D38:
        .byte $77,$DD,$77,$DD,$77,$DD,$77,$DD  ; 6D38
D_6D40:
        .byte $77,$DD,$77,$DD,$77,$DD,$77,$DD  ; 6D40
D_6D48:
        .byte $77,$DD,$77,$DD,$77,$DD,$77,$DD  ; 6D48
D_6D50:
        .byte $77,$DD,$77,$DD,$77,$DD,$77,$DD  ; 6D50
D_6D58:
        .byte $77,$DD,$77,$DD,$77,$DD,$77,$DD  ; 6D58
D_6D60:
        .byte $6A,$DD,$77,$DD,$77,$DD,$77,$DD  ; 6D60
D_6D68:
        .byte $AA,$55,$6A,$DF,$77,$DD,$77,$DD  ; 6D68
D_6D70:
        .byte $AA,$55,$AA,$55,$6A,$DD,$77,$DD  ; 6D70
D_6D78:
        .byte $AA,$55,$AA,$55,$AA,$55,$7A,$DD  ; 6D78
D_6D80:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6D80
D_6D88:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6D88
D_6D90:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6D90
D_6D98:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55,$41,$54,$00,$55,$05,$55,$15,$15  ; 6D98
        .byte $11,$44,$15,$51,$55,$14,$40,$55,$11,$44,$41,$51,$55,$44,$10,$54  ; 6DA8
        .byte $00,$04,$10,$00,$01,$04,$00,$04,$00,$00,$00,$00,$00,$00,$00,$00  ; 6DB8
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 6DC8
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6DD8
D_6DE0:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6DE0
D_6DE8:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; 6DE8
D_6DF0:
        .byte $AA,$55,$AA,$55,$AA,$55,$A8,$80  ; 6DF0
D_6DF8:
        .byte $AA,$55,$AA,$55,$A8,$80,$00,$00  ; 6DF8
D_6E00:
        .byte $AA,$55,$A8,$80,$00,$00,$00,$00  ; 6E00
D_6E08:
        .byte $A8,$80,$00,$00,$00,$00,$00,$00  ; 6E08
D_6E10:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6E10
D_6E18:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6E18
D_6E20:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6E20
D_6E28:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6E28
D_6E30:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6E30
D_6E38:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6E38
D_6E40:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6E40
D_6E48:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6E48
D_6E50:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6E50
D_6E58:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6E58
D_6E60:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6E60
D_6E68:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6E68
D_6E70:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6E70
D_6E78:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6E78
D_6E80:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6E80
D_6E88:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6E88
D_6E90:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6E90
D_6E98:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6E98
D_6EA0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6EA0
D_6EA8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6EA8
D_6EB0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6EB0
D_6EB8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6EB8
D_6EC0:
        .byte $0A,$00,$00,$00,$00,$00,$00,$00  ; 6EC0
D_6EC8:
        .byte $AA,$D5,$0A,$00,$00,$00,$00,$00  ; 6EC8
D_6ED0:
        .byte $AA,$55,$AA,$D5,$0A,$00,$00,$00  ; 6ED0
D_6ED8:
        .byte $AA,$55,$AA,$55,$AA,$D5,$0A,$00,$50,$11,$50,$55,$00,$54,$55,$10  ; 6ED8
        .byte $45,$11,$44,$41,$55,$55,$55,$40,$54,$10,$55,$14,$51,$55,$40,$00  ; 6EE8
        .byte $00,$00,$11,$00,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 6EF8
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$05  ; 6F08
        .byte $00,$00,$01,$05,$15,$57,$5B,$7B  ; 6F18
D_6F20:
        .byte $AA,$55,$B0,$00,$00,$00,$00,$00  ; 6F20
D_6F28:
        .byte $A8,$00,$00,$00,$00,$00,$00,$00  ; 6F28
D_6F30:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6F30
D_6F38:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6F38
D_6F40:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6F40
D_6F48:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6F48
D_6F50:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6F50
D_6F58:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6F58
D_6F60:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6F60
D_6F68:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6F68
D_6F70:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6F70
D_6F78:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6F78
D_6F80:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6F80
D_6F88:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6F88
D_6F90:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6F90
D_6F98:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6F98
D_6FA0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6FA0
D_6FA8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6FA8
D_6FB0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6FB0
D_6FB8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6FB8
D_6FC0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6FC0
D_6FC8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6FC8
D_6FD0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6FD0
D_6FD8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6FD8
D_6FE0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6FE0
D_6FE8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6FE8
D_6FF0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6FF0
D_6FF8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 6FF8
D_7000:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 7000
D_7008:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 7008
D_7010:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 7010
D_7018:
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 7018
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 7028
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 7038
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$3F,$3E,$3A,$2A,$2A,$26,$29,$95  ; 7048
        .byte $96,$9B,$AB,$9B,$9B,$5B,$6F,$6F  ; 7058
D_7060:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 7060
D_7068:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 7068
D_7070:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 7070
D_7078:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 7078
D_7080:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 7080
D_7088:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 7088
D_7090:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 7090
D_7098:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 7098
D_70A0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 70A0
D_70A8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 70A8
D_70B0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 70B0
D_70B8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 70B8
D_70C0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 70C0
D_70C8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 70C8
D_70D0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 70D0
D_70D8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 70D8
D_70E0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 70E0
D_70E8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 70E8
D_70F0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 70F0
D_70F8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 70F8
D_7100:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 7100
D_7108:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 7108
D_7110:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 7110
D_7118:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 7118
D_7120:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 7120
D_7128:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 7128
D_7130:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 7130
D_7138:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 7138
D_7140:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 7140
D_7148:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 7148
D_7150:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 7150
D_7158:
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 7158
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 7168
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 7178
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$99,$A5,$A5,$A5,$A5,$AA,$AB,$AF  ; 7188
        .byte $6E,$6B,$6F,$6F,$7F,$FE,$FB,$EF  ; 7198
D_71A0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 71A0
D_71A8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 71A8
D_71B0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 71B0
D_71B8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 71B8
D_71C0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 71C0
D_71C8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 71C8
D_71D0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 71D0
D_71D8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 71D8
D_71E0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 71E0
D_71E8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 71E8
D_71F0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 71F0
D_71F8:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 71F8
D_7200:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 7200
D_7208:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 7208
D_7210:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 7210
D_7218:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 7218
D_7220:
        .byte $00,$00,$00,$00,$00,$00,$00  ; 7220
D_7227:
        .byte $00  ; 7227
D_7228:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 7228
D_7230:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 7230
D_7238:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 7238
D_7240:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 7240
D_7248:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 7248
D_7250:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 7250
D_7258:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 7258
D_7260:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 7260
D_7268:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 7268
D_7270:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 7270
D_7278:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 7278
D_7280:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 7280
D_7288:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 7288
D_7290:
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 7290
D_7298:
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 7298
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 72A8
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 72B8
D_72C0:
        .byte $60  ; 72C0
D_72C1:
        .byte $06,$60,$06,$60,$06,$60,$06,$60,$06,$60,$06,$60,$06,$60,$06,$60  ; 72C1
        .byte $06,$60,$06,$60,$06,$60,$06,$60,$06,$60,$06,$60,$06,$60,$06,$60  ; 72D1
        .byte $06,$60,$06,$60,$06,$60,$06,$60,$06,$60,$06,$60,$06,$60,$06,$60  ; 72E1
        .byte $06,$60,$06,$60,$06,$60,$06,$60,$06,$60,$06,$60,$06,$60,$06,$60  ; 72F1
        .byte $06,$60,$06,$60,$06,$60,$06,$60,$06,$60,$06,$60,$06,$60,$06,$60  ; 7301
        .byte $06,$60,$06,$60,$06,$60,$06,$60,$06,$60,$06,$60,$06,$00,$00,$66  ; 7311
        .byte $00,$CC,$00,$32,$01,$98,$01,$FE,$01,$64,$02,$CA,$02,$30,$03,$96  ; 7321
        .byte $03,$FC,$03,$62,$04,$C8,$04,$2E,$05,$94,$05,$FA,$05,$60,$06,$60  ; 7331
        .byte $06,$60,$06,$60,$06,$60,$06,$60,$06,$60,$06,$60,$06,$60,$06,$60  ; 7341
        .byte $06,$60,$06,$60,$06,$60,$06,$60,$06,$60,$06,$60,$06,$60,$06,$60  ; 7351
        .byte $06,$60,$06,$60,$06,$60,$06,$60,$06,$60,$06,$60,$06  ; 7361
D_736E:
        .byte $5C,$64,$6C,$75,$7E,$87,$91,$9A,$A4,$AE,$B9,$C3,$CE,$D9,$E4,$F0  ; 736E
        .byte $FC,$08,$15,$21,$2E,$3C,$4A,$58,$66,$75,$84,$93,$A3,$B3,$C4,$D5  ; 737E
        .byte $E6,$F8,$0A,$1D,$30,$44,$58,$6C,$81,$97,$AD,$C4,$DB,$F2,$0B,$24  ; 738E
        .byte $3D,$57,$72,$8D,$A9,$C6,$E3,$01,$20,$3F,$5F,$80,$A2,$C5,$E8,$0C  ; 739E
D_73AE:
        .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01  ; 73AE
        .byte $01,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02  ; 73BE
        .byte $02,$02,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$04,$04  ; 73CE
        .byte $04,$04,$04,$04,$04,$04,$04,$05,$05,$05,$05,$05,$05,$05,$05,$06  ; 73DE
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 73EE
        .byte $00,$00  ; 73FE
copy_horizon_buf0:
        nop                             ; 7400
        pha                             ; 7401
        lda $05C0                       ; 7402
        sta $91                         ; 7405
        ldy D_A6BC                      ; 7407
        lda ($90),y                     ; 740A
        sta D_4660,x                    ; 740C
        ldy D_A6BD                      ; 740F
        lda ($90),y                     ; 7412
        sta D_4668,x                    ; 7414
        ldy D_A6BE                      ; 7417
        lda ($90),y                     ; 741A
        sta D_4670,x                    ; 741C
        ldy D_A6BF                      ; 741F
        lda ($90),y                     ; 7422
        sta D_4678,x                    ; 7424
        ldy D_A6C0                      ; 7427
        lda ($90),y                     ; 742A
        sta D_4680,x                    ; 742C
        ldy D_A6C1                      ; 742F
        lda ($90),y                     ; 7432
        sta D_4688,x                    ; 7434
        ldy D_A6C2                      ; 7437
        lda ($90),y                     ; 743A
        sta D_4690,x                    ; 743C
        ldy D_A6C3                      ; 743F
        lda ($90),y                     ; 7442
        sta D_4698,x                    ; 7444
        ldy D_A6C4                      ; 7447
        lda ($90),y                     ; 744A
        sta D_46A0,x                    ; 744C
        ldy D_A6C5                      ; 744F
        lda ($90),y                     ; 7452
        sta D_46A8,x                    ; 7454
        ldy D_A6C6                      ; 7457
        lda ($90),y                     ; 745A
        sta D_46B0,x                    ; 745C
        ldy D_A6C7                      ; 745F
        lda ($90),y                     ; 7462
        sta D_46B8,x                    ; 7464
        ldy D_A6C8                      ; 7467
        lda ($90),y                     ; 746A
        sta D_46C0,x                    ; 746C
        ldy D_A6C9                      ; 746F
        lda ($90),y                     ; 7472
        sta D_46C8,x                    ; 7474
        ldy D_A6CA                      ; 7477
        lda ($90),y                     ; 747A
        sta D_46D0,x                    ; 747C
        ldy D_A6CB                      ; 747F
        lda ($90),y                     ; 7482
        sta D_46D8,x                    ; 7484
        ldy D_A6CC                      ; 7487
        lda ($90),y                     ; 748A
        sta D_46E0,x                    ; 748C
        ldy D_A6CD                      ; 748F
        lda ($90),y                     ; 7492
        sta D_46E8,x                    ; 7494
        ldy D_A6CE                      ; 7497
        lda ($90),y                     ; 749A
        sta D_46F0,x                    ; 749C
        ldy D_A6CF                      ; 749F
        lda ($90),y                     ; 74A2
        sta D_46F8,x                    ; 74A4
        ldy D_A6D0                      ; 74A7
        lda ($90),y                     ; 74AA
        sta D_4700,x                    ; 74AC
        ldy D_A6D1                      ; 74AF
        lda ($90),y                     ; 74B2
        sta D_4708,x                    ; 74B4
        ldy D_A6D2                      ; 74B7
        lda ($90),y                     ; 74BA
        sta D_4710,x                    ; 74BC
        ldy D_A6D3                      ; 74BF
        lda ($90),y                     ; 74C2
        sta D_4718,x                    ; 74C4
        ldy D_A6D4                      ; 74C7
        lda ($90),y                     ; 74CA
        sta D_4720,x                    ; 74CC
        ldy D_A6D5                      ; 74CF
        lda ($90),y                     ; 74D2
        sta D_4728,x                    ; 74D4
        ldy D_A6D6                      ; 74D7
        lda ($90),y                     ; 74DA
        sta D_4730,x                    ; 74DC
        ldy D_A6D7                      ; 74DF
        lda ($90),y                     ; 74E2
        sta D_4738,x                    ; 74E4
        ldy D_A6D8                      ; 74E7
        lda ($90),y                     ; 74EA
        sta D_4740,x                    ; 74EC
        ldy D_A6D9                      ; 74EF
        lda ($90),y                     ; 74F2
        sta D_4748,x                    ; 74F4
        ldy D_A6DA                      ; 74F7
        lda ($90),y                     ; 74FA
        sta D_4750,x                    ; 74FC
        ldy D_A6DB                      ; 74FF
        lda ($90),y                     ; 7502
        sta D_4758,x                    ; 7504
        inc $91                         ; 7507
        ldy D_A6DC                      ; 7509
        lda ($90),y                     ; 750C
        sta D_47A0,x                    ; 750E
        ldy D_A6DD                      ; 7511
        lda ($90),y                     ; 7514
        sta D_47A8,x                    ; 7516
        ldy D_A6DE                      ; 7519
        lda ($90),y                     ; 751C
        sta D_47B0,x                    ; 751E
        ldy D_A6DF                      ; 7521
        lda ($90),y                     ; 7524
        sta D_47B8,x                    ; 7526
        ldy D_A6E0                      ; 7529
        lda ($90),y                     ; 752C
        sta D_47C0,x                    ; 752E
        ldy D_A6E1                      ; 7531
        lda ($90),y                     ; 7534
        sta D_47C8,x                    ; 7536
        ldy D_A6E2                      ; 7539
        lda ($90),y                     ; 753C
        sta D_47D0,x                    ; 753E
        ldy D_A6E3                      ; 7541
        lda ($90),y                     ; 7544
        sta D_47D8,x                    ; 7546
        ldy D_A6E4                      ; 7549
        lda ($90),y                     ; 754C
        sta D_47E0,x                    ; 754E
        ldy D_A6E5                      ; 7551
        lda ($90),y                     ; 7554
        sta D_47E8,x                    ; 7556
        ldy D_A6E6                      ; 7559
        lda ($90),y                     ; 755C
        sta D_47F0,x                    ; 755E
        ldy D_A6E7                      ; 7561
        lda ($90),y                     ; 7564
        sta D_47F8,x                    ; 7566
        ldy D_A6E8                      ; 7569
        lda ($90),y                     ; 756C
        sta D_4800,x                    ; 756E
        ldy D_A6E9                      ; 7571
        lda ($90),y                     ; 7574
        sta D_4808,x                    ; 7576
        ldy D_A6EA                      ; 7579
        lda ($90),y                     ; 757C
        sta D_4810,x                    ; 757E
        ldy D_A6EB                      ; 7581
        lda ($90),y                     ; 7584
        sta D_4818,x                    ; 7586
        ldy D_A6EC                      ; 7589
        lda ($90),y                     ; 758C
        sta D_4820,x                    ; 758E
        ldy D_A6ED                      ; 7591
        lda ($90),y                     ; 7594
        sta D_4828,x                    ; 7596
        ldy D_A6EE                      ; 7599
        lda ($90),y                     ; 759C
        sta D_4830,x                    ; 759E
        ldy D_A6EF                      ; 75A1
        lda ($90),y                     ; 75A4
        sta D_4838,x                    ; 75A6
        ldy D_A6F0                      ; 75A9
        lda ($90),y                     ; 75AC
        sta D_4840,x                    ; 75AE
        ldy D_A6F1                      ; 75B1
        lda ($90),y                     ; 75B4
        sta D_4848,x                    ; 75B6
        ldy D_A6F2                      ; 75B9
        lda ($90),y                     ; 75BC
        sta D_4850,x                    ; 75BE
        ldy D_A6F3                      ; 75C1
        lda ($90),y                     ; 75C4
        sta D_4858,x                    ; 75C6
        ldy D_A6F4                      ; 75C9
        lda ($90),y                     ; 75CC
        sta D_4860,x                    ; 75CE
        ldy D_A6F5                      ; 75D1
        lda ($90),y                     ; 75D4
        sta D_4868,x                    ; 75D6
        ldy D_A6F6                      ; 75D9
        lda ($90),y                     ; 75DC
        sta D_4870,x                    ; 75DE
        ldy D_A6F7                      ; 75E1
        lda ($90),y                     ; 75E4
        sta D_4878,x                    ; 75E6
        ldy D_A6F8                      ; 75E9
        lda ($90),y                     ; 75EC
        sta D_4880,x                    ; 75EE
        ldy D_A6F9                      ; 75F1
        lda ($90),y                     ; 75F4
        sta D_4888,x                    ; 75F6
        ldy D_A6FA                      ; 75F9
        lda ($90),y                     ; 75FC
        sta D_4890,x                    ; 75FE
        ldy D_A6FB                      ; 7601
        lda ($90),y                     ; 7604
        sta D_4898,x                    ; 7606
        inc $91                         ; 7609
        ldy D_A6FC                      ; 760B
        lda ($90),y                     ; 760E
        sta D_48E0,x                    ; 7610
        ldy D_A6FD                      ; 7613
        lda ($90),y                     ; 7616
        sta D_48E8,x                    ; 7618
        ldy D_A6FE                      ; 761B
        lda ($90),y                     ; 761E
        sta D_48F0,x                    ; 7620
        ldy D_A6FF                      ; 7623
        lda ($90),y                     ; 7626
        sta D_48F8,x                    ; 7628
        ldy D_A700                      ; 762B
        lda ($90),y                     ; 762E
        sta D_4900,x                    ; 7630
        ldy D_A701                      ; 7633
        lda ($90),y                     ; 7636
        sta D_4908,x                    ; 7638
        ldy D_A702                      ; 763B
        lda ($90),y                     ; 763E
        sta D_4910,x                    ; 7640
        ldy D_A703                      ; 7643
        lda ($90),y                     ; 7646
        sta D_4918,x                    ; 7648
        ldy D_A704                      ; 764B
        lda ($90),y                     ; 764E
        sta D_4920,x                    ; 7650
        ldy D_A705                      ; 7653
        lda ($90),y                     ; 7656
        sta D_4928,x                    ; 7658
        ldy D_A706                      ; 765B
        lda ($90),y                     ; 765E
        sta D_4930,x                    ; 7660
        ldy D_A707                      ; 7663
        lda ($90),y                     ; 7666
        sta D_4938,x                    ; 7668
        ldy D_A708                      ; 766B
        lda ($90),y                     ; 766E
        sta D_4940,x                    ; 7670
        ldy D_A709                      ; 7673
        lda ($90),y                     ; 7676
        sta D_4948,x                    ; 7678
        ldy D_A70A                      ; 767B
        lda ($90),y                     ; 767E
        sta D_4950,x                    ; 7680
        ldy D_A70B                      ; 7683
        lda ($90),y                     ; 7686
        sta D_4958,x                    ; 7688
        ldy D_A70C                      ; 768B
        lda ($90),y                     ; 768E
        sta D_4960,x                    ; 7690
        ldy D_A70D                      ; 7693
        lda ($90),y                     ; 7696
        sta D_4968,x                    ; 7698
        ldy D_A70E                      ; 769B
        lda ($90),y                     ; 769E
        sta D_4970,x                    ; 76A0
        ldy D_A70F                      ; 76A3
        lda ($90),y                     ; 76A6
        sta D_4978,x                    ; 76A8
        ldy D_A710                      ; 76AB
        lda ($90),y                     ; 76AE
        sta D_4980,x                    ; 76B0
        ldy D_A711                      ; 76B3
        lda ($90),y                     ; 76B6
        sta D_4988,x                    ; 76B8
        ldy D_A712                      ; 76BB
        lda ($90),y                     ; 76BE
        sta D_4990,x                    ; 76C0
        ldy D_A713                      ; 76C3
        lda ($90),y                     ; 76C6
        sta D_4998,x                    ; 76C8
        ldy D_A714                      ; 76CB
        lda ($90),y                     ; 76CE
        sta D_49A0,x                    ; 76D0
        ldy D_A715                      ; 76D3
        lda ($90),y                     ; 76D6
        sta D_49A8,x                    ; 76D8
        ldy D_A716                      ; 76DB
        lda ($90),y                     ; 76DE
        sta D_49B0,x                    ; 76E0
        ldy D_A717                      ; 76E3
        lda ($90),y                     ; 76E6
        sta D_49B8,x                    ; 76E8
        ldy D_A718                      ; 76EB
        lda ($90),y                     ; 76EE
        sta D_49C0,x                    ; 76F0
        ldy D_A719                      ; 76F3
        lda ($90),y                     ; 76F6
        sta D_49C8,x                    ; 76F8
        ldy D_A71A                      ; 76FB
        lda ($90),y                     ; 76FE
        sta D_49D0,x                    ; 7700
        ldy D_A71B                      ; 7703
        lda ($90),y                     ; 7706
        sta D_49D8,x                    ; 7708
        inc $90                         ; 770B
        pla                             ; 770D
        rts                             ; 770E
copy_horizon_buf1:
        nop                             ; 770F
        pha                             ; 7710
        lda $05C0                       ; 7711
        sta $91                         ; 7714
        ldy D_A6BC                      ; 7716
        lda ($90),y                     ; 7719
        sta D_6660,x                    ; 771B
        ldy D_A6BD                      ; 771E
        lda ($90),y                     ; 7721
        sta D_6668,x                    ; 7723
        ldy D_A6BE                      ; 7726
        lda ($90),y                     ; 7729
        sta D_6670,x                    ; 772B
        ldy D_A6BF                      ; 772E
        lda ($90),y                     ; 7731
        sta D_6678,x                    ; 7733
        ldy D_A6C0                      ; 7736
        lda ($90),y                     ; 7739
        sta D_6680,x                    ; 773B
        ldy D_A6C1                      ; 773E
        lda ($90),y                     ; 7741
        sta D_6688,x                    ; 7743
        ldy D_A6C2                      ; 7746
        lda ($90),y                     ; 7749
        sta D_6690,x                    ; 774B
        ldy D_A6C3                      ; 774E
        lda ($90),y                     ; 7751
        sta D_6698,x                    ; 7753
        ldy D_A6C4                      ; 7756
        lda ($90),y                     ; 7759
        sta D_66A0,x                    ; 775B
        ldy D_A6C5                      ; 775E
        lda ($90),y                     ; 7761
        sta D_66A8,x                    ; 7763
        ldy D_A6C6                      ; 7766
        lda ($90),y                     ; 7769
        sta D_66B0,x                    ; 776B
        ldy D_A6C7                      ; 776E
        lda ($90),y                     ; 7771
        sta D_66B8,x                    ; 7773
        ldy D_A6C8                      ; 7776
        lda ($90),y                     ; 7779
        sta D_66C0,x                    ; 777B
        ldy D_A6C9                      ; 777E
        lda ($90),y                     ; 7781
        sta D_66C8,x                    ; 7783
        ldy D_A6CA                      ; 7786
        lda ($90),y                     ; 7789
        sta D_66D0,x                    ; 778B
        ldy D_A6CB                      ; 778E
        lda ($90),y                     ; 7791
        sta D_66D8,x                    ; 7793
        ldy D_A6CC                      ; 7796
        lda ($90),y                     ; 7799
        sta D_66E0,x                    ; 779B
        ldy D_A6CD                      ; 779E
        lda ($90),y                     ; 77A1
        sta D_66E8,x                    ; 77A3
        ldy D_A6CE                      ; 77A6
        lda ($90),y                     ; 77A9
        sta D_66F0,x                    ; 77AB
        ldy D_A6CF                      ; 77AE
        lda ($90),y                     ; 77B1
        sta D_66F8,x                    ; 77B3
        ldy D_A6D0                      ; 77B6
        lda ($90),y                     ; 77B9
        sta D_6700,x                    ; 77BB
        ldy D_A6D1                      ; 77BE
        lda ($90),y                     ; 77C1
        sta D_6708,x                    ; 77C3
        ldy D_A6D2                      ; 77C6
        lda ($90),y                     ; 77C9
        sta D_6710,x                    ; 77CB
        ldy D_A6D3                      ; 77CE
        lda ($90),y                     ; 77D1
        sta D_6718,x                    ; 77D3
        ldy D_A6D4                      ; 77D6
        lda ($90),y                     ; 77D9
        sta D_6720,x                    ; 77DB
        ldy D_A6D5                      ; 77DE
        lda ($90),y                     ; 77E1
        sta D_6728,x                    ; 77E3
        ldy D_A6D6                      ; 77E6
        lda ($90),y                     ; 77E9
        sta D_6730,x                    ; 77EB
        ldy D_A6D7                      ; 77EE
        lda ($90),y                     ; 77F1
        sta D_6738,x                    ; 77F3
        ldy D_A6D8                      ; 77F6
        lda ($90),y                     ; 77F9
        sta D_6740,x                    ; 77FB
        ldy D_A6D9                      ; 77FE
        lda ($90),y                     ; 7801
        sta D_6748,x                    ; 7803
        ldy D_A6DA                      ; 7806
        lda ($90),y                     ; 7809
        sta D_6750,x                    ; 780B
        ldy D_A6DB                      ; 780E
        lda ($90),y                     ; 7811
        sta D_6758,x                    ; 7813
        inc $91                         ; 7816
        ldy D_A6DC                      ; 7818
        lda ($90),y                     ; 781B
        sta D_67A0,x                    ; 781D
        ldy D_A6DD                      ; 7820
        lda ($90),y                     ; 7823
        sta D_67A8,x                    ; 7825
        ldy D_A6DE                      ; 7828
        lda ($90),y                     ; 782B
        sta D_67B0,x                    ; 782D
        ldy D_A6DF                      ; 7830
        lda ($90),y                     ; 7833
        sta D_67B8,x                    ; 7835
        ldy D_A6E0                      ; 7838
        lda ($90),y                     ; 783B
        sta D_67C0,x                    ; 783D
        ldy D_A6E1                      ; 7840
        lda ($90),y                     ; 7843
        sta D_67C8,x                    ; 7845
        ldy D_A6E2                      ; 7848
        lda ($90),y                     ; 784B
        sta D_67D0,x                    ; 784D
        ldy D_A6E3                      ; 7850
        lda ($90),y                     ; 7853
        sta D_67D8,x                    ; 7855
        ldy D_A6E4                      ; 7858
        lda ($90),y                     ; 785B
        sta D_67E0,x                    ; 785D
        ldy D_A6E5                      ; 7860
        lda ($90),y                     ; 7863
        sta D_67E8,x                    ; 7865
        ldy D_A6E6                      ; 7868
        lda ($90),y                     ; 786B
        sta D_67F0,x                    ; 786D
        ldy D_A6E7                      ; 7870
        lda ($90),y                     ; 7873
        sta D_67F8,x                    ; 7875
        ldy D_A6E8                      ; 7878
        lda ($90),y                     ; 787B
        sta D_6800,x                    ; 787D
        ldy D_A6E9                      ; 7880
        lda ($90),y                     ; 7883
        sta D_6808,x                    ; 7885
        ldy D_A6EA                      ; 7888
        lda ($90),y                     ; 788B
        sta D_6810,x                    ; 788D
        ldy D_A6EB                      ; 7890
        lda ($90),y                     ; 7893
        sta D_6818,x                    ; 7895
        ldy D_A6EC                      ; 7898
        lda ($90),y                     ; 789B
        sta D_6820,x                    ; 789D
        ldy D_A6ED                      ; 78A0
        lda ($90),y                     ; 78A3
        sta D_6828,x                    ; 78A5
        ldy D_A6EE                      ; 78A8
        lda ($90),y                     ; 78AB
        sta D_6830,x                    ; 78AD
        ldy D_A6EF                      ; 78B0
        lda ($90),y                     ; 78B3
        sta D_6838,x                    ; 78B5
        ldy D_A6F0                      ; 78B8
        lda ($90),y                     ; 78BB
        sta D_6840,x                    ; 78BD
        ldy D_A6F1                      ; 78C0
        lda ($90),y                     ; 78C3
        sta D_6848,x                    ; 78C5
        ldy D_A6F2                      ; 78C8
        lda ($90),y                     ; 78CB
        sta D_6850,x                    ; 78CD
        ldy D_A6F3                      ; 78D0
        lda ($90),y                     ; 78D3
        sta D_6858,x                    ; 78D5
        ldy D_A6F4                      ; 78D8
        lda ($90),y                     ; 78DB
        sta D_6860,x                    ; 78DD
        ldy D_A6F5                      ; 78E0
        lda ($90),y                     ; 78E3
        sta D_6868,x                    ; 78E5
        ldy D_A6F6                      ; 78E8
        lda ($90),y                     ; 78EB
        sta D_6870,x                    ; 78ED
        ldy D_A6F7                      ; 78F0
        lda ($90),y                     ; 78F3
        sta D_6878,x                    ; 78F5
        ldy D_A6F8                      ; 78F8
        lda ($90),y                     ; 78FB
        sta D_6880,x                    ; 78FD
        ldy D_A6F9                      ; 7900
        lda ($90),y                     ; 7903
        sta D_6888,x                    ; 7905
        ldy D_A6FA                      ; 7908
        lda ($90),y                     ; 790B
        sta D_6890,x                    ; 790D
        ldy D_A6FB                      ; 7910
        lda ($90),y                     ; 7913
        sta D_6898,x                    ; 7915
        inc $91                         ; 7918
        ldy D_A6FC                      ; 791A
        lda ($90),y                     ; 791D
        sta D_68E0,x                    ; 791F
        ldy D_A6FD                      ; 7922
        lda ($90),y                     ; 7925
        sta D_68E8,x                    ; 7927
        ldy D_A6FE                      ; 792A
        lda ($90),y                     ; 792D
        sta D_68F0,x                    ; 792F
        ldy D_A6FF                      ; 7932
        lda ($90),y                     ; 7935
        sta D_68F8,x                    ; 7937
        ldy D_A700                      ; 793A
        lda ($90),y                     ; 793D
        sta D_6900,x                    ; 793F
        ldy D_A701                      ; 7942
        lda ($90),y                     ; 7945
        sta D_6908,x                    ; 7947
        ldy D_A702                      ; 794A
        lda ($90),y                     ; 794D
        sta D_6910,x                    ; 794F
        ldy D_A703                      ; 7952
        lda ($90),y                     ; 7955
        sta D_6918,x                    ; 7957
        ldy D_A704                      ; 795A
        lda ($90),y                     ; 795D
        sta D_6920,x                    ; 795F
        ldy D_A705                      ; 7962
        lda ($90),y                     ; 7965
        sta D_6928,x                    ; 7967
        ldy D_A706                      ; 796A
        lda ($90),y                     ; 796D
        sta D_6930,x                    ; 796F
        ldy D_A707                      ; 7972
        lda ($90),y                     ; 7975
        sta D_6938,x                    ; 7977
        ldy D_A708                      ; 797A
        lda ($90),y                     ; 797D
        sta D_6940,x                    ; 797F
        ldy D_A709                      ; 7982
        lda ($90),y                     ; 7985
        sta D_6948,x                    ; 7987
        ldy D_A70A                      ; 798A
        lda ($90),y                     ; 798D
        sta D_6950,x                    ; 798F
        ldy D_A70B                      ; 7992
        lda ($90),y                     ; 7995
        sta D_6958,x                    ; 7997
        ldy D_A70C                      ; 799A
        lda ($90),y                     ; 799D
        sta D_6960,x                    ; 799F
        ldy D_A70D                      ; 79A2
        lda ($90),y                     ; 79A5
        sta D_6968,x                    ; 79A7
        ldy D_A70E                      ; 79AA
        lda ($90),y                     ; 79AD
        sta D_6970,x                    ; 79AF
        ldy D_A70F                      ; 79B2
        lda ($90),y                     ; 79B5
        sta D_6978,x                    ; 79B7
        ldy D_A710                      ; 79BA
        lda ($90),y                     ; 79BD
        sta D_6980,x                    ; 79BF
        ldy D_A711                      ; 79C2
        lda ($90),y                     ; 79C5
        sta D_6988,x                    ; 79C7
        ldy D_A712                      ; 79CA
        lda ($90),y                     ; 79CD
        sta D_6990,x                    ; 79CF
        ldy D_A713                      ; 79D2
        lda ($90),y                     ; 79D5
        sta D_6998,x                    ; 79D7
        ldy D_A714                      ; 79DA
        lda ($90),y                     ; 79DD
        sta D_69A0,x                    ; 79DF
        ldy D_A715                      ; 79E2
        lda ($90),y                     ; 79E5
        sta D_69A8,x                    ; 79E7
        ldy D_A716                      ; 79EA
        lda ($90),y                     ; 79ED
        sta D_69B0,x                    ; 79EF
        ldy D_A717                      ; 79F2
        lda ($90),y                     ; 79F5
        sta D_69B8,x                    ; 79F7
        ldy D_A718                      ; 79FA
        lda ($90),y                     ; 79FD
        sta D_69C0,x                    ; 79FF
        ldy D_A719                      ; 7A02
        lda ($90),y                     ; 7A05
        sta D_69C8,x                    ; 7A07
        ldy D_A71A                      ; 7A0A
        lda ($90),y                     ; 7A0D
        sta D_69D0,x                    ; 7A0F
        ldy D_A71B                      ; 7A12
        lda ($90),y                     ; 7A15
        sta D_69D8,x                    ; 7A17
        inc $90                         ; 7A1A
        pla                             ; 7A1C
        rts                             ; 7A1D
L_7A1E:
        jsr L_7ADE                      ; 7A1E  (not seen running)
        lda $05F1                       ; 7A21  (not seen running)
        ora #$40                        ; 7A24  (not seen running)
        sta $05F1                       ; 7A26  (not seen running)
        lda #$78                        ; 7A29  (not seen running)
        sta $05ED                       ; 7A2B  (not seen running)
        lda #$00                        ; 7A2E  (not seen running)
        sta $05EE                       ; 7A30  (not seen running)
        lda #$ED                        ; 7A33  (not seen running)
        sta $05F0                       ; 7A35  (not seen running)
        lda #$EC                        ; 7A38  (not seen running)
        sta $05EF                       ; 7A3A  (not seen running)
        lda #$FF                        ; 7A3D  (not seen running)
        sta $0348                       ; 7A3F  (not seen running)
L_7A42:
        lda D_D012                      ; 7A42  (not seen running)
        cmp #$FF                        ; 7A45  (not seen running)
        bne L_7A42                      ; 7A47  (not seen running)
        inc $05EE                       ; 7A49  (not seen running)
        dec $05ED                       ; 7A4C  (not seen running)
        lda $05ED                       ; 7A4F  (not seen running)
        cmp #$FF                        ; 7A52  (not seen running)
        bne L_7A5E                      ; 7A54  (not seen running)
        lda $05F1                       ; 7A56  (not seen running)
        eor #$40                        ; 7A59  (not seen running)
        sta $05F1                       ; 7A5B  (not seen running)
L_7A5E:
        lda $05EE                       ; 7A5E  (not seen running)
        cmp #$CC                        ; 7A61  (not seen running)
        bne L_7A42                      ; 7A63  (not seen running)
        ldy #$03                        ; 7A65  (not seen running)
L_7A67:
        ldx #$00                        ; 7A67  (not seen running)
L_7A69:
        lda D_D012                      ; 7A69  (not seen running)
        bne L_7A69                      ; 7A6C  (not seen running)
        dex                             ; 7A6E  (not seen running)
        bne L_7A69                      ; 7A6F  (not seen running)
        dey                             ; 7A71  (not seen running)
        bne L_7A67                      ; 7A72  (not seen running)
        lda #$20                        ; 7A74  (not seen running)
        sta L_AFC9                      ; 7A76  (not seen running)
        jsr wait_raster_ff              ; 7A79  (not seen running)
        lda D_D011                      ; 7A7C  (not seen running)
        and #$EF                        ; 7A7F  (not seen running)
        sta D_D011                      ; 7A81  (not seen running)
        ldx #$FF                        ; 7A84  (not seen running)
        txs                             ; 7A86  (not seen running)
        jmp L_09CE                      ; 7A87  (not seen running)
D_7A8A:
        .byte $03  ; 7A8A
D_7A8B:
        .byte $03  ; 7A8B
D_7A8C:
        .byte $00  ; 7A8C
L_7A8D:
        lda D_7A8A                      ; 7A8D
        ora #$E0                        ; 7A90
        sta D_5774                      ; 7A92
        lda D_7A8B                      ; 7A95
        ora #$E0                        ; 7A98
        sta D_5776                      ; 7A9A
        lda D_7A8C                      ; 7A9D
        ora #$E0                        ; 7AA0
        sta D_5777                      ; 7AA2
        rts                             ; 7AA5
L_7AA6:
        nop                             ; 7AA6  (not seen running)
        lda #$04                        ; 7AA7  (not seen running)
        sta D_9E41                      ; 7AA9  (not seen running)
        lda D_C9C2                      ; 7AAC  (not seen running)
        cmp D_7A8A                      ; 7AAF  (not seen running)
        beq L_7AB7                      ; 7AB2  (not seen running)
        bcc L_7ACB                      ; 7AB4  (not seen running)
        rts                             ; 7AB6  (not seen running)
L_7AB7:
        lda D_C9C3                      ; 7AB7  (not seen running)
        cmp D_7A8B                      ; 7ABA  (not seen running)
        beq L_7AC2                      ; 7ABD  (not seen running)
        bcc L_7ACB                      ; 7ABF  (not seen running)
        rts                             ; 7AC1  (not seen running)
L_7AC2:
        lda D_C9C4                      ; 7AC2  (not seen running)
        cmp D_7A8C                      ; 7AC5  (not seen running)
        bcc L_7ACB                      ; 7AC8  (not seen running)
        rts                             ; 7ACA  (not seen running)
L_7ACB:
        lda D_C9C2                      ; 7ACB  (not seen running)
        sta D_7A8A                      ; 7ACE  (not seen running)
        lda D_C9C3                      ; 7AD1  (not seen running)
        sta D_7A8B                      ; 7AD4  (not seen running)
        lda D_C9C4                      ; 7AD7  (not seen running)
        sta D_7A8C                      ; 7ADA  (not seen running)
        rts                             ; 7ADD  (not seen running)
L_7ADE:
        jsr L_A3D9                      ; 7ADE  (not seen running)
        jmp L_A474                      ; 7AE1  (not seen running)
D_7AE4:
        .byte $03  ; 7AE4
D_7AE5:
        .byte $00  ; 7AE5
D_7AE6:
        .byte $05,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 7AE6
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 7AF6
        .byte $79,$C8,$BE,$FB,$ED,$BE,$C3,$6F,$B0,$DB,$EA,$BE,$DB,$68,$B0,$FB  ; 7B06
        .byte $68,$BE,$73,$68,$BE,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 7B16
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 7B26
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 7B36
        .byte $73,$6F,$BC,$FB,$6F,$BE,$DB,$6C,$36,$DB,$6F,$3C,$DB,$6C,$36,$F9  ; 7B46
        .byte $CF,$B6,$70,$8F,$B6,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 7B56
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 7B66
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 7B76
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 7B86
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$3C,$3C,$7E,$66,$66  ; 7B96
        .byte $60,$0E,$6E,$7E,$0C,$76,$06,$66,$66,$46,$3C,$3C,$3C,$00,$00,$00  ; 7BA6
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$FF,$00,$00,$FF,$00,$00  ; 7BB6
        .byte $FF,$00,$00,$FF,$00,$00,$FF,$00,$00,$FF,$00,$00,$FF,$00,$00,$FF  ; 7BC6
        .byte $00,$00,$FF,$00,$00,$FF,$00,$00,$FF,$00,$00,$FF,$00,$00,$FF,$00  ; 7BD6
        .byte $00,$FF,$00,$00,$FF,$00,$00,$FF,$00,$00,$FF,$00,$00,$FF,$00,$00  ; 7BE6
        .byte $FF,$00,$00,$FF,$00,$00,$FF,$00,$00,$FF  ; 7BF6
D_7C00:
        .byte $00,$00,$00,$00,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76  ; 7C00
        .byte $76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76  ; 7C10
        .byte $76,$76,$76,$76,$00,$00,$00,$00,$00,$00,$00,$00,$76,$76,$76,$76  ; 7C20
        .byte $76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76  ; 7C30
        .byte $76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$00,$00,$00,$00  ; 7C40
        .byte $00,$00,$00,$00,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76  ; 7C50
        .byte $76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76  ; 7C60
        .byte $76,$76,$76,$76,$00,$00,$00,$00,$00,$00,$00,$00,$76,$76,$76,$76  ; 7C70
        .byte $76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76  ; 7C80
        .byte $76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$00,$00,$00,$00  ; 7C90
        .byte $00,$00,$00,$00,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76  ; 7CA0
        .byte $76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76  ; 7CB0
        .byte $76,$76,$76,$76,$00,$00,$00,$00,$00,$00,$00,$00,$76,$76,$76,$76  ; 7CC0
        .byte $76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76  ; 7CD0
        .byte $76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$00,$00,$00,$00  ; 7CE0
        .byte $00,$00,$00,$00,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76  ; 7CF0
D_7D00:
        .byte $76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76  ; 7D00
        .byte $76,$76,$76,$76,$00,$00,$00,$00,$00,$00,$00,$00,$76,$76,$76,$76  ; 7D10
        .byte $76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76  ; 7D20
        .byte $76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$00,$00,$00,$00  ; 7D30
        .byte $00,$00,$00,$00,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76  ; 7D40
        .byte $76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76  ; 7D50
        .byte $76,$76,$76,$76,$00,$00,$00,$00,$00,$00,$00,$00,$76,$76,$76,$76  ; 7D60
        .byte $76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76  ; 7D70
        .byte $76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$00,$00,$00,$00  ; 7D80
        .byte $00,$00,$00,$00,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76  ; 7D90
        .byte $76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76  ; 7DA0
        .byte $76,$76,$76,$76,$00,$00,$00,$00,$00,$00,$00,$00,$76,$76,$76,$76  ; 7DB0
        .byte $76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76  ; 7DC0
        .byte $76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$00,$00,$00,$00  ; 7DD0
        .byte $00,$00,$00,$00,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76  ; 7DE0
        .byte $76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76  ; 7DF0
D_7E00:
        .byte $76,$76,$76,$76,$00,$00,$00,$00,$00,$00,$00,$00,$76,$76,$76,$76  ; 7E00
        .byte $76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76  ; 7E10
        .byte $76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$00,$00,$00,$00  ; 7E20
        .byte $00,$00,$00,$00,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76  ; 7E30
        .byte $76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76,$76  ; 7E40
        .byte $76,$76,$76,$76,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 7E50
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 7E60
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 7E70
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 7E80
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 7E90
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 7EA0
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 7EB0
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 7EC0
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 7ED0
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 7EE0
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 7EF0
D_7F00:
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 7F00
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 7F10
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 7F20
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 7F30
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 7F40
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 7F50
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 7F60
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 7F70
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 7F80
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 7F90
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 7FA0
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 7FB0
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 7FC0
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 7FD0
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 7FE0
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; 7FF0
D_7FF8:
        .byte $EF,$EF,$EF,$EF,$EF,$EF  ; 7FF8
D_7FFE:
        .byte $58  ; 7FFE
D_7FFF:
        .byte $EE,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 7FFF
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 800F
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 801F
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 802F
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 803F
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 804F
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 805F
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 806F
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 807F
        .byte $00,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01  ; 808F
        .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01  ; 809F
        .byte $01,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02  ; 80AF
        .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02  ; 80BF
        .byte $02,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03  ; 80CF
        .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03  ; 80DF
        .byte $03,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04  ; 80EF
        .byte $04,$00,$00,$00,$00,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$01  ; 80FF
        .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$02,$02,$02,$02,$02,$02,$02  ; 810F
        .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$03,$03,$03,$03,$03,$03,$03  ; 811F
        .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$04,$04,$04,$04,$04,$04,$04  ; 812F
        .byte $04,$04,$04,$04,$04,$04,$04,$04,$04,$05,$05,$05,$05,$05,$05,$05  ; 813F
        .byte $05,$05,$05,$05,$05,$05,$05,$05,$05,$06,$06,$06,$06,$06,$06,$06  ; 814F
        .byte $06,$06,$06,$06,$06,$06,$06,$06,$06,$07,$07,$07,$07,$07,$07,$07  ; 815F
        .byte $07,$07,$07,$07,$07,$07,$07,$07,$07,$08,$08,$08,$08,$08,$08,$08  ; 816F
        .byte $08,$00,$00,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$01,$01,$01  ; 817F
        .byte $01,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$03,$03,$03,$03  ; 818F
        .byte $03,$03,$03,$03,$03,$03,$03,$04,$04,$04,$04,$04,$04,$04,$04,$04  ; 819F
        .byte $04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$06,$06,$06,$06  ; 81AF
        .byte $06,$06,$06,$06,$06,$06,$06,$07,$07,$07,$07,$07,$07,$07,$07,$07  ; 81BF
        .byte $07,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$09,$09,$09,$09  ; 81CF
        .byte $09,$09,$09,$09,$09,$09,$09,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A  ; 81DF
        .byte $0A,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0C,$0C,$0C,$0C  ; 81EF
        .byte $0C,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$01,$01,$02,$02,$02  ; 81FF
        .byte $02,$02,$02,$02,$02,$03,$03,$03,$03,$03,$03,$03,$03,$04,$04,$04  ; 820F
        .byte $04,$04,$04,$04,$04,$05,$05,$05,$05,$05,$05,$05,$05,$06,$06,$06  ; 821F
        .byte $06,$06,$06,$06,$06,$07,$07,$07,$07,$07,$07,$07,$07,$08,$08,$08  ; 822F
        .byte $08,$08,$08,$08,$08,$09,$09,$09,$09,$09,$09,$09,$09,$0A,$0A,$0A  ; 823F
        .byte $0A,$0A,$0A,$0A,$0A,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0C,$0C,$0C  ; 824F
        .byte $0C,$0C,$0C,$0C,$0C,$0D,$0D,$0D,$0D,$0D,$0D,$0D,$0D,$0E,$0E,$0E  ; 825F
        .byte $0E,$0E,$0E,$0E,$0E,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$10,$10,$10  ; 826F
        .byte $10,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$02,$02,$02,$02,$02  ; 827F
        .byte $02,$03,$03,$03,$03,$03,$03,$03,$04,$04,$04,$04,$04,$04,$05,$05  ; 828F
        .byte $05,$05,$05,$05,$05,$06,$06,$06,$06,$06,$06,$07,$07,$07,$07,$07  ; 829F
        .byte $07,$08,$08,$08,$08,$08,$08,$08,$09,$09,$09,$09,$09,$09,$0A,$0A  ; 82AF
        .byte $0A,$0A,$0A,$0A,$0A,$0B,$0B,$0B,$0B,$0B,$0B,$0C,$0C,$0C,$0C,$0C  ; 82BF
        .byte $0C,$0D,$0D,$0D,$0D,$0D,$0D,$0D,$0E,$0E,$0E,$0E,$0E,$0E,$0F,$0F  ; 82CF
        .byte $0F,$0F,$0F,$0F,$0F,$10,$10,$10,$10,$10,$10,$11,$11,$11,$11,$11  ; 82DF
        .byte $11,$12,$12,$12,$12,$12,$12,$12,$13,$13,$13,$13,$13,$13,$14,$14  ; 82EF
        .byte $14,$00,$00,$00,$01,$01,$01,$01,$01,$02,$02,$02,$02,$02,$02,$03  ; 82FF
        .byte $03,$03,$03,$03,$04,$04,$04,$04,$04,$05,$05,$05,$05,$05,$05,$06  ; 830F
        .byte $06,$06,$06,$06,$07,$07,$07,$07,$07,$08,$08,$08,$08,$08,$08,$09  ; 831F
        .byte $09,$09,$09,$09,$0A,$0A,$0A,$0A,$0A,$0B,$0B,$0B,$0B,$0B,$0B,$0C  ; 832F
        .byte $0C,$0C,$0C,$0C,$0D,$0D,$0D,$0D,$0D,$0E,$0E,$0E,$0E,$0E,$0E,$0F  ; 833F
        .byte $0F,$0F,$0F,$0F,$10,$10,$10,$10,$10,$11,$11,$11,$11,$11,$11,$12  ; 834F
        .byte $12,$12,$12,$12,$13,$13,$13,$13,$13,$14,$14,$14,$14,$14,$14,$15  ; 835F
        .byte $15,$15,$15,$15,$16,$16,$16,$16,$16,$17,$17,$17,$17,$17,$17,$18  ; 836F
        .byte $18,$00,$00,$00,$01,$01,$01,$01,$02,$02,$02,$02,$02,$03,$03,$03  ; 837F
        .byte $03,$04,$04,$04,$04,$04,$05,$05,$05,$05,$05,$06,$06,$06,$06,$07  ; 838F
        .byte $07,$07,$07,$07,$08,$08,$08,$08,$09,$09,$09,$09,$09,$0A,$0A,$0A  ; 839F
        .byte $0A,$0B,$0B,$0B,$0B,$0B,$0C,$0C,$0C,$0C,$0C,$0D,$0D,$0D,$0D,$0E  ; 83AF
        .byte $0E,$0E,$0E,$0E,$0F,$0F,$0F,$0F,$10,$10,$10,$10,$10,$11,$11,$11  ; 83BF
        .byte $11,$12,$12,$12,$12,$12,$13,$13,$13,$13,$13,$14,$14,$14,$14,$15  ; 83CF
        .byte $15,$15,$15,$15,$16,$16,$16,$16,$17,$17,$17,$17,$17,$18,$18,$18  ; 83DF
        .byte $18,$19,$19,$19,$19,$19,$1A,$1A,$1A,$1A,$1A,$1B,$1B,$1B,$1B,$1C  ; 83EF
        .byte $1C,$00,$00,$01,$01,$01,$01,$02,$02,$02,$02,$03,$03,$03,$03,$04  ; 83FF
        .byte $04,$04,$04,$05,$05,$05,$05,$06,$06,$06,$06,$07,$07,$07,$07,$08  ; 840F
        .byte $08,$08,$08,$09,$09,$09,$09,$0A,$0A,$0A,$0A,$0B,$0B,$0B,$0B,$0C  ; 841F
        .byte $0C,$0C,$0C,$0D,$0D,$0D,$0D,$0E,$0E,$0E,$0E,$0F,$0F,$0F,$0F,$10  ; 842F
        .byte $10,$10,$10,$11,$11,$11,$11,$12,$12,$12,$12,$13,$13,$13,$13,$14  ; 843F
        .byte $14,$14,$14,$15,$15,$15,$15,$16,$16,$16,$16,$17,$17,$17,$17,$18  ; 844F
        .byte $18,$18,$18,$19,$19,$19,$19,$1A,$1A,$1A,$1A,$1B,$1B,$1B,$1B,$1C  ; 845F
        .byte $1C,$1C,$1C,$1D,$1D,$1D,$1D,$1E,$1E,$1E,$1E,$1F,$1F,$1F,$1F,$20  ; 846F
        .byte $20,$00,$00,$01,$01,$01,$01,$02,$02,$02,$03,$03,$03,$03,$04,$04  ; 847F
        .byte $04,$05,$05,$05,$05,$06,$06,$06,$06,$07,$07,$07,$08,$08,$08,$08  ; 848F
        .byte $09,$09,$09,$0A,$0A,$0A,$0A,$0B,$0B,$0B,$0C,$0C,$0C,$0C,$0D,$0D  ; 849F
        .byte $0D,$0E,$0E,$0E,$0E,$0F,$0F,$0F,$0F,$10,$10,$10,$11,$11,$11,$11  ; 84AF
        .byte $12,$12,$12,$13,$13,$13,$13,$14,$14,$14,$15,$15,$15,$15,$16,$16  ; 84BF
        .byte $16,$17,$17,$17,$17,$18,$18,$18,$18,$19,$19,$19,$1A,$1A,$1A,$1A  ; 84CF
        .byte $1B,$1B,$1B,$1C,$1C,$1C,$1C,$1D,$1D,$1D,$1E,$1E,$1E,$1E,$1F,$1F  ; 84DF
        .byte $1F,$20,$20,$20,$20,$21,$21,$21,$21,$22,$22,$22,$23,$23,$23,$23  ; 84EF
        .byte $24,$00,$00,$01,$01,$01,$02,$02,$02,$03,$03,$03,$03,$04,$04,$04  ; 84FF
        .byte $05,$05,$05,$06,$06,$06,$07,$07,$07,$08,$08,$08,$08,$09,$09,$09  ; 850F
        .byte $0A,$0A,$0A,$0B,$0B,$0B,$0C,$0C,$0C,$0D,$0D,$0D,$0D,$0E,$0E,$0E  ; 851F
        .byte $0F,$0F,$0F,$10,$10,$10,$11,$11,$11,$12,$12,$12,$12,$13,$13,$13  ; 852F
        .byte $14,$14,$14,$15,$15,$15,$16,$16,$16,$17,$17,$17,$17,$18,$18,$18  ; 853F
        .byte $19,$19,$19,$1A,$1A,$1A,$1B,$1B,$1B,$1C,$1C,$1C,$1C,$1D,$1D,$1D  ; 854F
        .byte $1E,$1E,$1E,$1F,$1F,$1F,$20,$20,$20,$21,$21,$21,$21,$22,$22,$22  ; 855F
        .byte $23,$23,$23,$24,$24,$24,$25,$25,$25,$26,$26,$26,$26,$27,$27,$27  ; 856F
        .byte $28,$00,$00,$01,$01,$01,$02,$02,$02,$03,$03,$03,$04,$04,$04,$05  ; 857F
        .byte $05,$06,$06,$06,$07,$07,$07,$08,$08,$08,$09,$09,$09,$0A,$0A,$0A  ; 858F
        .byte $0B,$0B,$0B,$0C,$0C,$0C,$0D,$0D,$0D,$0E,$0E,$0E,$0F,$0F,$0F,$10  ; 859F
        .byte $10,$11,$11,$11,$12,$12,$12,$13,$13,$13,$14,$14,$14,$15,$15,$15  ; 85AF
        .byte $16,$16,$16,$17,$17,$17,$18,$18,$18,$19,$19,$19,$1A,$1A,$1A,$1B  ; 85BF
        .byte $1B,$1C,$1C,$1C,$1D,$1D,$1D,$1E,$1E,$1E,$1F,$1F,$1F,$20,$20,$20  ; 85CF
        .byte $21,$21,$21,$22,$22,$22,$23,$23,$23,$24,$24,$24,$25,$25,$25,$26  ; 85DF
        .byte $26,$27,$27,$27,$28,$28,$28,$29,$29,$29,$2A,$2A,$2A,$2B,$2B,$2B  ; 85EF
        .byte $2C,$00,$00,$01,$01,$02,$02,$02,$03,$03,$03,$04,$04,$05,$05,$05  ; 85FF
        .byte $06,$06,$06,$07,$07,$08,$08,$08,$09,$09,$09,$0A,$0A,$0B,$0B,$0B  ; 860F
        .byte $0C,$0C,$0C,$0D,$0D,$0E,$0E,$0E,$0F,$0F,$0F,$10,$10,$11,$11,$11  ; 861F
        .byte $12,$12,$12,$13,$13,$14,$14,$14,$15,$15,$15,$16,$16,$17,$17,$17  ; 862F
        .byte $18,$18,$18,$19,$19,$1A,$1A,$1A,$1B,$1B,$1B,$1C,$1C,$1D,$1D,$1D  ; 863F
        .byte $1E,$1E,$1E,$1F,$1F,$20,$20,$20,$21,$21,$21,$22,$22,$23,$23,$23  ; 864F
        .byte $24,$24,$24,$25,$25,$26,$26,$26,$27,$27,$27,$28,$28,$29,$29,$29  ; 865F
        .byte $2A,$2A,$2A,$2B,$2B,$2C,$2C,$2C,$2D,$2D,$2D,$2E,$2E,$2F,$2F,$2F  ; 866F
        .byte $30,$00,$00,$01,$01,$02,$02,$02,$03,$03,$04,$04,$04,$05,$05,$06  ; 867F
        .byte $06,$07,$07,$07,$08,$08,$09,$09,$09,$0A,$0A,$0B,$0B,$0B,$0C,$0C  ; 868F
        .byte $0D,$0D,$0D,$0E,$0E,$0F,$0F,$0F,$10,$10,$11,$11,$11,$12,$12,$13  ; 869F
        .byte $13,$14,$14,$14,$15,$15,$16,$16,$16,$17,$17,$18,$18,$18,$19,$19  ; 86AF
        .byte $1A,$1A,$1A,$1B,$1B,$1C,$1C,$1C,$1D,$1D,$1E,$1E,$1E,$1F,$1F,$20  ; 86BF
        .byte $20,$21,$21,$21,$22,$22,$23,$23,$23,$24,$24,$25,$25,$25,$26,$26  ; 86CF
        .byte $27,$27,$27,$28,$28,$29,$29,$29,$2A,$2A,$2B,$2B,$2B,$2C,$2C,$2D  ; 86DF
        .byte $2D,$2E,$2E,$2E,$2F,$2F,$30,$30,$30,$31,$31,$32,$32,$32,$33,$33  ; 86EF
        .byte $34,$00,$00,$01,$01,$02,$02,$03,$03,$04,$04,$04,$05,$05,$06,$06  ; 86FF
        .byte $07,$07,$07,$08,$08,$09,$09,$0A,$0A,$0B,$0B,$0B,$0C,$0C,$0D,$0D  ; 870F
        .byte $0E,$0E,$0E,$0F,$0F,$10,$10,$11,$11,$12,$12,$12,$13,$13,$14,$14  ; 871F
        .byte $15,$15,$15,$16,$16,$17,$17,$18,$18,$19,$19,$19,$1A,$1A,$1B,$1B  ; 872F
        .byte $1C,$1C,$1C,$1D,$1D,$1E,$1E,$1F,$1F,$20,$20,$20,$21,$21,$22,$22  ; 873F
        .byte $23,$23,$23,$24,$24,$25,$25,$26,$26,$27,$27,$27,$28,$28,$29,$29  ; 874F
        .byte $2A,$2A,$2A,$2B,$2B,$2C,$2C,$2D,$2D,$2E,$2E,$2E,$2F,$2F,$30,$30  ; 875F
        .byte $31,$31,$31,$32,$32,$33,$33,$34,$34,$35,$35,$35,$36,$36,$37,$37  ; 876F
        .byte $38,$00,$00,$01,$01,$02,$02,$03,$03,$04,$04,$05,$05,$06,$06,$07  ; 877F
        .byte $07,$08,$08,$08,$09,$09,$0A,$0A,$0B,$0B,$0C,$0C,$0D,$0D,$0E,$0E  ; 878F
        .byte $0F,$0F,$0F,$10,$10,$11,$11,$12,$12,$13,$13,$14,$14,$15,$15,$16  ; 879F
        .byte $16,$17,$17,$17,$18,$18,$19,$19,$1A,$1A,$1B,$1B,$1C,$1C,$1D,$1D  ; 87AF
        .byte $1E,$1E,$1E,$1F,$1F,$20,$20,$21,$21,$22,$22,$23,$23,$24,$24,$25  ; 87BF
        .byte $25,$26,$26,$26,$27,$27,$28,$28,$29,$29,$2A,$2A,$2B,$2B,$2C,$2C  ; 87CF
        .byte $2D,$2D,$2D,$2E,$2E,$2F,$2F,$30,$30,$31,$31,$32,$32,$33,$33,$34  ; 87DF
        .byte $34,$35,$35,$35,$36,$36,$37,$37,$38,$38,$39,$39,$3A,$3A,$3B,$3B  ; 87EF
        .byte $3C,$00,$01,$01,$02,$02,$03,$03,$04,$04,$05,$05,$06,$06,$07,$07  ; 87FF
        .byte $08,$08,$09,$09,$0A,$0A,$0B,$0B,$0C,$0C,$0D,$0D,$0E,$0E,$0F,$0F  ; 880F
        .byte $10,$10,$11,$11,$12,$12,$13,$13,$14,$14,$15,$15,$16,$16,$17,$17  ; 881F
        .byte $18,$18,$19,$19,$1A,$1A,$1B,$1B,$1C,$1C,$1D,$1D,$1E,$1E,$1F,$1F  ; 882F
        .byte $20,$20,$21,$21,$22,$22,$23,$23,$24,$24,$25,$25,$26,$26,$27,$27  ; 883F
        .byte $28,$28,$29,$29,$2A,$2A,$2B,$2B,$2C,$2C,$2D,$2D,$2E,$2E,$2F,$2F  ; 884F
        .byte $30,$30,$31,$31,$32,$32,$33,$33,$34,$34,$35,$35,$36,$36,$37,$37  ; 885F
        .byte $38,$38,$39,$39,$3A,$3A,$3B,$3B,$3C,$3C,$3D,$3D,$3E,$3E,$3F,$3F  ; 886F
        .byte $40,$00,$01,$01,$02,$02,$03,$03,$04,$04,$05,$05,$06,$06,$07,$07  ; 887F
        .byte $08,$09,$09,$0A,$0A,$0B,$0B,$0C,$0C,$0D,$0D,$0E,$0E,$0F,$0F,$10  ; 888F
        .byte $10,$11,$12,$12,$13,$13,$14,$14,$15,$15,$16,$16,$17,$17,$18,$18  ; 889F
        .byte $19,$1A,$1A,$1B,$1B,$1C,$1C,$1D,$1D,$1E,$1E,$1F,$1F,$20,$20,$21  ; 88AF
        .byte $21,$22,$23,$23,$24,$24,$25,$25,$26,$26,$27,$27,$28,$28,$29,$29  ; 88BF
        .byte $2A,$2B,$2B,$2C,$2C,$2D,$2D,$2E,$2E,$2F,$2F,$30,$30,$31,$31,$32  ; 88CF
        .byte $32,$33,$34,$34,$35,$35,$36,$36,$37,$37,$38,$38,$39,$39,$3A,$3A  ; 88DF
        .byte $3B,$3C,$3C,$3D,$3D,$3E,$3E,$3F,$3F,$40,$40,$41,$41,$42,$42,$43  ; 88EF
        .byte $43,$00,$01,$01,$02,$02,$03,$03,$04,$05,$05,$06,$06,$07,$07,$08  ; 88FF
        .byte $08,$09,$0A,$0A,$0B,$0B,$0C,$0C,$0D,$0E,$0E,$0F,$0F,$10,$10,$11  ; 890F
        .byte $11,$12,$13,$13,$14,$14,$15,$15,$16,$17,$17,$18,$18,$19,$19,$1A  ; 891F
        .byte $1A,$1B,$1C,$1C,$1D,$1D,$1E,$1E,$1F,$20,$20,$21,$21,$22,$22,$23  ; 892F
        .byte $23,$24,$25,$25,$26,$26,$27,$27,$28,$29,$29,$2A,$2A,$2B,$2B,$2C  ; 893F
        .byte $2C,$2D,$2E,$2E,$2F,$2F,$30,$30,$31,$32,$32,$33,$33,$34,$34,$35  ; 894F
        .byte $35,$36,$37,$37,$38,$38,$39,$39,$3A,$3B,$3B,$3C,$3C,$3D,$3D,$3E  ; 895F
        .byte $3E,$3F,$40,$40,$41,$41,$42,$42,$43,$44,$44,$45,$45,$46,$46,$47  ; 896F
        .byte $47,$00,$01,$01,$02,$02,$03,$04,$04,$05,$05,$06,$07,$07,$08,$08  ; 897F
        .byte $09,$0A,$0A,$0B,$0B,$0C,$0C,$0D,$0E,$0E,$0F,$0F,$10,$11,$11,$12  ; 898F
        .byte $12,$13,$14,$14,$15,$15,$16,$17,$17,$18,$18,$19,$1A,$1A,$1B,$1B  ; 899F
        .byte $1C,$1D,$1D,$1E,$1E,$1F,$1F,$20,$21,$21,$22,$22,$23,$24,$24,$25  ; 89AF
        .byte $25,$26,$27,$27,$28,$28,$29,$2A,$2A,$2B,$2B,$2C,$2D,$2D,$2E,$2E  ; 89BF
        .byte $2F,$30,$30,$31,$31,$32,$32,$33,$34,$34,$35,$35,$36,$37,$37,$38  ; 89CF
        .byte $38,$39,$3A,$3A,$3B,$3B,$3C,$3D,$3D,$3E,$3E,$3F,$40,$40,$41,$41  ; 89DF
        .byte $42,$43,$43,$44,$44,$45,$45,$46,$47,$47,$48,$48,$49,$4A,$4A,$4B  ; 89EF
        .byte $4B,$00,$01,$01,$02,$03,$03,$04,$04,$05,$06,$06,$07,$08,$08,$09  ; 89FF
        .byte $09,$0A,$0B,$0B,$0C,$0D,$0D,$0E,$0E,$0F,$10,$10,$11,$12,$12,$13  ; 8A0F
        .byte $13,$14,$15,$15,$16,$17,$17,$18,$18,$19,$1A,$1A,$1B,$1C,$1C,$1D  ; 8A1F
        .byte $1D,$1E,$1F,$1F,$20,$21,$21,$22,$22,$23,$24,$24,$25,$26,$26,$27  ; 8A2F
        .byte $27,$28,$29,$29,$2A,$2B,$2B,$2C,$2C,$2D,$2E,$2E,$2F,$30,$30,$31  ; 8A3F
        .byte $31,$32,$33,$33,$34,$35,$35,$36,$36,$37,$38,$38,$39,$3A,$3A,$3B  ; 8A4F
        .byte $3B,$3C,$3D,$3D,$3E,$3F,$3F,$40,$40,$41,$42,$42,$43,$44,$44,$45  ; 8A5F
        .byte $45,$46,$47,$47,$48,$49,$49,$4A,$4A,$4B,$4C,$4C,$4D,$4E,$4E,$4F  ; 8A6F
        .byte $4F,$00,$01,$01,$02,$03,$03,$04,$05,$05,$06,$07,$07,$08,$09,$09  ; 8A7F
        .byte $0A,$0B,$0B,$0C,$0C,$0D,$0E,$0E,$0F,$10,$10,$11,$12,$12,$13,$14  ; 8A8F
        .byte $14,$15,$16,$16,$17,$18,$18,$19,$1A,$1A,$1B,$1C,$1C,$1D,$1E,$1E  ; 8A9F
        .byte $1F,$20,$20,$21,$21,$22,$23,$23,$24,$25,$25,$26,$27,$27,$28,$29  ; 8AAF
        .byte $29,$2A,$2B,$2B,$2C,$2D,$2D,$2E,$2F,$2F,$30,$31,$31,$32,$33,$33  ; 8ABF
        .byte $34,$35,$35,$36,$36,$37,$38,$38,$39,$3A,$3A,$3B,$3C,$3C,$3D,$3E  ; 8ACF
        .byte $3E,$3F,$40,$40,$41,$42,$42,$43,$44,$44,$45,$46,$46,$47,$48,$48  ; 8ADF
        .byte $49,$4A,$4A,$4B,$4B,$4C,$4D,$4D,$4E,$4F,$4F,$50,$51,$51,$52,$53  ; 8AEF
        .byte $53,$00,$01,$01,$02,$03,$03,$04,$05,$06,$06,$07,$08,$08,$09,$0A  ; 8AFF
        .byte $0A,$0B,$0C,$0C,$0D,$0E,$0E,$0F,$10,$11,$11,$12,$13,$13,$14,$15  ; 8B0F
        .byte $15,$16,$17,$17,$18,$19,$19,$1A,$1B,$1C,$1C,$1D,$1E,$1E,$1F,$20  ; 8B1F
        .byte $20,$21,$22,$22,$23,$24,$24,$25,$26,$27,$27,$28,$29,$29,$2A,$2B  ; 8B2F
        .byte $2B,$2C,$2D,$2D,$2E,$2F,$2F,$30,$31,$32,$32,$33,$34,$34,$35,$36  ; 8B3F
        .byte $36,$37,$38,$38,$39,$3A,$3A,$3B,$3C,$3D,$3D,$3E,$3F,$3F,$40,$41  ; 8B4F
        .byte $41,$42,$43,$43,$44,$45,$45,$46,$47,$48,$48,$49,$4A,$4A,$4B,$4C  ; 8B5F
        .byte $4C,$4D,$4E,$4E,$4F,$50,$50,$51,$52,$53,$53,$54,$55,$55,$56,$57  ; 8B6F
        .byte $57,$00,$01,$01,$02,$03,$04,$04,$05,$06,$06,$07,$08,$09,$09,$0A  ; 8B7F
        .byte $0B,$0C,$0C,$0D,$0E,$0E,$0F,$10,$11,$11,$12,$13,$13,$14,$15,$16  ; 8B8F
        .byte $16,$17,$18,$18,$19,$1A,$1B,$1B,$1C,$1D,$1D,$1E,$1F,$20,$20,$21  ; 8B9F
        .byte $22,$23,$23,$24,$25,$25,$26,$27,$28,$28,$29,$2A,$2A,$2B,$2C,$2D  ; 8BAF
        .byte $2D,$2E,$2F,$2F,$30,$31,$32,$32,$33,$34,$34,$35,$36,$37,$37,$38  ; 8BBF
        .byte $39,$3A,$3A,$3B,$3C,$3C,$3D,$3E,$3F,$3F,$40,$41,$41,$42,$43,$44  ; 8BCF
        .byte $44,$45,$46,$46,$47,$48,$49,$49,$4A,$4B,$4B,$4C,$4D,$4E,$4E,$4F  ; 8BDF
        .byte $50,$51,$51,$52,$53,$53,$54,$55,$56,$56,$57,$58,$58,$59,$5A,$5B  ; 8BEF
        .byte $5B,$00,$01,$02,$02,$03,$04,$05,$05,$06,$07,$08,$08,$09,$0A,$0B  ; 8BFF
        .byte $0B,$0C,$0D,$0E,$0E,$0F,$10,$11,$11,$12,$13,$14,$14,$15,$16,$17  ; 8C0F
        .byte $17,$18,$19,$1A,$1A,$1B,$1C,$1D,$1D,$1E,$1F,$20,$20,$21,$22,$23  ; 8C1F
        .byte $23,$24,$25,$26,$26,$27,$28,$29,$29,$2A,$2B,$2C,$2C,$2D,$2E,$2F  ; 8C2F
        .byte $2F,$30,$31,$32,$32,$33,$34,$35,$35,$36,$37,$38,$38,$39,$3A,$3B  ; 8C3F
        .byte $3B,$3C,$3D,$3E,$3E,$3F,$40,$41,$41,$42,$43,$44,$44,$45,$46,$47  ; 8C4F
        .byte $47,$48,$49,$4A,$4A,$4B,$4C,$4D,$4D,$4E,$4F,$50,$50,$51,$52,$53  ; 8C5F
        .byte $53,$54,$55,$56,$56,$57,$58,$59,$59,$5A,$5B,$5C,$5C,$5D,$5E,$5F  ; 8C6F
        .byte $5F,$00,$01,$02,$02,$03,$04,$05,$05,$06,$07,$08,$09,$09,$0A,$0B  ; 8C7F
        .byte $0C,$0D,$0D,$0E,$0F,$10,$10,$11,$12,$13,$14,$14,$15,$16,$17,$17  ; 8C8F
        .byte $18,$19,$1A,$1B,$1B,$1C,$1D,$1E,$1E,$1F,$20,$21,$22,$22,$23,$24  ; 8C9F
        .byte $25,$26,$26,$27,$28,$29,$29,$2A,$2B,$2C,$2D,$2D,$2E,$2F,$30,$30  ; 8CAF
        .byte $31,$32,$33,$34,$34,$35,$36,$37,$37,$38,$39,$3A,$3B,$3B,$3C,$3D  ; 8CBF
        .byte $3E,$3F,$3F,$40,$41,$42,$42,$43,$44,$45,$46,$46,$47,$48,$49,$49  ; 8CCF
        .byte $4A,$4B,$4C,$4D,$4D,$4E,$4F,$50,$50,$51,$52,$53,$54,$54,$55,$56  ; 8CDF
        .byte $57,$58,$58,$59,$5A,$5B,$5B,$5C,$5D,$5E,$5F,$5F,$60,$61,$62,$62  ; 8CEF
        .byte $63,$00,$01,$02,$02,$03,$04,$05,$06,$07,$07,$08,$09,$0A,$0B,$0B  ; 8CFF
        .byte $0C,$0D,$0E,$0F,$0F,$10,$11,$12,$13,$14,$14,$15,$16,$17,$18,$18  ; 8D0F
        .byte $19,$1A,$1B,$1C,$1C,$1D,$1E,$1F,$20,$21,$21,$22,$23,$24,$25,$25  ; 8D1F
        .byte $26,$27,$28,$29,$29,$2A,$2B,$2C,$2D,$2E,$2E,$2F,$30,$31,$32,$32  ; 8D2F
        .byte $33,$34,$35,$36,$36,$37,$38,$39,$3A,$3B,$3B,$3C,$3D,$3E,$3F,$3F  ; 8D3F
        .byte $40,$41,$42,$43,$43,$44,$45,$46,$47,$48,$48,$49,$4A,$4B,$4C,$4C  ; 8D4F
        .byte $4D,$4E,$4F,$50,$50,$51,$52,$53,$54,$55,$55,$56,$57,$58,$59,$59  ; 8D5F
        .byte $5A,$5B,$5C,$5D,$5D,$5E,$5F,$60,$61,$62,$62,$63,$64,$65,$66,$66  ; 8D6F
        .byte $67,$00,$01,$02,$03,$03,$04,$05,$06,$07,$08,$08,$09,$0A,$0B,$0C  ; 8D7F
        .byte $0D,$0E,$0E,$0F,$10,$11,$12,$13,$13,$14,$15,$16,$17,$18,$18,$19  ; 8D8F
        .byte $1A,$1B,$1C,$1D,$1E,$1E,$1F,$20,$21,$22,$23,$23,$24,$25,$26,$27  ; 8D9F
        .byte $28,$29,$29,$2A,$2B,$2C,$2D,$2E,$2E,$2F,$30,$31,$32,$33,$33,$34  ; 8DAF
        .byte $35,$36,$37,$38,$39,$39,$3A,$3B,$3C,$3D,$3E,$3E,$3F,$40,$41,$42  ; 8DBF
        .byte $43,$44,$44,$45,$46,$47,$48,$49,$49,$4A,$4B,$4C,$4D,$4E,$4E,$4F  ; 8DCF
        .byte $50,$51,$52,$53,$54,$54,$55,$56,$57,$58,$59,$59,$5A,$5B,$5C,$5D  ; 8DDF
        .byte $5E,$5F,$5F,$60,$61,$62,$63,$64,$64,$65,$66,$67,$68,$69,$69,$6A  ; 8DEF
        .byte $6B,$00,$01,$02,$03,$04,$04,$05,$06,$07,$08,$09,$0A,$0B,$0B,$0C  ; 8DFF
        .byte $0D,$0E,$0F,$10,$11,$12,$12,$13,$14,$15,$16,$17,$18,$19,$19,$1A  ; 8E0F
        .byte $1B,$1C,$1D,$1E,$1F,$20,$20,$21,$22,$23,$24,$25,$26,$27,$27,$28  ; 8E1F
        .byte $29,$2A,$2B,$2C,$2D,$2E,$2E,$2F,$30,$31,$32,$33,$34,$35,$35,$36  ; 8E2F
        .byte $37,$38,$39,$3A,$3B,$3C,$3C,$3D,$3E,$3F,$40,$41,$42,$43,$43,$44  ; 8E3F
        .byte $45,$46,$47,$48,$49,$4A,$4A,$4B,$4C,$4D,$4E,$4F,$50,$51,$51,$52  ; 8E4F
        .byte $53,$54,$55,$56,$57,$58,$58,$59,$5A,$5B,$5C,$5D,$5E,$5F,$5F,$60  ; 8E5F
        .byte $61,$62,$63,$64,$65,$66,$66,$67,$68,$69,$6A,$6B,$6C,$6D,$6D,$6E  ; 8E6F
        .byte $6F,$00,$01,$02,$03,$04,$05,$05,$06,$07,$08,$09,$0A,$0B,$0C,$0D  ; 8E7F
        .byte $0E,$0F,$0F,$10,$11,$12,$13,$14,$15,$16,$17,$18,$18,$19,$1A,$1B  ; 8E8F
        .byte $1C,$1D,$1E,$1F,$20,$21,$22,$22,$23,$24,$25,$26,$27,$28,$29,$2A  ; 8E9F
        .byte $2B,$2C,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$35,$36,$37,$38  ; 8EAF
        .byte $39,$3A,$3B,$3C,$3D,$3E,$3F,$3F,$40,$41,$42,$43,$44,$45,$46,$47  ; 8EBF
        .byte $48,$49,$49,$4A,$4B,$4C,$4D,$4E,$4F,$50,$51,$52,$52,$53,$54,$55  ; 8ECF
        .byte $56,$57,$58,$59,$5A,$5B,$5C,$5C,$5D,$5E,$5F,$60,$61,$62,$63,$64  ; 8EDF
        .byte $65,$66,$66,$67,$68,$69,$6A,$6B,$6C,$6D,$6E,$6F,$6F,$70,$71,$72  ; 8EEF
        .byte $73,$00,$01,$02,$03,$04,$05,$06,$07,$08,$08,$09,$0A,$0B,$0C,$0D  ; 8EFF
        .byte $0E,$0F,$10,$11,$12,$13,$14,$15,$16,$17,$17,$18,$19,$1A,$1B,$1C  ; 8F0F
        .byte $1D,$1E,$1F,$20,$21,$22,$23,$24,$25,$26,$26,$27,$28,$29,$2A,$2B  ; 8F1F
        .byte $2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$35,$36,$37,$38,$39,$3A  ; 8F2F
        .byte $3B,$3C,$3D,$3E,$3F,$40,$41,$42,$43,$44,$44,$45,$46,$47,$48,$49  ; 8F3F
        .byte $4A,$4B,$4C,$4D,$4E,$4F,$50,$51,$52,$53,$53,$54,$55,$56,$57,$58  ; 8F4F
        .byte $59,$5A,$5B,$5C,$5D,$5E,$5F,$60,$61,$62,$62,$63,$64,$65,$66,$67  ; 8F5F
        .byte $68,$69,$6A,$6B,$6C,$6D,$6E,$6F,$70,$71,$71,$72,$73,$74,$75,$76  ; 8F6F
        .byte $77,$00,$01,$02,$03,$04,$05,$06,$07,$08,$09,$0A,$0B,$0C,$0D,$0E  ; 8F7F
        .byte $0F,$10,$10,$11,$12,$13,$14,$15,$16,$17,$18,$19,$1A,$1B,$1C,$1D  ; 8F8F
        .byte $1E,$1F,$20,$21,$22,$23,$24,$25,$26,$27,$28,$29,$2A,$2B,$2C,$2D  ; 8F9F
        .byte $2E,$2F,$2F,$30,$31,$32,$33,$34,$35,$36,$37,$38,$39,$3A,$3B,$3C  ; 8FAF
        .byte $3D,$3E,$3F,$40,$41,$42,$43,$44,$45,$46,$47,$48,$49,$4A,$4B,$4C  ; 8FBF
        .byte $4D,$4E,$4E,$4F,$50,$51,$52,$53,$54,$55,$56,$57,$58,$59,$5A,$5B  ; 8FCF
        .byte $5C,$5D,$5E,$5F,$60,$61,$62,$63,$64,$65,$66,$67,$68,$69,$6A,$6B  ; 8FDF
        .byte $6C,$6D,$6D,$6E,$6F,$70,$71,$72,$73,$74,$75,$76,$77,$78,$79,$7A  ; 8FEF
        .byte $7B,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 8FFF
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 900F
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 901F
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 902F
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 903F
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 904F
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 905F
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 906F
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 907F
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 908F
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 909F
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 90AF
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 90BF
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 90CF
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 90DF
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 90EF
        .byte $00,$00,$01,$02,$03,$04,$05,$06,$07,$08,$09,$0A,$0B,$0C,$0D,$0E  ; 90FF
        .byte $0F,$10,$11,$12,$13,$14,$15,$16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E  ; 910F
        .byte $1F,$20,$21,$22,$23,$24,$25,$26,$27,$28,$29,$2A,$2B,$2C,$2D,$2E  ; 911F
        .byte $2F,$30,$31,$32,$33,$34,$35,$36,$37,$38,$39,$3A,$3B,$3C,$3D,$3E  ; 912F
        .byte $3F,$40,$41,$42,$43,$44,$45,$46,$47,$48,$49,$4A,$4B,$4C,$4D,$4E  ; 913F
        .byte $4F,$50,$51,$52,$53,$54,$55,$56,$57,$58,$59,$5A,$5B,$5C,$5D,$5E  ; 914F
        .byte $5F,$60,$61,$62,$63,$64,$65,$66,$67,$68,$69,$6A,$6B,$6C,$6D,$6E  ; 915F
        .byte $6F,$70,$71,$72,$73,$74,$75,$76,$77,$78,$79,$7A,$7B,$7C,$7D,$7E  ; 916F
        .byte $7F,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 917F
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 918F
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 919F
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 91AF
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 91BF
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 91CF
        .byte $00  ; 91DF
D_91E0:
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 91E0
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 91F0
        .byte $00,$02,$04,$06,$08,$0A,$0C,$0E,$10,$12,$14,$16,$18,$1A,$1C,$1E  ; 9200
        .byte $20,$22,$24,$26,$28,$2A,$2C,$2E,$30,$32,$34,$36,$38,$3A,$3C,$3E  ; 9210
        .byte $40,$42,$44,$46,$48,$4A,$4C,$4E,$50,$52,$54,$56,$58,$5A,$5C,$5E  ; 9220
        .byte $60,$62,$64,$66,$68,$6A,$6C,$6E,$70,$72,$74,$76,$78,$7A,$7C,$7E  ; 9230
        .byte $80,$82,$84,$86,$88,$8A,$8C,$8E,$90,$92,$94,$96,$98,$9A,$9C,$9E  ; 9240
        .byte $A0,$A2,$A4,$A6,$A8,$AA,$AC,$AE,$B0,$B2,$B4,$B6,$B8,$BA,$BC,$BE  ; 9250
        .byte $C0,$C2,$C4,$C6,$C8,$CA,$CC,$CE,$D0,$D2,$D4,$D6,$D8,$DA,$DC,$DE  ; 9260
        .byte $E0,$E2,$E4,$E6,$E8,$EA,$EC,$EE,$F0,$F2,$F4,$F6,$F8,$FA,$FC,$FE  ; 9270
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 9280
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 9290
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 92A0
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 92B0
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 92C0
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 92D0
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 92E0
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 92F0
        .byte $00,$03,$06,$09,$0C,$0F,$12,$15,$18,$1B,$1E,$21,$24,$27,$2A,$2D  ; 9300
        .byte $30,$33,$36,$39,$3C,$3F,$42,$45,$48,$4B,$4E,$51,$54,$57,$5A,$5D  ; 9310
        .byte $60,$63,$66,$69,$6C,$6F,$72,$75,$78,$7B,$7E,$81,$84,$87,$8A,$8D  ; 9320
        .byte $90,$93,$96,$99,$9C,$9F,$A2,$A5,$A8,$AB,$AE,$B1,$B4,$B7,$BA,$BD  ; 9330
        .byte $C0,$C3,$C6,$C9,$CC,$CF,$D2,$D5,$D8,$DB,$DE,$E1,$E4,$E7,$EA,$ED  ; 9340
        .byte $F0,$F3,$F6,$F9,$FC,$FF,$02,$05,$08,$0B,$0E,$11,$14,$17,$1A,$1D  ; 9350
        .byte $20,$23,$26,$29,$2C,$2F,$32,$35,$38,$3B,$3E,$41,$44,$47,$4A,$4D  ; 9360
        .byte $50,$53,$56,$59,$5C,$5F,$62,$65,$68,$6B,$6E,$71,$74,$77,$7A,$7D  ; 9370
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 9380
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 9390
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 93A0
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 93B0
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 93C0
        .byte $00,$00,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01  ; 93D0
        .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01  ; 93E0
        .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01  ; 93F0
        .byte $00,$04,$08,$0C,$10,$14,$18,$1C,$20,$24,$28,$2C,$30,$34,$38,$3C  ; 9400
        .byte $40,$44,$48,$4C,$50,$54,$58,$5C,$60,$64,$68,$6C,$70,$74,$78,$7C  ; 9410
        .byte $80,$84,$88,$8C,$90,$94,$98,$9C,$A0,$A4,$A8,$AC,$B0,$B4,$B8,$BC  ; 9420
        .byte $C0,$C4,$C8,$CC,$D0,$D4,$D8,$DC,$E0,$E4,$E8,$EC,$F0,$F4,$F8,$FC  ; 9430
        .byte $00,$04,$08,$0C,$10,$14,$18,$1C,$20,$24,$28,$2C,$30,$34,$38,$3C  ; 9440
        .byte $40,$44,$48,$4C,$50,$54,$58,$5C,$60,$64,$68,$6C,$70,$74,$78,$7C  ; 9450
        .byte $80,$84,$88,$8C,$90,$94,$98,$9C,$A0,$A4,$A8,$AC,$B0,$B4,$B8,$BC  ; 9460
        .byte $C0,$C4,$C8,$CC,$D0,$D4,$D8,$DC,$E0,$E4,$E8,$EC,$F0,$F4,$F8,$FC  ; 9470
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 9480
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 9490
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 94A0
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 94B0
        .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01  ; 94C0
        .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01  ; 94D0
        .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01  ; 94E0
        .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01  ; 94F0
        .byte $00,$05,$0A,$0F,$14,$19,$1E,$23,$28,$2D,$32,$37,$3C,$41,$46,$4B  ; 9500
        .byte $50,$55,$5A,$5F,$64,$69,$6E,$73,$78,$7D,$82,$87,$8C,$91,$96,$9B  ; 9510
        .byte $A0,$A5,$AA,$AF,$B4,$B9,$BE,$C3,$C8,$CD,$D2,$D7,$DC,$E1,$E6,$EB  ; 9520
        .byte $F0,$F5,$FA,$FF,$04,$09,$0E,$13,$18,$1D,$22,$27,$2C,$31,$36,$3B  ; 9530
        .byte $40,$45,$4A,$4F,$54,$59,$5E,$63,$68,$6D,$72,$77,$7C,$81,$86,$8B  ; 9540
        .byte $90,$95,$9A,$9F,$A4,$A9,$AE,$B3,$B8,$BD,$C2,$C7,$CC,$D1,$D6,$DB  ; 9550
        .byte $E0,$E5,$EA,$EF,$F4,$F9,$FE,$03,$08,$0D,$12,$17,$1C,$21,$26,$2B  ; 9560
        .byte $30,$35,$3A,$3F,$44,$49,$4E,$53,$58,$5D,$62,$67,$6C,$71,$76,$7B  ; 9570
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 9580
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 9590
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 95A0
        .byte $00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01  ; 95B0
        .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01  ; 95C0
        .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01  ; 95D0
        .byte $01,$01,$01,$01,$01,$01,$01,$02,$02,$02,$02,$02,$02,$02,$02,$02  ; 95E0
        .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02  ; 95F0
        .byte $00,$06,$0C,$12,$18,$1E,$24,$2A,$30,$36,$3C,$42,$48,$4E,$54,$5A  ; 9600
        .byte $60,$66,$6C,$72,$78,$7E,$84,$8A,$90,$96,$9C,$A2,$A8,$AE,$B4,$BA  ; 9610
        .byte $C0,$C6,$CC,$D2,$D8,$DE,$E4,$EA,$F0,$F6,$FC,$02,$08,$0E,$14,$1A  ; 9620
        .byte $20,$26,$2C,$32,$38,$3E,$44,$4A,$50,$56,$5C,$62,$68,$6E,$74,$7A  ; 9630
        .byte $80,$86,$8C,$92,$98,$9E,$A4,$AA,$B0,$B6,$BC,$C2,$C8,$CE,$D4,$DA  ; 9640
        .byte $E0,$E6,$EC,$F2,$F8,$FE,$04,$0A,$10,$16,$1C,$22,$28,$2E,$34,$3A  ; 9650
        .byte $40,$46,$4C,$52,$58,$5E,$64,$6A,$70,$76,$7C,$82,$88,$8E,$94,$9A  ; 9660
        .byte $A0,$A6,$AC,$B2,$B8,$BE,$C4,$CA,$D0,$D6,$DC,$E2,$E8,$EE,$F4,$FA  ; 9670
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 9680
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 9690
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$01,$01,$01,$01  ; 96A0
        .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01  ; 96B0
        .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01  ; 96C0
        .byte $01,$01,$01,$01,$01,$01,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02  ; 96D0
        .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02  ; 96E0
        .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02  ; 96F0
        .byte $00,$07,$0E,$15,$1C,$23,$2A,$31,$38,$3F,$46,$4D,$54,$5B,$62,$69  ; 9700
        .byte $70,$77,$7E,$85,$8C,$93,$9A,$A1,$A8,$AF,$B6,$BD,$C4,$CB,$D2,$D9  ; 9710
        .byte $E0,$E7,$EE,$F5,$FC,$03,$0A,$11,$18,$1F,$26,$2D,$34,$3B,$42,$49  ; 9720
        .byte $50,$57,$5E,$65,$6C,$73,$7A,$81,$88,$8F,$96,$9D,$A4,$AB,$B2,$B9  ; 9730
        .byte $C0,$C7,$CE,$D5,$DC,$E3,$EA,$F1,$F8,$FF,$06,$0D,$14,$1B,$22,$29  ; 9740
        .byte $30,$37,$3E,$45,$4C,$53,$5A,$61,$68,$6F,$76,$7D,$84,$8B,$92,$99  ; 9750
        .byte $A0,$A7,$AE,$B5,$BC,$C3,$CA,$D1,$D8,$DF,$E6,$ED,$F4,$FB,$02,$09  ; 9760
        .byte $10,$17,$1E,$25,$2C,$33,$3A,$41,$48,$4F,$56,$5D,$64,$6B,$72,$79  ; 9770
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 9780
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 9790
        .byte $00,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01  ; 97A0
        .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01  ; 97B0
        .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$02,$02,$02,$02,$02,$02  ; 97C0
        .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02  ; 97D0
        .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$03,$03  ; 97E0
        .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03  ; 97F0
        .byte $00,$08,$10,$18,$20,$28,$30,$38,$40,$48,$50,$58,$60,$68,$70,$78  ; 9800
        .byte $80,$88,$90,$98,$A0,$A8,$B0,$B8,$C0,$C8,$D0,$D8,$E0,$E8,$F0,$F8  ; 9810
        .byte $00,$08,$10,$18,$20,$28,$30,$38,$40,$48,$50,$58,$60,$68,$70,$78  ; 9820
        .byte $80,$88,$90,$98,$A0,$A8,$B0,$B8,$C0,$C8,$D0,$D8,$E0,$E8,$F0,$F8  ; 9830
        .byte $00,$08,$10,$18,$20,$28,$30,$38,$40,$48,$50,$58,$60,$68,$70,$78  ; 9840
        .byte $80,$88,$90,$98,$A0,$A8,$B0,$B8,$C0,$C8,$D0,$D8,$E0,$E8,$F0,$F8  ; 9850
        .byte $00,$08,$10,$18,$20,$28,$30,$38,$40,$48,$50,$58,$60,$68,$70,$78  ; 9860
        .byte $80,$88,$90,$98,$A0,$A8,$B0,$B8,$C0,$C8,$D0,$D8,$E0,$E8,$F0,$F8  ; 9870
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 9880
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 9890
        .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01  ; 98A0
        .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01  ; 98B0
        .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02  ; 98C0
        .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02  ; 98D0
        .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03  ; 98E0
        .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03  ; 98F0
        .byte $00,$09,$12,$1B,$24,$2D,$36,$3F,$48,$51,$5A,$63,$6C,$75,$7E,$87  ; 9900
        .byte $90,$99,$A2,$AB,$B4,$BD,$C6,$CF,$D8,$E1,$EA,$F3,$FC,$05,$0E,$17  ; 9910
        .byte $20,$29,$32,$3B,$44,$4D,$56,$5F,$68,$71,$7A,$83,$8C,$95,$9E,$A7  ; 9920
        .byte $B0,$B9,$C2,$CB,$D4,$DD,$E6,$EF,$F8,$01,$0A,$13,$1C,$25,$2E,$37  ; 9930
        .byte $40,$49,$52,$5B,$64,$6D,$76,$7F,$88,$91,$9A,$A3,$AC,$B5,$BE,$C7  ; 9940
        .byte $D0,$D9,$E2,$EB,$F4,$FD,$06,$0F,$18,$21,$2A,$33,$3C,$45,$4E,$57  ; 9950
        .byte $60,$69,$72,$7B,$84,$8D,$96,$9F,$A8,$B1,$BA,$C3,$CC,$D5,$DE,$E7  ; 9960
        .byte $F0,$F9,$02,$0B,$14,$1D,$26,$2F,$38,$41,$4A,$53,$5C,$65,$6E,$77  ; 9970
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 9980
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$01,$01  ; 9990
        .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01  ; 99A0
        .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$02,$02,$02,$02,$02,$02,$02  ; 99B0
        .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02  ; 99C0
        .byte $02,$02,$02,$02,$02,$02,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03  ; 99D0
        .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03  ; 99E0
        .byte $03,$03,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04  ; 99F0
        .byte $00,$0A,$14,$1E,$28,$32,$3C,$46,$50,$5A,$64,$6E,$78,$82,$8C,$96  ; 9A00
        .byte $A0,$AA,$B4,$BE,$C8,$D2,$DC,$E6,$F0,$FA,$04,$0E,$18,$22,$2C,$36  ; 9A10
        .byte $40,$4A,$54,$5E,$68,$72,$7C,$86,$90,$9A,$A4,$AE,$B8,$C2,$CC,$D6  ; 9A20
        .byte $E0,$EA,$F4,$FE,$08,$12,$1C,$26,$30,$3A,$44,$4E,$58,$62,$6C,$76  ; 9A30
        .byte $80,$8A,$94,$9E,$A8,$B2,$BC,$C6,$D0,$DA,$E4,$EE,$F8,$02,$0C,$16  ; 9A40
        .byte $20,$2A,$34,$3E,$48,$52,$5C,$66,$70,$7A,$84,$8E,$98,$A2,$AC,$B6  ; 9A50
        .byte $C0,$CA,$D4,$DE,$E8,$F2,$FC,$06,$10,$1A,$24,$2E,$38,$42,$4C,$56  ; 9A60
        .byte $60,$6A,$74,$7E,$88,$92,$9C,$A6,$B0,$BA,$C4,$CE,$D8,$E2,$EC,$F6  ; 9A70
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 9A80
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01  ; 9A90
        .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01  ; 9AA0
        .byte $01,$01,$01,$01,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02  ; 9AB0
        .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$03,$03,$03  ; 9AC0
        .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03  ; 9AD0
        .byte $03,$03,$03,$03,$03,$03,$03,$04,$04,$04,$04,$04,$04,$04,$04,$04  ; 9AE0
        .byte $04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04  ; 9AF0
        .byte $00,$0B,$16,$21,$2C,$37,$42,$4D,$58,$63,$6E,$79,$84,$8F,$9A,$A5  ; 9B00
        .byte $B0,$BB,$C6,$D1,$DC,$E7,$F2,$FD,$08,$13,$1E,$29,$34,$3F,$4A,$55  ; 9B10
        .byte $60,$6B,$76,$81,$8C,$97,$A2,$AD,$B8,$C3,$CE,$D9,$E4,$EF,$FA,$05  ; 9B20
        .byte $10,$1B,$26,$31,$3C,$47,$52,$5D,$68,$73,$7E,$89,$94,$9F,$AA,$B5  ; 9B30
        .byte $C0,$CB,$D6,$E1,$EC,$F7,$02,$0D,$18,$23,$2E,$39,$44,$4F,$5A,$65  ; 9B40
        .byte $70,$7B,$86,$91,$9C,$A7,$B2,$BD,$C8,$D3,$DE,$E9,$F4,$FF,$0A,$15  ; 9B50
        .byte $20,$2B,$36,$41,$4C,$57,$62,$6D,$78,$83,$8E,$99,$A4,$AF,$BA,$C5  ; 9B60
        .byte $D0,$DB,$E6,$F1,$FC,$07,$12,$1D,$28,$33,$3E,$49,$54,$5F,$6A,$75  ; 9B70
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 9B80
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$01,$01  ; 9B90
        .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$02  ; 9BA0
        .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02  ; 9BB0
        .byte $02,$02,$02,$02,$02,$02,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03  ; 9BC0
        .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$04,$04  ; 9BD0
        .byte $04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04  ; 9BE0
        .byte $04,$04,$04,$04,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05  ; 9BF0
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; 9C00
        .byte $00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01  ; 9C10
        .byte $01,$01,$01,$01,$01,$01,$01,$01,$02,$02,$02,$02,$02,$02,$02,$02  ; 9C20
        .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$03,$03,$03,$03  ; 9C30
        .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03  ; 9C40
        .byte $04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04  ; 9C50
        .byte $04,$04,$04,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05  ; 9C60
        .byte $05,$05,$05,$05,$05,$05,$05,$05,$06,$06,$06,$06,$06,$06,$06,$06  ; 9C70
        .byte $06,$06,$06,$06,$06,$06,$06,$06,$06,$06,$06,$06,$07,$07,$07,$07  ; 9C80
        .byte $07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07  ; 9C90
        .byte $08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08  ; 9CA0
        .byte $08,$08,$08,$08,$09,$09,$09,$09,$09,$09,$09,$09,$09,$09,$09,$09  ; 9CB0
        .byte $09,$09,$09,$09,$09,$09,$09,$09,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A  ; 9CC0
        .byte $0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0B,$0B,$0B,$0B  ; 9CD0
        .byte $0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B  ; 9CE0
        .byte $0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C  ; 9CF0
        .byte $0C,$0C,$0C,$0C,$0D,$0D,$0D,$0D,$0D,$0D,$0D,$0D,$0D,$0D,$0D,$0D  ; 9D00
        .byte $0D,$0D,$0D,$0D,$0D,$0D,$0D,$0D,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E  ; 9D10
        .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0F,$0F,$0F,$0F  ; 9D20
        .byte $0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F  ; 9D30
        .byte $10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10  ; 9D40
        .byte $10,$10,$10,$10,$11,$11,$11,$11,$11,$11,$11,$11,$11,$11,$11,$11  ; 9D50
        .byte $11,$11,$11,$11,$11,$11,$11,$11,$12,$12,$12,$12,$12,$12,$12,$12  ; 9D60
        .byte $12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$13,$13,$13,$13  ; 9D70
        .byte $13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13,$13  ; 9D80
        .byte $14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14  ; 9D90
        .byte $14,$14,$14,$14,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15  ; 9DA0
        .byte $15,$15,$15,$15,$15,$15,$15,$15,$16,$16,$16,$16,$16,$16,$16,$16  ; 9DB0
        .byte $16,$16,$16,$16,$16,$16,$16,$16,$16,$16,$16,$16,$17,$17,$17,$17  ; 9DC0
        .byte $17,$17,$17,$17,$17,$17,$17,$17,$17,$17,$17,$17,$17,$17,$17,$17  ; 9DD0
        .byte $18,$18,$18,$18,$18,$18,$18,$18,$18,$18,$18,$18,$18,$18,$18,$18  ; 9DE0
        .byte $18,$18,$18,$18  ; 9DF0
irq_sound:
        lda $F4                         ; 9DF4
        pha                             ; 9DF6
        lda $F5                         ; 9DF7
        pha                             ; 9DF9
        lda $F6                         ; 9DFA
        pha                             ; 9DFC
        lda $F7                         ; 9DFD
        pha                             ; 9DFF
        lda $F8                         ; 9E00
        pha                             ; 9E02
        lda $F9                         ; 9E03
        pha                             ; 9E05
        lda $FA                         ; 9E06
        pha                             ; 9E08
        lda $FB                         ; 9E09
        pha                             ; 9E0B
        lda $FC                         ; 9E0C
        pha                             ; 9E0E
        lda $FD                         ; 9E0F
        pha                             ; 9E11
        lda $FE                         ; 9E12
        pha                             ; 9E14
        lda $FF                         ; 9E15
        pha                             ; 9E17
        jsr L_9E72                      ; 9E18
        pla                             ; 9E1B
        sta $FF                         ; 9E1C
        pla                             ; 9E1E
        sta $FE                         ; 9E1F
        pla                             ; 9E21
        sta $FD                         ; 9E22
        pla                             ; 9E24
        sta $FC                         ; 9E25
        pla                             ; 9E27
        sta $FB                         ; 9E28
        pla                             ; 9E2A
        sta $FA                         ; 9E2B
        pla                             ; 9E2D
        sta $F9                         ; 9E2E
        pla                             ; 9E30
        sta $F8                         ; 9E31
        pla                             ; 9E33
        sta $F7                         ; 9E34
        pla                             ; 9E36
        sta $F6                         ; 9E37
        pla                             ; 9E39
        sta $F5                         ; 9E3A
        pla                             ; 9E3C
        sta $F4                         ; 9E3D
        rts                             ; 9E3F
        .byte $01  ; 9E40
D_9E41:
        .byte $00,$01  ; 9E41
D_9E43:
        .byte $00  ; 9E43
D_9E44:
        .byte $01,$78,$20,$D9,$A3,$20,$E5,$A3,$20,$F1,$A3,$AD,$02,$A5,$8D,$18  ; 9E44
        .byte $D4,$20,$80,$A4,$20,$FE,$A3,$A9,$04,$8D,$04,$D4,$8D,$0B,$D4,$8D  ; 9E54
        .byte $12,$D4,$A9,$00,$8D,$04,$D4,$8D,$0B,$D4,$8D,$12,$D4,$60  ; 9E64
L_9E72:
        lda D_9E43                      ; 9E72
        bne L_9EDD                      ; 9E75
        lda D_9E41                      ; 9E77
        beq L_9EDD                      ; 9E7A
        cmp #$03                        ; 9E7C  (not seen running)
        bne L_9E88                      ; 9E7E  (not seen running)
        ldx #$01                        ; 9E80  (not seen running)
        stx D_9E44                      ; 9E82  (not seen running)
        jmp L_9E88                      ; 9E85  (not seen running)
L_9E88:
        asl a                           ; 9E88  (not seen running)
        tax                             ; 9E89  (not seen running)
        lda D_A502,x                    ; 9E8A  (not seen running)
        sta D_A48F                      ; 9E8D  (not seen running)
        inx                             ; 9E90  (not seen running)
        lda D_A502,x                    ; 9E91  (not seen running)
        sta D_A490                      ; 9E94  (not seen running)
        lda #$01                        ; 9E97  (not seen running)
        sta D_A4A7                      ; 9E99  (not seen running)
        lda #$00                        ; 9E9C  (not seen running)
        sta D_9E41                      ; 9E9E  (not seen running)
        sta D_A489                      ; 9EA1  (not seen running)
        sta D_A48A                      ; 9EA4  (not seen running)
        sta D_A4CF                      ; 9EA7  (not seen running)
        sta D_A4D0                      ; 9EAA  (not seen running)
        sta D_A4D1                      ; 9EAD  (not seen running)
        sta D_A4D2                      ; 9EB0  (not seen running)
        sta D_A4D3                      ; 9EB3  (not seen running)
        sta D_A4D4                      ; 9EB6  (not seen running)
        sta D_A4D5                      ; 9EB9  (not seen running)
        sta D_D414                      ; 9EBC  (not seen running)
        sta D_A495                      ; 9EBF  (not seen running)
        sta D_A496                      ; 9EC2  (not seen running)
        sta D_A497                      ; 9EC5  (not seen running)
        sta D_A499                      ; 9EC8  (not seen running)
        sta D_A49A                      ; 9ECB  (not seen running)
        sta D_A49C                      ; 9ECE  (not seen running)
        sta D_A49E                      ; 9ED1  (not seen running)
        sta D_A49F                      ; 9ED4  (not seen running)
        sta D_A4A0                      ; 9ED7  (not seen running)
        sta D_D414                      ; 9EDA  (not seen running)
L_9EDD:
        jsr L_9EE7                      ; 9EDD
        lda D_D012                      ; 9EE0
        sta D_A4A6                      ; 9EE3
        rts                             ; 9EE6
L_9EE7:
        jmp L_9EF4                      ; 9EE7
        .byte $A9,$00,$8D,$F4,$00,$A9,$D4,$8D,$F5,$00  ; 9EEA
L_9EF4:
        lda D_A4A7                      ; 9EF4
        beq L_9F57                      ; 9EF7
        lda #$00                        ; 9EF9
        sta a:$00F4                     ; 9EFB
        lda #$D4                        ; 9EFE
        sta a:$00F5                     ; 9F00
        lda D_A48B                      ; 9F03
        sta $FA                         ; 9F06
        lda D_A48C                      ; 9F08
        sta $FB                         ; 9F0B
        lda D_A48D                      ; 9F0D
        sta $FC                         ; 9F10
        lda D_A48E                      ; 9F12
        sta $FD                         ; 9F15
        lda D_A48F                      ; 9F17
        sta $FE                         ; 9F1A
        lda D_A490                      ; 9F1C
        sta $FF                         ; 9F1F
        lda #$CF                        ; 9F21
        sta $F6                         ; 9F23
        lda #$A4                        ; 9F25
        sta $F7                         ; 9F27
        lda #$89                        ; 9F29
        sta $F8                         ; 9F2B
        lda #$A4                        ; 9F2D
        sta $F9                         ; 9F2F
        lda #$12                        ; 9F31
        sta D_A4A5                      ; 9F33
        jsr L_9F82                      ; 9F36
        lda $FA                         ; 9F39
        sta D_A48B                      ; 9F3B
        lda $FB                         ; 9F3E
        sta D_A48C                      ; 9F40
        lda $FC                         ; 9F43
        sta D_A48D                      ; 9F45
        lda $FD                         ; 9F48
        sta D_A48E                      ; 9F4A
        lda $FE                         ; 9F4D
        sta D_A48F                      ; 9F4F
        lda $FF                         ; 9F52
        sta D_A490                      ; 9F54
L_9F57:
        lda D_A4D5                      ; 9F57
        sta D_D414                      ; 9F5A
        lda D_A4D4                      ; 9F5D
        sta D_D413                      ; 9F60
        lda D_A4D3                      ; 9F63
        sta D_D412                      ; 9F66
        lda D_A4D2                      ; 9F69
        sta D_D411                      ; 9F6C
        lda D_A4D1                      ; 9F6F
        sta D_D410                      ; 9F72
        lda D_A4D0                      ; 9F75
        sta D_D40F                      ; 9F78
        lda D_A4CF                      ; 9F7B
        sta D_D40E                      ; 9F7E
        rts                             ; 9F81
L_9F82:
        ldy #$00                        ; 9F82
        lda ($F8),y                     ; 9F84
        iny                             ; 9F86
        ora ($F8),y                     ; 9F87
        beq L_9FA1                      ; 9F89
        dey                             ; 9F8B
        sec                             ; 9F8C
        lda ($F8),y                     ; 9F8D
        sbc #$01                        ; 9F8F
        sta ($F8),y                     ; 9F91
        iny                             ; 9F93
        lda ($F8),y                     ; 9F94
        sbc #$00                        ; 9F96
        sta ($F8),y                     ; 9F98
        jsr L_A431                      ; 9F9A
        jmp L_A094                      ; 9F9D
        .byte $60  ; 9FA0
L_9FA1:
        ldy #$00                        ; 9FA1
        lda ($FE),y                     ; 9FA3
        cmp #$FE                        ; 9FA5
        bne L_9FAC                      ; 9FA7
        jmp L_A041                      ; 9FA9
L_9FAC:
        tax                             ; 9FAC  (not seen running)
        tya                             ; 9FAD  (not seen running)
        ldy D_A4A5                      ; 9FAE  (not seen running)
        sta ($F4),y                     ; 9FB1  (not seen running)
        txa                             ; 9FB3  (not seen running)
        bne L_9FC3                      ; 9FB4  (not seen running)
        lda #$FC                        ; 9FB6  (not seen running)
        sta a:$00FC                     ; 9FB8  (not seen running)
        lda #$A4                        ; 9FBB  (not seen running)
        sta a:$00FD                     ; 9FBD  (not seen running)
        jmp L_9FF5                      ; 9FC0  (not seen running)
L_9FC3:
        tax                             ; 9FC3  (not seen running)
        lda D_A4FC,x                    ; 9FC4  (not seen running)
        ldy #$00                        ; 9FC7  (not seen running)
        sta ($F6),y                     ; 9FC9  (not seen running)
        inx                             ; 9FCB  (not seen running)
        iny                             ; 9FCC  (not seen running)
        lda D_A4FC,x                    ; 9FCD  (not seen running)
        sta ($F6),y                     ; 9FD0  (not seen running)
L_9FD2:
        ldy #$0A                        ; 9FD2
        lda ($F8),y                     ; 9FD4
        sta a:$00FC                     ; 9FD6
        iny                             ; 9FD9
        lda ($F8),y                     ; 9FDA
        sta a:$00FD                     ; 9FDC
        ldy #$14                        ; 9FDF
        lda ($F8),y                     ; 9FE1
        dey                             ; 9FE3
        sta ($F8),y                     ; 9FE4
        dey                             ; 9FE6
        lda ($F8),y                     ; 9FE7
        dey                             ; 9FE9
        sta ($F8),y                     ; 9FEA
        dey                             ; 9FEC
        lda ($F8),y                     ; 9FED
        beq L_9FF5                      ; 9FEF
        lda #$99                        ; 9FF1  (not seen running)
        sta ($F8),y                     ; 9FF3  (not seen running)
L_9FF5:
        inc a:$00FE                     ; 9FF5
        bne L_9FFD                      ; 9FF8
        inc a:$00FF                     ; 9FFA  (not seen running)
L_9FFD:
        ldy #$00                        ; 9FFD
        lda ($FE),y                     ; 9FFF
        tax                             ; A001
        bne L_A029                      ; A002
        inc a:$00FE                     ; A004  (not seen running)
        bne L_A00C                      ; A007  (not seen running)
        inc a:$00FF                     ; A009  (not seen running)
L_A00C:
        lda ($FE),y                     ; A00C  (not seen running)
        sta ($F8),y                     ; A00E  (not seen running)
        inc a:$00FE                     ; A010  (not seen running)
        bne L_A018                      ; A013  (not seen running)
        inc a:$00FF                     ; A015  (not seen running)
L_A018:
        lda ($FE),y                     ; A018  (not seen running)
        iny                             ; A01A  (not seen running)
        sta ($F8),y                     ; A01B  (not seen running)
        inc a:$00FE                     ; A01D  (not seen running)
        bne L_A025                      ; A020  (not seen running)
        inc a:$00FF                     ; A022  (not seen running)
L_A025:
        jsr L_A431                      ; A025  (not seen running)
        rts                             ; A028  (not seen running)
L_A029:
        lda D_A4D8,x                    ; A029
        sta ($F8),y                     ; A02C
        inx                             ; A02E
        iny                             ; A02F
        lda D_A4D8,x                    ; A030
        sta ($F8),y                     ; A033
        inc a:$00FE                     ; A035
        bne L_A03D                      ; A038
        inc a:$00FF                     ; A03A  (not seen running)
L_A03D:
        jsr L_A431                      ; A03D
        rts                             ; A040
L_A041:
        lda #$67                        ; A041
        sta L_A064+1                    ; A043
        lda #$A0                        ; A046
        sta L_A064+2                    ; A048
        inc a:$00FE                     ; A04B
        bne L_A053                      ; A04E
        inc a:$00FF                     ; A050  (not seen running)
L_A053:
        lda ($FE),y                     ; A053
        clc                             ; A055
        adc L_A064+1                    ; A056
        sta L_A064+1                    ; A059
        lda L_A064+2                    ; A05C
        adc #$00                        ; A05F
        sta L_A064+2                    ; A061
L_A064:
        jmp L_A091                      ; A064
        .byte $00,$00,$00,$4C,$A7,$A1,$4C,$F6,$A1,$4C,$5A,$A2,$4C,$A2,$A2,$4C  ; A067
        .byte $D9,$A2,$4C,$19,$A3,$4C,$2A,$A3,$4C,$48,$A3,$4C,$59,$A3,$4C,$83  ; A077
        .byte $A3,$4C,$18,$A2,$4C,$99,$A3  ; A087
        jmp L_A23A                      ; A08E
L_A091:
        jmp L_A2B3                      ; A091
L_A094:
        ldy #$17                        ; A094
        lda ($F8),y                     ; A096
        beq L_A0E1                      ; A098
        cmp #$01                        ; A09A
        beq L_A0C0                      ; A09C
        ldy #$02                        ; A09E
        lda ($F6),y                     ; A0A0
        sec                             ; A0A2
        ldy #$16                        ; A0A3
        sbc ($F8),y                     ; A0A5
        ldy #$02                        ; A0A7
        sta ($F6),y                     ; A0A9
        iny                             ; A0AB
        lda ($F6),y                     ; A0AC
        sbc #$00                        ; A0AE
        sta ($F6),y                     ; A0B0
        beq L_A0B7                      ; A0B2
        jmp L_A0E1                      ; A0B4
L_A0B7:
        ldy #$17                        ; A0B7
        lda #$01                        ; A0B9
        sta ($F8),y                     ; A0BB
        jmp L_A0E1                      ; A0BD
L_A0C0:
        ldy #$02                        ; A0C0
        lda ($F6),y                     ; A0C2
        clc                             ; A0C4
        ldy #$16                        ; A0C5
        adc ($F8),y                     ; A0C7
        ldy #$02                        ; A0C9
        sta ($F6),y                     ; A0CB
        iny                             ; A0CD
        lda ($F6),y                     ; A0CE
        adc #$00                        ; A0D0
        sta ($F6),y                     ; A0D2
        cmp #$0F                        ; A0D4
        beq L_A0DB                      ; A0D6
        jmp L_A0E1                      ; A0D8
L_A0DB:
        ldy #$17                        ; A0DB
        lda #$02                        ; A0DD
        sta ($F8),y                     ; A0DF
L_A0E1:
        ldy #$0C                        ; A0E1
        lda ($F8),y                     ; A0E3
        beq L_A140                      ; A0E5
        cmp #$01                        ; A0E7  (not seen running)
        beq L_A11E                      ; A0E9  (not seen running)
        ldy #$00                        ; A0EB  (not seen running)
        lda ($F6),y                     ; A0ED  (not seen running)
        ldy #$0D                        ; A0EF  (not seen running)
        sec                             ; A0F1  (not seen running)
        sbc ($F8),y                     ; A0F2  (not seen running)
        ldy #$00                        ; A0F4  (not seen running)
        sta ($F6),y                     ; A0F6  (not seen running)
        iny                             ; A0F8  (not seen running)
        lda ($F6),y                     ; A0F9  (not seen running)
        php                             ; A0FB  (not seen running)
        ldy #$0F                        ; A0FC  (not seen running)
        cmp ($F8),y                     ; A0FE  (not seen running)
        bcs L_A116                      ; A100  (not seen running)
L_A102:
        plp                             ; A102  (not seen running)
        pha                             ; A103  (not seen running)
        dey                             ; A104  (not seen running)
        lda ($F8),y                     ; A105  (not seen running)
        ldy #$00                        ; A107  (not seen running)
        sta ($F6),y                     ; A109  (not seen running)
        iny                             ; A10B  (not seen running)
        pla                             ; A10C  (not seen running)
        sta ($F6),y                     ; A10D  (not seen running)
        ldy #$0C                        ; A10F  (not seen running)
        lda #$00                        ; A111  (not seen running)
        sta ($F8),y                     ; A113  (not seen running)
        rts                             ; A115  (not seen running)
L_A116:
        ldy #$01                        ; A116  (not seen running)
        plp                             ; A118  (not seen running)
        sbc #$00                        ; A119  (not seen running)
        sta ($F6),y                     ; A11B  (not seen running)
        rts                             ; A11D  (not seen running)
L_A11E:
        ldy #$00                        ; A11E  (not seen running)
        lda ($F6),y                     ; A120  (not seen running)
        ldy #$0D                        ; A122  (not seen running)
        clc                             ; A124  (not seen running)
        adc ($F8),y                     ; A125  (not seen running)
        ldy #$00                        ; A127  (not seen running)
        sta ($F6),y                     ; A129  (not seen running)
        iny                             ; A12B  (not seen running)
        lda ($F6),y                     ; A12C  (not seen running)
        php                             ; A12E  (not seen running)
        ldy #$0F                        ; A12F  (not seen running)
        cmp ($F8),y                     ; A131  (not seen running)
        bcc L_A138                      ; A133  (not seen running)
        jmp L_A102                      ; A135  (not seen running)
L_A138:
        ldy #$01                        ; A138  (not seen running)
        plp                             ; A13A  (not seen running)
        adc #$00                        ; A13B  (not seen running)
        sta ($F6),y                     ; A13D  (not seen running)
        rts                             ; A13F  (not seen running)
L_A140:
        ldy #$10                        ; A140
        lda ($F8),y                     ; A142
        bne L_A147                      ; A144
        rts                             ; A146
L_A147:
        tax                             ; A147  (not seen running)
        ldy #$11                        ; A148  (not seen running)
        lda ($F8),y                     ; A14A  (not seen running)
        beq L_A154                      ; A14C  (not seen running)
        sec                             ; A14E  (not seen running)
        sbc #$01                        ; A14F  (not seen running)
        sta ($F8),y                     ; A151  (not seen running)
        rts                             ; A153  (not seen running)
L_A154:
        ldy #$13                        ; A154  (not seen running)
        lda ($F8),y                     ; A156  (not seen running)
        beq L_A160                      ; A158  (not seen running)
        sec                             ; A15A  (not seen running)
        sbc #$01                        ; A15B  (not seen running)
        sta ($F8),y                     ; A15D  (not seen running)
        rts                             ; A15F  (not seen running)
L_A160:
        ldy #$14                        ; A160  (not seen running)
        lda ($F8),y                     ; A162  (not seen running)
        dey                             ; A164  (not seen running)
        sta ($F8),y                     ; A165  (not seen running)
        clc                             ; A167  (not seen running)
        txa                             ; A168  (not seen running)
        ror a                           ; A169  (not seen running)
        bcc L_A189                      ; A16A  (not seen running)
        eor #$80                        ; A16C  (not seen running)
        tax                             ; A16E  (not seen running)
        ldy #$01                        ; A16F  (not seen running)
        lda ($F6),y                     ; A171  (not seen running)
        pha                             ; A173  (not seen running)
        dey                             ; A174  (not seen running)
        lda ($F6),y                     ; A175  (not seen running)
        ldy #$15                        ; A177  (not seen running)
        sec                             ; A179  (not seen running)
        sbc ($F8),y                     ; A17A  (not seen running)
        ldy #$00                        ; A17C  (not seen running)
        sta ($F6),y                     ; A17E  (not seen running)
        pla                             ; A180  (not seen running)
        sbc #$00                        ; A181  (not seen running)
        iny                             ; A183  (not seen running)
        sta ($F6),y                     ; A184  (not seen running)
        jmp L_A1A1                      ; A186  (not seen running)
L_A189:
        tax                             ; A189  (not seen running)
        ldy #$01                        ; A18A  (not seen running)
        lda ($F6),y                     ; A18C  (not seen running)
        pha                             ; A18E  (not seen running)
        dey                             ; A18F  (not seen running)
        lda ($F6),y                     ; A190  (not seen running)
        ldy #$15                        ; A192  (not seen running)
        clc                             ; A194  (not seen running)
        adc ($F8),y                     ; A195  (not seen running)
        ldy #$00                        ; A197  (not seen running)
        sta ($F6),y                     ; A199  (not seen running)
        pla                             ; A19B  (not seen running)
        adc #$00                        ; A19C  (not seen running)
        iny                             ; A19E  (not seen running)
        sta ($F6),y                     ; A19F  (not seen running)
L_A1A1:
        ldy #$10                        ; A1A1  (not seen running)
        txa                             ; A1A3  (not seen running)
        sta ($F8),y                     ; A1A4  (not seen running)
        rts                             ; A1A6  (not seen running)
        .byte $A0,$00,$B1,$FA,$8D,$FE,$00,$C9,$FE,$F0,$18,$EE,$FA,$00,$D0,$03  ; A1A7
        .byte $EE,$FB,$00,$B1,$FA,$8D,$FF,$00,$EE,$FA,$00,$D0,$03,$EE,$FB,$00  ; A1B7
        .byte $4C,$A1,$9F,$EE,$FA,$00,$D0,$03,$EE,$FB,$00,$B1,$FA,$C9,$00,$F0  ; A1C7
        .byte $0E,$8D,$FF,$00,$EE,$FA,$00,$D0,$03,$EE,$FB,$00,$4C,$A1,$9F,$A0  ; A1D7
        .byte $08,$B1,$F8,$8D,$FA,$00,$C8,$B1,$F8,$8D,$FB,$00,$4C,$A7,$A1,$EE  ; A1E7
        .byte $FE,$00,$D0,$03,$EE,$FF,$00,$B1,$FE,$AA,$EE,$FE,$00,$D0,$03,$EE  ; A1F7
        .byte $FF,$00,$E0,$FF,$F0,$08,$B1,$FE,$9D,$AA,$A4,$4C,$F6,$A1,$4C,$A1  ; A207
        .byte $9F,$EE,$FE,$00,$D0,$03,$EE,$FF,$00,$B1,$FE,$AA,$EE,$FE,$00,$D0  ; A217
        .byte $03,$EE,$FF,$00,$E0,$FF,$F0,$08,$B1,$FE,$9D,$C1,$A4,$4C,$F6,$A1  ; A227
        .byte $4C,$A1,$9F  ; A237
L_A23A:
        inc a:$00FE                     ; A23A
        bne L_A242                      ; A23D
        inc a:$00FF                     ; A23F  (not seen running)
L_A242:
        ldy #$00                        ; A242
        lda ($FE),y                     ; A244
        tax                             ; A246
        inc a:$00FE                     ; A247
        bne L_A24F                      ; A24A
        inc a:$00FF                     ; A24C  (not seen running)
L_A24F:
        lda ($FE),y                     ; A24F
        sta a:$00FF                     ; A251
        stx a:$00FE                     ; A254
        jmp L_9FA1                      ; A257
        .byte $A0,$00,$EE,$FE,$00,$D0,$03,$EE,$FF,$00,$B1,$FE,$48,$EE,$FE,$00  ; A25A
        .byte $D0,$03,$EE,$FF,$00,$B1,$FE,$48,$EE,$FE,$00,$D0,$03,$EE,$FF,$00  ; A26A
        .byte $B1,$FE,$48,$EE,$FE,$00,$D0,$03,$EE,$FF,$00,$B1,$FE,$EE,$FE,$00  ; A27A
        .byte $D0,$03,$EE,$FF,$00,$A0,$0F,$91,$F8,$88,$68,$91,$F8,$88,$68,$91  ; A28A
        .byte $F8,$88,$68,$91,$F8,$4C,$A1,$9F,$EE,$FE,$00,$D0,$03,$EE,$FF,$00  ; A29A
        .byte $A0,$0C,$A9,$00,$91,$F8,$4C,$A1,$9F  ; A2AA
L_A2B3:
        lda #$00                        ; A2B3
        ldy D_A4A5                      ; A2B5
        sta ($F4),y                     ; A2B8
        inc a:$00FE                     ; A2BA
        bne L_A2C2                      ; A2BD
        inc a:$00FF                     ; A2BF  (not seen running)
L_A2C2:
        ldy #$00                        ; A2C2
        lda ($FE),y                     ; A2C4
        sta D_A4CF                      ; A2C6
        inc a:$00FE                     ; A2C9
        bne L_A2D1                      ; A2CC
        inc a:$00FF                     ; A2CE  (not seen running)
L_A2D1:
        lda ($FE),y                     ; A2D1
        sta D_A4D0                      ; A2D3
        jmp L_9FD2                      ; A2D6
        .byte $EE,$FE,$00,$D0,$03,$EE,$FF,$00,$A0,$00,$B1,$FE,$48,$EE,$FE,$00  ; A2D9
        .byte $D0,$03,$EE,$FF,$00,$B1,$FE,$48,$EE,$FE,$00,$D0,$03,$EE,$FF,$00  ; A2E9
        .byte $B1,$FE,$A0,$15,$91,$F8,$68,$88,$91,$F8,$88,$88,$68,$91,$F8,$88  ; A2F9
        .byte $88,$A9,$99,$91,$F8,$EE,$FE,$00,$D0,$03,$EE,$FF,$00,$4C,$A1,$9F  ; A309
        .byte $A0,$10,$A9,$00,$91,$F8,$EE,$FE,$00,$D0,$03,$EE,$FF,$00,$4C,$A1  ; A319
        .byte $9F,$EE,$FE,$00,$D0,$03,$EE,$FF,$00,$B1,$FE,$A0,$16,$91,$F8,$C8  ; A329
        .byte $A9,$01,$91,$F8,$EE,$FE,$00,$D0,$03,$EE,$FF,$00,$4C,$A1,$9F,$A9  ; A339
        .byte $00,$A0,$17,$91,$F8,$EE,$FE,$00,$D0,$03,$EE,$FF,$00,$4C,$A1,$9F  ; A349
        .byte $EE,$FE,$00,$D0,$03,$EE,$FF,$00,$A0,$00,$B1,$FE,$AA,$EE,$FE,$00  ; A359
        .byte $D0,$03,$EE,$FF,$00,$B1,$FE,$A0,$0B,$91,$F8,$88,$8A,$91,$F8,$EE  ; A369
        .byte $FE,$00,$D0,$03,$EE,$FF,$00,$4C,$A1,$9F  ; A379
L_A383:
        lda #$00                        ; A383  (not seen running)
        sta D_A4A7                      ; A385  (not seen running)
        sta D_9E41                      ; A388  (not seen running)
        sta D_D414                      ; A38B  (not seen running)
        cmp D_9E44                      ; A38E  (not seen running)
        beq L_A398                      ; A391  (not seen running)
        lda #$03                        ; A393  (not seen running)
        sta D_9E41                      ; A395  (not seen running)
L_A398:
        rts                             ; A398  (not seen running)
        .byte $AD,$E8,$02,$EE,$FE,$00,$D0,$03,$EE,$FF,$00,$A0,$00,$B1,$FE,$0D  ; A399
        .byte $D5,$A4,$8D,$D5,$A4,$EE,$FE,$00,$D0,$03,$EE,$FF,$00,$B1,$FE,$8D  ; A3A9
        .byte $89,$A4,$EE,$FE,$00,$D0,$03,$EE,$FF,$00,$B1,$FE,$8D,$8A,$A4,$AD  ; A3B9
        .byte $D3,$A4,$29,$FE,$8D,$D3,$A4,$EE,$FE,$00,$D0,$03,$EE,$FF,$00,$60  ; A3C9
L_A3D9:
        ldx #$EB                        ; A3D9  (not seen running)
        lda #$00                        ; A3DB  (not seen running)
        tay                             ; A3DD  (not seen running)
L_A3DE:
        sta D_D400,y                    ; A3DE  (not seen running)
        iny                             ; A3E1  (not seen running)
        inx                             ; A3E2  (not seen running)
        bne L_A3DE                      ; A3E3  (not seen running)
        ldx #$B8                        ; A3E5  (not seen running)
        lda #$00                        ; A3E7  (not seen running)
        tay                             ; A3E9  (not seen running)
L_A3EA:
        sta D_A489,y                    ; A3EA  (not seen running)
        iny                             ; A3ED  (not seen running)
        inx                             ; A3EE  (not seen running)
        bne L_A3EA                      ; A3EF  (not seen running)
        ldx #$EB                        ; A3F1  (not seen running)
        lda #$00                        ; A3F3  (not seen running)
        tay                             ; A3F5  (not seen running)
L_A3F6:
        sta D_A4AA,y                    ; A3F6  (not seen running)
        iny                             ; A3F9  (not seen running)
        inx                             ; A3FA  (not seen running)
        bne L_A3F6                      ; A3FB  (not seen running)
        rts                             ; A3FD  (not seen running)
        .byte $AD,$40,$9E,$0A,$0A,$0A,$AA,$BD,$4C,$A6,$E8,$BD,$4C,$A6,$E8,$BD  ; A3FE
        .byte $4C,$A6,$E8,$BD,$4C,$A6,$E8,$BD,$4C,$A6,$E8,$BD,$4C,$A6,$E8,$BD  ; A40E
        .byte $4C,$A6,$8D,$2A,$A0,$8D,$31,$A0,$E8,$BD,$4C,$A6,$8D,$2B,$A0,$8D  ; A41E
        .byte $32,$A0,$60  ; A42E
L_A431:
        ldy #$00                        ; A431
        lda ($FC),y                     ; A433
        cmp #$FF                        ; A435
        beq L_A473                      ; A437
        tax                             ; A439
        inc a:$00FC                     ; A43A
        bne L_A442                      ; A43D
        inc a:$00FD                     ; A43F  (not seen running)
L_A442:
        lda ($FC),y                     ; A442
        ldy #$04                        ; A444
        sta ($F6),y                     ; A446
        iny                             ; A448
        iny                             ; A449
        lda #$00                        ; A44A
        cmp D_A4A7                      ; A44C
        beq L_A468                      ; A44F
        lda #$0F                        ; A451
        sta D_D418                      ; A453
        lda #$12                        ; A456
        cmp D_A4A5                      ; A458
        bne L_A464                      ; A45B
        lda #$00                        ; A45D
        cmp D_A4A7                      ; A45F
        bne L_A468                      ; A462
L_A464:
        txa                             ; A464  (not seen running)
        jmp L_A469                      ; A465  (not seen running)
L_A468:
        txa                             ; A468
L_A469:
        sta ($F6),y                     ; A469
        inc a:$00FC                     ; A46B
        bne L_A473                      ; A46E
        inc a:$00FD                     ; A470  (not seen running)
L_A473:
        rts                             ; A473
L_A474:
        lda #$00                        ; A474  (not seen running)
        sta D_9E44                      ; A476  (not seen running)
        sta D_9E41                      ; A479  (not seen running)
        jsr L_A383                      ; A47C  (not seen running)
        rts                             ; A47F  (not seen running)
        .byte $A9,$A1,$A2,$A4,$A9,$A3,$A2,$A4,$60  ; A480
D_A489:
        .byte $02  ; A489
D_A48A:
        .byte $00  ; A48A
D_A48B:
        .byte $00  ; A48B
D_A48C:
        .byte $00  ; A48C
D_A48D:
        .byte $B1  ; A48D
D_A48E:
        .byte $A5  ; A48E
D_A48F:
        .byte $31  ; A48F
D_A490:
        .byte $A6,$00,$00,$9D,$A5  ; A490
D_A495:
        .byte $00  ; A495
D_A496:
        .byte $00  ; A496
D_A497:
        .byte $00,$00  ; A497
D_A499:
        .byte $00  ; A499
D_A49A:
        .byte $00,$00  ; A49A
D_A49C:
        .byte $00,$00  ; A49C
D_A49E:
        .byte $00  ; A49E
D_A49F:
        .byte $32  ; A49F
D_A4A0:
        .byte $01,$00,$00,$00,$00  ; A4A0
D_A4A5:
        .byte $12  ; A4A5
D_A4A6:
        .byte $14  ; A4A6
D_A4A7:
        .byte $01,$00,$00  ; A4A7
D_A4AA:
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; A4AA
        .byte $0A,$0A,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; A4BA
        .byte $00,$00,$00,$00,$00  ; A4CA
D_A4CF:
        .byte $34  ; A4CF
D_A4D0:
        .byte $08  ; A4D0
D_A4D1:
        .byte $8A  ; A4D1
D_A4D2:
        .byte $02  ; A4D2
D_A4D3:
        .byte $41  ; A4D3
D_A4D4:
        .byte $00  ; A4D4
D_A4D5:
        .byte $80,$00,$00  ; A4D5
D_A4D8:
        .byte $00,$00,$05,$00,$0B,$00,$11,$00,$17,$00,$1D,$00,$23,$00,$29,$00  ; A4D8
        .byte $2F,$00,$35,$00,$3B,$00,$41,$00,$47,$00,$4D,$00,$53,$00,$59,$00  ; A4E8
        .byte $5F,$00,$65,$00  ; A4F8
D_A4FC:
        .byte $00,$11,$FF,$02,$00,$00  ; A4FC
D_A502:
        .byte $0F,$0F,$DF,$A5,$0A,$A6,$1E,$A6,$37,$A6,$05,$F0,$81,$F0,$81,$FF  ; A502
        .byte $F0,$81,$F0,$81,$F0,$11,$F0,$81,$F0,$11,$F0,$81,$F0,$81,$F0,$81  ; A512
        .byte $F0,$11,$F0,$81,$F0,$81,$F0,$81,$F0,$11,$F0,$11,$F0,$81,$F0,$81  ; A522
        .byte $E0,$81,$E0,$11,$E0,$81,$E0,$11,$E0,$81,$E0,$11,$E0,$81,$E0,$11  ; A532
        .byte $E0,$81,$E0,$11,$E0,$81,$E0,$11,$E0,$81,$E0,$11,$E0,$81,$E0,$11  ; A542
        .byte $E0,$81,$E0,$81,$E0,$11,$E0,$81,$E0,$11,$E0,$81,$E0,$11,$E0,$81  ; A552
        .byte $E0,$11,$E0,$81,$E0,$81,$E0,$11,$E0,$81,$E0,$11,$E0,$81,$E0,$81  ; A562
        .byte $E0,$11,$E0,$81,$E0,$11,$E0,$81,$E0,$81,$E0,$11,$E0,$81,$E0,$11  ; A572
        .byte $E0,$81,$E0,$81,$E0,$11,$E0,$81,$E0,$11,$E0,$81,$E0,$81,$E0,$11  ; A582
        .byte $E0,$81,$E0,$11,$E0,$81,$E0,$81,$C0,$11,$FF,$80,$21,$80,$81,$80  ; A592
        .byte $41,$80,$81,$80,$41,$80,$81,$80,$41,$80,$81,$80,$81,$80,$41,$80  ; A5A2
        .byte $81,$80,$41,$FF,$F0,$41,$F0,$41,$F0,$41,$E0,$41,$E0,$41,$D0,$41  ; A5B2
        .byte $D0,$41,$C0,$41,$C0,$41,$B0,$41,$B0,$41,$A0,$41,$70,$41,$60,$41  ; A5C2
        .byte $60,$41,$50,$41,$50,$41,$40,$41,$30,$41,$20,$41,$FF,$FE,$06,$11  ; A5D2
        .byte $08,$10,$0A,$FF,$FE,$1B,$12,$A5,$FE,$2A,$85,$06,$04,$FE,$2A,$85  ; A5E2
        .byte $06,$04,$FE,$1B,$0D,$A5,$FE,$2A,$B4,$08,$08,$FE,$09,$02,$01,$85  ; A5F2
        .byte $06,$FE,$24,$0A,$32,$00,$FE,$1E,$FE,$1B,$32,$A5,$FE,$0F,$0A,$01  ; A602
        .byte $FA,$FE,$2A,$B7,$41,$04,$FE,$27,$13,$A6,$FE,$1E,$FE,$1B,$9D,$A5  ; A612
        .byte $FE,$06,$11,$0A,$10,$0A,$FF,$FE,$15,$32,$FE,$2A  ; A622
D_A62E:
        .byte $34  ; A62E
D_A62F:
        .byte $08,$04,$FE,$27,$2C,$A6,$FE,$1E,$FE,$06,$11,$08,$10,$0A,$FF,$FE  ; A62F
        .byte $15,$32,$FE,$1B,$B6,$A5,$FE,$2A,$10,$27,$08,$FE,$1E,$00,$00,$00  ; A63F
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$D8,$A4  ; A64F
D_A65C:
        .byte $00,$08,$10,$18,$20,$28,$30,$38,$40,$48,$50,$58,$60,$68,$70,$78  ; A65C
        .byte $80,$88,$90,$98,$A0,$A8,$B0,$B8,$C0,$C8,$D0,$D8,$E0,$E8,$F0,$F8  ; A66C
D_A67C:
        .byte $00,$08,$10,$18,$20,$28,$30,$38,$40,$48,$50,$58,$60,$68,$70,$78  ; A67C
        .byte $80,$88,$90,$98,$A0,$A8,$B0,$B8,$C0,$C8,$D0,$D8,$E0,$E8,$F0,$F8  ; A68C
D_A69C:
        .byte $00,$08,$10,$18,$20,$28,$30,$38,$40,$48,$50,$58,$60,$68,$70,$78  ; A69C
        .byte $80,$88,$90,$98,$A0,$A8,$B0,$B8,$C0,$C8,$D0,$D8,$E0,$E8,$F0,$F8  ; A6AC
D_A6BC:
        .byte $38  ; A6BC
D_A6BD:
        .byte $40  ; A6BD
D_A6BE:
        .byte $48  ; A6BE
D_A6BF:
        .byte $50  ; A6BF
D_A6C0:
        .byte $58  ; A6C0
D_A6C1:
        .byte $60  ; A6C1
D_A6C2:
        .byte $68  ; A6C2
D_A6C3:
        .byte $70  ; A6C3
D_A6C4:
        .byte $78  ; A6C4
D_A6C5:
        .byte $80  ; A6C5
D_A6C6:
        .byte $88  ; A6C6
D_A6C7:
        .byte $90  ; A6C7
D_A6C8:
        .byte $98  ; A6C8
D_A6C9:
        .byte $A0  ; A6C9
D_A6CA:
        .byte $A8  ; A6CA
D_A6CB:
        .byte $B0  ; A6CB
D_A6CC:
        .byte $B8  ; A6CC
D_A6CD:
        .byte $C0  ; A6CD
D_A6CE:
        .byte $C8  ; A6CE
D_A6CF:
        .byte $D0  ; A6CF
D_A6D0:
        .byte $D8  ; A6D0
D_A6D1:
        .byte $E0  ; A6D1
D_A6D2:
        .byte $E8  ; A6D2
D_A6D3:
        .byte $F0  ; A6D3
D_A6D4:
        .byte $F8  ; A6D4
D_A6D5:
        .byte $00  ; A6D5
D_A6D6:
        .byte $08  ; A6D6
D_A6D7:
        .byte $10  ; A6D7
D_A6D8:
        .byte $18  ; A6D8
D_A6D9:
        .byte $20  ; A6D9
D_A6DA:
        .byte $28  ; A6DA
D_A6DB:
        .byte $30  ; A6DB
D_A6DC:
        .byte $38  ; A6DC
D_A6DD:
        .byte $40  ; A6DD
D_A6DE:
        .byte $48  ; A6DE
D_A6DF:
        .byte $50  ; A6DF
D_A6E0:
        .byte $58  ; A6E0
D_A6E1:
        .byte $60  ; A6E1
D_A6E2:
        .byte $68  ; A6E2
D_A6E3:
        .byte $70  ; A6E3
D_A6E4:
        .byte $78  ; A6E4
D_A6E5:
        .byte $80  ; A6E5
D_A6E6:
        .byte $88  ; A6E6
D_A6E7:
        .byte $90  ; A6E7
D_A6E8:
        .byte $98  ; A6E8
D_A6E9:
        .byte $A0  ; A6E9
D_A6EA:
        .byte $A8  ; A6EA
D_A6EB:
        .byte $B0  ; A6EB
D_A6EC:
        .byte $B8  ; A6EC
D_A6ED:
        .byte $C0  ; A6ED
D_A6EE:
        .byte $C8  ; A6EE
D_A6EF:
        .byte $D0  ; A6EF
D_A6F0:
        .byte $D8  ; A6F0
D_A6F1:
        .byte $E0  ; A6F1
D_A6F2:
        .byte $E8  ; A6F2
D_A6F3:
        .byte $F0  ; A6F3
D_A6F4:
        .byte $F8  ; A6F4
D_A6F5:
        .byte $00  ; A6F5
D_A6F6:
        .byte $08  ; A6F6
D_A6F7:
        .byte $10  ; A6F7
D_A6F8:
        .byte $18  ; A6F8
D_A6F9:
        .byte $20  ; A6F9
D_A6FA:
        .byte $28  ; A6FA
D_A6FB:
        .byte $30  ; A6FB
D_A6FC:
        .byte $38  ; A6FC
D_A6FD:
        .byte $40  ; A6FD
D_A6FE:
        .byte $48  ; A6FE
D_A6FF:
        .byte $50  ; A6FF
D_A700:
        .byte $58  ; A700
D_A701:
        .byte $60  ; A701
D_A702:
        .byte $68  ; A702
D_A703:
        .byte $70  ; A703
D_A704:
        .byte $78  ; A704
D_A705:
        .byte $80  ; A705
D_A706:
        .byte $88  ; A706
D_A707:
        .byte $90  ; A707
D_A708:
        .byte $98  ; A708
D_A709:
        .byte $A0  ; A709
D_A70A:
        .byte $A8  ; A70A
D_A70B:
        .byte $B0  ; A70B
D_A70C:
        .byte $B8  ; A70C
D_A70D:
        .byte $C0  ; A70D
D_A70E:
        .byte $C8  ; A70E
D_A70F:
        .byte $D0  ; A70F
D_A710:
        .byte $D8  ; A710
D_A711:
        .byte $E0  ; A711
D_A712:
        .byte $E8  ; A712
D_A713:
        .byte $F0  ; A713
D_A714:
        .byte $F8  ; A714
D_A715:
        .byte $00  ; A715
D_A716:
        .byte $08  ; A716
D_A717:
        .byte $10  ; A717
D_A718:
        .byte $18  ; A718
D_A719:
        .byte $20  ; A719
D_A71A:
        .byte $28  ; A71A
D_A71B:
        .byte $30  ; A71B
D_A71C:
        .byte $30  ; A71C
D_A71D:
        .byte $03,$30,$03,$96,$03,$96,$03,$FC,$03,$FC,$03,$62,$04,$62,$04,$C8  ; A71D
        .byte $04,$C8,$04,$2E,$05,$2E,$05,$94,$05,$94,$05,$FA,$05,$FA,$05,$60  ; A72D
        .byte $06,$60,$06,$60,$06,$60,$06,$60,$06,$60,$06,$60,$06,$60,$06,$60  ; A73D
        .byte $06,$60,$06,$60,$06,$60,$06,$60,$06,$60,$06,$60,$06,$60,$06,$60  ; A74D
        .byte $06,$60,$06,$60,$06,$60,$06,$60,$06,$60,$06,$60,$06,$60,$06,$60  ; A75D
        .byte $06,$60,$06,$60,$06,$60,$06,$60,$06,$60,$06,$60,$06,$00,$00,$00  ; A76D
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; A77D
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; A78D
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; A79D
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$66,$00,$CC  ; A7AD
        .byte $00,$32,$01,$98,$01,$FE,$01,$64,$02,$CA,$02,$30,$03  ; A7BD
L_A7CA:
        lda $05C4                       ; A7CA
        cmp #$FF                        ; A7CD
        beq L_A7D2                      ; A7CF
        rts                             ; A7D1
L_A7D2:
        jsr L_A8F6                      ; A7D2
        lda $05C6                       ; A7D5
        and #$07                        ; A7D8
        clc                             ; A7DA
        adc #$01                        ; A7DB
        sta $05C4                       ; A7DD
        lda #$32                        ; A7E0
        sta $05C5                       ; A7E2
        lda $05DF                       ; A7E5
        bne L_A801                      ; A7E8
        lda $05DE                       ; A7EA
        bpl L_A801                      ; A7ED
        ldx #$00                        ; A7EF
        lda $0542                       ; A7F1
        cmp #$7F                        ; A7F4
        beq L_A802                      ; A7F6
        ldx #$08                        ; A7F8
        lda $054A                       ; A7FA
        cmp #$7F                        ; A7FD
        beq L_A802                      ; A7FF
L_A801:
        rts                             ; A801
L_A802:
        jsr L_A8F6                      ; A802
        ldy #$0E                        ; A805
        lda $05C6                       ; A807
        and #$01                        ; A80A
        bne L_A810                      ; A80C
        ldy #$01                        ; A80E
L_A810:
        tya                             ; A810
        sta $0542,x                     ; A811
        lda #$14                        ; A814
        sta $0544,x                     ; A816
        lda #$00                        ; A819
        sta $0545,x                     ; A81B
        lda #$6C                        ; A81E
        sta $0546,x                     ; A820
        lda #$00                        ; A823
        sta $0543,x                     ; A825
        sta $0547,x                     ; A828
        sta $0549,x                     ; A82B
        sta $0548,x                     ; A82E
        lda $05E0                       ; A831
        bmi L_A853                      ; A834
        lda $0545,x                     ; A836
        sec                             ; A839
        sbc $0359                       ; A83A
        sta $0545,x                     ; A83D
        lda $0544,x                     ; A840
        sec                             ; A843
        sbc $0358                       ; A844
        sta $0544,x                     ; A847
        lda $0545,x                     ; A84A
        sbc #$00                        ; A84D
        sta $0545,x                     ; A84F
        rts                             ; A852
L_A853:
        lda $0545,x                     ; A853  (not seen running)
        clc                             ; A856  (not seen running)
        adc $0359                       ; A857  (not seen running)
        sta $0545,x                     ; A85A  (not seen running)
        lda $0544,x                     ; A85D  (not seen running)
        clc                             ; A860  (not seen running)
        adc $0358                       ; A861  (not seen running)
        sta $0544,x                     ; A864  (not seen running)
        lda $0545,x                     ; A867  (not seen running)
        adc #$00                        ; A86A  (not seen running)
        sta $0545,x                     ; A86C  (not seen running)
        rts                             ; A86F  (not seen running)
L_A870:
        lda $90                         ; A870
        pha                             ; A872
        txa                             ; A873
        pha                             ; A874
        lda $05C2                       ; A875
        ora $05C3                       ; A878
        cmp $05C2                       ; A87B
        beq L_A896                      ; A87E
        lda $0548                       ; A880
        cmp $0550                       ; A883
        bcc L_A896                      ; A886
        lda $05C2                       ; A888
        pha                             ; A88B
        lda $05C3                       ; A88C
        sta $05C2                       ; A88F
        pla                             ; A892
        sta $05C3                       ; A893
L_A896:
        ldx $05C2                       ; A896
        beq L_A8BF                      ; A899
        stx $90                         ; A89B
        jsr L_2F14                      ; A89D
        ldx $05C2                       ; A8A0
        jsr L_1CFD                      ; A8A3
        lda $0488,x                     ; A8A6
        clc                             ; A8A9
        adc #$08                        ; A8AA
        sta $0488,x                     ; A8AC
        bcc L_A8BF                      ; A8AF
        lda #$40                        ; A8B1
        ldx $05C2                       ; A8B3
        cpx #$C0                        ; A8B6
        beq L_A8BC                      ; A8B8
        lda #$48                        ; A8BA  (not seen running)
L_A8BC:
        jsr L_1C9A                      ; A8BC
L_A8BF:
        ldx $05C3                       ; A8BF
        beq L_A8E8                      ; A8C2
        stx $90                         ; A8C4
        jsr L_2F14                      ; A8C6
        ldx $05C3                       ; A8C9
        jsr L_1CFD                      ; A8CC
        lda $0488,x                     ; A8CF
        clc                             ; A8D2
        adc #$08                        ; A8D3
        sta $0488,x                     ; A8D5
        bcc L_A8E8                      ; A8D8
        lda #$40                        ; A8DA
        ldx $05C3                       ; A8DC
        cpx #$C0                        ; A8DF
        beq L_A8E5                      ; A8E1
        lda #$48                        ; A8E3
L_A8E5:
        jsr L_1C9A                      ; A8E5
L_A8E8:
        pla                             ; A8E8
        tax                             ; A8E9
        pla                             ; A8EA
        sta $90                         ; A8EB
        lda #$00                        ; A8ED
        sta $05C2                       ; A8EF
        sta $05C3                       ; A8F2
        rts                             ; A8F5
L_A8F6:
        lda $05C6                       ; A8F6
        adc D_D012                      ; A8F9
        adc $05C7                       ; A8FC
        sta $05C6                       ; A8FF
        rts                             ; A902
swap_vertex_order:
        lda $0361                       ; A903
        beq L_A91A                      ; A906
        lda $05C8                       ; A908
        eor #$40                        ; A90B
        pha                             ; A90D
        lda $05C9                       ; A90E
        eor #$40                        ; A911
        sta $05C8                       ; A913
        pla                             ; A916
        sta $05C9                       ; A917
L_A91A:
        rts                             ; A91A

; Unrolled 8-step shift-and-add multiply. Result in $52/$53.
mul8x16:
        lda #$00                        ; A91B
        sta $52                         ; A91D
        sta $53                         ; A91F
        lsr $56                         ; A921
        bcc L_A937                      ; A923
        lda $53                         ; A925
        clc                             ; A927
        adc $55                         ; A928
        sta $53                         ; A92A
        lda $52                         ; A92C
        clc                             ; A92E
        adc $54                         ; A92F
        sta $52                         ; A931
        bcc L_A937                      ; A933
        inc $53                         ; A935  (not seen running)
L_A937:
        asl $54                         ; A937
        rol $55                         ; A939
        lsr $56                         ; A93B
        bcc L_A951                      ; A93D
        lda $53                         ; A93F
        clc                             ; A941
        adc $55                         ; A942
        sta $53                         ; A944
        lda $52                         ; A946
        clc                             ; A948
        adc $54                         ; A949
        sta $52                         ; A94B
        bcc L_A951                      ; A94D
        inc $53                         ; A94F  (not seen running)
L_A951:
        asl $54                         ; A951
        rol $55                         ; A953
        lsr $56                         ; A955
        bcc L_A96B                      ; A957
        lda $53                         ; A959
        clc                             ; A95B
        adc $55                         ; A95C
        sta $53                         ; A95E
        lda $52                         ; A960
        clc                             ; A962
        adc $54                         ; A963
        sta $52                         ; A965
        bcc L_A96B                      ; A967
        inc $53                         ; A969  (not seen running)
L_A96B:
        asl $54                         ; A96B
        rol $55                         ; A96D
        lsr $56                         ; A96F
        bcc L_A985                      ; A971
        lda $53                         ; A973
        clc                             ; A975
        adc $55                         ; A976
        sta $53                         ; A978
        lda $52                         ; A97A
        clc                             ; A97C
        adc $54                         ; A97D
        sta $52                         ; A97F
        bcc L_A985                      ; A981
        inc $53                         ; A983  (not seen running)
L_A985:
        asl $54                         ; A985
        rol $55                         ; A987
        lsr $56                         ; A989
        bcc L_A99F                      ; A98B
        lda $53                         ; A98D
        clc                             ; A98F
        adc $55                         ; A990
        sta $53                         ; A992
        lda $52                         ; A994
        clc                             ; A996
        adc $54                         ; A997
        sta $52                         ; A999
        bcc L_A99F                      ; A99B
        inc $53                         ; A99D  (not seen running)
L_A99F:
        asl $54                         ; A99F
        rol $55                         ; A9A1
        lsr $56                         ; A9A3
        bcc L_A9B9                      ; A9A5
        lda $53                         ; A9A7
        clc                             ; A9A9
        adc $55                         ; A9AA
        sta $53                         ; A9AC
        lda $52                         ; A9AE
        clc                             ; A9B0
        adc $54                         ; A9B1
        sta $52                         ; A9B3
        bcc L_A9B9                      ; A9B5
        inc $53                         ; A9B7
L_A9B9:
        asl $54                         ; A9B9
        rol $55                         ; A9BB
        lsr $56                         ; A9BD
        bcc L_A9D3                      ; A9BF
        lda $53                         ; A9C1  (not seen running)
        clc                             ; A9C3  (not seen running)
        adc $55                         ; A9C4  (not seen running)
        sta $53                         ; A9C6  (not seen running)
        lda $52                         ; A9C8  (not seen running)
        clc                             ; A9CA  (not seen running)
        adc $54                         ; A9CB  (not seen running)
        sta $52                         ; A9CD  (not seen running)
        bcc L_A9D3                      ; A9CF  (not seen running)
        inc $53                         ; A9D1  (not seen running)
L_A9D3:
        asl $54                         ; A9D3
        rol $55                         ; A9D5
        lsr $56                         ; A9D7
        bcc L_A9ED                      ; A9D9
        lda $53                         ; A9DB  (not seen running)
        clc                             ; A9DD  (not seen running)
        adc $55                         ; A9DE  (not seen running)
        sta $53                         ; A9E0  (not seen running)
        lda $52                         ; A9E2  (not seen running)
        clc                             ; A9E4  (not seen running)
        adc $54                         ; A9E5  (not seen running)
        sta $52                         ; A9E7  (not seen running)
        bcc L_A9ED                      ; A9E9  (not seen running)
        inc $53                         ; A9EB  (not seen running)
L_A9ED:
        rts                             ; A9ED
L_A9EE:
        lda #$60                        ; A9EE  (not seen running)
        sta L_7AA6                      ; A9F0  (not seen running)
        jsr L_1DD5                      ; A9F3  (not seen running)
        lda D_33A0                      ; A9F6  (not seen running)
        pha                             ; A9F9  (not seen running)
        lda #$02                        ; A9FA  (not seen running)
        sta D_33A0                      ; A9FC  (not seen running)
        lda #$4C                        ; A9FF  (not seen running)
        sta L_2A26                      ; AA01  (not seen running)
        lda #$04                        ; AA04  (not seen running)
        sta $05E9                       ; AA06  (not seen running)
        lda #$01                        ; AA09  (not seen running)
        sta $05D3                       ; AA0B  (not seen running)
        lda #$AD                        ; AA0E  (not seen running)
        sta L_2AA9                      ; AA10  (not seen running)
        lda D_C9F5,x                    ; AA13  (not seen running)
        sta L_AA70+1                    ; AA16  (not seen running)
        lda D_C9F6,x                    ; AA19  (not seen running)
        sta L_AA69+1                    ; AA1C  (not seen running)
        lda D_C9F7,x                    ; AA1F  (not seen running)
        pha                             ; AA22  (not seen running)
        ldy D_C9F8,x                    ; AA23  (not seen running)
        lda D_3FFF                      ; AA26  (not seen running)
        bne L_AA3F                      ; AA29  (not seen running)
        lda D_CA78,x                    ; AA2B  (not seen running)
        sta L_AA70+1                    ; AA2E  (not seen running)
        lda D_CA79,x                    ; AA31  (not seen running)
        sta L_AA69+1                    ; AA34  (not seen running)
        pla                             ; AA37  (not seen running)
        lda D_CA7A,x                    ; AA38  (not seen running)
        pha                             ; AA3B  (not seen running)
        ldy D_CA7B,x                    ; AA3C  (not seen running)
L_AA3F:
        pla                             ; AA3F  (not seen running)
        sta $0353                       ; AA40  (not seen running)
        sta $0355                       ; AA43  (not seen running)
        sty $0354                       ; AA46  (not seen running)
        sty $0356                       ; AA49  (not seen running)
        lda draw_object                 ; AA4C  (not seen running)
        pha                             ; AA4F  (not seen running)
        lda #$60                        ; AA50  (not seen running)
        sta draw_object                 ; AA52  (not seen running)
        lda #$01                        ; AA55  (not seen running)
        sta $05CF                       ; AA57  (not seen running)
        sta $05D0                       ; AA5A  (not seen running)
L_AA5D:
        jsr gearbox_update              ; AA5D  (not seen running)
        jsr steering_and_speed          ; AA60  (not seen running)
        jsr draw_sorted_objects         ; AA63  (not seen running)
        lda $05BE                       ; AA66  (not seen running)
L_AA69:
        cmp #$C1                        ; AA69  (not seen running)
        bne L_AA5D                      ; AA6B  (not seen running)
        lda $05BD                       ; AA6D  (not seen running)
L_AA70:
        cmp #$A7                        ; AA70  (not seen running)
        bne L_AA5D                      ; AA72  (not seen running)
        pla                             ; AA74  (not seen running)
        sta draw_object                 ; AA75  (not seen running)
        lda #$00                        ; AA78  (not seen running)
        sta $05CF                       ; AA7A  (not seen running)
        sta $05D0                       ; AA7D  (not seen running)
        sta $05E9                       ; AA80  (not seen running)
        sta $05D3                       ; AA83  (not seen running)
        lda #$AD                        ; AA86  (not seen running)
        sta L_2A26                      ; AA88  (not seen running)
        lda #$8D                        ; AA8B  (not seen running)
        sta L_2AA9                      ; AA8D  (not seen running)
        pla                             ; AA90  (not seen running)
        sta D_33A0                      ; AA91  (not seen running)
        rts                             ; AA94  (not seen running)
L_AA95:
        lda $0349                       ; AA95
        cmp #$FE                        ; AA98
        bcc L_AA9D                      ; AA9A
        rts                             ; AA9C  (not seen running)
L_AA9D:
        ldx D_5227                      ; AA9D
        ldy #$40                        ; AAA0
        lda $0364                       ; AAA2
        and #$08                        ; AAA5
        beq L_AAAE                      ; AAA7
        ldx D_7227                      ; AAA9
        ldy #$60                        ; AAAC
L_AAAE:
        cpx $036B                       ; AAAE
        beq L_AAD5                      ; AAB1
        cpx $036D                       ; AAB3
        beq L_AAD5                      ; AAB6
        lda $034A                       ; AAB8
        cmp #$09                        ; AABB
        bne L_AAC3                      ; AABD
        cpx #$00                        ; AABF  (not seen running)
        beq L_AAD5                      ; AAC1  (not seen running)
L_AAC3:
        lda #$3F                        ; AAC3
        sta $0348                       ; AAC5
        lda #$FF                        ; AAC8
        sta $0368                       ; AACA
        lda #$00                        ; AACD
        sta $05D5                       ; AACF
        jmp L_CA2F                      ; AAD2
L_AAD5:
        lda $034A                       ; AAD5  (not seen running)
        beq L_AAE5                      ; AAD8  (not seen running)
        lda $05D6                       ; AADA  (not seen running)
        bne L_AAE4                      ; AADD  (not seen running)
        lda #$01                        ; AADF  (not seen running)
        sta $05D6                       ; AAE1  (not seen running)
L_AAE4:
        rts                             ; AAE4  (not seen running)
L_AAE5:
        lda $0368                       ; AAE5  (not seen running)
        bpl L_AB01                      ; AAE8  (not seen running)
        lda #$01                        ; AAEA  (not seen running)
        sta $0368                       ; AAEC  (not seen running)
        lda #$00                        ; AAEF  (not seen running)
        sta $0369                       ; AAF1  (not seen running)
        lda $0349                       ; AAF4  (not seen running)
        bne L_AAE4                      ; AAF7  (not seen running)
        jsr L_AB35                      ; AAF9  (not seen running)
        lda #$05                        ; AAFC  (not seen running)
        sta $05CC                       ; AAFE  (not seen running)
L_AB01:
        lda #$FF                        ; AB01  (not seen running)
        sta $0348                       ; AB03  (not seen running)
        lda #$80                        ; AB06  (not seen running)
        sta $05D5                       ; AB08  (not seen running)
        rts                             ; AB0B  (not seen running)
L_AB0C:
        lda $0368                       ; AB0C
        bpl L_AB12                      ; AB0F
        rts                             ; AB11
L_AB12:
        dec $05CC                       ; AB12  (not seen running)
        beq L_AB18                      ; AB15  (not seen running)
        rts                             ; AB17  (not seen running)
L_AB18:
        lda #$05                        ; AB18  (not seen running)
        sta $05CC                       ; AB1A  (not seen running)
        lda $0368                       ; AB1D  (not seen running)
        beq L_AB32                      ; AB20  (not seen running)
        dec $0369                       ; AB22  (not seen running)
        bpl L_AB2F                      ; AB25  (not seen running)
        lda #$09                        ; AB27  (not seen running)
        sta $0369                       ; AB29  (not seen running)
        dec $0368                       ; AB2C  (not seen running)
L_AB2F:
        jmp L_AB35                      ; AB2F  (not seen running)
L_AB32:
        dec $0369                       ; AB32  (not seen running)
L_AB35:
        lda #$5F                        ; AB35  (not seen running)
        sta $90                         ; AB37  (not seen running)
        lda #$56                        ; AB39  (not seen running)
        sta $91                         ; AB3B  (not seen running)
        lda $0368                       ; AB3D  (not seen running)
        bne L_AB47                      ; AB40  (not seen running)
        inc $90                         ; AB42  (not seen running)
        jmp L_AB4C                      ; AB44  (not seen running)
L_AB47:
        jsr L_AB5F                      ; AB47  (not seen running)
        inc $90                         ; AB4A  (not seen running)
L_AB4C:
        lda $0369                       ; AB4C  (not seen running)
        jsr L_AB5F                      ; AB4F  (not seen running)
        lda $0368                       ; AB52  (not seen running)
        bne L_AB5E                      ; AB55  (not seen running)
        dec $90                         ; AB57  (not seen running)
        lda #$0A                        ; AB59  (not seen running)
        jsr L_AB5F                      ; AB5B  (not seen running)
L_AB5E:
        rts                             ; AB5E  (not seen running)
L_AB5F:
        clc                             ; AB5F
        rol a                           ; AB60
        rol a                           ; AB61
        rol a                           ; AB62
        tax                             ; AB63
        ldy #$00                        ; AB64
L_AB66:
        lda D_B372,x                    ; AB66
        sta ($90),y                     ; AB69
        inx                             ; AB6B
        tya                             ; AB6C
        clc                             ; AB6D
        adc #$03                        ; AB6E
        tay                             ; AB70
        cpy #$18                        ; AB71
        bcc L_AB66                      ; AB73
        rts                             ; AB75
L_AB76:
        ldy $047B                       ; AB76  (not seen running)
        jsr L_CABF                      ; AB79  (not seen running)
        asl $41                         ; AB7C  (not seen running)
        asl $41                         ; AB7E  (not seen running)
        asl $41                         ; AB80  (not seen running)
        asl $41                         ; AB82  (not seen running)
        lda $40                         ; AB84  (not seen running)
        and #$F0                        ; AB86  (not seen running)
        lsr a                           ; AB88  (not seen running)
        lsr a                           ; AB89  (not seen running)
        lsr a                           ; AB8A  (not seen running)
        lsr a                           ; AB8B  (not seen running)
        ora $41                         ; AB8C  (not seen running)
        sta $41                         ; AB8E  (not seen running)
        asl $40                         ; AB90  (not seen running)
        asl $40                         ; AB92  (not seen running)
        asl $40                         ; AB94  (not seen running)
        asl $40                         ; AB96  (not seen running)
        jsr L_CA94                      ; AB98  (not seen running)
        lda $035B                       ; AB9B  (not seen running)
        cmp #$80                        ; AB9E  (not seen running)
        bcc L_ABBD                      ; ABA0  (not seen running)
        lda #$00                        ; ABA2  (not seen running)
        sec                             ; ABA4  (not seen running)
        sbc $41                         ; ABA5  (not seen running)
        sta $035B                       ; ABA7  (not seen running)
        lda #$00                        ; ABAA  (not seen running)
        sec                             ; ABAC  (not seen running)
        sbc $40                         ; ABAD  (not seen running)
        sta $035A                       ; ABAF  (not seen running)
        lda $035B                       ; ABB2  (not seen running)
        sbc #$00                        ; ABB5  (not seen running)
        sta $035B                       ; ABB7  (not seen running)
        jmp L_ABC7                      ; ABBA  (not seen running)
L_ABBD:
        lda $40                         ; ABBD  (not seen running)
        sta $035A                       ; ABBF  (not seen running)
        lda $41                         ; ABC2  (not seen running)
        sta $035B                       ; ABC4  (not seen running)
L_ABC7:
        lda #$00                        ; ABC7  (not seen running)
        lsr $41                         ; ABC9  (not seen running)
        ror $40                         ; ABCB  (not seen running)
        rol a                           ; ABCD  (not seen running)
        lsr $41                         ; ABCE  (not seen running)
        ror $40                         ; ABD0  (not seen running)
        rol a                           ; ABD2  (not seen running)
        lsr $41                         ; ABD3  (not seen running)
        ror $40                         ; ABD5  (not seen running)
        rol a                           ; ABD7  (not seen running)
        lsr $41                         ; ABD8  (not seen running)
        ror $40                         ; ABDA  (not seen running)
        rol a                           ; ABDC  (not seen running)
        lsr $41                         ; ABDD  (not seen running)
        ror $40                         ; ABDF  (not seen running)
        rol a                           ; ABE1  (not seen running)
        cmp #$20                        ; ABE2  (not seen running)
        bcc L_ABE8                      ; ABE4  (not seen running)
        inc $40                         ; ABE6  (not seen running)
L_ABE8:
        lda $05D0                       ; ABE8  (not seen running)
        clc                             ; ABEB  (not seen running)
        adc #$90                        ; ABEC  (not seen running)
        sta $53                         ; ABEE  (not seen running)
        lda #$00                        ; ABF0  (not seen running)
        sta $52                         ; ABF2  (not seen running)
        ldy $40                         ; ABF4  (not seen running)
        rts                             ; ABF6  (not seen running)
draw_backdrop:
        lda #$35                        ; ABF7
        sta $01                         ; ABF9
        lda $05BF                       ; ABFB
        sta $90                         ; ABFE
        lda D_C0D5                      ; AC00
        beq L_AC0B                      ; AC03
        jsr draw_backdrop_buf1          ; AC05
        jmp L_AC0E                      ; AC08
L_AC0B:
        jsr draw_backdrop_buf0          ; AC0B
L_AC0E:
        lda $034A                       ; AC0E
        bne L_AC14                      ; AC11
        rts                             ; AC13
L_AC14:
        ldx #$12                        ; AC14  (not seen running)
        ldy #$B4                        ; AC16  (not seen running)
        lda $0364                       ; AC18  (not seen running)
        and #$08                        ; AC1B  (not seen running)
        bne L_AC23                      ; AC1D  (not seen running)
        ldx #$72                        ; AC1F  (not seen running)
        ldy #$BA                        ; AC21  (not seen running)
L_AC23:
        stx $FA                         ; AC23  (not seen running)
        sty $FB                         ; AC25  (not seen running)
        stx $FC                         ; AC27  (not seen running)
        sty $FD                         ; AC29  (not seen running)
        lda $05B8                       ; AC2B  (not seen running)
        cmp #$56                        ; AC2E  (not seen running)
        bcc L_AC34                      ; AC30  (not seen running)
        lda #$56                        ; AC32  (not seen running)
L_AC34:
        clc                             ; AC34  (not seen running)
        rol a                           ; AC35  (not seen running)
        tax                             ; AC36  (not seen running)
        lda $FB                         ; AC37  (not seen running)
        clc                             ; AC39  (not seen running)
        adc D_A71D,x                    ; AC3A  (not seen running)
        sta $FB                         ; AC3D  (not seen running)
        lda $FA                         ; AC3F  (not seen running)
        clc                             ; AC41  (not seen running)
        adc D_A71C,x                    ; AC42  (not seen running)
        sta $FA                         ; AC45  (not seen running)
        lda $FB                         ; AC47  (not seen running)
        adc #$00                        ; AC49  (not seen running)
        sta $FB                         ; AC4B  (not seen running)
        lda $FD                         ; AC4D  (not seen running)
        clc                             ; AC4F  (not seen running)
        adc D_72C1,x                    ; AC50  (not seen running)
        sta $FD                         ; AC53  (not seen running)
        lda $FC                         ; AC55  (not seen running)
        clc                             ; AC57  (not seen running)
        adc D_72C0,x                    ; AC58  (not seen running)
        sta $FC                         ; AC5B  (not seen running)
        lda $FD                         ; AC5D  (not seen running)
        adc #$00                        ; AC5F  (not seen running)
        sta $FD                         ; AC61  (not seen running)
        ldy #$00                        ; AC63  (not seen running)
        lda #$60                        ; AC65  (not seen running)
        sta ($FC),y                     ; AC67  (not seen running)
        lda $FA                         ; AC69  (not seen running)
        sta L_ACA2+1                    ; AC6B  (not seen running)
        sta L_ACA9+1                    ; AC6E  (not seen running)
        sta L_ACB0+1                    ; AC71  (not seen running)
        sta L_ACB7+1                    ; AC74  (not seen running)
        sta L_ACBE+1                    ; AC77  (not seen running)
        sta L_ACC5+1                    ; AC7A  (not seen running)
        sta L_ACCC+1                    ; AC7D  (not seen running)
        sta L_ACD3+1                    ; AC80  (not seen running)
        lda $FB                         ; AC83  (not seen running)
        sta L_ACA2+2                    ; AC85  (not seen running)
        sta L_ACA9+2                    ; AC88  (not seen running)
        sta L_ACB0+2                    ; AC8B  (not seen running)
        sta L_ACB7+2                    ; AC8E  (not seen running)
        sta L_ACBE+2                    ; AC91  (not seen running)
        sta L_ACC5+2                    ; AC94  (not seen running)
        sta L_ACCC+2                    ; AC97  (not seen running)
        sta L_ACD3+2                    ; AC9A  (not seen running)
        ldx #$00                        ; AC9D  (not seen running)
        lda $036B                       ; AC9F  (not seen running)
L_ACA2:
        jsr D_FFFF                      ; ACA2  (not seen running)
        inx                             ; ACA5  (not seen running)
        lda $036D                       ; ACA6  (not seen running)
L_ACA9:
        jsr D_FFFF                      ; ACA9  (not seen running)
        inx                             ; ACAC  (not seen running)
        lda $036B                       ; ACAD  (not seen running)
L_ACB0:
        jsr D_FFFF                      ; ACB0  (not seen running)
        inx                             ; ACB3  (not seen running)
        lda $036D                       ; ACB4  (not seen running)
L_ACB7:
        jsr D_FFFF                      ; ACB7  (not seen running)
        inx                             ; ACBA  (not seen running)
        lda $036B                       ; ACBB  (not seen running)
L_ACBE:
        jsr D_FFFF                      ; ACBE  (not seen running)
        inx                             ; ACC1  (not seen running)
        lda $036D                       ; ACC2  (not seen running)
L_ACC5:
        jsr D_FFFF                      ; ACC5  (not seen running)
        inx                             ; ACC8  (not seen running)
        lda $036B                       ; ACC9  (not seen running)
L_ACCC:
        jsr D_FFFF                      ; ACCC  (not seen running)
        inx                             ; ACCF  (not seen running)
        lda $036D                       ; ACD0  (not seen running)
L_ACD3:
        jsr D_FFFF                      ; ACD3  (not seen running)
        lda #$9D                        ; ACD6  (not seen running)
        sta ($FC),y                     ; ACD8  (not seen running)
        rts                             ; ACDA  (not seen running)
draw_backdrop_buf0:
        lda #$60                        ; ACDB
        sta L_B610                      ; ACDD
        ldx #$00                        ; ACE0
        txa                             ; ACE2
        jsr L_B415                      ; ACE3
        jsr copy_horizon_buf0           ; ACE6
        inx                             ; ACE9
        jsr L_B415                      ; ACEA
        jsr copy_horizon_buf0           ; ACED
        inx                             ; ACF0
        jsr L_B415                      ; ACF1
        jsr copy_horizon_buf0           ; ACF4
        inx                             ; ACF7
        jsr L_B415                      ; ACF8
        jsr copy_horizon_buf0           ; ACFB
        inx                             ; ACFE
        jsr L_B415                      ; ACFF
        jsr copy_horizon_buf0           ; AD02
        inx                             ; AD05
        jsr L_B415                      ; AD06
        jsr copy_horizon_buf0           ; AD09
        inx                             ; AD0C
        jsr L_B415                      ; AD0D
        jsr copy_horizon_buf0           ; AD10
        inx                             ; AD13
        jsr L_B415                      ; AD14
        jsr copy_horizon_buf0           ; AD17
        lda #$9D                        ; AD1A
        sta L_B610                      ; AD1C
        lda #$60                        ; AD1F
        sta L_BA0C                      ; AD21
        ldx #$00                        ; AD24
        lda $036A                       ; AD26
        jsr L_B742                      ; AD29
        inx                             ; AD2C
        lda $036C                       ; AD2D
        jsr L_B742                      ; AD30
        inx                             ; AD33
        lda $036A                       ; AD34
        jsr L_B742                      ; AD37
        inx                             ; AD3A
        lda $036C                       ; AD3B
        jsr L_B742                      ; AD3E
        inx                             ; AD41
        lda $036A                       ; AD42
        jsr L_B742                      ; AD45
        inx                             ; AD48
        lda $036C                       ; AD49
        jsr L_B742                      ; AD4C
        inx                             ; AD4F
        lda $036A                       ; AD50
        jsr L_B742                      ; AD53
        inx                             ; AD56
        lda $036C                       ; AD57
        jsr L_B742                      ; AD5A
        lda #$9D                        ; AD5D
        sta L_BA0C                      ; AD5F
        lda $034A                       ; AD62
        beq L_AD93                      ; AD65
        lda #$60                        ; AD67  (not seen running)
        sta L_B742                      ; AD69  (not seen running)
        ldx #$00                        ; AD6C  (not seen running)
        txa                             ; AD6E  (not seen running)
        jsr L_B610                      ; AD6F  (not seen running)
        inx                             ; AD72  (not seen running)
        jsr L_B610                      ; AD73  (not seen running)
        inx                             ; AD76  (not seen running)
        jsr L_B610                      ; AD77  (not seen running)
        inx                             ; AD7A  (not seen running)
        jsr L_B610                      ; AD7B  (not seen running)
        inx                             ; AD7E  (not seen running)
        jsr L_B610                      ; AD7F  (not seen running)
        inx                             ; AD82  (not seen running)
        jsr L_B610                      ; AD83  (not seen running)
        inx                             ; AD86  (not seen running)
        jsr L_B610                      ; AD87  (not seen running)
        inx                             ; AD8A  (not seen running)
        jsr L_B610                      ; AD8B  (not seen running)
        lda #$9D                        ; AD8E  (not seen running)
        sta L_B742                      ; AD90  (not seen running)
L_AD93:
        lda #$36                        ; AD93
        sta $01                         ; AD95
        rts                             ; AD97
draw_backdrop_buf1:
        lda #$60                        ; AD98
        sta L_BC70                      ; AD9A
        ldx #$00                        ; AD9D
        txa                             ; AD9F
        jsr L_BA72                      ; ADA0
        jsr copy_horizon_buf1           ; ADA3
        inx                             ; ADA6
        jsr L_BA72                      ; ADA7
        jsr copy_horizon_buf1           ; ADAA
        inx                             ; ADAD
        jsr L_BA72                      ; ADAE
        jsr copy_horizon_buf1           ; ADB1
        inx                             ; ADB4
        jsr L_BA72                      ; ADB5
        jsr copy_horizon_buf1           ; ADB8
        inx                             ; ADBB
        jsr L_BA72                      ; ADBC
        jsr copy_horizon_buf1           ; ADBF
        inx                             ; ADC2
        jsr L_BA72                      ; ADC3
        jsr copy_horizon_buf1           ; ADC6
        inx                             ; ADC9
        jsr L_BA72                      ; ADCA
        jsr copy_horizon_buf1           ; ADCD
        inx                             ; ADD0
        jsr L_BA72                      ; ADD1
        jsr copy_horizon_buf1           ; ADD4
        lda #$9D                        ; ADD7
        sta L_BC70                      ; ADD9
        lda #$60                        ; ADDC
        sta L_C06C                      ; ADDE
        ldx #$00                        ; ADE1
        lda $036A                       ; ADE3
        jsr L_BDA5                      ; ADE6
        inx                             ; ADE9
        lda $036C                       ; ADEA
        jsr L_BDA5                      ; ADED
        inx                             ; ADF0
        lda $036A                       ; ADF1
        jsr L_BDA5                      ; ADF4
        inx                             ; ADF7
        lda $036C                       ; ADF8
        jsr L_BDA5                      ; ADFB
        inx                             ; ADFE
        lda $036A                       ; ADFF
        jsr L_BDA5                      ; AE02
        inx                             ; AE05
        lda $036C                       ; AE06
        jsr L_BDA5                      ; AE09
        inx                             ; AE0C
        lda $036A                       ; AE0D
        jsr L_BDA5                      ; AE10
        inx                             ; AE13
        lda $036C                       ; AE14
        jsr L_BDA5                      ; AE17
        lda #$9D                        ; AE1A
        sta L_C06C                      ; AE1C
        lda $034A                       ; AE1F
        beq L_AE50                      ; AE22
        lda #$60                        ; AE24  (not seen running)
        sta L_BDA5                      ; AE26  (not seen running)
        ldx #$00                        ; AE29  (not seen running)
        txa                             ; AE2B  (not seen running)
        jsr L_BC70                      ; AE2C  (not seen running)
        inx                             ; AE2F  (not seen running)
        jsr L_BC70                      ; AE30  (not seen running)
        inx                             ; AE33  (not seen running)
        jsr L_BC70                      ; AE34  (not seen running)
        inx                             ; AE37  (not seen running)
        jsr L_BC70                      ; AE38  (not seen running)
        inx                             ; AE3B  (not seen running)
        jsr L_BC70                      ; AE3C  (not seen running)
        inx                             ; AE3F  (not seen running)
        jsr L_BC70                      ; AE40  (not seen running)
        inx                             ; AE43  (not seen running)
        jsr L_BC70                      ; AE44  (not seen running)
        inx                             ; AE47  (not seen running)
        jsr L_BC70                      ; AE48  (not seen running)
        lda #$9D                        ; AE4B  (not seen running)
        sta L_BDA5                      ; AE4D  (not seen running)
L_AE50:
        lda #$36                        ; AE50
        sta $01                         ; AE52
        rts                             ; AE54
L_AE55:
        lda $05D0                       ; AE55
        beq L_AE62                      ; AE58
        lda $05D9                       ; AE5A
        beq L_AE63                      ; AE5D
        dec $05D9                       ; AE5F  (not seen running)
L_AE62:
        rts                             ; AE62  (not seen running)
L_AE63:
        lda $035C                       ; AE63
        and #$0C                        ; AE66
        cmp #$04                        ; AE68
        beq L_AE71                      ; AE6A
        cmp #$08                        ; AE6C
        beq L_AE7E                      ; AE6E
        rts                             ; AE70
L_AE71:
        lda $05E6                       ; AE71  (not seen running)
        cmp #$05                        ; AE74  (not seen running)
        bcc L_AE88                      ; AE76  (not seen running)
        dec $05E6                       ; AE78  (not seen running)
        jmp L_AE88                      ; AE7B  (not seen running)
L_AE7E:
        lda $05E6                       ; AE7E  (not seen running)
        cmp #$0C                        ; AE81  (not seen running)
        bcs L_AE88                      ; AE83  (not seen running)
        inc $05E6                       ; AE85  (not seen running)
L_AE88:
        lda #$02                        ; AE88  (not seen running)
        sta $05D9                       ; AE8A  (not seen running)
        rts                             ; AE8D  (not seen running)
D_AE8E:
        .byte $38,$34,$38,$5E,$38,$88,$38,$34,$38,$5E,$38,$88,$78,$6C,$18,$03  ; AE8E
        pha                             ; AE9E
        txa                             ; AE9F
        pha                             ; AEA0
        tya                             ; AEA1
        pha                             ; AEA2
        tsx                             ; AEA3
        lda $0104,x                     ; AEA4
        and #$10                        ; AEA7
        beq L_AEAE                      ; AEA9
        jmp ($0316)                     ; AEAB  (not seen running)
L_AEAE:
        jmp ($0314)                     ; AEAE
L_AEB1:
        jsr wait_raster_ff              ; AEB1  (not seen running)
        lda D_D011                      ; AEB4  (not seen running)
        and #$6F                        ; AEB7  (not seen running)
        sta D_D011                      ; AEB9  (not seen running)
        lda #$60                        ; AEBC  (not seen running)
        sta L_2441                      ; AEBE  (not seen running)
        lda #$61                        ; AEC1  (not seen running)
        sta D_53E8                      ; AEC3  (not seen running)
        lda #$28                        ; AEC6  (not seen running)
        sta D_53E9                      ; AEC8  (not seen running)
        sei                             ; AECB  (not seen running)
        lda #$9A                        ; AECC  (not seen running)
        sta D_FFFA                      ; AECE  (not seen running)
        lda #$AE                        ; AED1  (not seen running)
        sta D_FFFB                      ; AED3  (not seen running)
        lda #$9E                        ; AED6  (not seen running)
        sta D_FFFE                      ; AED8  (not seen running)
        lda #$AE                        ; AEDB  (not seen running)
        sta D_FFFF                      ; AEDD  (not seen running)
        ldx #$00                        ; AEE0  (not seen running)
        txa                             ; AEE2  (not seen running)
L_AEE3:
        sta $0330,x                     ; AEE3  (not seen running)
        sta $0400,x                     ; AEE6  (not seen running)
        sta $0500,x                     ; AEE9  (not seen running)
        inx                             ; AEEC  (not seen running)
        bne L_AEE3                      ; AEED  (not seen running)
        ldx #$30                        ; AEEF  (not seen running)
        lda #$00                        ; AEF1  (not seen running)
L_AEF3:
        sta $00,x                       ; AEF3  (not seen running)
        inx                             ; AEF5  (not seen running)
        bne L_AEF3                      ; AEF6  (not seen running)
        sta $033F                       ; AEF8  (not seen running)
        sta $0340                       ; AEFB  (not seen running)
        lda #$3F                        ; AEFE  (not seen running)
        sta $0348                       ; AF00  (not seen running)
        lda #$72                        ; AF03  (not seen running)
        sta $0346                       ; AF05  (not seen running)
        sta $0347                       ; AF08  (not seen running)
        lda #$50                        ; AF0B  (not seen running)
        sta $0351                       ; AF0D  (not seen running)
        lda #$00                        ; AF10  (not seen running)
        sta $047C                       ; AF12  (not seen running)
        sta $035A                       ; AF15  (not seen running)
        sta $035B                       ; AF18  (not seen running)
        sta $047B                       ; AF1B  (not seen running)
        sta $05CE                       ; AF1E  (not seen running)
        sta $05D9                       ; AF21  (not seen running)
        sta $05D1                       ; AF24  (not seen running)
        sta $05BC                       ; AF27  (not seen running)
        lda #$FF                        ; AF2A  (not seen running)
        sta $0368                       ; AF2C  (not seen running)
        lda #$08                        ; AF2F  (not seen running)
        sta $05E6                       ; AF31  (not seen running)
        lda #$C8                        ; AF34  (not seen running)
        sta $0362                       ; AF36  (not seen running)
        sta $0363                       ; AF39  (not seen running)
        sta $05E2                       ; AF3C  (not seen running)
        lda #$03                        ; AF3F  (not seen running)
        sta $0478                       ; AF41  (not seen running)
        lda #$28                        ; AF44  (not seen running)
        sta $05BF                       ; AF46  (not seen running)
        lda #$FC                        ; AF49  (not seen running)
        sta $05C0                       ; AF4B  (not seen running)
        jsr L_1D9F                      ; AF4E  (not seen running)
        lda #$36                        ; AF51  (not seen running)
        sta $01                         ; AF53  (not seen running)
        lda #$00                        ; AF55  (not seen running)
        sta D_D021                      ; AF57  (not seen running)
        lda #$00                        ; AF5A  (not seen running)
        sta D_C0D5                      ; AF5C  (not seen running)
        jsr draw_backdrop               ; AF5F  (not seen running)
        lda D_DD02                      ; AF62  (not seen running)
        ora #$03                        ; AF65  (not seen running)
        sta D_DD02                      ; AF67  (not seen running)
        lda D_DD00                      ; AF6A  (not seen running)
        and #$FC                        ; AF6D  (not seen running)
        ora #$02                        ; AF6F  (not seen running)
        sta D_DD00                      ; AF71  (not seen running)
        lda #$00                        ; AF74  (not seen running)
        sta $05CD                       ; AF76  (not seen running)
        sta $05CC                       ; AF79  (not seen running)
        ldx #$00                        ; AF7C  (not seen running)
L_AF7E:
        lda #$0A                        ; AF7E  (not seen running)
        sta D_DAA8,x                    ; AF80  (not seen running)
        sta D_DB00,x                    ; AF83  (not seen running)
        inx                             ; AF86  (not seen running)
        bne L_AF7E                      ; AF87  (not seen running)
        ldy #$00                        ; AF89  (not seen running)
L_AF8B:
        lda #$7F                        ; AF8B  (not seen running)
        sta $0482,y                     ; AF8D  (not seen running)
        iny                             ; AF90  (not seen running)
        cpy #$D0                        ; AF91  (not seen running)
        bne L_AF8B                      ; AF93  (not seen running)
        lda #$20                        ; AF95  (not seen running)
        sta D_C0D5                      ; AF97  (not seen running)
        lda #$F0                        ; AF9A  (not seen running)
        sta $0364                       ; AF9C  (not seen running)
        jsr L_CB2D                      ; AF9F  (not seen running)
        lda #$A6                        ; AFA2  (not seen running)
        sta L_AFEF+1                    ; AFA4  (not seen running)
        lda #$B0                        ; AFA7  (not seen running)
        sta L_AFEF+2                    ; AFA9  (not seen running)
        ldx #$D2                        ; AFAC  (not seen running)
        ldy #$AF                        ; AFAE  (not seen running)
        stx $0314                       ; AFB0  (not seen running)
        sty $0315                       ; AFB3  (not seen running)
        lda #$81                        ; AFB6  (not seen running)
        sta D_D01A                      ; AFB8  (not seen running)
        lda D_D011                      ; AFBB  (not seen running)
        and #$7F                        ; AFBE  (not seen running)
        sta D_D011                      ; AFC0  (not seen running)
        lda #$B8                        ; AFC3  (not seen running)
        sta D_D012                      ; AFC5  (not seen running)
        cli                             ; AFC8  (not seen running)
L_AFC9:
        lda D_1AB1                      ; AFC9  (not seen running)
        jsr L_1D9F                      ; AFCC  (not seen running)
        jmp L_A9EE                      ; AFCF  (not seen running)

; Raster IRQ. Vector at $0314.
irq_entry:
        lda $01                         ; AFD2
        pha                             ; AFD4
        lda #$36                        ; AFD5
        sta $01                         ; AFD7
        lda D_D019                      ; AFD9
        and #$01                        ; AFDC
        bne L_AFEC                      ; AFDE
        lda D_DC0D                      ; AFE0
L_AFE3:
        pla                             ; AFE3
        sta $01                         ; AFE4
        pla                             ; AFE6
        tay                             ; AFE7
        pla                             ; AFE8
        tax                             ; AFE9
        pla                             ; AFEA
        rti                             ; AFEB
L_AFEC:
        sta D_D019                      ; AFEC
L_AFEF:
        jmp irq_split_top               ; AFEF
irq_split_top:
        lda D_B1B3                      ; AFF2
        lda D_D011                      ; AFF5
        and #$77                        ; AFF8
        ora #$20                        ; AFFA
        sta D_D011                      ; AFFC
        lda $0364                       ; AFFF
        sta D_D018                      ; B002
        lda $0363                       ; B005
        sta D_D016                      ; B008
        lda $0348                       ; B00B
        sta D_D015                      ; B00E
        lda #$3F                        ; B011
        sta D_D017                      ; B013
        lda #$00                        ; B016
        sta D_D01C                      ; B018
        sta D_D01B                      ; B01B
        sta D_D01D                      ; B01E
        lda $05F1                       ; B021
        sta D_D010                      ; B024
        ldx #$00                        ; B027
L_B029:
        lda D_AE8E,x                    ; B029
        sta D_D000,x                    ; B02C
        txa                             ; B02F
        lsr a                           ; B030
        tay                             ; B031
        lda #$00                        ; B032
        sta D_D027,y                    ; B034
        lda #$EF                        ; B037
        sta D_7FF8,y                    ; B039
        inx                             ; B03C
        cpx #$0C                        ; B03D
        bne L_B029                      ; B03F
        lda #$0C                        ; B041
        sta D_D022                      ; B043
        lda #$01                        ; B046
        sta D_D023                      ; B048
        sta D_D02D                      ; B04B
        sta D_D02E                      ; B04E
        lda $05ED                       ; B051
        sta D_D00C                      ; B054
        lda #$40                        ; B057
        sta D_D00D                      ; B059
        lda $05EE                       ; B05C
        sta D_D00E                      ; B05F
        lda #$40                        ; B062
        sta D_D00F                      ; B064
        lda $05EF                       ; B067
        sta D_7FFE                      ; B06A
        lda $05F0                       ; B06D
        sta D_7FFF                      ; B070
        lda #$39                        ; B073
        sta L_AFEF+1                    ; B075
        lda #$B2                        ; B078
        sta L_AFEF+2                    ; B07A
        lda #$99                        ; B07D
        sta D_D012                      ; B07F
        inc D_C0D6                      ; B082
        jsr irq_sound                   ; B085
        lda $05C4                       ; B088
        bmi L_B095                      ; B08B
        lda $05C5                       ; B08D
        beq L_B098                      ; B090
        dec $05C5                       ; B092
L_B095:
        jmp L_AFE3                      ; B095
L_B098:
        lda #$32                        ; B098
        sta $05C5                       ; B09A
        dec $05C4                       ; B09D
        jsr L_7A8D                      ; B0A0
        jmp L_AFE3                      ; B0A3
        lda #$FF                        ; B0A6
        sta D_D015                      ; B0A8
        lda #$00                        ; B0AB
        sta D_D010                      ; B0AD
        sta D_D017                      ; B0B0
        lda #$8A                        ; B0B3
        sta D_D000                      ; B0B5
        lda #$CA                        ; B0B8
        sta D_D002                      ; B0BA
        lda #$D0                        ; B0BD
        sta D_D001                      ; B0BF
        sta D_D003                      ; B0C2
        lda $05D2                       ; B0C5
        sta D_D004                      ; B0C8
        lda #$BE                        ; B0CB
        sta D_D005                      ; B0CD
        lda #$07                        ; B0D0
        sta D_D027                      ; B0D2
        sta D_D028                      ; B0D5
        lda #$01                        ; B0D8
        sta D_D029                      ; B0DA
        lda $0346                       ; B0DD
        sta D_57F8                      ; B0E0
        lda $0347                       ; B0E3
        sta D_57F9                      ; B0E6
        lda #$7F                        ; B0E9
        sta D_57FA                      ; B0EB
        nop                             ; B0EE
        nop                             ; B0EF
        nop                             ; B0F0
        nop                             ; B0F1
        nop                             ; B0F2
        nop                             ; B0F3
        nop                             ; B0F4
        nop                             ; B0F5
        lda D_D011                      ; B0F6
        and #$5F                        ; B0F9
        ora #$08                        ; B0FB
        sta D_D011                      ; B0FD
        lda #$56                        ; B100
        sta D_D018                      ; B102
        lda #$D8                        ; B105
        sta D_D016                      ; B107
        lda #$F2                        ; B10A
        sta L_AFEF+1                    ; B10C
        lda #$AF                        ; B10F
        sta L_AFEF+2                    ; B111
        lda #$00                        ; B114
        sta D_D012                      ; B116
        lda #$0C                        ; B119
        sta D_D022                      ; B11B
        lda #$01                        ; B11E
        sta D_D023                      ; B120
        inc $05E8                       ; B123
        lda $05E8                       ; B126
        cmp #$32                        ; B129
        bcc L_B182                      ; B12B
        lda L_B1A8+1                    ; B12D
        eor #$CA                        ; B130
        sta L_B1A8+1                    ; B132
        lda #$00                        ; B135
        sta $05E8                       ; B137
        lda $05F2                       ; B13A
        bne L_B182                      ; B13D
L_B13F:
        lda L_B182                      ; B13F
        lda D_C9C4                      ; B142
        cmp #$09                        ; B145
        beq L_B14F                      ; B147
        inc D_C9C4                      ; B149
        jmp L_B182                      ; B14C
L_B14F:
        lda #$00                        ; B14F
        sta D_C9C4                      ; B151
        lda D_C9C3                      ; B154
        cmp #$05                        ; B157
        beq L_B161                      ; B159
        inc D_C9C3                      ; B15B
        jmp L_B182                      ; B15E
L_B161:
        lda #$00                        ; B161  (not seen running)
        sta D_C9C3                      ; B163  (not seen running)
        lda D_C9C2                      ; B166  (not seen running)
        cmp #$09                        ; B169  (not seen running)
        beq L_B173                      ; B16B  (not seen running)
        inc D_C9C2                      ; B16D  (not seen running)
        jmp L_B182                      ; B170  (not seen running)
L_B173:
        lda #$00                        ; B173  (not seen running)
        sta D_C9C2                      ; B175  (not seen running)
        lda D_C9C1                      ; B178  (not seen running)
        cmp #$09                        ; B17B  (not seen running)
        beq L_B182                      ; B17D  (not seen running)
        inc D_C9C1                      ; B17F  (not seen running)
L_B182:
        lda D_C9C1                      ; B182
        bne L_B18B                      ; B185
        lda #$20                        ; B187
        bne L_B18D                      ; B189
L_B18B:
        ora #$E0                        ; B18B  (not seen running)
L_B18D:
        sta D_5723                      ; B18D
        lda D_C9C2                      ; B190
        ora #$E0                        ; B193
        sta D_5724                      ; B195
        lda D_C9C3                      ; B198
        ora #$E0                        ; B19B
        sta D_5726                      ; B19D
        lda D_C9C4                      ; B1A0
        ora #$E0                        ; B1A3
        sta D_5727                      ; B1A5
L_B1A8:
        lda #$20                        ; B1A8
        sta D_5725                      ; B1AA
        sta D_5775                      ; B1AD
        jmp L_AFE3                      ; B1B0
D_B1B3:
        .byte $A9  ; B1B3
D_B1B4:
        .byte $FF,$8D,$15,$D0,$48,$A9,$08,$8D,$10,$D0,$A9,$00,$8D,$17,$D0,$8D  ; B1B4
        .byte $1C,$D0,$A2,$00,$BD,$19,$B2,$9D,$00,$D0,$8A,$4A,$A8,$B9,$31,$B2  ; B1C4
        .byte $99,$F8,$57,$B9,$29,$B2,$99,$27,$D0,$E8,$E0,$10,$D0,$E6,$AD,$11  ; B1D4
        .byte $D0,$29,$5F,$09,$08,$8D,$11,$D0,$A9,$50,$8D,$18,$D0,$A9,$0A,$8D  ; B1E4
        .byte $22,$D0,$A9,$06,$8D,$23,$D0,$68,$C9,$01,$D0,$16,$AD,$50,$03,$8D  ; B1F4
        .byte $10,$D0,$AD,$4F,$03,$8D,$00,$D0,$A9,$44,$8D,$01,$D0,$A9,$7E,$8D  ; B204
        .byte $F8,$57,$4C,$73,$B0,$76,$59,$D4,$57,$FF,$56,$18,$56,$38,$6E,$44  ; B214
        .byte $74,$88,$8C,$A3,$8C,$01,$01,$01,$01,$01,$01,$02,$02,$7D,$7F,$7A  ; B224
        .byte $7B,$7A,$7B,$7C,$7B  ; B234
irq_split_dash:
        lda #$00                        ; B239
        sta D_D01D                      ; B23B
        lda #$A6                        ; B23E
        sta L_AFEF+1                    ; B240
        lda #$B0                        ; B243
        sta L_AFEF+2                    ; B245
        lda #$B8                        ; B248
        sta D_D012                      ; B24A
        lda #$80                        ; B24D
        sta D_D015                      ; B24F
        lda D_D010                      ; B252
        and #$7F                        ; B255
        sta D_D010                      ; B257
L_B25A:
        lda #$B4                        ; B25A
        sta D_D00E                      ; B25C
        lda #$A0                        ; B25F
        sta D_D00F                      ; B261
        lda #$EE                        ; B264
        sta D_7FFF                      ; B266
        lda $05EB                       ; B269
        cmp #$33                        ; B26C
        bcs L_B276                      ; B26E
        inc $05EB                       ; B270
        jmp L_AFE3                      ; B273
L_B276:
        lda #$00                        ; B276
        sta $05EB                       ; B278
        lda $05F2                       ; B27B
        bne L_B2AE                      ; B27E
        lda D_7AE4                      ; B280
        ora D_7AE5                      ; B283
        ora D_7AE6                      ; B286
        beq L_B2AE                      ; B289
        lda D_7AE6                      ; B28B
        beq L_B296                      ; B28E
        dec D_7AE6                      ; B290
        jmp L_B2AE                      ; B293
L_B296:
        lda #$09                        ; B296
        sta D_7AE6                      ; B298
        lda D_7AE5                      ; B29B
        beq L_B2A6                      ; B29E
        dec D_7AE5                      ; B2A0
        jmp L_B2AE                      ; B2A3
L_B2A6:
        lda #$05                        ; B2A6
        sta D_7AE5                      ; B2A8
        dec D_7AE4                      ; B2AB
L_B2AE:
        lda $90                         ; B2AE
        pha                             ; B2B0
        lda $91                         ; B2B1
        pha                             ; B2B3
        lda #$9E                        ; B2B4
        sta $90                         ; B2B6
        lda #$7B                        ; B2B8
        sta $91                         ; B2BA
        lda D_7AE4                      ; B2BC
        jsr L_AB5F                      ; B2BF
        inc $90                         ; B2C2
        lda D_7AE5                      ; B2C4
        jsr L_AB5F                      ; B2C7
        inc $90                         ; B2CA
        lda D_7AE6                      ; B2CC
        jsr L_AB5F                      ; B2CF
        pla                             ; B2D2
        sta $91                         ; B2D3
        pla                             ; B2D5
        sta $90                         ; B2D6
        jmp L_AFE3                      ; B2D8
D_B2DB:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55  ; B2DB
D_B2E3:
        .byte $55,$AA,$55,$AA,$55,$AA,$55,$AA,$00,$00,$00,$00,$00,$60,$90,$F0  ; B2E3
        .byte $90,$90,$E0,$90,$E0,$90,$E0,$60,$90,$80,$90,$60,$E0,$90,$90,$90  ; B2F3
        .byte $E0,$F0,$80,$E0,$80,$F0,$F0,$80,$E0,$80,$80,$70,$80,$B0,$90,$60  ; B303
        .byte $90,$90,$F0,$90,$90,$E0,$40,$40,$40,$E0,$30,$10,$10,$90,$60,$90  ; B313
        .byte $A0,$C0,$A0,$90,$80,$80,$80,$80,$F0,$90,$F0,$F0,$90,$90,$90,$D0  ; B323
        .byte $B0,$90,$90,$60,$90,$90,$90,$60,$E0,$90,$E0,$80,$80,$60,$90,$90  ; B333
        .byte $A0,$50,$E0,$90,$E0,$A0,$90,$70,$80,$60,$10,$E0,$F0,$60,$60,$60  ; B343
        .byte $60,$90,$90,$90,$90,$60,$90,$90,$90,$60,$40,$90,$90,$90,$F0,$90  ; B353
        .byte $90,$90,$60,$90,$90,$90,$90,$60,$60,$60,$F0,$10,$20,$C0,$F0  ; B363
D_B372:
        .byte $00,$3C,$66,$6E,$76,$66,$3C,$00,$00,$1C,$3C,$1C,$1C,$1C,$3E,$00  ; B372
        .byte $00,$3C,$66,$0C,$18,$30,$7E,$00,$00,$3C,$66,$0E,$0C,$66,$3C,$00  ; B382
        .byte $00,$0C,$1C,$2C,$4E,$7E,$0C,$00,$00,$7E,$60,$7E,$06,$46,$3C,$00  ; B392
        .byte $00,$3C,$60,$7C,$66,$66,$3C,$00,$00,$7E,$66,$06,$0C,$18,$18,$00  ; B3A2
        .byte $00,$3C,$66,$3C,$66,$66,$3C,$00,$00,$3C,$66,$66,$3E,$06,$3C,$00  ; B3B2
        .byte $00,$00,$00,$00,$00,$00,$00,$00  ; B3C2
D_B3CA:
        .byte $80,$40,$20,$10,$08,$04,$02,$01  ; B3CA
D_B3D2:
        .byte $15  ; B3D2
D_B3D3:
        .byte $B4,$7B,$B4,$E1,$B4,$47,$B5,$AD,$B5,$13,$B6,$79,$B6,$DF,$B6,$45  ; B3D3
        .byte $B7,$AB,$B7,$11,$B8,$77,$B8,$DD,$B8,$43,$B9,$A9,$B9,$0F,$BA,$75  ; B3E3
        .byte $BA,$DB,$BA,$41,$BB,$A7,$BB,$0D,$BC,$73,$BC,$D9,$BC,$3F,$BD,$A5  ; B3F3
        .byte $BD,$0B,$BE,$71,$BE,$D7,$BE,$3D,$BF,$A3,$BF,$09,$C0,$6F,$C0  ; B403
        bit D_FFF0                      ; B412
L_B415:
        sta D_4020,x                    ; B415
        sta D_4028,x                    ; B418
        sta D_4030,x                    ; B41B
        sta D_4038,x                    ; B41E
        sta D_4040,x                    ; B421
        sta D_4048,x                    ; B424
        sta D_4050,x                    ; B427
        sta D_4058,x                    ; B42A
        sta D_4060,x                    ; B42D
        sta D_4068,x                    ; B430
        sta D_4070,x                    ; B433
        sta D_4078,x                    ; B436
        sta D_4080,x                    ; B439
        sta D_4088,x                    ; B43C
        sta D_4090,x                    ; B43F
        sta D_4098,x                    ; B442
        sta D_40A0,x                    ; B445
        sta D_40A8,x                    ; B448
        sta D_40B0,x                    ; B44B
        sta D_40B8,x                    ; B44E
        sta D_40C0,x                    ; B451
        sta D_40C8,x                    ; B454
        sta D_40D0,x                    ; B457
        sta D_40D8,x                    ; B45A
        sta D_40E0,x                    ; B45D
        sta D_40E8,x                    ; B460
        sta D_40F0,x                    ; B463
        sta D_40F8,x                    ; B466
        sta D_4100,x                    ; B469
        sta D_4108,x                    ; B46C
        sta D_4110,x                    ; B46F
        sta D_4118,x                    ; B472
        sta D_FFF0,x                    ; B475
        sta D_FFF0,x                    ; B478
        sta D_4160,x                    ; B47B
        sta D_4168,x                    ; B47E
        sta D_4170,x                    ; B481
        sta D_4178,x                    ; B484
        sta D_4180,x                    ; B487
        sta D_4188,x                    ; B48A
        sta D_4190,x                    ; B48D
        sta D_4198,x                    ; B490
        sta D_41A0,x                    ; B493
        sta D_41A8,x                    ; B496
        sta D_41B0,x                    ; B499
        sta D_41B8,x                    ; B49C
        sta D_41C0,x                    ; B49F
        sta D_41C8,x                    ; B4A2
        sta D_41D0,x                    ; B4A5
        sta D_41D8,x                    ; B4A8
        sta D_41E0,x                    ; B4AB
        sta D_41E8,x                    ; B4AE
        sta D_41F0,x                    ; B4B1
        sta D_41F8,x                    ; B4B4
        sta D_4200,x                    ; B4B7
        sta D_4208,x                    ; B4BA
        sta D_4210,x                    ; B4BD
        sta D_4218,x                    ; B4C0
        sta D_4220,x                    ; B4C3
        sta D_4228,x                    ; B4C6
        sta D_4230,x                    ; B4C9
        sta D_4238,x                    ; B4CC
        sta D_4240,x                    ; B4CF
        sta D_4248,x                    ; B4D2
        sta D_4250,x                    ; B4D5
        sta D_4258,x                    ; B4D8
        sta D_FFF0,x                    ; B4DB
        sta D_FFF0,x                    ; B4DE
        sta D_42A0,x                    ; B4E1
        sta D_42A8,x                    ; B4E4
        sta D_42B0,x                    ; B4E7
        sta D_42B8,x                    ; B4EA
        sta D_42C0,x                    ; B4ED
        sta D_42C8,x                    ; B4F0
        sta D_42D0,x                    ; B4F3
        sta D_42D8,x                    ; B4F6
        sta D_42E0,x                    ; B4F9
        sta D_42E8,x                    ; B4FC
        sta D_42F0,x                    ; B4FF
        sta D_42F8,x                    ; B502
        sta D_4300,x                    ; B505
        sta D_4308,x                    ; B508
        sta D_4310,x                    ; B50B
        sta D_4318,x                    ; B50E
        sta D_4320,x                    ; B511
        sta D_4328,x                    ; B514
        sta D_4330,x                    ; B517
        sta D_4338,x                    ; B51A
        sta D_4340,x                    ; B51D
        sta D_4348,x                    ; B520
        sta D_4350,x                    ; B523
        sta D_4358,x                    ; B526
        sta D_4360,x                    ; B529
        sta D_4368,x                    ; B52C
        sta D_4370,x                    ; B52F
        sta D_4378,x                    ; B532
        sta D_4380,x                    ; B535
        sta D_4388,x                    ; B538
        sta D_4390,x                    ; B53B
        sta D_4398,x                    ; B53E
        sta D_FFF0,x                    ; B541
        sta D_FFF0,x                    ; B544
        sta D_43E0,x                    ; B547
        sta D_43E8,x                    ; B54A
        sta D_43F0,x                    ; B54D
        sta D_43F8,x                    ; B550
        sta D_4400,x                    ; B553
        sta D_4408,x                    ; B556
        sta D_4410,x                    ; B559
        sta D_4418,x                    ; B55C
        sta D_4420,x                    ; B55F
        sta D_4428,x                    ; B562
        sta D_4430,x                    ; B565
        sta D_4438,x                    ; B568
        sta D_4440,x                    ; B56B
        sta D_4448,x                    ; B56E
        sta D_4450,x                    ; B571
        sta D_4458,x                    ; B574
        sta D_4460,x                    ; B577
        sta D_4468,x                    ; B57A
        sta D_4470,x                    ; B57D
        sta D_4478,x                    ; B580
        sta D_4480,x                    ; B583
        sta D_4488,x                    ; B586
        sta D_4490,x                    ; B589
        sta D_4498,x                    ; B58C
        sta D_44A0,x                    ; B58F
        sta D_44A8,x                    ; B592
        sta D_44B0,x                    ; B595
        sta D_44B8,x                    ; B598
        sta D_44C0,x                    ; B59B
        sta D_44C8,x                    ; B59E
        sta D_44D0,x                    ; B5A1
        sta D_44D8,x                    ; B5A4
        sta D_FFF0,x                    ; B5A7
        sta D_FFF0,x                    ; B5AA
        sta D_4520,x                    ; B5AD
        sta D_4528,x                    ; B5B0
        sta D_4530,x                    ; B5B3
        sta D_4538,x                    ; B5B6
        sta D_4540,x                    ; B5B9
        sta D_4548,x                    ; B5BC
        sta D_4550,x                    ; B5BF
        sta D_4558,x                    ; B5C2
        sta D_4560,x                    ; B5C5
        sta D_4568,x                    ; B5C8
        sta D_4570,x                    ; B5CB
        sta D_4578,x                    ; B5CE
        sta D_4580,x                    ; B5D1
        sta D_4588,x                    ; B5D4
        sta D_4590,x                    ; B5D7
        sta D_4598,x                    ; B5DA
        sta D_45A0,x                    ; B5DD
        sta D_45A8,x                    ; B5E0
        sta D_45B0,x                    ; B5E3
        sta D_45B8,x                    ; B5E6
        sta D_45C0,x                    ; B5E9
        sta D_45C8,x                    ; B5EC
        sta D_45D0,x                    ; B5EF
        sta D_45D8,x                    ; B5F2
        sta D_45E0,x                    ; B5F5
        sta D_45E8,x                    ; B5F8
        sta D_45F0,x                    ; B5FB
        sta D_45F8,x                    ; B5FE
        sta D_4600,x                    ; B601
        sta D_4608,x                    ; B604
        sta D_4610,x                    ; B607
        sta D_4618,x                    ; B60A
        sta D_FFF0,x                    ; B60D
L_B610:
        sta D_FFF0,x                    ; B610
        sta D_4660,x                    ; B613
        sta D_4668,x                    ; B616
        sta D_4670,x                    ; B619
        sta D_4678,x                    ; B61C
        sta D_4680,x                    ; B61F
        sta D_4688,x                    ; B622
        sta D_4690,x                    ; B625
        sta D_4698,x                    ; B628
        sta D_46A0,x                    ; B62B
        sta D_46A8,x                    ; B62E
        sta D_46B0,x                    ; B631
        sta D_46B8,x                    ; B634
        sta D_46C0,x                    ; B637  (not seen running)
        sta D_46C8,x                    ; B63A  (not seen running)
        sta D_46D0,x                    ; B63D  (not seen running)
        sta D_46D8,x                    ; B640  (not seen running)
        sta D_46E0,x                    ; B643  (not seen running)
        sta D_46E8,x                    ; B646  (not seen running)
        sta D_46F0,x                    ; B649  (not seen running)
        sta D_46F8,x                    ; B64C  (not seen running)
        sta D_4700,x                    ; B64F
        sta D_4708,x                    ; B652
        sta D_4710,x                    ; B655
        sta D_4718,x                    ; B658
        sta D_4720,x                    ; B65B
        sta D_4728,x                    ; B65E
        sta D_4730,x                    ; B661
        sta D_4738,x                    ; B664
        sta D_4740,x                    ; B667
        sta D_4748,x                    ; B66A
        sta D_4750,x                    ; B66D
        sta D_4758,x                    ; B670
        sta D_FFF0,x                    ; B673
        sta D_FFF0,x                    ; B676
        sta D_47A0,x                    ; B679
        sta D_47A8,x                    ; B67C
        sta D_47B0,x                    ; B67F
        sta D_47B8,x                    ; B682
        sta D_47C0,x                    ; B685
        sta D_47C8,x                    ; B688
        sta D_47D0,x                    ; B68B
        sta D_47D8,x                    ; B68E
        sta D_47E0,x                    ; B691
        sta D_47E8,x                    ; B694
        sta D_47F0,x                    ; B697
        sta D_47F8,x                    ; B69A
        sta D_4800,x                    ; B69D  (not seen running)
        sta D_4808,x                    ; B6A0  (not seen running)
        sta D_4810,x                    ; B6A3  (not seen running)
        sta D_4818,x                    ; B6A6  (not seen running)
        sta D_4820,x                    ; B6A9  (not seen running)
        sta D_4828,x                    ; B6AC  (not seen running)
        sta D_4830,x                    ; B6AF  (not seen running)
        sta D_4838,x                    ; B6B2
        sta D_4840,x                    ; B6B5
        sta D_4848,x                    ; B6B8
        sta D_4850,x                    ; B6BB
        sta D_4858,x                    ; B6BE
        sta D_4860,x                    ; B6C1
        sta D_4868,x                    ; B6C4
        sta D_4870,x                    ; B6C7
        sta D_4878,x                    ; B6CA
        sta D_4880,x                    ; B6CD
        sta D_4888,x                    ; B6D0
        sta D_4890,x                    ; B6D3
        sta D_4898,x                    ; B6D6
        sta D_FFF0,x                    ; B6D9
        sta D_FFF0,x                    ; B6DC
        sta D_48E0,x                    ; B6DF
        sta D_48E8,x                    ; B6E2
        sta D_48F0,x                    ; B6E5
        sta D_48F8,x                    ; B6E8
        sta D_4900,x                    ; B6EB
        sta D_4908,x                    ; B6EE
        sta D_4910,x                    ; B6F1
        sta D_4918,x                    ; B6F4
        sta D_4920,x                    ; B6F7
        sta D_4928,x                    ; B6FA
        sta D_4930,x                    ; B6FD
        sta D_4938,x                    ; B700
        sta D_4940,x                    ; B703  (not seen running)
        sta D_4948,x                    ; B706  (not seen running)
        sta D_4950,x                    ; B709  (not seen running)
        sta D_4958,x                    ; B70C  (not seen running)
        sta D_4960,x                    ; B70F  (not seen running)
        sta D_4968,x                    ; B712  (not seen running)
        sta D_4970,x                    ; B715  (not seen running)
        sta D_4978,x                    ; B718
        sta D_4980,x                    ; B71B
        sta D_4988,x                    ; B71E
        sta D_4990,x                    ; B721
        sta D_4998,x                    ; B724
        sta D_49A0,x                    ; B727
        sta D_49A8,x                    ; B72A
        sta D_49B0,x                    ; B72D
        sta D_49B8,x                    ; B730
        sta D_49C0,x                    ; B733
        sta D_49C8,x                    ; B736
        sta D_49D0,x                    ; B739
        sta D_49D8,x                    ; B73C
        sta D_FFF0,x                    ; B73F
L_B742:
        sta D_FFF0,x                    ; B742
        sta D_4A20,x                    ; B745
        sta D_4A28,x                    ; B748
        sta D_4A30,x                    ; B74B
        sta D_4A38,x                    ; B74E
        sta D_4A40,x                    ; B751
        sta D_4A48,x                    ; B754
        sta D_4A50,x                    ; B757
        sta D_4A58,x                    ; B75A
        sta D_4A60,x                    ; B75D
        sta D_4A68,x                    ; B760
        sta D_4A70,x                    ; B763
        sta D_4A78,x                    ; B766
        sta D_4A80,x                    ; B769
        sta D_4A88,x                    ; B76C
        sta D_4A90,x                    ; B76F
        sta D_4A98,x                    ; B772
        sta D_4AA0,x                    ; B775
        sta D_4AA8,x                    ; B778
        sta D_4AB0,x                    ; B77B
        sta D_4AB8,x                    ; B77E
        sta D_4AC0,x                    ; B781
        sta D_4AC8,x                    ; B784
        sta D_4AD0,x                    ; B787
        sta D_4AD8,x                    ; B78A
        sta D_4AE0,x                    ; B78D
        sta D_4AE8,x                    ; B790
        sta D_4AF0,x                    ; B793
        sta D_4AF8,x                    ; B796
        sta D_4B00,x                    ; B799
        sta D_4B08,x                    ; B79C
        sta D_4B10,x                    ; B79F
        sta D_4B18,x                    ; B7A2
        sta D_FFF0,x                    ; B7A5
        sta D_FFF0,x                    ; B7A8
        sta D_4B60,x                    ; B7AB
        sta D_4B68,x                    ; B7AE
        sta D_4B70,x                    ; B7B1
        sta D_4B78,x                    ; B7B4
        sta D_4B80,x                    ; B7B7
        sta D_4B88,x                    ; B7BA
        sta D_4B90,x                    ; B7BD
        sta D_4B98,x                    ; B7C0
        sta D_4BA0,x                    ; B7C3
        sta D_4BA8,x                    ; B7C6
        sta D_4BB0,x                    ; B7C9
        sta D_4BB8,x                    ; B7CC
        sta D_4BC0,x                    ; B7CF
        sta D_4BC8,x                    ; B7D2
        sta D_4BD0,x                    ; B7D5
        sta D_4BD8,x                    ; B7D8
        sta D_4BE0,x                    ; B7DB
        sta D_4BE8,x                    ; B7DE
        sta D_4BF0,x                    ; B7E1
        sta D_4BF8,x                    ; B7E4
        sta D_4C00,x                    ; B7E7
        sta D_4C08,x                    ; B7EA
        sta D_4C10,x                    ; B7ED
        sta D_4C18,x                    ; B7F0
        sta D_4C20,x                    ; B7F3
        sta D_4C28,x                    ; B7F6
        sta D_4C30,x                    ; B7F9
        sta D_4C38,x                    ; B7FC
        sta D_4C40,x                    ; B7FF
        sta D_4C48,x                    ; B802
        sta D_4C50,x                    ; B805
        sta D_4C58,x                    ; B808
        sta D_FFF0,x                    ; B80B
        sta D_FFF0,x                    ; B80E
        sta D_4CA0,x                    ; B811
        sta D_4CA8,x                    ; B814
        sta D_4CB0,x                    ; B817
        sta D_4CB8,x                    ; B81A
        sta D_4CC0,x                    ; B81D
        sta D_4CC8,x                    ; B820
        sta D_4CD0,x                    ; B823
        sta D_4CD8,x                    ; B826
        sta D_4CE0,x                    ; B829
        sta D_4CE8,x                    ; B82C
        sta D_4CF0,x                    ; B82F
        sta D_4CF8,x                    ; B832
        sta D_4D00,x                    ; B835
        sta D_4D08,x                    ; B838
        sta D_4D10,x                    ; B83B
        sta D_4D18,x                    ; B83E
        sta D_4D20,x                    ; B841
        sta D_4D28,x                    ; B844
        sta D_4D30,x                    ; B847
        sta D_4D38,x                    ; B84A
        sta D_4D40,x                    ; B84D
        sta D_4D48,x                    ; B850
        sta D_4D50,x                    ; B853
        sta D_4D58,x                    ; B856
        sta D_4D60,x                    ; B859
        sta D_4D68,x                    ; B85C
        sta D_4D70,x                    ; B85F
        sta D_4D78,x                    ; B862
        sta D_4D80,x                    ; B865
        sta D_4D88,x                    ; B868
        sta D_4D90,x                    ; B86B
        sta D_4D98,x                    ; B86E
        sta D_FFF0,x                    ; B871
        sta D_FFF0,x                    ; B874
        sta D_4DE0,x                    ; B877
        sta D_4DE8,x                    ; B87A
        sta D_4DF0,x                    ; B87D
        sta D_4DF8,x                    ; B880
        sta D_4E00,x                    ; B883
        sta D_4E08,x                    ; B886
        sta D_4E10,x                    ; B889
        sta D_4E18,x                    ; B88C
        sta D_4E20,x                    ; B88F
        sta D_4E28,x                    ; B892
        sta D_4E30,x                    ; B895
        sta D_4E38,x                    ; B898
        sta D_4E40,x                    ; B89B
        sta D_4E48,x                    ; B89E
        sta D_4E50,x                    ; B8A1
        sta D_4E58,x                    ; B8A4
        sta D_4E60,x                    ; B8A7
        sta D_4E68,x                    ; B8AA
        sta D_4E70,x                    ; B8AD
        sta D_4E78,x                    ; B8B0
        sta D_4E80,x                    ; B8B3
        sta D_4E88,x                    ; B8B6
        sta D_4E90,x                    ; B8B9
        sta D_4E98,x                    ; B8BC
        sta D_4EA0,x                    ; B8BF
        sta D_4EA8,x                    ; B8C2
        sta D_4EB0,x                    ; B8C5
        sta D_4EB8,x                    ; B8C8
        sta D_4EC0,x                    ; B8CB
        sta D_4EC8,x                    ; B8CE
        sta D_4ED0,x                    ; B8D1
        sta D_4ED8,x                    ; B8D4
        sta D_FFF0,x                    ; B8D7
        sta D_FFF0,x                    ; B8DA
        sta D_4F20,x                    ; B8DD
        sta D_4F28,x                    ; B8E0
        sta D_4F30,x                    ; B8E3
        sta D_4F38,x                    ; B8E6
        sta D_4F40,x                    ; B8E9
        sta D_4F48,x                    ; B8EC
        sta D_4F50,x                    ; B8EF
        sta D_4F58,x                    ; B8F2
        sta D_4F60,x                    ; B8F5
        sta D_4F68,x                    ; B8F8
        sta D_4F70,x                    ; B8FB
        sta D_4F78,x                    ; B8FE
        sta D_4F80,x                    ; B901
        sta D_4F88,x                    ; B904
        sta D_4F90,x                    ; B907
        sta D_4F98,x                    ; B90A
        sta D_4FA0,x                    ; B90D
        sta D_4FA8,x                    ; B910
        sta D_4FB0,x                    ; B913
        sta D_4FB8,x                    ; B916
        sta D_4FC0,x                    ; B919
        sta D_4FC8,x                    ; B91C
        sta D_4FD0,x                    ; B91F
        sta D_4FD8,x                    ; B922
        sta D_4FE0,x                    ; B925
        sta D_4FE8,x                    ; B928
        sta D_4FF0,x                    ; B92B
        sta wait_vblank,x               ; B92E
        sta D_5000,x                    ; B931
        sta D_5008,x                    ; B934
        sta D_5010,x                    ; B937
        sta D_5018,x                    ; B93A
        sta D_FFF0,x                    ; B93D
        sta D_FFF0,x                    ; B940
        sta D_5060,x                    ; B943
        sta D_5068,x                    ; B946
        sta D_5070,x                    ; B949
        sta D_5078,x                    ; B94C
        sta D_5080,x                    ; B94F
        sta D_5088,x                    ; B952
        sta D_5090,x                    ; B955
        sta D_5098,x                    ; B958
        sta D_50A0,x                    ; B95B
        sta D_50A8,x                    ; B95E
        sta D_50B0,x                    ; B961
        sta D_50B8,x                    ; B964
        sta D_50C0,x                    ; B967
        sta D_50C8,x                    ; B96A
        sta D_50D0,x                    ; B96D
        sta D_50D8,x                    ; B970
        sta D_50E0,x                    ; B973
        sta D_50E8,x                    ; B976
        sta D_50F0,x                    ; B979
        sta D_50F8,x                    ; B97C
        sta D_5100,x                    ; B97F
        sta D_5108,x                    ; B982
        sta D_5110,x                    ; B985
        sta D_5118,x                    ; B988
        sta D_5120,x                    ; B98B
        sta D_5128,x                    ; B98E
        sta D_5130,x                    ; B991
        sta D_5138,x                    ; B994
        sta D_5140,x                    ; B997
        sta D_5148,x                    ; B99A
        sta D_5150,x                    ; B99D
        sta D_5158,x                    ; B9A0
        sta D_FFF0,x                    ; B9A3
        sta D_FFF0,x                    ; B9A6
        sta D_51A0,x                    ; B9A9
        sta D_51A8,x                    ; B9AC
        sta D_51B0,x                    ; B9AF
        sta D_51B8,x                    ; B9B2
        sta D_51C0,x                    ; B9B5
        sta D_51C8,x                    ; B9B8
        sta D_51D0,x                    ; B9BB
        sta D_51D8,x                    ; B9BE
        sta D_51E0,x                    ; B9C1
        sta D_51E8,x                    ; B9C4
        sta D_51F0,x                    ; B9C7
        sta D_51F8,x                    ; B9CA
        sta D_5200,x                    ; B9CD
        sta D_5208,x                    ; B9D0
        sta D_5210,x                    ; B9D3
        sta D_5218,x                    ; B9D6
        sta D_5220,x                    ; B9D9
        sta D_5228,x                    ; B9DC
        sta D_5230,x                    ; B9DF
        sta D_5238,x                    ; B9E2
        sta D_5240,x                    ; B9E5
        sta D_5248,x                    ; B9E8
        sta D_5250,x                    ; B9EB
        sta D_5258,x                    ; B9EE
        sta D_5260,x                    ; B9F1
        sta D_5268,x                    ; B9F4
        sta D_5270,x                    ; B9F7
        sta D_5278,x                    ; B9FA
        sta D_5280,x                    ; B9FD
        sta D_5288,x                    ; BA00
        sta D_5290,x                    ; BA03
        sta D_5298,x                    ; BA06
        sta D_FFF0,x                    ; BA09
L_BA0C:
        sta D_FFF0,x                    ; BA0C
        sta D_51A0,x                    ; BA0F  (not seen running)
        sta D_51A8,x                    ; BA12  (not seen running)
        sta D_51B0,x                    ; BA15  (not seen running)
        sta D_51B8,x                    ; BA18  (not seen running)
        sta D_51C0,x                    ; BA1B  (not seen running)
        sta D_51C8,x                    ; BA1E  (not seen running)
        sta D_51D0,x                    ; BA21  (not seen running)
        sta D_51D8,x                    ; BA24  (not seen running)
        sta D_51E0,x                    ; BA27  (not seen running)
        sta D_51E8,x                    ; BA2A  (not seen running)
        sta D_51F0,x                    ; BA2D  (not seen running)
        sta D_51F8,x                    ; BA30  (not seen running)
        sta D_5200,x                    ; BA33  (not seen running)
        sta D_5208,x                    ; BA36  (not seen running)
        sta D_5210,x                    ; BA39  (not seen running)
        sta D_5218,x                    ; BA3C  (not seen running)
        sta D_5220,x                    ; BA3F  (not seen running)
        sta D_5228,x                    ; BA42  (not seen running)
        sta D_5230,x                    ; BA45  (not seen running)
        sta D_5238,x                    ; BA48  (not seen running)
        sta D_5240,x                    ; BA4B  (not seen running)
        sta D_5248,x                    ; BA4E  (not seen running)
        sta D_5250,x                    ; BA51  (not seen running)
        sta D_5258,x                    ; BA54  (not seen running)
        sta D_5260,x                    ; BA57  (not seen running)
        sta D_5268,x                    ; BA5A  (not seen running)
        sta D_5270,x                    ; BA5D  (not seen running)
        sta D_5278,x                    ; BA60  (not seen running)
        sta D_5280,x                    ; BA63  (not seen running)
        sta D_5288,x                    ; BA66  (not seen running)
        sta D_5290,x                    ; BA69  (not seen running)
        sta D_5298,x                    ; BA6C  (not seen running)
        bit D_FFF0                      ; BA6F  (not seen running)
L_BA72:
        bit D_FFF0                      ; BA72
        sta D_6020,x                    ; BA75
        sta D_6028,x                    ; BA78
        sta D_6030,x                    ; BA7B
        sta D_6038,x                    ; BA7E
        sta D_6040,x                    ; BA81
        sta D_6048,x                    ; BA84
        sta D_6050,x                    ; BA87
        sta D_6058,x                    ; BA8A
        sta D_6060,x                    ; BA8D
        sta D_6068,x                    ; BA90
        sta D_6070,x                    ; BA93
        sta D_6078,x                    ; BA96
        sta D_6080,x                    ; BA99
        sta D_6088,x                    ; BA9C
        sta D_6090,x                    ; BA9F
        sta D_6098,x                    ; BAA2
        sta D_60A0,x                    ; BAA5
        sta D_60A8,x                    ; BAA8
        sta D_60B0,x                    ; BAAB
        sta D_60B8,x                    ; BAAE
        sta D_60C0,x                    ; BAB1
        sta D_60C8,x                    ; BAB4
        sta D_60D0,x                    ; BAB7
        sta D_60D8,x                    ; BABA
        sta D_60E0,x                    ; BABD
        sta D_60E8,x                    ; BAC0
        sta D_60F0,x                    ; BAC3
        sta D_60F8,x                    ; BAC6
        sta D_6100,x                    ; BAC9
        sta D_6108,x                    ; BACC
        sta D_6110,x                    ; BACF
        sta D_6118,x                    ; BAD2
        sta D_FFF0,x                    ; BAD5
        sta D_FFF0,x                    ; BAD8
        sta D_6160,x                    ; BADB
        sta D_6168,x                    ; BADE
        sta D_6170,x                    ; BAE1
        sta D_6178,x                    ; BAE4
        sta D_6180,x                    ; BAE7
        sta D_6188,x                    ; BAEA
        sta D_6190,x                    ; BAED
        sta D_6198,x                    ; BAF0
        sta D_61A0,x                    ; BAF3
        sta D_61A8,x                    ; BAF6
        sta D_61B0,x                    ; BAF9
        sta D_61B8,x                    ; BAFC
        sta D_61C0,x                    ; BAFF
        sta D_61C8,x                    ; BB02
        sta D_61D0,x                    ; BB05
        sta D_61D8,x                    ; BB08
        sta D_61E0,x                    ; BB0B
        sta D_61E8,x                    ; BB0E
        sta D_61F0,x                    ; BB11
        sta D_61F8,x                    ; BB14
        sta D_6200,x                    ; BB17
        sta D_6208,x                    ; BB1A
        sta D_6210,x                    ; BB1D
        sta D_6218,x                    ; BB20
        sta D_6220,x                    ; BB23
        sta D_6228,x                    ; BB26
        sta D_6230,x                    ; BB29
        sta D_6238,x                    ; BB2C
        sta D_6240,x                    ; BB2F
        sta D_6248,x                    ; BB32
        sta D_6250,x                    ; BB35
        sta D_6258,x                    ; BB38
        sta D_FFF0,x                    ; BB3B
        sta D_FFF0,x                    ; BB3E
        sta D_62A0,x                    ; BB41
        sta D_62A8,x                    ; BB44
        sta D_62B0,x                    ; BB47
        sta D_62B8,x                    ; BB4A
        sta D_62C0,x                    ; BB4D
        sta D_62C8,x                    ; BB50
        sta D_62D0,x                    ; BB53
        sta D_62D8,x                    ; BB56
        sta D_62E0,x                    ; BB59
        sta D_62E8,x                    ; BB5C
        sta D_62F0,x                    ; BB5F
        sta D_62F8,x                    ; BB62
        sta D_6300,x                    ; BB65
        sta D_6308,x                    ; BB68
        sta D_6310,x                    ; BB6B
        sta D_6318,x                    ; BB6E
        sta D_6320,x                    ; BB71
        sta D_6328,x                    ; BB74
        sta D_6330,x                    ; BB77
        sta D_6338,x                    ; BB7A
        sta D_6340,x                    ; BB7D
        sta D_6348,x                    ; BB80
        sta D_6350,x                    ; BB83
        sta D_6358,x                    ; BB86
        sta D_6360,x                    ; BB89
        sta D_6368,x                    ; BB8C
        sta D_6370,x                    ; BB8F
        sta D_6378,x                    ; BB92
        sta D_6380,x                    ; BB95
        sta D_6388,x                    ; BB98
        sta D_6390,x                    ; BB9B
        sta D_6398,x                    ; BB9E
        sta D_FFF0,x                    ; BBA1
        sta D_FFF0,x                    ; BBA4
        sta D_63E0,x                    ; BBA7
        sta D_63E8,x                    ; BBAA
        sta D_63F0,x                    ; BBAD
        sta D_63F8,x                    ; BBB0
        sta D_6400,x                    ; BBB3
        sta D_6408,x                    ; BBB6
        sta D_6410,x                    ; BBB9
        sta D_6418,x                    ; BBBC
        sta D_6420,x                    ; BBBF
        sta D_6428,x                    ; BBC2
        sta D_6430,x                    ; BBC5
        sta D_6438,x                    ; BBC8
        sta D_6440,x                    ; BBCB
        sta D_6448,x                    ; BBCE
        sta D_6450,x                    ; BBD1
        sta D_6458,x                    ; BBD4
        sta D_6460,x                    ; BBD7
        sta D_6468,x                    ; BBDA
        sta D_6470,x                    ; BBDD
        sta D_6478,x                    ; BBE0
        sta D_6480,x                    ; BBE3
        sta D_6488,x                    ; BBE6
        sta D_6490,x                    ; BBE9
        sta D_6498,x                    ; BBEC
        sta D_64A0,x                    ; BBEF
        sta D_64A8,x                    ; BBF2
        sta D_64B0,x                    ; BBF5
        sta D_64B8,x                    ; BBF8
        sta D_64C0,x                    ; BBFB
        sta D_64C8,x                    ; BBFE
        sta D_64D0,x                    ; BC01
        sta D_64D8,x                    ; BC04
        sta D_FFF0,x                    ; BC07
        sta D_FFF0,x                    ; BC0A
        sta D_6520,x                    ; BC0D
        sta D_6528,x                    ; BC10
        sta D_6530,x                    ; BC13
        sta D_6538,x                    ; BC16
        sta D_6540,x                    ; BC19
        sta D_6548,x                    ; BC1C
        sta D_6550,x                    ; BC1F
        sta D_6558,x                    ; BC22
        sta D_6560,x                    ; BC25
        sta D_6568,x                    ; BC28
        sta D_6570,x                    ; BC2B
        sta D_6578,x                    ; BC2E
        sta D_6580,x                    ; BC31
        sta D_6588,x                    ; BC34
        sta D_6590,x                    ; BC37
        sta D_6598,x                    ; BC3A
        sta D_65A0,x                    ; BC3D
        sta D_65A8,x                    ; BC40
        sta D_65B0,x                    ; BC43
        sta D_65B8,x                    ; BC46
        sta D_65C0,x                    ; BC49
        sta D_65C8,x                    ; BC4C
        sta D_65D0,x                    ; BC4F
        sta D_65D8,x                    ; BC52
        sta D_65E0,x                    ; BC55
        sta D_65E8,x                    ; BC58
        sta D_65F0,x                    ; BC5B
        sta D_65F8,x                    ; BC5E
        sta D_6600,x                    ; BC61
        sta D_6608,x                    ; BC64
        sta D_6610,x                    ; BC67
        sta D_6618,x                    ; BC6A
        sta D_FFF0,x                    ; BC6D
L_BC70:
        sta D_FFF0,x                    ; BC70
        sta D_6660,x                    ; BC73
        sta D_6668,x                    ; BC76
        sta D_6670,x                    ; BC79
        sta D_6678,x                    ; BC7C
        sta D_6680,x                    ; BC7F
        sta D_6688,x                    ; BC82
        sta D_6690,x                    ; BC85
        sta D_6698,x                    ; BC88
        sta D_66A0,x                    ; BC8B
        sta D_66A8,x                    ; BC8E
        sta D_66B0,x                    ; BC91
        sta D_66B8,x                    ; BC94
        sta D_66C0,x                    ; BC97  (not seen running)
        sta D_66C8,x                    ; BC9A  (not seen running)
        sta D_66D0,x                    ; BC9D  (not seen running)
        sta D_66D8,x                    ; BCA0  (not seen running)
        sta D_66E0,x                    ; BCA3  (not seen running)
        sta D_66E8,x                    ; BCA6  (not seen running)
        sta D_66F0,x                    ; BCA9  (not seen running)
        sta D_66F8,x                    ; BCAC  (not seen running)
        sta D_6700,x                    ; BCAF  (not seen running)
        sta D_6708,x                    ; BCB2
        sta D_6710,x                    ; BCB5
        sta D_6718,x                    ; BCB8
        sta D_6720,x                    ; BCBB
        sta D_6728,x                    ; BCBE
        sta D_6730,x                    ; BCC1
        sta D_6738,x                    ; BCC4
        sta D_6740,x                    ; BCC7
        sta D_6748,x                    ; BCCA
        sta D_6750,x                    ; BCCD
        sta D_6758,x                    ; BCD0
        sta D_FFF0,x                    ; BCD3
        sta D_FFF0,x                    ; BCD6
        sta D_67A0,x                    ; BCD9
        sta D_67A8,x                    ; BCDC
        sta D_67B0,x                    ; BCDF
        sta D_67B8,x                    ; BCE2
        sta D_67C0,x                    ; BCE5
        sta D_67C8,x                    ; BCE8
        sta D_67D0,x                    ; BCEB
        sta D_67D8,x                    ; BCEE
        sta D_67E0,x                    ; BCF1
        sta D_67E8,x                    ; BCF4
        sta D_67F0,x                    ; BCF7
        sta D_67F8,x                    ; BCFA
        sta D_6800,x                    ; BCFD  (not seen running)
        sta D_6808,x                    ; BD00  (not seen running)
        sta D_6810,x                    ; BD03  (not seen running)
        sta D_6818,x                    ; BD06  (not seen running)
        sta D_6820,x                    ; BD09  (not seen running)
        sta D_6828,x                    ; BD0C  (not seen running)
        sta D_6830,x                    ; BD0F  (not seen running)
        sta D_6838,x                    ; BD12  (not seen running)
        sta D_6840,x                    ; BD15
        sta D_6848,x                    ; BD18
        sta D_6850,x                    ; BD1B
        sta D_6858,x                    ; BD1E
        sta D_6860,x                    ; BD21
        sta D_6868,x                    ; BD24
        sta D_6870,x                    ; BD27
        sta D_6878,x                    ; BD2A
        sta D_6880,x                    ; BD2D
        sta D_6888,x                    ; BD30
        sta D_6890,x                    ; BD33
        sta D_6898,x                    ; BD36
        sta D_FFF0,x                    ; BD39
        sta D_FFF0,x                    ; BD3C
        sta D_68E0,x                    ; BD3F
        sta D_68E8,x                    ; BD42
        sta D_68F0,x                    ; BD45
        sta D_68F8,x                    ; BD48
        sta D_6900,x                    ; BD4B
        sta D_6908,x                    ; BD4E
        sta D_6910,x                    ; BD51
        sta D_6918,x                    ; BD54
        sta D_6920,x                    ; BD57
        sta D_6928,x                    ; BD5A
        sta D_6930,x                    ; BD5D
        sta D_6938,x                    ; BD60
        sta D_6940,x                    ; BD63  (not seen running)
        sta D_6948,x                    ; BD66  (not seen running)
        sta D_6950,x                    ; BD69  (not seen running)
        sta D_6958,x                    ; BD6C  (not seen running)
        sta D_6960,x                    ; BD6F  (not seen running)
        sta D_6968,x                    ; BD72  (not seen running)
        sta D_6970,x                    ; BD75
        sta D_6978,x                    ; BD78
        sta D_6980,x                    ; BD7B
        sta D_6988,x                    ; BD7E
        sta D_6990,x                    ; BD81
        sta D_6998,x                    ; BD84
        sta D_69A0,x                    ; BD87
        sta D_69A8,x                    ; BD8A
        sta D_69B0,x                    ; BD8D
        sta D_69B8,x                    ; BD90
        sta D_69C0,x                    ; BD93
        sta D_69C8,x                    ; BD96
        sta D_69D0,x                    ; BD99
        sta D_69D8,x                    ; BD9C
        sta D_FFF0,x                    ; BD9F
        sta D_FFF0,x                    ; BDA2
L_BDA5:
        sta D_6A20,x                    ; BDA5
        sta D_6A28,x                    ; BDA8
        sta D_6A30,x                    ; BDAB
        sta D_6A38,x                    ; BDAE
        sta D_6A40,x                    ; BDB1
        sta D_6A48,x                    ; BDB4
        sta D_6A50,x                    ; BDB7
        sta D_6A58,x                    ; BDBA
        sta D_6A60,x                    ; BDBD
        sta D_6A68,x                    ; BDC0
        sta D_6A70,x                    ; BDC3
        sta D_6A78,x                    ; BDC6
        sta D_6A80,x                    ; BDC9
        sta D_6A88,x                    ; BDCC
        sta D_6A90,x                    ; BDCF
        sta D_6A98,x                    ; BDD2
        sta D_6AA0,x                    ; BDD5
        sta D_6AA8,x                    ; BDD8
L_BDDB:
        sta D_6AB0,x                    ; BDDB
        sta D_6AB8,x                    ; BDDE
        sta D_6AC0,x                    ; BDE1
        sta D_6AC8,x                    ; BDE4
        sta D_6AD0,x                    ; BDE7
        sta D_6AD8,x                    ; BDEA
        sta D_6AE0,x                    ; BDED
        sta D_6AE8,x                    ; BDF0
        sta D_6AF0,x                    ; BDF3
        sta D_6AF8,x                    ; BDF6
        sta D_6B00,x                    ; BDF9
        sta D_6B08,x                    ; BDFC
        sta D_6B10,x                    ; BDFF
        sta D_6B18,x                    ; BE02
        sta D_FFF0,x                    ; BE05
        sta D_FFF0,x                    ; BE08
        sta D_6B60,x                    ; BE0B
        sta D_6B68,x                    ; BE0E
        sta D_6B70,x                    ; BE11
        sta D_6B78,x                    ; BE14
        sta D_6B80,x                    ; BE17
        sta D_6B88,x                    ; BE1A
        sta D_6B90,x                    ; BE1D
        sta D_6B98,x                    ; BE20
        sta D_6BA0,x                    ; BE23
        sta D_6BA8,x                    ; BE26
        sta D_6BB0,x                    ; BE29
        sta D_6BB8,x                    ; BE2C
        sta D_6BC0,x                    ; BE2F
        sta D_6BC8,x                    ; BE32
        sta D_6BD0,x                    ; BE35
        sta D_6BD8,x                    ; BE38
        sta D_6BE0,x                    ; BE3B
        sta D_6BE8,x                    ; BE3E
        sta D_6BF0,x                    ; BE41
        sta D_6BF8,x                    ; BE44
        sta D_6C00,x                    ; BE47
        sta D_6C08,x                    ; BE4A
        sta D_6C10,x                    ; BE4D
        sta D_6C18,x                    ; BE50
        sta D_6C20,x                    ; BE53
        sta D_6C28,x                    ; BE56
        sta D_6C30,x                    ; BE59
        sta D_6C38,x                    ; BE5C
        sta D_6C40,x                    ; BE5F
        sta D_6C48,x                    ; BE62
        sta D_6C50,x                    ; BE65
        sta D_6C58,x                    ; BE68
        sta D_FFF0,x                    ; BE6B
        sta D_FFF0,x                    ; BE6E
        sta D_6CA0,x                    ; BE71
        sta D_6CA8,x                    ; BE74
        sta D_6CB0,x                    ; BE77
        sta D_6CB8,x                    ; BE7A
        sta D_6CC0,x                    ; BE7D
        sta D_6CC8,x                    ; BE80
        sta D_6CD0,x                    ; BE83
        sta D_6CD8,x                    ; BE86
        sta D_6CE0,x                    ; BE89
        sta D_6CE8,x                    ; BE8C
        sta D_6CF0,x                    ; BE8F
        sta D_6CF8,x                    ; BE92
        sta D_6D00,x                    ; BE95
        sta D_6D08,x                    ; BE98
        sta D_6D10,x                    ; BE9B
        sta D_6D18,x                    ; BE9E
        sta D_6D20,x                    ; BEA1
        sta D_6D28,x                    ; BEA4
        sta D_6D30,x                    ; BEA7
        sta D_6D38,x                    ; BEAA
        sta D_6D40,x                    ; BEAD
        sta D_6D48,x                    ; BEB0
        sta D_6D50,x                    ; BEB3
        sta D_6D58,x                    ; BEB6
        sta D_6D60,x                    ; BEB9
        sta D_6D68,x                    ; BEBC
        sta D_6D70,x                    ; BEBF
        sta D_6D78,x                    ; BEC2
        sta D_6D80,x                    ; BEC5
        sta D_6D88,x                    ; BEC8
        sta D_6D90,x                    ; BECB
        sta D_6D98,x                    ; BECE
        sta D_FFF0,x                    ; BED1
        sta D_FFF0,x                    ; BED4
        sta D_6DE0,x                    ; BED7
        sta D_6DE8,x                    ; BEDA
        sta D_6DF0,x                    ; BEDD
        sta D_6DF8,x                    ; BEE0
        sta D_6E00,x                    ; BEE3
        sta D_6E08,x                    ; BEE6
        sta D_6E10,x                    ; BEE9
        sta D_6E18,x                    ; BEEC
        sta D_6E20,x                    ; BEEF
        sta D_6E28,x                    ; BEF2
        sta D_6E30,x                    ; BEF5
        sta D_6E38,x                    ; BEF8
        sta D_6E40,x                    ; BEFB
        sta D_6E48,x                    ; BEFE
        sta D_6E50,x                    ; BF01
        sta D_6E58,x                    ; BF04
        sta D_6E60,x                    ; BF07
        sta D_6E68,x                    ; BF0A
        sta D_6E70,x                    ; BF0D
        sta D_6E78,x                    ; BF10
        sta D_6E80,x                    ; BF13
        sta D_6E88,x                    ; BF16
        sta D_6E90,x                    ; BF19
        sta D_6E98,x                    ; BF1C
        sta D_6EA0,x                    ; BF1F
        sta D_6EA8,x                    ; BF22
        sta D_6EB0,x                    ; BF25
        sta D_6EB8,x                    ; BF28
        sta D_6EC0,x                    ; BF2B
        sta D_6EC8,x                    ; BF2E
        sta D_6ED0,x                    ; BF31
        sta D_6ED8,x                    ; BF34
        sta D_FFF0,x                    ; BF37
        sta D_FFF0,x                    ; BF3A
        sta D_6F20,x                    ; BF3D
        sta D_6F28,x                    ; BF40
        sta D_6F30,x                    ; BF43
        sta D_6F38,x                    ; BF46
        sta D_6F40,x                    ; BF49
        sta D_6F48,x                    ; BF4C
        sta D_6F50,x                    ; BF4F
        sta D_6F58,x                    ; BF52
        sta D_6F60,x                    ; BF55
        sta D_6F68,x                    ; BF58
        sta D_6F70,x                    ; BF5B
        sta D_6F78,x                    ; BF5E
        sta D_6F80,x                    ; BF61
        sta D_6F88,x                    ; BF64
        sta D_6F90,x                    ; BF67
        sta D_6F98,x                    ; BF6A
        sta D_6FA0,x                    ; BF6D
        sta D_6FA8,x                    ; BF70
        sta D_6FB0,x                    ; BF73
        sta D_6FB8,x                    ; BF76
        sta D_6FC0,x                    ; BF79
        sta D_6FC8,x                    ; BF7C
        sta D_6FD0,x                    ; BF7F
        sta D_6FD8,x                    ; BF82
        sta D_6FE0,x                    ; BF85
        sta D_6FE8,x                    ; BF88
        sta D_6FF0,x                    ; BF8B
        sta D_6FF8,x                    ; BF8E
        sta D_7000,x                    ; BF91
        sta D_7008,x                    ; BF94
        sta D_7010,x                    ; BF97
        sta D_7018,x                    ; BF9A
        sta D_FFF0,x                    ; BF9D
        sta D_FFF0,x                    ; BFA0
        sta D_7060,x                    ; BFA3
        sta D_7068,x                    ; BFA6
        sta D_7070,x                    ; BFA9
        sta D_7078,x                    ; BFAC
        sta D_7080,x                    ; BFAF
        sta D_7088,x                    ; BFB2
        sta D_7090,x                    ; BFB5
        sta D_7098,x                    ; BFB8
        sta D_70A0,x                    ; BFBB
        sta D_70A8,x                    ; BFBE
        sta D_70B0,x                    ; BFC1
        sta D_70B8,x                    ; BFC4
        sta D_70C0,x                    ; BFC7
        sta D_70C8,x                    ; BFCA
        sta D_70D0,x                    ; BFCD
        sta D_70D8,x                    ; BFD0
        sta D_70E0,x                    ; BFD3
        sta D_70E8,x                    ; BFD6
        sta D_70F0,x                    ; BFD9
        sta D_70F8,x                    ; BFDC
        sta D_7100,x                    ; BFDF
        sta D_7108,x                    ; BFE2
        sta D_7110,x                    ; BFE5
        sta D_7118,x                    ; BFE8
        sta D_7120,x                    ; BFEB
        sta D_7128,x                    ; BFEE
        sta D_7130,x                    ; BFF1
        sta D_7138,x                    ; BFF4
        sta D_7140,x                    ; BFF7
        sta D_7148,x                    ; BFFA
        sta D_7150,x                    ; BFFD
        sta D_7158,x                    ; C000
        sta D_FFF0,x                    ; C003
        sta D_FFF0,x                    ; C006
        sta D_71A0,x                    ; C009
        sta D_71A8,x                    ; C00C
        sta D_71B0,x                    ; C00F
        sta D_71B8,x                    ; C012
        sta D_71C0,x                    ; C015
        sta D_71C8,x                    ; C018
        sta D_71D0,x                    ; C01B
        sta D_71D8,x                    ; C01E
        sta D_71E0,x                    ; C021
        sta D_71E8,x                    ; C024
        sta D_71F0,x                    ; C027
        sta D_71F8,x                    ; C02A
        sta D_7200,x                    ; C02D
        sta D_7208,x                    ; C030
        sta D_7210,x                    ; C033
        sta D_7218,x                    ; C036
        sta D_7220,x                    ; C039
        sta D_7228,x                    ; C03C
        sta D_7230,x                    ; C03F
        sta D_7238,x                    ; C042
        sta D_7240,x                    ; C045
        sta D_7248,x                    ; C048
        sta D_7250,x                    ; C04B
        sta D_7258,x                    ; C04E
        sta D_7260,x                    ; C051
        sta D_7268,x                    ; C054
        sta D_7270,x                    ; C057
        sta D_7278,x                    ; C05A
        sta D_7280,x                    ; C05D
        sta D_7288,x                    ; C060
        sta D_7290,x                    ; C063
        sta D_7298,x                    ; C066
        sta D_FFF0,x                    ; C069
L_C06C:
        sta D_FFF0,x                    ; C06C
        sta D_71A0,x                    ; C06F  (not seen running)
        sta D_71A8,x                    ; C072  (not seen running)
        sta D_71B0,x                    ; C075  (not seen running)
        sta D_71B8,x                    ; C078  (not seen running)
        sta D_71C0,x                    ; C07B  (not seen running)
        sta D_71C8,x                    ; C07E  (not seen running)
        sta D_71D0,x                    ; C081  (not seen running)
        sta D_71D8,x                    ; C084  (not seen running)
        sta D_71E0,x                    ; C087  (not seen running)
        sta D_71E8,x                    ; C08A  (not seen running)
        sta D_71F0,x                    ; C08D  (not seen running)
        sta D_71F8,x                    ; C090  (not seen running)
        sta D_7200,x                    ; C093  (not seen running)
        sta D_7208,x                    ; C096  (not seen running)
        sta D_7210,x                    ; C099  (not seen running)
        sta D_7218,x                    ; C09C  (not seen running)
        sta D_7220,x                    ; C09F  (not seen running)
        sta D_7228,x                    ; C0A2  (not seen running)
        sta D_7230,x                    ; C0A5  (not seen running)
        sta D_7238,x                    ; C0A8  (not seen running)
        sta D_7240,x                    ; C0AB  (not seen running)
        sta D_7248,x                    ; C0AE  (not seen running)
        sta D_7250,x                    ; C0B1  (not seen running)
        sta D_7258,x                    ; C0B4  (not seen running)
        sta D_7260,x                    ; C0B7  (not seen running)
        sta D_7268,x                    ; C0BA  (not seen running)
        sta D_7270,x                    ; C0BD  (not seen running)
        sta D_7278,x                    ; C0C0  (not seen running)
        sta D_7280,x                    ; C0C3  (not seen running)
        sta D_7288,x                    ; C0C6  (not seen running)
        sta D_7290,x                    ; C0C9  (not seen running)
        sta D_7298,x                    ; C0CC  (not seen running)
        bit D_FFF0                      ; C0CF  (not seen running)
        .byte $00,$00,$00  ; C0D2
D_C0D5:
        .byte $20  ; C0D5
D_C0D6:
        .byte $09,$02,$01,$32,$00,$64,$00,$00,$01,$02,$01,$CE,$FF,$64,$00,$01  ; C0D6
        .byte $01,$02,$01,$32,$00,$64,$00,$28,$01,$02,$01,$CE,$FF,$64,$00,$29  ; C0E6
        .byte $01,$02,$03,$32,$00,$64,$00,$2A,$01,$02,$03,$CE,$FF,$64,$00,$2B  ; C0F6
        .byte $01,$00,$00,$00,$00,$70,$00,$2D,$01,$02,$03,$32,$00,$64,$00,$52  ; C106
        .byte $01,$02,$03,$CE,$FF,$64,$00,$53,$01,$02,$01,$32,$00,$64,$00,$54  ; C116
        .byte $01,$02,$01,$CE,$FF,$64,$00,$55,$01,$02,$01,$32,$00,$64,$00,$7C  ; C126
        .byte $01,$02,$01,$CE,$FF,$64,$00,$7D,$01,$02,$03,$32,$00,$64,$00,$7E  ; C136
        .byte $01,$02,$03,$CE,$FF,$64,$00,$7F,$01,$02,$03,$32,$00,$64,$00,$A6  ; C146
        .byte $01,$02,$03,$CE,$FF,$64,$00,$A7,$01,$02,$01,$32,$00,$64,$00,$A8  ; C156
        .byte $01,$02,$01,$CE,$FF,$64,$00,$A9,$01,$04,$00,$82,$00,$70,$00,$AE  ; C166
        .byte $01,$02,$01,$32,$00,$64,$00,$D0,$01,$02,$01,$CE,$FF,$64,$00,$D1  ; C176
        .byte $01,$02,$03,$32,$00,$64,$00,$D2,$01,$02,$03,$CE,$FF,$64,$00,$D3  ; C186
        .byte $01,$04,$00,$82,$00,$70,$00,$E0,$01,$08,$1E,$1F,$FF,$70,$00,$E2  ; C196
        .byte $01,$02,$03,$32,$00,$64,$00,$FA,$01,$02,$03,$CE,$FF,$64,$00,$FB  ; C1A6
        .byte $01,$02,$01,$32,$00,$64,$00,$FC,$01,$02,$01,$CE,$FF,$64,$00,$FD  ; C1B6
        .byte $01,$02,$01,$32,$00,$64,$00,$2F,$02,$02,$81,$CE,$FF,$07,$00,$30  ; C1C6
        .byte $02,$02,$03,$32,$00,$64,$00,$31,$02,$02,$03,$CE,$FF,$64,$00,$32  ; C1D6
        .byte $02,$04,$00,$82,$00,$70,$00,$3A,$02,$02,$03,$32,$00,$64,$00,$64  ; C1E6
        .byte $02,$02,$03,$CE,$FF,$64,$00,$65,$02,$02,$01,$32,$00,$64,$00,$66  ; C1F6
        .byte $02,$02,$01,$CE,$FF,$64,$00,$67,$02,$04,$00,$82,$00,$70,$00,$6C  ; C206
        .byte $02,$02,$01,$32,$00,$64,$00,$8E,$02,$02,$01,$CE,$FF,$64,$00,$8F  ; C216
        .byte $02,$02,$03,$32,$00,$64,$00,$90,$02,$02,$03,$CE,$FF,$64,$00,$91  ; C226
        .byte $02,$02,$03,$72,$00,$64,$00,$B8,$02,$02,$03,$0E,$00,$64,$00,$B9  ; C236
        .byte $02,$02,$01,$72,$00,$64,$00,$BA,$02,$02,$01,$0E,$00,$64,$00,$BB  ; C246
        .byte $02,$02,$01,$84,$00,$64,$00,$E2,$02,$42,$01,$20,$00,$64,$00,$E3  ; C256
        .byte $02,$02,$03,$32,$00,$64,$00,$E4,$02,$02,$03,$CE,$FF,$64,$00,$E5  ; C266
        .byte $02,$04,$00,$82,$00,$70,$00,$E6,$02,$02,$03,$32,$00,$64,$00,$0C  ; C276
        .byte $03,$02,$03,$CE,$FF,$64,$00,$0D,$03,$02,$01,$32,$00,$64,$00,$0E  ; C286
        .byte $03,$02,$01,$CE,$FF,$64,$00,$0F,$03,$04,$00,$82,$00,$70,$00,$10  ; C296
        .byte $03,$02,$01,$32,$00,$64,$00,$37,$03,$02,$01,$CE,$FF,$64,$00,$38  ; C2A6
        .byte $03,$02,$03,$32,$00,$64,$00,$39,$03,$02,$03,$CE,$FF,$64,$00,$3A  ; C2B6
        .byte $03,$02,$03,$32,$00,$64,$00,$6C,$03,$02,$83,$CE,$FF,$05,$00,$6D  ; C2C6
        .byte $03,$02,$01,$32,$00,$64,$00,$6E,$03,$02,$01,$CE,$FF,$64,$00,$6F  ; C2D6
        .byte $03,$02,$01,$72,$00,$64,$00,$96,$03,$02,$01,$0E,$00,$64,$00,$97  ; C2E6
        .byte $03,$02,$03,$72,$00,$64,$00,$98,$03,$02,$03,$0E,$00,$64,$00,$99  ; C2F6
        .byte $03,$02,$03,$84,$00,$64,$00,$C0,$03,$42,$03,$20,$00,$64,$00,$C1  ; C306
        .byte $03,$02,$01,$32,$00,$64,$00,$C2,$03,$02,$01,$CE,$FF,$64,$00,$C3  ; C316
        .byte $03,$02,$01,$32,$00,$64,$00,$F6,$03,$02,$81,$CE,$FF,$03,$00,$F7  ; C326
        .byte $03,$02,$03,$32,$00,$64,$00,$F8,$03,$02,$03,$CE,$FF,$64,$00,$F9  ; C336
        .byte $03,$0C,$00,$32,$00,$70,$00,$FD,$03,$0B,$00,$CE,$FF,$70,$00,$FE  ; C346
        .byte $03,$02,$03,$32,$00,$64,$00,$1F,$04,$02,$03,$CE,$FF,$64,$00,$20  ; C356
        .byte $04,$02,$01,$32,$00,$64,$00,$21,$04,$02,$01,$CE,$FF,$64,$00,$22  ; C366
        .byte $04,$02,$01,$32,$00,$64,$00,$54,$04,$02,$81,$CE,$FF,$09,$00,$55  ; C376
        .byte $04,$02,$03,$32,$00,$64,$00,$56,$04,$02,$03,$CE,$FF,$64,$00,$57  ; C386
        .byte $04,$04,$00,$50,$00,$70,$00,$61,$04,$02,$03,$32,$00,$64,$00,$7E  ; C396
        .byte $04,$02,$03,$CE,$FF,$64,$00,$7F,$04,$02,$01,$32,$00,$64,$00,$80  ; C3A6
        .byte $04,$02,$01,$CE,$FF,$64,$00,$81,$04,$02,$01,$72,$00,$64,$00,$A8  ; C3B6
        .byte $04,$02,$01,$0E,$00,$64,$00,$A9,$04,$02,$03,$72,$00,$64,$00,$AA  ; C3C6
        .byte $04,$02,$03,$0E,$00,$64,$00,$AB,$04,$02,$03,$84,$00,$64,$00,$D2  ; C3D6
        .byte $04,$42,$03,$20,$00,$64,$00,$D3,$04,$02,$01,$32,$00,$64,$00,$D4  ; C3E6
        .byte $04,$02,$01,$CE,$FF,$64,$00,$D5,$04,$02,$01,$32,$00,$64,$00,$07  ; C3F6
        .byte $05,$02,$81,$CE,$FF,$03,$00,$08,$05,$02,$01,$32,$00,$64,$00,$09  ; C406
        .byte $05,$02,$01,$CE,$FF,$64,$00,$0A,$05,$02,$01,$F2,$FF,$64,$00,$31  ; C416
        .byte $05,$02,$01,$8E,$FF,$64,$00,$32,$05,$02,$03,$F2,$FF,$64,$00,$33  ; C426
        .byte $05,$02,$03,$8E,$FF,$64,$00,$34,$05,$02,$03,$E0,$FF,$64,$00,$5B  ; C436
        .byte $05,$62,$03,$7C,$FF,$64,$00,$5C,$05,$02,$01,$32,$00,$64,$00,$5D  ; C446
        .byte $05,$02,$01,$CE,$FF,$64,$00,$5E,$05,$02,$01,$32,$00,$64,$00,$90  ; C456
        .byte $05,$02,$81,$CE,$FF,$0B,$00,$91,$05,$02,$03,$32,$00,$64,$00,$92  ; C466
        .byte $05,$02,$03,$CE,$FF,$64,$00,$93,$05,$02,$03,$F2,$FF,$64,$00,$BA  ; C476
        .byte $05,$02,$03,$8E,$FF,$64,$00,$BB,$05,$02,$01,$F2,$FF,$64,$00,$BB  ; C486
        .byte $05,$02,$01,$8E,$FF,$64,$00,$BC,$05,$04,$00,$82,$00,$70,$00,$BD  ; C496
        .byte $05,$02,$01,$E0,$FF,$64,$00,$E4,$05,$62,$01,$7C,$FF,$64,$00,$E5  ; C4A6
        .byte $05,$02,$03,$32,$00,$64,$00,$E6,$05,$02,$03,$CE,$FF,$64,$00,$E7  ; C4B6
        .byte $05,$02,$03,$32,$00,$64,$00,$19,$06,$02,$83,$CE,$FF,$0B,$00,$1A  ; C4C6
        .byte $06,$0A,$1C,$92,$FF,$70,$00,$E8,$05,$05,$1E,$06,$FF,$70,$00,$EC  ; C4D6
        .byte $05,$02,$01,$32,$00,$64,$00,$1B,$06,$02,$01,$CE,$FF,$64,$00,$1C  ; C4E6
        .byte $06,$0A,$14,$6E,$00,$70,$00,$23,$06,$05,$12,$FA,$00,$70,$00,$26  ; C4F6
        .byte $06,$02,$01,$32,$00,$64,$00,$43,$06,$02,$01,$CE,$FF,$64,$00,$44  ; C506
        .byte $06,$02,$03,$32,$00,$64,$00,$45,$06,$02,$03,$CE,$FF,$64,$00,$46  ; C516
        .byte $06,$02,$03,$F2,$FF,$64,$00,$6D,$06,$02,$03,$8E,$FF,$64,$00,$6E  ; C526
        .byte $06,$02,$01,$F2,$FF,$64,$00,$6F,$06,$02,$01,$8E,$FF,$64,$00,$70  ; C536
        .byte $06,$02,$01,$E0,$FF,$64,$00,$97,$06,$62,$01,$7C,$FF,$64,$00,$98  ; C546
        .byte $06,$02,$03,$32,$00,$64,$00,$99,$06,$02,$03,$CE,$FF,$64,$00,$9A  ; C556
        .byte $06,$07,$00,$6E,$00,$70,$00,$A5,$06,$02,$03,$32,$00,$64,$00,$C1  ; C566
        .byte $06,$02,$03,$CE,$FF,$64,$00,$C2,$06,$02,$01,$32,$00,$64,$00,$C3  ; C576
        .byte $06,$02,$01,$CE,$FF,$64,$00,$C4,$06,$02,$01,$32,$00,$64,$00,$F6  ; C586
        .byte $06,$02,$81,$CE,$FF,$07,$00,$F7,$06,$02,$03,$32,$00,$64,$00,$F8  ; C596
        .byte $06,$02,$03,$CE,$FF,$64,$00,$F9,$06,$02,$03,$72,$00,$64,$00,$20  ; C5A6
        .byte $07,$02,$03,$0E,$00,$64,$00,$21,$07,$02,$01,$72,$00,$64,$00,$22  ; C5B6
        .byte $07,$02,$01,$0E,$00,$64,$00,$23,$07,$02,$01,$84,$00,$64,$00,$4A  ; C5C6
        .byte $07,$42,$01,$20,$00,$64,$00,$4B,$07,$02,$03,$32,$00,$64,$00,$4C  ; C5D6
        .byte $07,$02,$03,$CE,$FF,$64,$00,$4D,$07,$02,$03,$32,$00,$64,$00,$7F  ; C5E6
        .byte $07,$02,$83,$CE,$FF,$05,$00,$80,$07,$02,$01,$32,$00,$64,$00,$81  ; C5F6
        .byte $07,$02,$01,$CE,$FF,$64,$00,$82,$07,$08,$00,$F2,$FE,$70,$00,$83  ; C606
        .byte $07,$02,$01,$32,$00,$64,$00,$A9,$07,$02,$01,$CE,$FF,$64,$00,$AA  ; C616
        .byte $07,$80,$02,$01,$32,$00,$64,$00,$00,$01,$02,$01,$CE,$FF,$64,$00  ; C626
        .byte $01,$01,$02,$01,$32,$00,$64,$00,$28,$01,$02,$01,$CE,$FF,$64,$00  ; C636
        .byte $29,$01,$02,$03,$32,$00,$64,$00,$2A,$01,$02,$03,$CE,$FF,$64,$00  ; C646
        .byte $2B,$01,$00,$00,$00,$00,$70,$00,$2D,$01,$02,$03,$32,$00,$64,$00  ; C656
        .byte $52,$01,$02,$03,$CE,$FF,$64,$00,$53,$01,$02,$01,$32,$00,$64,$00  ; C666
        .byte $54,$01,$02,$01,$CE,$FF,$64,$00,$55,$01,$03,$00,$00,$00,$70,$00  ; C676
        .byte $78,$01,$02,$01,$32,$00,$64,$00,$7C,$01,$02,$01,$CE,$FF,$64,$00  ; C686
        .byte $7D,$01,$02,$03,$32,$00,$64,$00,$7E,$01,$02,$03,$CE,$FF,$64,$00  ; C696
        .byte $7F,$01,$02,$03,$32,$00,$64,$00,$A6,$01,$02,$03,$CE,$FF,$64,$00  ; C6A6
        .byte $A7,$01,$02,$01,$32,$00,$64,$00,$A8,$01,$02,$01,$CE,$FF,$64,$00  ; C6B6
        .byte $A9,$01,$04,$00,$82,$00,$70,$00,$AE,$01,$02,$01,$32,$00,$64,$00  ; C6C6
        .byte $D0,$01,$02,$01,$CE,$FF,$64,$00,$D1,$01,$02,$03,$32,$00,$64,$00  ; C6D6
        .byte $D2,$01,$02,$03,$CE,$FF,$64,$00,$D3,$01,$04,$00,$82,$00,$70,$00  ; C6E6
        .byte $E0,$01,$02,$03,$32,$00,$64,$00,$FA,$01,$02,$03,$CE,$FF,$64,$00  ; C6F6
        .byte $FB,$01,$02,$01,$32,$00,$64,$00,$FC,$01,$02,$01,$CE,$FF,$64,$00  ; C706
        .byte $FD,$01,$02,$01,$72,$00,$64,$00,$24,$02,$02,$01,$0E,$00,$64,$00  ; C716
        .byte $25,$02,$02,$03,$72,$00,$64,$00,$26,$02,$02,$03,$0E,$00,$64,$00  ; C726
        .byte $27,$02,$02,$03,$84,$00,$64,$00,$4E,$02,$42,$03,$20,$00,$64,$00  ; C736
        .byte $4F,$02,$02,$01,$32,$00,$64,$00,$50,$02,$02,$01,$CE,$FF,$64,$00  ; C746
        .byte $51,$02,$07,$2C,$7E,$FF,$6C,$00,$5D,$02,$04,$00,$82,$00,$6C,$00  ; C756
        .byte $60,$02,$02,$01,$32,$00,$64,$00,$78,$02,$02,$01,$CE,$FF,$64,$00  ; C766
        .byte $79,$02,$02,$03,$32,$00,$64,$00,$7A,$02,$02,$03,$CE,$FF,$64,$00  ; C776
        .byte $7B,$02,$02,$03,$32,$00,$64,$00,$AD,$02,$02,$83,$CE,$FF,$05,$00  ; C786
        .byte $AE,$02,$02,$01,$32,$00,$64,$00,$AF,$02,$02,$01,$CE,$FF,$64,$00  ; C796
        .byte $B0,$02,$04,$00,$82,$00,$6C,$00,$B1,$02,$06,$00,$50,$00,$6C,$00  ; C7A6
        .byte $CB,$02,$06,$00,$B0,$FF,$6C,$00,$CC,$02,$11,$00,$00,$00,$6C,$00  ; C7B6
        .byte $D6,$02,$02,$01,$32,$00,$64,$00,$D7,$02,$02,$01,$CE,$FF,$64,$00  ; C7C6
        .byte $D8,$02,$02,$23,$32,$00,$64,$00,$D9,$02,$02,$23,$CE,$FF,$64,$00  ; C7D6
        .byte $DA,$02,$02,$23,$32,$00,$64,$00,$01,$03,$02,$23,$CE,$FF,$64,$00  ; C7E6
        .byte $02,$03,$13,$00,$00,$00,$6C,$00,$1D,$03,$02,$21,$32,$00,$64,$00  ; C7F6
        .byte $F8,$02,$02,$21,$CE,$FF,$64,$00,$F9,$02,$02,$21,$32,$00,$64,$00  ; C806
        .byte $35,$03,$02,$A1,$CE,$FF,$05,$00,$36,$03,$02,$23,$32,$00,$64,$00  ; C816
        .byte $37,$03,$02,$23,$CE,$FF,$64,$00,$38,$03,$04,$00,$82,$00,$6C,$00  ; C826
        .byte $3A,$03,$02,$23,$32,$00,$64,$00,$5F,$03,$02,$23,$CE,$FF,$64,$00  ; C836
        .byte $60,$03,$02,$01,$32,$00,$64,$00,$61,$03,$02,$01,$CE,$FF,$64,$00  ; C846
        .byte $62,$03,$02,$01,$72,$00,$64,$00,$89,$03,$02,$01,$0E,$00,$64,$00  ; C856
        .byte $8A,$03,$02,$03,$72,$00,$64,$00,$8B,$03,$02,$03,$0E,$00,$64,$00  ; C866
        .byte $8C,$03,$02,$03,$84,$00,$64,$00,$B3,$03,$42,$03,$20,$00,$64,$00  ; C876
        .byte $B4,$03,$02,$01,$32,$00,$64,$00,$B5,$03,$02,$01,$CE,$FF,$64,$00  ; C886
        .byte $B6,$03,$0A,$19,$6A,$FF,$70,$00,$B8,$03,$05,$1F,$10,$FF,$70,$00  ; C896
        .byte $B9,$03,$04,$01,$82,$00,$70,$00,$C3,$03,$06,$01,$64,$00,$70,$00  ; C8A6
        .byte $D7,$03,$06,$01,$9C,$FF,$70,$00,$D8,$03,$02,$01,$32,$00,$64,$00  ; C8B6
        .byte $DD,$03,$02,$01,$CE,$FF,$64,$00,$DE,$03,$02,$03,$32,$00,$64,$00  ; C8C6
        .byte $D6,$03,$02,$03,$CE,$FF,$64,$00,$D7,$03,$02,$03,$32,$00,$64,$00  ; C8D6
        .byte $07,$04,$02,$83,$CE,$FF,$05,$00,$08,$04,$02,$05,$32,$00,$64,$00  ; C8E6
        .byte $09,$04,$02,$05,$CE,$FF,$64,$00,$0A,$04,$09,$01,$00,$00,$6C,$00  ; C8F6
        .byte $1E,$04,$02,$05,$32,$00,$64,$00,$3B,$04,$02,$05,$CE,$FF,$64,$00  ; C906
        .byte $3C,$04,$02,$05,$32,$00,$64,$00,$3D,$04,$02,$05,$CE,$FF,$64,$00  ; C916
        .byte $3E,$04,$02,$05,$32,$00,$64,$00,$65,$04,$02,$05,$CE,$FF,$64,$00  ; C926
        .byte $66,$04,$02,$01,$32,$00,$64,$00,$5E,$04,$02,$01,$CE,$FF,$64,$00  ; C936
        .byte $5F,$04,$02,$01,$32,$00,$64,$00,$8F,$04,$02,$81,$CE,$FF,$09,$00  ; C946
        .byte $90,$04,$06,$01,$64,$00,$70,$00,$76,$04,$06,$01,$9C,$FF,$70,$00  ; C956
        .byte $77,$04,$0F,$00,$E6,$00,$6C,$00,$8B,$04,$0F,$00,$1A,$FF,$6C,$00  ; C966
        .byte $8C,$04,$02,$03,$32,$00,$64,$00,$91,$04,$02,$03,$CE,$FF,$64,$00  ; C976
        .byte $92,$04,$02,$03,$32,$00,$64,$00,$B9,$04,$02,$03,$CE,$FF,$64,$00  ; C986
        .byte $BA,$04,$80  ; C996
D_C999:
        .byte $00,$0C,$00,$00,$02,$00,$05,$04,$00,$07,$02,$00,$00,$00,$00,$00  ; C999
        .byte $00,$02,$00,$E8  ; C9A9
D_C9AD:
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; C9AD
        .byte $00,$00,$00,$00  ; C9BD
D_C9C1:
        .byte $00  ; C9C1
D_C9C2:
        .byte $00  ; C9C2
D_C9C3:
        .byte $05  ; C9C3
D_C9C4:
        .byte $07,$00  ; C9C4
D_C9C6:
        .byte $00,$00,$01,$02,$00  ; C9C6
D_C9CB:
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$02,$02,$02,$02,$02,$02  ; C9CB
        .byte $00,$01,$02,$02,$03,$04,$05,$06,$00,$02,$04,$06,$08,$0A,$0B,$0C  ; C9DB
        .byte $00,$01,$03,$06,$08,$0A,$0C,$0E  ; C9EB
D_C9F3:
        .byte $D7  ; C9F3
D_C9F4:
        .byte $C0  ; C9F4
D_C9F5:
        .byte $A7  ; C9F5
D_C9F6:
        .byte $C1  ; C9F6
D_C9F7:
        .byte $00  ; C9F7
D_C9F8:
        .byte $00,$B7,$C1  ; C9F8
D_C9FB:
        .byte $FF  ; C9FB
D_C9FC:
        .byte $C1,$F8,$00,$67,$C2,$D7,$C2,$E0,$01,$17,$C3,$67,$C3,$BE,$02,$67  ; C9FC
        .byte $C3,$AF,$C3,$1D,$03,$4F,$C4,$6F,$C4,$59,$04,$B7,$C4,$E7,$C4,$E2  ; CA0C
        .byte $04,$57,$C5,$9F,$C5,$93,$05,$DF,$C5,$27,$C6,$48,$06,$FF,$FF,$FF  ; CA1C
        .byte $FF,$FF,$FF  ; CA2C
L_CA2F:
        lda $05D0                       ; CA2F
        beq L_CA64                      ; CA32
        ora #$02                        ; CA34
        lsr a                           ; CA36
        tay                             ; CA37
        cpy #$05                        ; CA38
        bcc L_CA3E                      ; CA3A
        ldy #$04                        ; CA3C  (not seen running)
L_CA3E:
        ldx #$04                        ; CA3E
        dey                             ; CA40
        bmi L_CA58                      ; CA41
L_CA43:
        lda D_C9C6,x                    ; CA43
        cmp #$09                        ; CA46
        beq L_CA50                      ; CA48
        inc D_C9C6,x                    ; CA4A
        jmp L_CA3E                      ; CA4D
L_CA50:
        lda #$00                        ; CA50
        sta D_C9C6,x                    ; CA52
        dex                             ; CA55
        bpl L_CA43                      ; CA56
L_CA58:
        ldy #$00                        ; CA58
L_CA5A:
        lda D_C9C6,y                    ; CA5A
        bne L_CA67                      ; CA5D
        iny                             ; CA5F
        cpy #$05                        ; CA60
        bne L_CA5A                      ; CA62
L_CA64:
        rts                             ; CA64  (not seen running)
        .byte $A2,$00  ; CA65
L_CA67:
        lda D_C9C6,y                    ; CA67
        ora #$E0                        ; CA6A
        sta D_56D0,x                    ; CA6C
        inx                             ; CA6F
        iny                             ; CA70
        cpy #$05                        ; CA71
        bne L_CA67                      ; CA73
        rts                             ; CA75
D_CA76:
        .byte $28  ; CA76
D_CA77:
        .byte $C6  ; CA77
D_CA78:
        .byte $F8  ; CA78
D_CA79:
        .byte $C6  ; CA79
D_CA7A:
        .byte $00  ; CA7A
D_CA7B:
        .byte $00,$48,$C7  ; CA7B
D_CA7E:
        .byte $00  ; CA7E
D_CA7F:
        .byte $C8,$4C,$01,$88,$C8,$F0,$C8,$B1,$02,$18,$C9,$58,$C9,$39,$03,$FF  ; CA7F
        .byte $FF,$FF,$FF,$FF,$FF  ; CA8F
L_CA94:
        lsr $41                         ; CA94  (not seen running)
        ror $40                         ; CA96  (not seen running)
        lsr $41                         ; CA98  (not seen running)
        ror $40                         ; CA9A  (not seen running)
        lsr $41                         ; CA9C  (not seen running)
        ror $40                         ; CA9E  (not seen running)
        lsr $41                         ; CAA0  (not seen running)
        ror $40                         ; CAA2  (not seen running)
        lsr $41                         ; CAA4  (not seen running)
        ror $40                         ; CAA6  (not seen running)
        lsr $41                         ; CAA8  (not seen running)
        ror $40                         ; CAAA  (not seen running)
        lda $40                         ; CAAC  (not seen running)
        sta $50                         ; CAAE  (not seen running)
        lda $41                         ; CAB0  (not seen running)
        sta $51                         ; CAB2  (not seen running)
        lda #$2F                        ; CAB4  (not seen running)
        sta $92                         ; CAB6  (not seen running)
        lda #$00                        ; CAB8  (not seen running)
        sta $93                         ; CABA  (not seen running)
        jmp L_3114                      ; CABC  (not seen running)
L_CABF:
        lda D_736E,y                    ; CABF
        sta $92                         ; CAC2
        lda D_73AE,y                    ; CAC4
        sta $93                         ; CAC7
        ldy $035B                       ; CAC9
        bpl L_CAE3                      ; CACC
        lda #$00                        ; CACE  (not seen running)
        sec                             ; CAD0  (not seen running)
        sbc $035B                       ; CAD1  (not seen running)
        sta $51                         ; CAD4  (not seen running)
        lda #$00                        ; CAD6  (not seen running)
        sec                             ; CAD8  (not seen running)
        sbc $035A                       ; CAD9  (not seen running)
        bcs L_CAEB                      ; CADC  (not seen running)
        dec $51                         ; CADE  (not seen running)
        jmp L_CAEB                      ; CAE0  (not seen running)
L_CAE3:
        lda $035B                       ; CAE3
        sta $51                         ; CAE6
        lda $035A                       ; CAE8
L_CAEB:
        sta $50                         ; CAEB
        jmp L_3114                      ; CAED
L_CAF0:
        ldy $047B                       ; CAF0
        jsr L_CABF                      ; CAF3
        lda $035B                       ; CAF6
        bpl L_CB14                      ; CAF9
        lda #$00                        ; CAFB  (not seen running)
        clc                             ; CAFD  (not seen running)
        adc $41                         ; CAFE  (not seen running)
        sta $035E                       ; CB00  (not seen running)
        lda #$80                        ; CB03  (not seen running)
        clc                             ; CB05  (not seen running)
        adc $40                         ; CB06  (not seen running)
        sta $035D                       ; CB08  (not seen running)
        lda $035E                       ; CB0B  (not seen running)
        adc #$00                        ; CB0E  (not seen running)
        sta $035E                       ; CB10  (not seen running)
        rts                             ; CB13  (not seen running)
L_CB14:
        lda #$00                        ; CB14
        sec                             ; CB16
        sbc $41                         ; CB17
        sta $035E                       ; CB19
        lda #$80                        ; CB1C
        sec                             ; CB1E
        sbc $40                         ; CB1F
        sta $035D                       ; CB21
        lda $035E                       ; CB24
        sbc #$00                        ; CB27
        sta $035E                       ; CB29
        rts                             ; CB2C
L_CB2D:
        lda #$01                        ; CB2D  (not seen running)
        sta D_DB7E                      ; CB2F  (not seen running)
        sta D_DB56                      ; CB32  (not seen running)
        sta D_DB2E                      ; CB35  (not seen running)
        sta D_DB07                      ; CB38  (not seen running)
        sta D_DB08                      ; CB3B  (not seen running)
        sta D_DB31                      ; CB3E  (not seen running)
        sta D_DB59                      ; CB41  (not seen running)
        sta D_DB81                      ; CB44  (not seen running)
        sta D_DB80                      ; CB47  (not seen running)
        sta D_DB38                      ; CB4A  (not seen running)
        sta D_DB39                      ; CB4D  (not seen running)
        sta D_DB5E                      ; CB50  (not seen running)
        sta D_DB5F                      ; CB53  (not seen running)
        sta D_DB0E                      ; CB56  (not seen running)
        sta D_DB0F                      ; CB59  (not seen running)
        sta D_DB87                      ; CB5C  (not seen running)
        sta D_DB88                      ; CB5F  (not seen running)
        sta D_DAD1                      ; CB62  (not seen running)
        sta D_DAD2                      ; CB65  (not seen running)
        sta D_DAD3                      ; CB68  (not seen running)
        sta D_DAD4                      ; CB6B  (not seen running)
        sta D_DAD5                      ; CB6E  (not seen running)
        sta D_DAD6                      ; CB71  (not seen running)
        sta D_DAD7                      ; CB74  (not seen running)
        sta D_DAD8                      ; CB77  (not seen running)
        sta D_DB21                      ; CB7A  (not seen running)
        sta D_DB22                      ; CB7D  (not seen running)
        sta D_DB23                      ; CB80  (not seen running)
        sta D_DB24                      ; CB83  (not seen running)
        sta D_DB25                      ; CB86  (not seen running)
        sta D_DB26                      ; CB89  (not seen running)
        sta D_DB27                      ; CB8C  (not seen running)
        sta D_DB71                      ; CB8F  (not seen running)
        sta D_DB72                      ; CB92  (not seen running)
        sta D_DB73                      ; CB95  (not seen running)
        sta D_DB74                      ; CB98  (not seen running)
        sta D_DB75                      ; CB9B  (not seen running)
        sta D_DB76                      ; CB9E  (not seen running)
        sta D_DB77                      ; CBA1  (not seen running)
        sta D_DB99                      ; CBA4  (not seen running)
        sta D_DB9A                      ; CBA7  (not seen running)
        sta D_DB9B                      ; CBAA  (not seen running)
        sta D_DB9C                      ; CBAD  (not seen running)
        sta D_DB9D                      ; CBB0  (not seen running)
        rts                             ; CBB3  (not seen running)
        .byte $BD,$7E,$92,$9D,$00,$04,$E8,$D0,$F7,$4C,$00,$04  ; CBB4

; Busy-wait for raster line $FF.
wait_raster_ff:
        lda D_D012                      ; CBC0
        cmp #$FF                        ; CBC3
        bne wait_raster_ff              ; CBC5
        rts                             ; CBC7
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; CBC8
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; CBD8
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; CBE8
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$6C,$00,$3A,$00,$0A,$0C,$80,$80  ; CBF8
        .byte $80,$80  ; CC08
D_CC0A:
        .byte $03,$03,$03,$00,$00,$00,$00,$00,$02,$80,$40,$42,$80,$80,$80,$00  ; CC0A
        .byte $0C,$04,$0E,$08,$00,$49,$0C,$D6,$EE,$D6,$F2,$D2,$FA,$D6,$FA,$D6  ; CC1A
        .byte $0F,$2C,$EE,$2C,$F2,$31,$FA,$2C,$FA,$2C,$0F,$E4,$FA,$E4,$08,$F9  ; CC2A
        .byte $FA,$F9,$08,$09,$FA,$09,$08,$1E,$FA,$1E,$08,$80,$80,$80,$80,$01  ; CC3A
        .byte $03,$03,$00,$0A,$08,$00,$00,$08,$80,$0A,$12,$80,$40,$03,$03,$04  ; CC4A
        .byte $0E,$04,$02,$02,$04,$80,$0C,$0E,$80,$44,$03,$03,$1C,$20,$1E,$1C  ; CC5A
        .byte $1C,$1E,$80,$20,$22,$80,$44,$03,$03,$14,$18,$16,$14,$14,$16,$80  ; CC6A
        .byte $18,$1A,$80,$80,$80,$04,$0E,$12,$0A,$AD,$0C,$D0,$ED,$D0,$F0,$CA  ; CC7A
        .byte $F9,$D0,$F9,$D0,$0F,$2F,$E9,$2F,$EE,$33,$F6,$2F,$F6,$2F,$10,$DE  ; CC8A
        .byte $F8,$DE,$08,$F4,$F8,$F4,$08,$06,$F7,$06,$08,$1F,$F7,$1F,$08,$80  ; CC9A
        .byte $80,$80,$80,$01,$05,$03,$00,$0A,$12,$0A,$0A,$00,$08,$12,$80,$0A  ; CCAA
        .byte $12,$80,$40,$04,$04,$04,$0E,$04,$0C,$0C,$02,$04,$80,$0C,$0E,$04  ; CCBA
        .byte $80,$44,$03,$03,$1C,$20,$1E,$1C,$1C,$1E,$80,$20,$22,$80,$44,$03  ; CCCA
        .byte $03,$14,$18,$16,$14,$14,$16,$80,$18,$1A,$80,$80,$80,$04,$0E,$12  ; CCDA
        .byte $0A,$15,$0D,$D0,$EE,$D0,$F2,$CA,$FA,$D0,$FA,$D0,$0F,$2C,$E7,$2C  ; CCEA
        .byte $EC,$2E,$F5,$2C,$F5,$2C,$10,$DD,$F9,$DD,$08,$F1,$F8,$F1,$08,$02  ; CCFA
        .byte $F7,$02,$08,$1A,$F6,$1A,$08,$80,$80,$80,$80,$01,$05,$03,$00,$0A  ; CD0A
        .byte $12,$0A,$0A,$00,$08,$12,$80,$0A,$12,$80,$40,$04,$04,$04,$0E,$04  ; CD1A
        .byte $0C,$0C,$02,$04,$80,$0C,$0E,$04,$80,$44,$04,$03,$1C,$20,$1E,$20  ; CD2A
        .byte $20,$1C,$1E,$80,$20,$22,$80,$44,$04,$03,$14,$18,$16,$18,$18,$14  ; CD3A
        .byte $16,$80,$18,$1A,$80,$80,$80,$04,$0E,$12,$0A,$89,$0D,$D1,$F0,$D1  ; CD4A
        .byte $F3,$CB,$FB,$D1,$FB,$D1,$0E,$27,$E6,$27,$EA,$2A,$F4,$27,$F4,$27  ; CD5A
        .byte $10,$2A,$0E,$28,$FA,$29,$FB,$28,$0F,$29,$0E,$DC,$FA,$DC,$08,$EE  ; CD6A
        .byte $F8,$ED,$08,$FE,$F7,$FE,$08,$16,$F6,$15,$08,$80,$80,$80,$80,$01  ; CD7A
        .byte $05,$04,$00,$0A,$12,$0A,$0A,$00,$08,$12,$80,$0A,$10,$12,$80,$44  ; CD8A
        .byte $04,$03,$26,$2A,$28,$2A,$2A,$26,$28,$80,$2A,$2C,$80,$44,$04,$03  ; CD9A
        .byte $1E,$22,$20,$22,$22,$1E,$20,$80,$22,$24,$80,$02,$04,$04,$10,$0E  ; CDAA
        .byte $12,$0E,$0E,$10,$12,$80,$0E,$14,$12,$80,$04,$03,$05,$16,$18,$1A  ; CDBA
        .byte $16,$16,$1A,$80,$16,$18,$1C,$1A,$80,$40,$04,$04,$04,$0E,$04,$0C  ; CDCA
        .byte $0C,$02,$04,$80,$0C,$0E,$04,$80,$80,$80,$04,$0C,$10,$0A,$1C,$0E  ; CDDA
        .byte $D3,$F1,$D3,$F5,$CB,$FC,$D3,$FB,$D3,$0E,$21,$E4,$2D,$F3,$2D,$0E  ; CDEA
        .byte $21,$11,$21,$E8,$1E,$F5,$DC,$FA,$DC,$08,$EB,$F9,$EB,$08,$FA,$F8  ; CDFA
        .byte $FA,$08,$10,$F5,$10,$07,$27,$F9,$27,$0F,$2A,$FB,$2A,$0F,$80,$80  ; CE0A
        .byte $80,$80,$01,$05,$03,$00,$0A,$10,$0A,$0A,$00,$08,$10,$80,$0A,$10  ; CE1A
        .byte $80,$44,$04,$04,$16,$1A,$18,$1A,$1A,$16,$18,$80,$1A,$1C,$18,$80  ; CE2A
        .byte $05,$03,$05,$0A,$0C,$10,$0A,$0A,$10,$80,$0A,$0C,$0E,$10,$80,$44  ; CE3A
        .byte $04,$04,$1E,$22,$20,$22,$22,$1E,$20,$80,$22,$24,$20,$80,$04,$03  ; CE4A
        .byte $05,$26,$2A,$28,$26,$26,$28,$80,$26,$2A,$2C,$28,$80,$40,$04,$04  ; CE5A
        .byte $04,$12,$04,$12,$12,$02,$04,$80,$12,$14,$04,$80,$80,$80,$04,$0E  ; CE6A
        .byte $10,$0A,$1C,$0E,$D4,$F2,$D4,$F5,$CC,$FC,$D5,$FC,$D5,$0E,$1A,$E2  ; CE7A
        .byte $30,$F1,$30,$0E,$1A,$11,$1A,$E7,$13,$F3,$DC,$FB,$DC,$08,$E8,$F9  ; CE8A
        .byte $E8,$08,$F5,$F8,$F5,$08,$09,$F5,$09,$07,$24,$F7,$24,$10,$29,$F9  ; CE9A
        .byte $29,$0F,$80,$80,$80,$80,$04,$0E,$10,$0A,$1C,$0E,$D6,$F3,$D6,$F5  ; CEAA
        .byte $CF,$FD,$D6,$FC,$D6,$0E,$11,$E0,$32,$EF,$32,$0F,$11,$11,$11,$E7  ; CEBA
        .byte $08,$F2,$DC,$FB,$DC,$08,$E6,$F9,$E6,$08,$F1,$F7,$F1,$08,$02,$F3  ; CECA
        .byte $02,$07,$20,$F6,$20,$10,$29,$F8,$29,$10,$80,$80,$80,$80,$04,$0E  ; CEDA
        .byte $10,$0A,$1C,$0E,$D9,$F4,$D9,$F5,$D1,$FD,$D9,$FC,$D9,$0E,$07,$DF  ; CEEA
        .byte $35,$ED,$35,$0F,$07,$12,$07,$E5,$FB,$F1,$DD,$FA,$DD,$08,$E4,$F8  ; CEFA
        .byte $E5,$08,$ED,$F6,$ED,$08,$FB,$F1,$FB,$07,$1B,$F5,$1B,$11,$28,$F7  ; CF0A
        .byte $28,$10,$80,$80,$80,$80,$04,$0E,$10,$0A,$1C,$0E,$DD,$F6,$DD,$F9  ; CF1A
        .byte $D5,$FE,$DD,$FB,$DD,$0D,$FC,$E0,$33,$EC,$33,$0F,$FC,$15,$FC,$E6  ; CF2A
        .byte $EF,$F3,$E0,$FD,$E0,$09,$E5,$FA,$E5,$08,$EA,$F7,$EA,$08,$F4,$F3  ; CF3A
        .byte $F4,$07,$14,$F6,$14,$11,$23,$F7,$23,$10,$80,$80,$80,$80,$04,$0E  ; CF4A
        .byte $10,$0A,$1C,$0E,$E1,$F6,$E1,$F7,$DA,$FF,$E1,$FA,$E1,$0D,$F2,$E1  ; CF5A
        .byte $31,$EB,$30,$0F,$F2,$11,$F2,$E8,$E1,$FA,$E3,$FD,$E3,$09,$E6,$FB  ; CF6A
        .byte $E6,$08,$E8,$F7,$E8,$08,$ED,$F6,$EE,$07,$0C,$F6,$0C,$10,$1D,$F6  ; CF7A
        .byte $1D,$10,$80,$80,$80,$80,$0C,$04,$02,$00,$B6,$0F,$E9,$E3,$E9,$11  ; CF8A
        .byte $2E,$E9,$2D,$10,$E6,$F6,$E6,$0D,$DB,$F5,$DF,$00,$E8,$E8,$E8,$F6  ; CF9A
        .byte $05,$F6,$05,$11,$17,$F6,$17,$10,$80,$80,$80,$80,$05,$03,$05,$00  ; CFAA
        .byte $04,$02,$00,$00,$02,$80,$00,$04,$06,$02,$80,$40,$04,$04,$0C,$10  ; CFBA
        .byte $0E,$10,$10,$0C,$0E,$80,$10,$12,$0E,$80,$04,$03,$05,$14,$18,$16  ; CFCA
        .byte $14,$14,$16,$80,$14,$18,$1A,$16,$80,$01,$05,$03,$08,$00,$02,$00  ; CFDA
        .byte $00,$08,$0A,$02,$80,$00,$02,$80,$80,$80,$0A,$04,$02,$00,$14,$10  ; CFEA
        .byte $E1,$E5,$E1,$11,$29,$E8  ; CFFA
D_D000:
        .byte $28  ; D000
D_D001:
        .byte $10  ; D001
D_D002:
        .byte $E1  ; D002
D_D003:
        .byte $EA  ; D003
D_D004:
        .byte $D4  ; D004
D_D005:
        .byte $F6,$E1,$00,$FD,$F6,$FD,$11  ; D005
D_D00C:
        .byte $10  ; D00C
D_D00D:
        .byte $F6  ; D00D
D_D00E:
        .byte $10  ; D00E
D_D00F:
        .byte $10  ; D00F
D_D010:
        .byte $80  ; D010
D_D011:
        .byte $80  ; D011
D_D012:
        .byte $80,$80,$05  ; D012
D_D015:
        .byte $03  ; D015
D_D016:
        .byte $05  ; D016
D_D017:
        .byte $00  ; D017
D_D018:
        .byte $04  ; D018
D_D019:
        .byte $02  ; D019
D_D01A:
        .byte $00  ; D01A
D_D01B:
        .byte $00  ; D01B
D_D01C:
        .byte $02  ; D01C
D_D01D:
        .byte $80,$00,$04,$06  ; D01D
D_D021:
        .byte $02  ; D021
D_D022:
        .byte $80  ; D022
D_D023:
        .byte $40,$04,$03,$0A  ; D023
D_D027:
        .byte $08  ; D027
D_D028:
        .byte $0C  ; D028
D_D029:
        .byte $08,$08,$0A,$0C  ; D029
D_D02D:
        .byte $80  ; D02D
D_D02E:
        .byte $08,$0C,$80,$04,$03,$05,$0E,$12,$10,$0E,$0E,$10,$80,$0E,$12,$14  ; D02E
        .byte $10,$80,$80,$80,$0A,$04,$02,$00,$62,$10,$DB,$E7,$DB,$10,$24,$E7  ; D03E
        .byte $24,$10,$DB,$EC,$D0,$F7,$DB,$FC,$F5,$F7,$F5,$10,$09,$F7,$09,$10  ; D04E
        .byte $80,$80,$80,$80,$05,$03,$03,$00,$04,$02,$00,$00,$02,$80,$04,$06  ; D05E
        .byte $80,$40,$04,$03,$0A,$08,$0C,$08,$08,$0A,$0C,$80,$08,$0C,$80,$04  ; D06E
        .byte $03,$03,$0E,$12,$10,$0E,$0E,$10,$80,$12,$14,$80,$80,$80,$1B,$0C  ; D07E
        .byte $7F,$0C,$E7,$0C,$51,$0D,$E4,$0D,$78,$0E,$B0,$0E,$E8,$0E,$20,$0F  ; D08E
        .byte $58,$0F,$90,$0F,$F4,$0F,$42,$10,$F4,$CF,$90,$CF,$58,$CF,$20,$CF  ; D09E
        .byte $E8,$CE,$B0,$CE,$78,$CE,$E4,$CD,$51,$CD,$E7,$CC,$7F,$CC,$1B,$CC  ; D0AE
        .byte $7F,$CC,$E7,$CC,$51,$CD,$E4,$CD,$78,$CE,$B0,$CE,$E8,$CE,$20,$CF  ; D0BE
        .byte $58,$CF,$90,$CF,$F4,$CF,$42,$D0,$F4,$4F,$90,$4F,$58,$4F,$20,$4F  ; D0CE
        .byte $E8,$4E,$B0,$4E,$78,$4E,$E4,$4D,$51,$4D,$E7,$4C,$7F,$4C,$0A,$0E  ; D0DE
        .byte $00,$00,$0E,$11,$06,$FC,$FA,$FC,$FA,$08,$06,$08,$00,$EB,$F8,$F3  ; D0EE
        .byte $00,$FC,$08,$F3,$FF,$08,$FF,$11,$01,$08,$01,$11,$80,$80,$80,$80  ; D0FE
        .byte $03,$04,$04,$0A,$0E,$00,$00,$08,$0A,$0C,$80,$08,$0E,$0C,$80,$01  ; D10E
        .byte $03,$03,$10,$14,$00,$00,$10,$12,$80,$14,$16,$80,$03,$03,$03,$02  ; D11E
        .byte $00,$00,$00,$02,$04,$80,$00,$06,$80,$80,$80,$0A,$0E,$00,$00,$5B  ; D12E
        .byte $11,$06,$FB,$FA,$FC,$FA,$08,$06,$08,$00,$EB,$F8,$F3,$00,$FC,$07  ; D13E
        .byte $F3,$FF,$08,$FF,$11,$01,$08,$01,$11,$80,$80,$80,$80,$03,$04,$04  ; D14E
        .byte $0A,$0E,$00,$00,$08,$0A,$0C,$80,$08,$0E,$0C,$80,$01,$03,$03,$10  ; D15E
        .byte $14,$00,$00,$10,$12,$80,$14,$16,$80,$03,$05,$03,$02,$00,$00,$00  ; D16E
        .byte $00,$02,$04,$06,$80,$00,$06,$80,$80,$80,$0A,$0E,$00,$00,$5B,$11  ; D17E
        .byte $06,$FC,$FA,$FC,$FA,$07,$06,$08,$00,$EA,$F8,$F3,$00,$FC,$07,$F2  ; D18E
        .byte $FF,$08,$FF,$11,$01,$08,$01,$11,$80,$80,$80,$80,$0A,$0E,$00,$00  ; D19E
        .byte $5B,$11,$06,$FC,$FB,$FC,$FB,$07,$06,$08,$00,$EB,$F9,$F4,$00,$FC  ; D1AE
        .byte $08,$F2,$FF,$08,$FF,$11,$01,$08,$01,$11,$80,$80,$80,$80,$0A,$0E  ; D1BE
        .byte $00,$00,$5B,$11,$05,$FC,$FC,$FC,$FC,$07,$05,$08,$00,$EB,$FA,$F4  ; D1CE
        .byte $00,$FC,$06,$F2,$FF,$08,$FF,$11,$01,$08,$01,$11,$80,$80,$80,$80  ; D1DE
        .byte $0A,$0E,$00,$00,$5B,$11,$05,$FB,$FC,$FC,$FC,$07,$05,$09,$00,$EB  ; D1EE
        .byte $FA,$F4,$00,$FB,$07,$F1,$FF,$08,$FF,$11,$01,$08,$01,$11,$80,$80  ; D1FE
        .byte $80,$80,$0A,$0E,$00,$00,$5B,$11,$04,$FB,$FC,$FC,$FC,$07,$04,$09  ; D20E
        .byte $00,$EB,$FA,$F5,$00,$FB,$07,$F1,$FF,$08,$FF,$11,$01,$08,$01,$11  ; D21E
        .byte $80,$80,$80,$80,$EC,$10,$39,$11,$88,$11,$AA,$11,$CC,$11,$EE,$11  ; D22E
        .byte $10,$12,$10,$12,$10,$12,$10,$12,$10,$12,$10,$12,$10,$12,$10,$12  ; D23E
        .byte $10,$12,$10,$12,$10,$12,$10,$12,$10,$12,$10,$12,$10,$12,$10,$12  ; D24E
        .byte $10,$12,$10,$52,$10,$52,$10,$52,$10,$52,$10,$52,$10,$52,$10,$52  ; D25E
        .byte $10,$52,$10,$52,$10,$52,$10,$52,$10,$52,$10,$52,$10,$52,$10,$52  ; D26E
        .byte $10,$52,$10,$52,$10,$52,$10,$52,$10,$52,$EE,$51,$CC,$51,$AA,$51  ; D27E
        .byte $88,$51,$39,$51,$02,$00,$04,$18,$D0,$12,$41,$E9,$BF,$E9,$BF,$0B  ; D28E
        .byte $C4,$0B,$41,$0B,$3C,$0B,$3C,$EE,$C4,$EE,$C6,$EF,$3A,$EF,$3A,$0A  ; D29E
        .byte $C6,$0A,$FC,$E4,$FC,$F4,$04,$E4,$04,$F4,$FD,$F5,$03,$F5,$FE,$E8  ; D2AE
        .byte $FE,$EB,$02,$E8,$02,$EB,$FE,$EE,$FE,$F1,$02,$EE,$02,$F1,$80,$80  ; D2BE
        .byte $80,$80,$01,$03,$03,$02,$00,$0C,$00,$02,$0E,$80,$00,$0C,$80,$01  ; D2CE
        .byte $03,$04,$02,$04,$04,$02,$02,$04,$80,$02,$0E,$06,$80,$01,$04,$03  ; D2DE
        .byte $0A,$00,$08,$00,$00,$0C,$0A,$80,$00,$08,$80,$00,$03,$03,$0E,$0C  ; D2EE
        .byte $10,$0C,$0E,$10,$80,$0C,$12,$80,$04,$03,$05,$06,$10,$06,$0E,$0E  ; D2FE
        .byte $06,$80,$0E,$10,$16,$06,$80,$04,$05,$03,$12,$0A,$0A,$0C,$0C,$12  ; D30E
        .byte $14,$0A,$80,$0C,$0A,$80,$42,$03,$03,$18,$1C,$1A,$18,$18,$1A,$80  ; D31E
        .byte $1C,$1E,$80,$40,$03,$03,$1A,$1E,$20,$1A,$1A,$20,$80,$1E,$22,$80  ; D32E
        .byte $43,$03,$03,$24,$28,$26,$24,$24,$26,$80,$28,$2A,$80,$40,$03,$03  ; D33E
        .byte $2C,$30,$2E,$2C,$2C,$2E,$80,$30,$32,$80,$80,$80,$02,$00,$08,$1C  ; D34E
        .byte $98,$13,$3E,$E8,$CD,$EC,$CD,$0B,$D2,$0B,$3E,$0F,$39,$0E,$39,$EE  ; D35E
        .byte $D2,$F1,$D4,$F2,$38,$F0,$38,$0C,$D4,$0A,$FD,$E5,$FD,$F3,$03,$E4  ; D36E
        .byte $03,$F3,$FE,$F4,$03,$F4,$FE,$E8,$FE,$EB,$02,$E8,$02,$EB,$FE,$EE  ; D37E
        .byte $FE,$F1,$02,$EE,$02,$F1,$80,$80,$80,$80,$01,$04,$04,$02,$00,$0E  ; D38E
        .byte $00,$00,$02,$0E,$80,$00,$0C,$0E,$80,$01,$03,$04,$02,$06,$04,$02  ; D39E
        .byte $02,$04,$80,$02,$0E,$06,$80,$01,$04,$03,$0A,$00,$08,$00,$00,$0C  ; D3AE
        .byte $0A,$80,$00,$08,$80,$00,$04,$04,$0E,$0C,$10,$0C,$0C,$0E,$10,$80  ; D3BE
        .byte $0C,$12,$10,$80,$04,$03,$05,$06,$10,$06,$0E,$0E,$06,$80,$0E,$10  ; D3CE
        .byte $16,$06,$80,$04,$05,$03,$12,$0A,$0A,$0C,$0C,$12,$14,$0A,$80,$0C  ; D3DE
        .byte $0A,$80,$42,$04,$04,$18,$1C,$1A,$1C,$1C,$18,$1A,$80,$1C,$1E,$1A  ; D3EE
        .byte $80,$40  ; D3FE
D_D400:
        .byte $04,$03,$1A,$1E,$20,$1A,$1A,$20,$22,$80,$1E,$22,$80,$43  ; D400
D_D40E:
        .byte $03  ; D40E
D_D40F:
        .byte $03  ; D40F
D_D410:
        .byte $24  ; D410
D_D411:
        .byte $28  ; D411
D_D412:
        .byte $26  ; D412
D_D413:
        .byte $24  ; D413
D_D414:
        .byte $24,$26,$80,$28  ; D414
D_D418:
        .byte $2A,$80,$40,$03,$03,$2C,$30,$2E,$2C,$2C,$2E,$80,$30,$32,$80,$80  ; D418
        .byte $80,$02,$16,$08,$1E,$6B,$14,$46,$E4,$D1,$ED,$D1,$0A,$D5,$0B,$46  ; D428
        .byte $11,$40,$10,$40,$EB,$D5,$F1,$D8,$F3,$40,$ED,$D8,$09,$48,$E6,$48  ; D438
        .byte $10,$FC,$E4,$FC,$F5,$03,$E3,$03,$F5,$04,$E5,$04,$F6,$FD,$F6,$FD  ; D448
        .byte $E6,$FD,$EA,$02,$E5,$02,$EA,$FD,$EF,$FD,$F4,$02,$EE,$02,$F4,$80  ; D458
        .byte $80,$80,$80,$01,$04,$04,$02,$00,$0E,$00,$00,$02,$0E,$80,$00,$0C  ; D468
        .byte $0E,$80,$01,$05,$03,$0A,$00,$08,$00,$00,$0C,$0A,$08,$80,$00,$08  ; D478
        .byte $80,$01,$04,$04,$02,$06,$06,$02,$02,$04,$06,$80,$02,$0E,$06,$80  ; D488
        .byte $00,$04,$04,$0E,$0C,$10,$0C,$0C,$0E,$10,$80,$0C,$12,$10,$80,$04  ; D498
        .byte $03,$05,$06,$10,$06,$0E,$0E,$06,$80,$0E,$10,$14,$06,$80,$00,$03  ; D4A8
        .byte $05,$00,$16,$08,$00,$00,$08,$80,$00,$16,$18,$08,$80,$42,$04,$04  ; D4B8
        .byte $1A,$1E,$1C,$1E,$1E,$1A,$1C,$80,$1E,$20,$1C,$80,$40,$04,$04,$1E  ; D4C8
        .byte $22,$24,$1E,$1E,$20,$24,$80,$1E,$22,$24,$80,$40,$04,$04,$1C,$24  ; D4D8
        .byte $24,$1C,$20,$1C,$26,$80,$20,$24,$26,$80,$43,$05,$03,$28,$2C,$2A  ; D4E8
        .byte $2C,$2C,$28,$2A,$2E,$80,$2C,$2E,$80,$40,$05,$03,$30,$34,$32,$30  ; D4F8
        .byte $34,$30,$32,$36,$80,$34,$36,$80,$80,$80,$02,$16,$08,$1E,$6B,$14  ; D508
        .byte $4A,$E0,$D7,$EF,$D7,$0A,$D9,$0B,$4A,$13,$43,$11,$43,$E8,$D9,$F3  ; D518
        .byte $DA,$F4,$43,$EB,$DA,$0A,$4B,$E1,$4B,$12,$FC,$E5,$FC,$F6,$03,$E3  ; D528
        .byte $03,$F6,$04,$E6,$04,$F7,$FD,$F7,$FD,$E6,$FD,$EA,$02,$E4,$02,$EA  ; D538
        .byte $FD,$EF,$FD,$F4,$02,$EE,$02,$F4,$80,$80,$80,$80,$02,$16,$08,$1E  ; D548
        .byte $6B,$14,$50,$DC,$DD,$F0,$DD,$09,$DF,$0A,$50,$15,$46,$13,$46,$E6  ; D558
        .byte $DF,$F4,$E3,$F5,$46,$E8,$E3,$09,$51,$DD,$51,$14,$FC,$E5,$FC,$F7  ; D568
        .byte $03,$E3,$03,$F6,$04,$E6,$04,$F7,$FD,$F8,$FD,$E6,$FD,$EA,$02,$E4  ; D578
        .byte $02,$EA,$FD,$EF,$FD,$F4,$02,$EE,$02,$F4,$80,$80,$80,$80,$02,$16  ; D588
        .byte $08,$1E,$6B,$14,$55,$D6,$E1,$F1,$E1,$08,$E5,$08,$55,$18,$4A,$16  ; D598
        .byte $4A,$E3,$E5,$F5,$E6,$F6,$4A,$E5,$E6,$07,$59,$D9,$59,$17,$FC,$E5  ; D5A8
        .byte $FC,$F7,$03,$E3,$03,$F6,$04,$E6,$04,$F7,$FD,$F8,$FD,$E6,$FD,$EA  ; D5B8
        .byte $02,$E4,$02,$EA,$FD,$EF,$FD,$F4,$02,$EE,$02,$F4,$80,$80,$80,$80  ; D5C8
        .byte $02,$16,$08,$1E,$6B,$14,$5A,$D0,$E6,$F2,$E6,$08,$E8,$09,$5A,$1C  ; D5D8
        .byte $4A,$19,$4A,$DF,$E8,$F6,$E9,$F7,$4A,$E1,$E9,$08,$5E,$D2,$5E,$1A  ; D5E8
        .byte $FD,$E5,$FD,$F7,$02,$E3,$02,$F6,$04,$E6,$04,$F7,$FD,$F7,$FF,$E6  ; D5F8
        .byte $FF,$EA,$01,$E4,$01,$EA,$FF,$EF,$FF,$F4,$01,$EE,$01,$F4,$80,$80  ; D608
        .byte $80,$80,$92,$12,$5A,$13,$29,$14,$12,$15,$54,$15,$96,$15,$D8,$15  ; D618
        .byte $D8,$15,$D8,$15,$D8,$15,$D8,$15,$D8,$15,$D8,$15,$D8,$15,$D8,$15  ; D628
        .byte $D8,$15,$D8,$15,$D8,$15,$D8,$15,$D8,$15,$D8,$15,$D8,$15,$D8,$15  ; D638
        .byte $D8,$15,$D8,$55,$D8,$55,$D8,$55,$D8,$55,$D8,$55,$D8,$55,$D8,$55  ; D648
        .byte $D8,$55,$D8,$55,$D8,$55,$D8,$55,$D8,$55,$D8,$55,$D8,$55,$D8,$55  ; D658
        .byte $D8,$55,$D8,$55,$D8,$55,$D8,$55,$96,$55,$54,$55,$12,$55,$29,$54  ; D668
        .byte $5A,$53,$92,$92,$5A,$93,$29,$94,$12,$95,$54,$95,$96,$95,$D8,$95  ; D678
        .byte $D8,$95,$D8,$95,$D8,$95,$D8,$95,$D8,$95,$D8,$95,$D8,$95,$D8,$95  ; D688
        .byte $D8,$95,$D8,$95,$D8,$95,$D8,$95,$D8,$95,$D8,$95,$D8,$95,$D8,$95  ; D698
        .byte $D8,$95,$D8,$95,$D8,$D5,$D8,$D5,$D8,$D5,$D8,$D5,$D8,$D5,$D8,$D5  ; D6A8
        .byte $D8,$D5,$D8,$D5,$D8,$D5,$D8,$D5,$D8,$D5,$D8,$D5,$D8,$D5,$D8,$D5  ; D6B8
        .byte $D8,$D5,$D8,$D5,$D8,$D5,$D8,$D5,$96,$D5,$54,$D5,$12,$D5,$29,$D4  ; D6C8
        .byte $5A,$D3,$06,$44,$10,$00,$14,$17,$15,$ED,$F2,$ED,$F0,$FA,$E9,$00  ; D6D8
        .byte $E9,$14,$EC,$03,$EC,$09,$EC,$14,$EC,$17,$0E,$03,$0E,$09,$17,$14  ; D6E8
        .byte $17,$17,$80,$80,$17,$FA,$1D,$00,$1E,$14,$F7,$03,$F7,$09,$F0,$14  ; D6F8
        .byte $F0,$17,$1A,$03,$1A,$09,$1C,$14,$1C,$17,$80,$80,$00,$03,$03,$04  ; D708
        .byte $40,$40,$02,$02,$04,$80,$00,$40,$80,$02,$03,$03,$06,$42,$06,$04  ; D718
        .byte $04,$06,$80,$40,$42,$80,$04,$04,$03,$06,$44,$08,$06,$06,$08,$44  ; D728
        .byte $80,$42,$44,$80,$00,$05,$03,$0A,$46,$0C,$0A,$46,$0A,$0C,$48,$80  ; D738
        .byte $46,$48,$80,$00,$05,$03,$12,$4E,$14,$12,$4E,$12,$14,$50,$80,$4E  ; D748
        .byte $50,$80,$00,$05,$03,$0E,$4A,$10,$0E,$4A,$0E,$10,$4C,$80,$4A,$4C  ; D758
        .byte $80,$00,$05,$03,$16,$52,$18,$16,$52,$16,$18,$54,$80,$52,$54,$80  ; D768
        .byte $80,$80,$08,$00,$10,$00,$14,$17,$14,$ED,$F1,$ED,$EE,$FA,$E2,$00  ; D778
        .byte $E1,$13,$E4,$02,$E4,$09,$E6,$13,$E6,$17,$04,$02,$04,$09,$0D,$14  ; D788
        .byte $0D,$17,$80,$80,$14,$FA,$14,$00,$13,$14,$EE,$02,$EE,$09,$EC,$13  ; D798
        .byte $EC,$16,$11,$02,$11,$09,$11,$14,$11,$17,$80,$80,$08,$52,$22,$00  ; D7A8
        .byte $06,$18,$12,$ED,$F2,$ED,$ED,$FA,$DC,$00,$DB,$11,$DE,$01,$DE,$07  ; D7B8
        .byte $FB,$02,$FB,$08,$0D,$0B,$0C,$0E,$0C,$14,$0D,$18,$17,$04,$16,$06  ; D7C8
        .byte $16,$09,$E2,$12,$E3,$14,$E7,$12,$E7,$14,$80,$80,$10,$FA,$0A,$00  ; D7D8
        .byte $09,$14,$E6,$01,$E6,$07,$07,$02,$07,$09,$17,$F0,$17,$F9,$19,$FA  ; D7E8
        .byte $19,$05,$0F,$0E,$0F,$14,$18,$05,$18,$09,$17,$0C,$80,$80,$00,$05  ; D7F8
        .byte $03,$04,$00,$04,$00,$00,$02,$04,$40,$80,$00,$40,$80,$02,$05,$03  ; D808
        .byte $06,$40,$06,$04,$40,$04,$06,$42,$80,$40,$42,$80,$04,$04,$04,$08  ; D818
        .byte $42,$44,$06,$06,$08,$44,$80,$06,$42,$44,$80,$00,$05,$03,$0A,$46  ; D828
        .byte $0C,$0A,$46,$0A,$0C,$48,$80,$46,$48,$80,$00,$05,$03,$0E,$4A,$4C  ; D838
        .byte $0E,$4A,$0E,$10,$4C,$80,$4A,$4C,$80,$02,$03,$05,$40,$4E,$40,$00  ; D848
        .byte $00,$40,$80,$00,$4E,$50,$40,$80,$03,$05,$05,$44,$54,$44,$50,$50  ; D858
        .byte $40,$42,$44,$80,$50,$52,$54,$44,$80,$00,$05,$05,$14,$56,$18,$12  ; D868
        .byte $12,$14,$16,$18,$80,$12,$56,$58,$18,$80,$00,$05,$05,$1E,$5C,$5E  ; D878
        .byte $1A,$1A,$1C,$1E,$5E,$80,$1A,$5A,$5C,$5E,$80,$00,$05,$03,$20,$26  ; D888
        .byte $22,$20,$24,$20,$22,$26,$80,$24,$26,$80,$80,$80,$08,$52,$18,$00  ; D898
        .byte $06,$18,$10,$ED,$F2,$EE,$EC,$FA,$D8,$FF,$D6,$10,$D9,$01,$D9,$06  ; D8A8
        .byte $F2,$03,$F2,$09,$08,$0B,$05,$0F,$05,$14,$07,$17,$1A,$03,$18,$06  ; D8B8
        .byte $18,$09,$DD,$11,$DE,$13,$E1,$11,$E1,$13,$80,$80,$0D,$FA,$00,$01  ; D8C8
        .byte $FF,$14,$E0,$01,$E0,$07,$FD,$03,$FD,$0A,$19,$EF,$1A,$F9,$1D,$FB  ; D8D8
        .byte $1D,$04,$0A,$0F,$0A,$13,$1B,$05,$1B,$09,$1A,$0B,$80,$80,$08,$52  ; D8E8
        .byte $16,$13,$06,$18,$0E,$ED,$F2,$EE,$EB,$FA,$D5,$FE,$D4,$0E,$D7,$01  ; D8F8
        .byte $D7,$04,$EA,$02,$EA,$07,$01,$0C,$FE,$0F,$FE,$14,$01,$16,$1D,$03  ; D908
        .byte $1B,$06,$1B,$09,$DA,$0F,$DB,$11,$DE,$0F,$DE,$11,$80,$80,$09,$FA  ; D918
        .byte $F7,$00,$F5,$13,$DC,$01,$DC,$06,$F4,$02,$F4,$09,$1B,$F0,$1C,$F9  ; D928
        .byte $21,$FA,$21,$04,$03,$0E,$03,$13,$1F,$05,$1F,$08,$1D,$0B,$80,$80  ; D938
        .byte $08,$54,$18,$00,$06,$18,$0B,$ED,$F2,$EE,$EB,$FA,$D2,$FE,$D1,$0E  ; D948
        .byte $D4,$01,$D4,$04,$E2,$03,$E2,$07,$FB,$0C,$F8,$0F,$F8,$16,$FB,$17  ; D958
        .byte $20,$04,$1E,$06,$1E,$0B,$20,$FB,$20,$FD,$21,$FB,$21,$FD,$80,$80  ; D968
        .byte $06,$FA,$EC,$00,$EB,$14,$D6,$01,$D6,$05,$EA,$03,$EA,$09,$1D,$F0  ; D978
        .byte $1E,$F9,$24,$FA,$25,$05,$FD,$0D,$FD,$15,$22,$06,$22,$0A,$20,$0C  ; D988
        .byte $80,$80,$08,$54,$18,$00,$06,$18,$0A,$ED,$F4,$EE,$EB,$FA,$D0,$FD  ; D998
        .byte $CE,$0D,$D2,$00,$D2,$03,$DD,$01,$DD,$05,$F5,$0C,$F1,$0F,$F1,$15  ; D9A8
        .byte $F5,$17,$22,$04,$20,$07,$20,$0C,$22,$FB,$22,$FD,$23,$FB,$23,$FD  ; D9B8
        .byte $80,$80,$03,$FA,$E6,$FF,$E3,$13,$D4,$00,$D4,$04,$E2,$01,$E2,$07  ; D9C8
        .byte $1F,$EF,$20,$F9,$29,$FA,$29,$08,$F8,$0E,$F8,$15,$24,$06,$24,$0A  ; D9D8
        .byte $22,$0D,$80,$80,$08,$54,$18,$00,$06,$18,$07,$ED,$F5,$EF,$ED,$FA  ; D9E8
        .byte $D0,$FD,$CE,$0D,$CF,$00,$CF,$03,$D7,$02,$D7,$06,$EF,$0C,$EB,$0F  ; D9F8
        .byte $EB,$15,$EF,$17,$24,$05,$22,$07,$21,$0D,$22,$FC,$22,$FE,$23,$FC  ; DA08
        .byte $23,$FE,$80,$80,$FF,$FA,$DE,$FF,$DC,$12,$D1,$00,$D2,$04,$DC,$02  ; DA18
        .byte $DC,$07,$20,$EF,$22,$FA,$2D,$FB,$2D,$08,$F4,$0E,$F4,$14,$26,$07  ; DA28
        .byte $26,$0C,$24,$0E,$80,$80,$DA,$16,$7A,$17,$B4,$17,$A4,$18,$F6,$18  ; DA38
        .byte $48,$19,$9A,$19,$EC,$19,$EC,$19,$EC,$19,$EC,$19,$EC,$19,$EC,$19  ; DA48
        .byte $EC,$19,$EC,$19,$EC,$19,$EC,$19,$EC,$19,$EC,$19,$EC,$19,$EC,$19  ; DA58
        .byte $EC,$19,$EC,$19,$EC,$19,$EC,$19,$EC,$D9,$EC,$D9,$EC,$D9,$EC,$D9  ; DA68
        .byte $EC,$D9,$EC,$D9,$EC,$D9,$EC,$D9,$EC,$D9,$EC,$D9,$EC,$D9,$EC,$D9  ; DA78
        .byte $EC,$D9,$EC,$D9,$EC,$D9,$EC,$D9,$EC,$D9,$9A,$D9,$48,$D9,$F6,$D8  ; DA88
        .byte $A4,$D8,$B4,$D7,$7A,$D7,$10,$14,$0E,$0C,$C8,$1A,$F6,$FA,$F6,$08  ; DA98
D_DAA8:
        .byte $FA,$FA,$FA,$08,$0A,$FA,$0A,$08,$0E,$FA,$0E,$08,$F0,$FE,$F0,$00  ; DAA8
        .byte $10,$FE,$10,$00,$F0,$04,$F0,$06,$10,$04,$10,$06,$80,$80,$80,$80  ; DAB8
        .byte $03,$05,$03,$00,$04,$06,$04,$04,$00  ; DAC8
D_DAD1:
        .byte $02  ; DAD1
D_DAD2:
        .byte $06  ; DAD2
D_DAD3:
        .byte $80  ; DAD3
D_DAD4:
        .byte $04  ; DAD4
D_DAD5:
        .byte $06  ; DAD5
D_DAD6:
        .byte $80  ; DAD6
D_DAD7:
        .byte $03  ; DAD7
D_DAD8:
        .byte $05,$03,$0A,$0C,$0E,$0C,$0C,$08,$0A,$0E,$80,$0C,$0E,$80,$00,$05  ; DAD8
        .byte $03,$12,$14,$12,$14,$14,$10,$12,$16,$80,$14,$16,$80,$00,$05,$03  ; DAE8
        .byte $1A,$1C,$1A,$1C,$1C,$18,$1A,$1E  ; DAF8
D_DB00:
        .byte $80,$1C,$1E,$80,$80,$80,$10  ; DB00
D_DB07:
        .byte $14  ; DB07
D_DB08:
        .byte $0E,$0C,$C8,$1A,$F6,$FA  ; DB08
D_DB0E:
        .byte $F6  ; DB0E
D_DB0F:
        .byte $08,$FA,$FA,$FA,$08,$0A,$FA,$0A,$08,$0E,$FA,$0E,$08  ; DB0F
D_DB1C:
        .byte $F0  ; DB1C
D_DB1D:
        .byte $FE  ; DB1D
D_DB1E:
        .byte $F0,$00,$10  ; DB1E
D_DB21:
        .byte $FE  ; DB21
D_DB22:
        .byte $10  ; DB22
D_DB23:
        .byte $01  ; DB23
D_DB24:
        .byte $F0  ; DB24
D_DB25:
        .byte $04  ; DB25
D_DB26:
        .byte $F0  ; DB26
D_DB27:
        .byte $06,$10,$04,$10,$07,$80,$80  ; DB27
D_DB2E:
        .byte $80,$80,$10  ; DB2E
D_DB31:
        .byte $14,$0E,$0C,$C8,$1A,$F7,$FA  ; DB31
D_DB38:
        .byte $F7  ; DB38
D_DB39:
        .byte $08,$FA,$FA,$FA,$08,$0A,$FA,$0A,$08,$0D,$FA,$0D,$08,$F1,$FE,$F1  ; DB39
        .byte $00,$0F,$FD,$0F,$01,$F1,$05,$F1,$06,$0F,$04,$0F,$07  ; DB49
D_DB56:
        .byte $80,$80,$80  ; DB56
D_DB59:
        .byte $80,$10,$14,$0E,$0C  ; DB59
D_DB5E:
        .byte $C8  ; DB5E
D_DB5F:
        .byte $1A,$F8,$FA,$F8,$08,$FB,$FA,$FB,$08,$09,$FA,$09,$08,$0C,$FA,$0C  ; DB5F
        .byte $08,$F2  ; DB6F
D_DB71:
        .byte $FE  ; DB71
D_DB72:
        .byte $F2  ; DB72
D_DB73:
        .byte $00  ; DB73
D_DB74:
        .byte $0F  ; DB74
D_DB75:
        .byte $FD  ; DB75
D_DB76:
        .byte $0F  ; DB76
D_DB77:
        .byte $01,$F2,$05,$F2,$06,$0F,$04  ; DB77
D_DB7E:
        .byte $0F,$07  ; DB7E
D_DB80:
        .byte $80  ; DB80
D_DB81:
        .byte $80,$80,$80,$10,$14,$0E  ; DB81
D_DB87:
        .byte $0C  ; DB87
D_DB88:
        .byte $C8,$1A,$F9,$FA,$F9,$07,$FB,$FA,$FB,$07,$08,$F9  ; DB88
D_DB94:
        .byte $08  ; DB94
D_DB95:
        .byte $08  ; DB95
D_DB96:
        .byte $0B,$F9,$0B  ; DB96
D_DB99:
        .byte $08  ; DB99
D_DB9A:
        .byte $F2  ; DB9A
D_DB9B:
        .byte $FE  ; DB9B
D_DB9C:
        .byte $F2  ; DB9C
D_DB9D:
        .byte $00,$0F,$FD,$0F,$01,$F2,$05,$F2,$06,$0F,$04,$0F,$07,$80,$80,$80  ; DB9D
        .byte $80,$9E,$1A,$06,$1B,$30,$1B,$5A,$1B,$84,$1B,$84,$1B,$84,$1B  ; DBAD
D_DBBC:
        .byte $84  ; DBBC
D_DBBD:
        .byte $1B  ; DBBD
D_DBBE:
        .byte $84,$1B,$84,$1B,$84,$1B,$84,$1B,$84,$1B,$84,$1B,$84,$1B,$84,$1B  ; DBBE
        .byte $84,$1B,$84,$1B,$84,$1B,$84,$1B,$84,$1B,$84,$5B,$84,$5B,$84,$5B  ; DBCE
        .byte $84,$5B,$84,$5B,$84,$5B,$84,$5B,$84,$5B,$84,$5B,$84,$5B,$84,$5B  ; DBDE
        .byte $84,$5B,$84,$5B,$84,$5B,$84,$5B,$84,$5B,$84,$5B,$84,$5B,$84,$5B  ; DBEE
        .byte $84,$5B,$84,$5B,$84,$5B,$84,$5B,$84,$5B,$5A,$5B,$30,$5B,$06  ; DBFE
D_DC0D:
        .byte $5B,$12,$1C,$06,$16,$48,$1C,$FB,$CC,$ED,$D2,$EA,$D9,$EA,$09,$16  ; DC0D
        .byte $09,$16,$D9,$13,$D2,$05,$CC,$EA,$E8,$E2,$E1,$EA,$D0,$FB,$C9,$05  ; DC1D
        .byte $C9,$16,$D0,$1E,$E1,$16,$E8,$F7,$D7,$F7,$E1,$09,$D7,$09,$E1,$F7  ; DC2D
        .byte $F7,$F7,$09,$09,$F7,$09,$09,$80,$80,$80,$80,$02,$04,$05,$12,$02  ; DC3D
        .byte $10,$14,$14,$12,$10,$80,$14,$02,$04,$10,$80,$00,$04,$04,$14,$00  ; DC4D
        .byte $02,$16,$16,$14,$02,$80,$16,$00,$02,$80,$02,$03,$03,$16,$18,$00  ; DC5D
        .byte $16,$16,$00,$80,$18,$0E,$80,$00,$04,$04,$0E,$1A,$0C,$18,$18,$0E  ; DC6D
        .byte $0C,$80,$18,$1A,$0C,$80,$02,$04,$04,$0C,$1C,$1E,$1A,$1A,$0C,$1E  ; DC7D
        .byte $80,$1A,$1C,$1E,$80,$01,$05,$05,$04,$0A,$06,$00,$00,$02,$04,$06  ; DC8D
        .byte $80,$0E,$0C,$0A,$08,$80,$44,$03,$03,$22,$26,$22,$20,$20,$22,$80  ; DC9D
        .byte $24,$26,$80,$43,$03,$03,$2A,$2E,$2A,$28,$28,$2A,$80,$2C,$2E,$80  ; DCAD
        .byte $80,$80,$12,$1C,$06,$18,$FB,$1C,$F4,$D1,$E8,$D7,$E6,$E8,$E6,$08  ; DCBD
        .byte $0E,$08,$0E,$DD,$0C,$D7,$00,$D0,$E6,$E8,$DD,$E4,$E5,$D4,$F3,$CE  ; DCCD
        .byte $00,$CD,$0D,$D2,$13,$E3,$11,$F1,$F2,$DB,$F2,$E4,$04,$DA,$04,$E3  ; DCDD
        .byte $F2,$F9,$F2,$08,$04,$F9,$04,$08,$0E,$EB,$80,$80,$80,$80,$02,$04  ; DCED
        .byte $05,$12,$02  ; DCFD
D_DD00:
        .byte $10,$14  ; DD00
D_DD02:
        .byte $14,$12,$10,$80,$14,$02,$04,$10,$80,$00,$04,$04,$14,$00,$02,$16  ; DD02
        .byte $16,$14,$02,$80,$16,$00,$02,$80,$02,$04,$04,$16,$0E,$00,$18,$18  ; DD12
        .byte $16,$00,$80,$18,$0E,$00,$80,$00,$04,$04,$18,$1A,$0C,$18,$18,$0E  ; DD22
        .byte $0C,$80,$18,$1A,$0C,$80,$02,$04,$04,$1A,$1C,$1E,$1A,$1A,$30,$1E  ; DD32
        .byte $80,$1A,$1C,$1E,$80,$01,$06,$05,$06,$08,$06,$0E,$0E,$00,$02,$04  ; DD42
        .byte $06,$80,$0E,$0C,$0A,$08,$80,$43,$04,$04,$22,$24,$22,$24,$24,$20  ; DD52
        .byte $22,$80,$24,$26,$22,$80,$43,$03,$03,$2A,$2E,$2A,$28,$28,$2A,$80  ; DD62
        .byte $2C,$2E,$80,$80,$80,$10,$1C,$08,$16,$B3,$1D,$ED,$D2,$E4,$D9,$E2  ; DD72
        .byte $DE,$E2,$08,$08,$09,$08,$DB,$F8,$D1,$E2,$E9,$D9,$E4,$E2,$D6,$EB  ; DD82
        .byte $CD,$F8,$CD,$05,$D4,$0C,$E4,$16,$EF,$EB,$DB,$EB,$E4,$FD,$DA,$FD  ; DD92
        .byte $E3,$EC,$F9,$EC,$08,$FD,$F9,$FD,$09,$13,$EB,$13,$04,$80,$80,$80  ; DDA2
        .byte $80,$02,$04,$05,$10,$02,$0E,$12,$12,$10,$0E,$80,$12,$02,$04,$0E  ; DDB2
        .byte $80,$00,$04,$04,$12,$00,$02,$14,$14,$12,$02,$80,$14,$00,$02,$80  ; DDC2
        .byte $02,$04,$04,$14,$0C,$00,$16,$16,$14,$00,$80,$16,$0C,$00,$80,$00  ; DDD2
        .byte $04,$04,$16,$0A,$0A,$16,$16,$0C,$0A,$80,$16,$18,$0A,$80,$03,$03  ; DDE2
        .byte $05,$0A,$30,$08,$0A,$0A,$08,$80,$0A,$2E,$30,$08,$80,$02,$04,$03  ; DDF2
        .byte $18,$1C,$1C,$18,$18,$1A,$1C,$80,$18,$1C,$80,$01,$07,$04,$06,$0A  ; DE02
        .byte $08,$0C,$0C,$00,$02,$04,$06,$08,$80,$0C,$0A,$08,$80,$43,$04,$04  ; DE12
        .byte $20,$24,$20,$22,$22,$1E,$20,$80,$22,$24,$20,$80,$43,$04,$03,$28  ; DE22
        .byte $2A,$2C,$2A,$26,$28,$2C,$80,$2A,$2C,$80,$80,$80,$12,$1E,$0A,$18  ; DE32
        .byte $7E,$1E,$F3,$D1,$EA,$D2,$E0,$D9,$DE,$DF,$DE,$08,$00,$09,$00,$DE  ; DE42
        .byte $FD,$D5,$DE,$E8,$D5,$E6,$DD,$D6,$E5,$CF,$F0,$CD,$FD,$D3,$16,$E6  ; DE52
        .byte $1B,$EF,$03,$E2,$17,$ED,$17,$06,$E7,$DC,$E7,$E4,$F7,$DA,$F7,$E3  ; DE62
        .byte $E7,$FA,$E7,$08,$F7,$F9,$F7,$09,$80,$80,$80,$80,$02,$04,$04,$12  ; DE72
        .byte $04,$10,$14,$14,$12,$10,$80,$14,$04,$10,$80,$00,$04,$04,$14,$02  ; DE82
        .byte $04,$16,$16,$14,$04,$80,$16,$02,$04,$80,$00,$04,$04,$16,$00,$02  ; DE92
        .byte $18,$18,$16,$02,$80,$18,$00,$02,$80,$00,$04,$04,$18,$1A,$0E,$18  ; DEA2
        .byte $18,$00,$0E,$80,$18,$1A,$0E,$80,$03,$03,$05,$0C,$24,$0A,$0C,$0C  ; DEB2
        .byte $0A,$80,$0C,$22,$24,$0A,$80,$02,$05,$04,$0E,$1E,$1E,$1A,$1A,$0E  ; DEC2
        .byte $20,$1E,$80,$1A,$1C,$1E,$80,$01,$07,$05,$08,$0A,$0A,$00,$00,$02  ; DED2
        .byte $04,$06,$08,$0A,$80,$00,$0E,$0C,$0A,$80,$43,$04,$04,$28,$2A,$28  ; DEE2
        .byte $2A,$2A,$26,$28,$80,$2A,$2C,$28,$80,$43,$05,$03,$30,$32,$30,$32  ; DEF2
        .byte $32,$2E,$30,$34,$80,$32,$34,$80,$80,$80,$12,$1E,$0A,$18,$7E,$1E  ; DF02
        .byte $ED,$D1,$E5,$D3,$DD,$DA,$DB,$DF,$DB,$08,$FB,$09,$FB,$E2,$F5,$D3  ; DF12
        .byte $DB,$E8,$D2,$E7,$D8,$D9,$E0,$D1,$EA,$CF,$F5,$D3,$1B,$E6,$1E,$F0  ; DF22
        .byte $FC,$E2,$19,$ED,$19,$06,$E3,$DD,$E3,$E5,$F2,$DA,$F2,$E3,$E3,$FA  ; DF32
        .byte $E3,$08,$F1,$F9,$F1,$09,$80,$80,$80,$80,$12,$1E,$0A,$18,$7E,$1E  ; DF42
        .byte $E7,$D0,$E0,$D3,$D9,$DB,$D8,$DD,$D8,$08,$F3,$09,$F3,$E1,$ED,$D1  ; DF52
        .byte $D8,$E8,$D0,$E8,$D2,$D9,$DA,$D0,$E2,$CD,$ED,$D1,$1E,$E4,$23,$ED  ; DF62
        .byte $F0,$E0,$1F,$EB,$1F,$06,$DE,$DC,$DE,$E6,$EA,$D9,$EA,$E2,$DF,$FA  ; DF72
        .byte $DF,$08,$EA,$F9,$EA,$09,$80,$80,$80,$80,$10,$1E,$0A,$16,$CA,$1F  ; DF82
        .byte $E2,$D0,$DD,$D2,$D6,$DA,$D5,$DF,$D5,$08,$EB,$0A,$EB,$E0,$D5,$E9  ; DF92
        .byte $CD,$E8,$D1,$D9,$D5,$D1,$DD,$CD,$23,$E2,$23,$E2,$E8,$DF,$28,$ED  ; DFA2
        .byte $23,$EC,$23,$06,$DA,$DC,$E5,$D9,$DA,$E5,$E5,$E3,$DA,$FA,$DA,$08  ; DFB2
        .byte $E5,$F9,$E5,$0A,$80,$80,$80,$80,$02,$04,$05,$10,$04,$0E,$12,$12  ; DFC2
        .byte $10,$0E,$80,$12,$04,$06,$0E,$80,$00,$04,$04,$12,$02,$04,$14,$14  ; DFD2
        .byte $12,$04,$80,$14,$02,$04,$80,$02,$04,$04,$14,$00,$02,$16,$16,$14  ; DFE2
        .byte $02,$80,$16,$00,$02,$80,$00,$04,$04,$16,$1A,$1A,$16,$16,$00,$1A  ; DFF2
        .byte $80,$16,$18,$1A,$80,$01,$07,$04,$06,$0C,$0A,$00,$00,$02,$04,$06  ; E002
        .byte $08,$0A,$80,$00,$0C,$0A,$80,$03,$03,$05,$0C,$22,$0A,$0C,$0C,$0A  ; E012
        .byte $80,$0C,$20,$22,$0A,$80,$02,$04,$04,$00,$1E,$1E,$00,$00,$1C,$1E  ; E022
        .byte $80,$00,$1A,$1E,$80,$43,$04,$04,$28,$26,$28,$26,$26,$24,$28,$80  ; E032
        .byte $26,$2A,$28,$80,$43,$05,$03,$2E,$32,$32,$30,$30,$2C,$2E,$32,$80  ; E042
        .byte $30,$32,$80,$80,$80,$10,$1E,$0A,$16,$CA,$1F,$DD,$D1,$D8,$D2,$D3  ; E052
        .byte $DA,$D3,$DA,$D3,$08,$E5,$0A,$E5,$E0,$D3,$E8,$CA,$E8,$D0,$D9,$D2  ; E062
        .byte $D2,$D8,$CE,$23,$DE,$27,$DF,$E0,$DF,$2B,$EB,$26,$EB,$26,$07,$D7  ; E072
        .byte $DD,$E0,$D9,$D7,$E5,$E0,$E4,$D8,$FA,$D7,$08,$E0,$F9,$E0,$0A,$80  ; E082
        .byte $80,$80,$80,$0E,$08,$06,$14,$D5,$20,$D6,$E2,$D6,$07,$DA,$E2,$DA  ; E092
        .byte $09,$2E,$E8,$2B,$07,$D6,$EB,$D0,$EA,$D1,$DD,$D1,$D5,$D2,$D3,$D2  ; E0A2
        .byte $D5,$D4,$D6,$D5,$DD,$D4,$E2,$27,$DB,$29,$DD,$D7,$08,$D7,$DC,$D9  ; E0B2
        .byte $F8,$D9,$09,$D7,$E2,$D7,$E8,$D9,$E8,$D9,$E2,$D6,$E2,$2B,$E8,$80  ; E0C2
        .byte $80,$80,$80,$02,$04,$05,$0E,$32,$0C,$10,$10,$0E,$0C,$80,$10,$1A  ; E0D2
        .byte $32,$0C,$80,$00,$04,$04,$10,$1A,$3B,$12,$12,$10,$1A,$80,$12,$18  ; E0E2
        .byte $1A,$80,$02,$03,$03,$12,$16,$16,$14,$14,$12,$80,$14,$18,$80,$01  ; E0F2
        .byte $04,$04,$14,$20,$20,$14,$14,$16,$20,$80,$14,$1E,$20,$80,$02,$04  ; E102
        .byte $03,$02,$06,$06,$32,$32,$02,$06,$80,$04,$06,$80,$43,$03,$03,$2C  ; E112
        .byte $2E,$2E,$2A,$2A,$2C,$80,$30,$2E,$80,$02,$04,$04,$1C,$08,$08,$16  ; E122
        .byte $16,$1C,$08,$80,$16,$20,$08,$80,$03,$03,$05,$06,$0A,$0A,$04,$04  ; E132
        .byte $06,$80,$04,$34,$0A,$06,$80,$80,$80,$0E,$10,$02,$16,$6F,$21,$D9  ; E142
        .byte $E4,$D9,$08,$2B,$E5,$2B,$07,$D4,$E4,$D5,$EC,$D9,$EC,$D1,$E4,$30  ; E152
        .byte $E8,$D2,$D7,$2E,$DE,$D2,$D5,$28,$DB,$80,$80,$80,$80,$02,$04,$04  ; E162
        .byte $08,$0C,$0A,$08,$08,$0A,$0C,$80,$08,$00,$0C,$80,$03,$03,$05,$02  ; E172
        .byte $06,$02,$00,$00,$02,$80,$00,$04,$06,$02,$80,$01,$04,$04,$16,$14  ; E182
        .byte $14,$16,$16,$12,$14,$80,$16,$18,$14,$80,$02,$04,$04,$0E,$10,$10  ; E192
        .byte $12,$12,$0E,$10,$80,$12,$14,$10,$80,$80,$80,$0E,$10,$02,$16,$7E  ; E1A2
        .byte $21,$D8,$E6,$D8,$08,$29,$E8,$29,$07,$D4,$E4,$D5,$EC,$D9,$EC,$D0  ; E1B2
        .byte $E6,$30,$E8,$D2,$DA,$2E,$DD,$D5,$D8,$28,$DB,$80,$80,$80,$80,$0A  ; E1C2
        .byte $0E,$02,$10,$EF,$21,$D8,$E8,$D8,$08,$28,$E8,$28,$08,$D2,$DD,$D0  ; E1D2
        .byte $E8,$2E,$DD,$30,$E8,$D7,$DB,$29,$DB,$80,$80,$80,$80,$03,$03,$03  ; E1E2
        .byte $02,$06,$02,$00,$00,$02,$80,$04,$06,$80,$02,$03,$03,$0A,$0E,$0A  ; E1F2
        .byte $08,$08,$0A,$80,$0C,$0E,$80,$01,$03,$03,$08,$0C,$08,$10,$10,$08  ; E202
        .byte $80,$12,$0C,$80,$80,$80,$0E,$1C,$BF,$1C,$77,$1D,$3E,$1E,$0C,$1F  ; E212
        .byte $4C,$1F,$8C,$1F,$57,$20,$95,$20,$4B,$21,$AD,$21,$AD,$21,$AD,$21  ; E222
        .byte $AD,$E1,$AD,$E1,$4B,$E1,$95,$E0,$57,$E0,$8C,$DF,$4C,$DF,$0C,$DF  ; E232
        .byte $3E,$DE,$77,$DD,$BF,$DC,$0E,$DC,$BF,$DC,$77,$DD,$3E,$DE,$0C,$DF  ; E242
        .byte $4C,$DF,$8C,$DF,$57,$E0,$95,$E0,$4B,$E1,$AD,$E1,$AD,$E1,$AD,$61  ; E252
        .byte $AD,$61,$AD,$61,$4B,$61,$95,$60,$57,$60,$8C,$5F,$4C,$5F,$0C,$5F  ; E262
        .byte $3E,$5E,$77,$5D,$BF,$5C,$02,$06,$0E,$16,$C0,$22,$AA,$AE,$92,$CC  ; E272
        .byte $56,$AE,$6E,$CC,$00,$9A,$D6,$C8,$2A,$C8,$D6,$1E,$2A,$1E,$F8,$96  ; E282
        .byte $F8,$A4,$08,$96,$08,$A4,$92,$1A,$2A,$1A,$D4,$1A,$EC,$DE,$EC,$1E  ; E292
        .byte $14,$DE,$14,$1E,$A0,$E8,$A0,$0C,$D0,$E8,$D0,$0C,$2E,$E8,$2E,$0C  ; E2A2
        .byte $5E,$E8,$5E,$0C,$6E,$1A,$D4,$CC,$2A,$CC,$80,$80,$80,$80,$02,$03  ; E2B2
        .byte $03,$02,$06,$02,$00,$00,$02,$80,$04,$06,$80,$01,$03,$03,$1A,$1E  ; E2C2
        .byte $1E,$02,$02,$1A,$80,$3A,$1E,$80,$01,$03,$03,$1C,$38,$38,$06,$3C  ; E2D2
        .byte $1C,$80,$06,$38,$80,$00,$03,$03,$14,$18,$18,$16,$12,$14,$80,$16  ; E2E2
        .byte $18,$80,$03,$03,$03,$0A,$0C,$0C,$08,$08,$0A,$80,$08,$0C,$80,$00  ; E2F2
        .byte $03,$03,$0E,$10,$10,$0C,$0A,$0E,$80,$0C,$10,$80,$03,$03,$03,$22  ; E302
        .byte $26,$26,$24,$20,$22,$80,$24,$26,$80,$03,$03,$03,$2A,$2E,$2E,$2C  ; E312
        .byte $28,$2A,$80,$2C,$2E,$80,$03,$03,$03,$32,$36,$36,$34,$30,$32,$80  ; E322
        .byte $34,$36,$80,$80,$80,$02,$12,$20,$26,$87,$23,$B0,$B2,$90,$D0,$E0  ; E332
        .byte $B0,$C8,$CE,$90,$18,$C8,$18,$06,$AE,$1C,$CC,$58,$AC,$6A,$CA,$6A  ; E342
        .byte $1C,$1C,$1A,$F0,$9A,$C8,$C8,$1C,$C6,$C8,$1E,$1C,$1E,$F6,$98,$F6  ; E352
        .byte $9E,$08,$96,$08,$AE,$0A,$9A,$0A,$AE,$DC,$DE,$DC,$1E,$04,$DE,$04  ; E362
        .byte $1E,$9C,$E8,$9C,$0C,$C8,$E8,$C8,$0C,$2A,$E8,$80,$80,$2A,$0C,$5C  ; E372
        .byte $E8,$5C,$0C,$80,$80,$02,$04,$04,$02,$04,$02,$04,$04,$00,$02,$80  ; E382
        .byte $04,$06,$02,$80,$02,$04,$04,$0C,$12,$0E,$10,$10,$0C,$0E,$80,$10  ; E392
        .byte $12,$0E,$80,$01,$04,$03,$08,$06,$08,$06,$06,$02,$08,$80,$06,$0A  ; E3A2
        .byte $80,$01,$05,$03,$16,$14,$14,$12,$12,$0E,$16,$14,$80,$12,$14,$80  ; E3B2
        .byte $00,$05,$03,$1E,$1C,$20,$1C,$1C,$1A,$1E,$20,$80,$1C,$20,$80,$03  ; E3C2
        .byte $04,$03,$30,$34,$34,$32,$2E,$30,$34,$80,$32,$34,$80,$03,$03,$03  ; E3D2
        .byte $38,$3C,$3C,$3A,$36,$38,$80,$3A,$3C,$80,$03,$03,$03,$40,$44,$44  ; E3E2
        .byte $42,$3E,$40,$80,$42,$44,$80,$00,$05,$03,$22,$26,$28,$26,$26,$22  ; E3F2
        .byte $24,$28,$80,$26,$28,$80,$02,$03,$05,$26,$2A,$28,$26,$26,$28,$80  ; E402
        .byte $26,$2A,$2C,$28,$80,$03,$03,$04,$1A,$1C,$1A,$18,$18,$1A,$80,$18  ; E412
        .byte $1C,$1A,$80,$80,$80,$02,$14,$20,$24,$75,$24,$B4,$B6,$90,$D2,$D0  ; E422
        .byte $B2,$BE,$D0,$90,$16,$BE,$18,$F6,$B2,$0A,$C6,$16,$CC,$5C,$A8,$60  ; E432
        .byte $C8,$60,$1E,$16,$1A,$E6,$9C,$BE,$CA,$BE,$1C,$0A,$1E,$F6,$98,$06  ; E442
        .byte $96,$06,$B2,$0A,$9A,$0A,$B0,$D0,$DE,$D0,$1C,$F4,$DE,$F4,$1E,$9C  ; E452
        .byte $EA,$9C,$0A,$BE,$EA,$BE,$0C,$20,$E8,$20,$0C,$80,$80,$50,$E8,$50  ; E462
        .byte $0C,$80,$80,$02,$04,$04,$02,$04,$06,$00,$04,$00,$02,$80,$04,$06  ; E472
        .byte $02,$80,$02,$04,$04,$0C,$14,$10,$12,$12,$0C,$10,$80,$12,$14,$10  ; E482
        .byte $80,$01,$05,$03,$08,$06,$0A,$06,$06,$02,$08,$0A,$80,$06,$0A,$80  ; E492
        .byte $01,$05,$03,$18,$16,$16,$14,$14,$10,$18,$16,$80,$14,$16,$80,$00  ; E4A2
        .byte $05,$03,$1E,$20,$20,$0E,$0E,$1C,$1E,$20,$80,$0E,$20,$80,$03,$05  ; E4B2
        .byte $03,$2E,$32,$32,$30,$30,$2C,$2E,$32,$80,$30,$32,$80,$03,$05,$03  ; E4C2
        .byte $36,$3A,$3A,$38,$38,$34,$36,$3A,$80,$38,$3A,$80,$03,$04,$03,$3E  ; E4D2
        .byte $42,$42,$40,$40,$3C,$3E,$80,$40,$42,$80,$00,$04,$03,$22,$24,$26  ; E4E2
        .byte $24,$24,$22,$0C,$80,$24,$26,$80,$02,$03,$05,$26,$2A,$26,$24,$24  ; E4F2
        .byte $26,$80,$24,$28,$2A,$26,$80,$03,$03,$04,$1C,$0E,$1C,$1A,$1A,$1C  ; E502
        .byte $80,$1A,$0E,$1C,$80,$02,$03,$05,$20,$18,$20,$0E,$0E,$20,$80,$0E  ; E512
        .byte $10,$18,$20,$80,$80,$80,$02,$22,$14,$2A,$84,$25,$BA,$B8,$94,$D6  ; E522
        .byte $C4,$B8,$B4,$D2,$94,$14,$B4,$18,$D4,$9C,$B4,$CC,$FA,$C6,$B4,$1A  ; E532
        .byte $FA,$1E,$08,$CC,$08,$1A,$FA,$B4,$5C,$A2,$56,$C4,$56,$1E,$5C,$D6  ; E542
        .byte $5C,$12,$F6,$9A,$F6,$B0,$06,$96,$06,$B2,$0A,$AC,$C4,$DE,$C4,$1C  ; E552
        .byte $E6,$DE,$E6,$1E,$9C,$EC,$9C,$0A,$B4,$EA,$B4,$0A,$80,$80,$16,$E8  ; E562
        .byte $16,$0C,$46,$E6,$46,$0E,$58,$EC,$58,$06,$5C,$F0,$5C,$04,$0A,$9A  ; E572
        .byte $80,$80,$02,$04,$04,$02,$04,$06,$00,$04,$00,$02,$80,$04,$06,$02  ; E582
        .byte $80,$02,$04,$04,$1A,$1C,$16,$1C,$1C,$1A,$16,$80,$1C,$1E,$16,$80  ; E592
        .byte $01,$05,$03,$08,$0A,$0A,$06,$06,$02,$08,$0A,$80,$06,$0A,$80,$01  ; E5A2
        .byte $05,$03,$18,$20,$20,$1E,$1E,$16,$18,$20,$80,$1E,$20,$80,$00,$05  ; E5B2
        .byte $03,$12,$14,$14,$10,$10,$0E,$12,$14,$80,$10,$14,$80,$03,$05,$04  ; E5C2
        .byte $32,$34,$36,$34,$34,$30,$32,$36,$80,$34,$36,$32,$80,$03,$04,$03  ; E5D2
        .byte $3A,$3E,$3E,$3C,$3C,$38,$3A,$80,$3C,$3E,$80,$03,$05,$03,$42,$46  ; E5E2
        .byte $46,$44,$44,$40,$42,$46,$80,$44,$46,$80,$00,$04,$04,$28,$2C,$2C  ; E5F2
        .byte $2A,$2A,$26,$28,$80,$2A,$2C,$1A,$80,$02,$03,$05,$2C,$2E,$2C,$2A  ; E602
        .byte $2A,$2C,$80,$2A,$50,$2E,$2C,$80,$03,$03,$04,$0E,$10,$0E,$0C,$0C  ; E612
        .byte $0E,$80,$0C,$10,$0E,$80,$02,$03,$05,$14,$18,$14,$10,$10,$14,$80  ; E622
        .byte $10,$16,$18,$14,$80,$05,$04,$05,$20,$22,$20,$1C,$1C,$1E,$20,$80  ; E632
        .byte $1C,$22,$24,$20,$80,$03,$04,$04,$4A,$4E,$4E,$48,$48,$4A,$4E,$80  ; E642
        .byte $48,$4C,$4E,$80,$01,$04,$04,$0C,$16,$16,$0C,$0C,$10,$16,$80,$0C  ; E652
        .byte $1A,$16,$80,$80,$80,$02,$22,$14,$2A,$84,$25,$B6,$CA,$9A,$D8,$B6  ; E662
        .byte $CA,$B0,$D6,$96,$14,$B0,$16,$CA,$9E,$B0,$CE,$EA,$C4,$B0,$1A,$EA  ; E672
        .byte $20,$FC,$CC,$FC,$1C,$FA,$B4,$5C,$9E,$48,$C4,$48,$20,$68,$DA,$68  ; E682
        .byte $14,$F6,$98,$F6,$B2,$04,$96,$04,$B0,$08,$AC,$BA,$E0,$BA,$1A,$D6  ; E692
        .byte $DE,$D6,$1E,$A0,$EC,$A0,$0A,$B0,$EC,$B0,$0A,$80,$80,$08,$E8,$08  ; E6A2
        .byte $0C,$3A,$E6,$3A,$0E,$52,$EC,$52,$06,$60,$EE,$60,$04,$08,$9A,$80  ; E6B2
        .byte $80,$02,$22,$14,$2A,$84,$25,$B4,$C4,$9A,$D6,$B4,$C4,$AA,$D4,$9A  ; E6C2
        .byte $10,$AA,$14,$C0,$A0,$AA,$D0,$DA,$C4,$AA,$18,$DA,$1E,$F0,$CA,$F0  ; E6D2
        .byte $1C,$F6,$B4,$56,$98,$38,$BE,$38,$22,$6C,$DA,$6C,$14,$F6,$98,$F6  ; E6E2
        .byte $B4,$02,$92,$02,$AC,$08,$A8,$B0,$E0,$B0,$18,$C8,$DE,$C8,$1C,$A0  ; E6F2
        .byte $EC,$A0,$08,$AA,$EA,$AA,$0A,$80,$80,$FA,$E8,$FA,$0C,$2C,$E4,$2C  ; E702
        .byte $10,$4C,$EC,$4C,$06,$60,$EE,$60,$04,$08,$98,$80,$80,$78,$22,$37  ; E712
        .byte $23,$27,$24,$28,$25,$67,$26,$C3,$26,$C3,$26,$C3,$26,$C3,$26,$C3  ; E722
        .byte $26,$C3,$26,$C3,$26,$C3,$26,$C3,$66,$C3,$66,$C3,$66,$C3,$66,$C3  ; E732
        .byte $66,$C3,$66,$C3,$66,$67,$66,$28,$65,$27,$64,$37,$63,$78,$62,$37  ; E742
        .byte $63,$27,$64,$28,$65,$67,$66,$C3,$66,$C3,$66,$C3,$66,$C3,$66,$C3  ; E752
        .byte $66,$C3,$66,$C3,$66,$C3,$66,$C3,$66,$C3,$66,$C3,$66,$C3,$66,$C3  ; E762
        .byte $66,$C3,$66,$C3,$66,$67,$66,$28,$65,$27,$64,$37,$63,$08,$2C,$08  ; E772
        .byte $22,$C3,$27,$00,$00,$00,$00,$00,$00,$00,$00,$CE,$03,$00,$03,$D4  ; E782
        .byte $F9,$00,$F9,$D8,$ED,$00,$ED,$DE,$DE,$FA,$DE,$E2,$CF,$F6,$CF,$E6  ; E792
        .byte $AF,$EE,$AF,$E6,$9C,$20,$9C,$2C,$AB,$EE,$AB,$F4,$C0,$34,$C0,$38  ; E7A2
        .byte $DE,$FC,$FA,$38,$FA,$FC,$04,$32,$04,$F4,$BE,$E4,$BE,$80,$80,$80  ; E7B2
        .byte $80,$05,$03,$03,$08,$0A,$08,$0C,$0C,$08,$80,$0E,$0A,$80,$00,$03  ; E7C2
        .byte $03,$0C,$0E,$0E,$12,$10,$0C,$80,$12,$0E,$80,$05,$03,$03,$10,$16  ; E7D2
        .byte $10,$16,$14,$10,$80,$16,$12,$80,$00,$03,$03,$14,$16,$14,$18,$18  ; E7E2
        .byte $14,$80,$1A,$16,$80,$05,$03,$03,$18,$36,$18,$36,$38,$18,$80,$36  ; E7F2
        .byte $1A,$80,$00,$03,$03,$38,$1E,$38,$1E,$1C,$38,$80,$1E,$36,$80,$05  ; E802
        .byte $03,$03,$1C,$1E,$1C,$20,$20,$1C,$80,$20,$1E,$80,$03,$03,$03,$20  ; E812
        .byte $24,$24,$20,$20,$26,$80,$22,$24,$80,$05,$03,$03,$1E,$2A,$2A,$1E  ; E822
        .byte $26,$28,$80,$24,$2A,$80,$03,$03,$03,$28,$2C,$2C,$28,$28,$16,$80  ; E832
        .byte $2A,$2C,$80,$05,$03,$03,$16,$30,$30,$16,$16,$2E,$80,$2C,$30,$80  ; E842
        .byte $03,$03,$03,$2E,$30,$04,$2E,$2E,$32,$80,$30,$34,$80,$80,$80,$7F  ; E852
        .byte $27,$7F,$27,$7F,$27,$7F,$27,$7F,$27,$7F,$27,$7F,$27,$7F,$27,$7F  ; E862
        .byte $27,$7F,$27,$7F,$27,$7F,$27,$7F,$27,$7F,$27,$7F,$27,$7F,$27,$7F  ; E872
        .byte $27,$7F,$27,$7F,$27,$7F,$27,$7F,$27,$7F,$27,$7F,$27,$7F,$27,$7F  ; E882
        .byte $27,$7F,$27,$7F,$27,$7F,$27,$7F,$27,$7F,$27,$7F,$27,$7F,$27,$7F  ; E892
        .byte $27,$7F,$27,$7F,$27,$7F,$27,$7F,$27,$7F,$27,$7F,$27,$7F,$27,$7F  ; E8A2
        .byte $27,$7F,$27,$7F,$27,$7F,$27,$7F,$27,$7F,$27,$7F,$27,$7F,$27,$08  ; E8B2
        .byte $06,$32,$04,$05,$29,$F1,$92,$48,$92,$F1,$86,$52,$86,$CE,$03,$2C  ; E8C2
        .byte $03,$D4,$F9,$28,$F9,$D8,$ED,$2A,$ED,$DE,$DE,$2C,$DE,$E2,$CF,$30  ; E8D2
        .byte $CF,$F0,$AF,$38,$AF,$FC,$9C,$40,$9C,$40,$A1,$F5,$A1,$F4,$C0,$34  ; E8E2
        .byte $C0,$38,$DE,$FC,$FA,$38,$FA,$FC,$04,$32,$04,$34,$BE,$E8,$BE,$80  ; E8F2
        .byte $80,$80,$80,$05,$03,$03,$08,$0A,$08,$0C,$0C,$08,$80,$0E,$0A,$80  ; E902
        .byte $00,$03,$03,$0C,$12,$0C,$10,$10,$0C,$80,$12,$0E,$80,$05,$03,$03  ; E912
        .byte $10,$16,$10,$14,$14,$10,$80,$16,$12,$80,$00,$03,$03,$14,$1A,$14  ; E922
        .byte $18,$18,$14,$80,$1A,$16,$80,$05,$03,$03,$18,$36,$18,$36,$38,$18  ; E932
        .byte $80,$36,$1A,$80,$00,$03,$03,$38,$1E,$38,$1E,$1C,$38,$80,$1E,$36  ; E942
        .byte $80,$05,$03,$03,$1C,$24,$1C,$24,$26,$1C,$80,$24,$1E,$80,$00,$03  ; E952
        .byte $03,$26,$02,$24,$00,$00,$26,$80,$02,$24,$80,$05,$03,$03,$00,$06  ; E962
        .byte $00,$04,$04,$00,$80,$06,$02,$80,$80,$80,$C1,$28,$C1,$28,$C1,$28  ; E972
        .byte $C1,$28,$C1,$28,$C1,$28,$C1,$28,$C1,$28,$C1,$28,$C1,$28,$C1,$28  ; E982
        .byte $C1,$28,$C1,$28,$C1,$28,$C1,$28,$C1,$28,$C1,$28,$C1,$28,$C1,$28  ; E992
        .byte $C1,$28,$C1,$28,$C1,$28,$C1,$28,$C1,$28,$C1,$28,$C1,$28,$C1,$28  ; E9A2
        .byte $C1,$28,$C1,$28,$C1,$28,$C1,$28,$C1,$28,$C1,$28,$C1,$28,$C1,$28  ; E9B2
        .byte $C1,$28,$C1,$28,$C1,$28,$C1,$28,$C1,$28,$C1,$28,$C1,$28,$C1,$28  ; E9C2
        .byte $C1,$28,$C1,$28,$C1,$28,$C1,$28,$C1,$28,$02,$0A,$10,$0A,$FA,$29  ; E9D2
        .byte $FB,$C4,$FB,$C8,$FC,$D1,$FE,$DE,$05,$C4,$05,$C8,$04,$D1,$02,$DE  ; E9E2
        .byte $FE,$0F,$02,$0F,$80,$80,$80,$80,$02,$03,$03,$02,$0A,$02,$08,$00  ; E9F2
        .byte $02,$80,$08,$0A,$80,$00,$03,$03,$02,$0A,$04,$02,$02,$04,$80,$0A  ; EA02
        .byte $0C,$80,$02,$03,$03,$04,$0C,$06,$04,$04,$06,$80,$0C,$0E,$80,$05  ; EA12
        .byte $03,$03,$10,$12,$10,$06,$06,$10,$80,$0E,$12,$80,$80,$80,$02,$0C  ; EA22
        .byte $10,$08,$4E,$2A,$F6,$C4,$F6,$C9,$FB,$D2,$FE,$DF,$03,$C3,$03,$C7  ; EA32
        .byte $04,$D1,$02,$DF,$FE,$0F,$02,$0F,$80,$80,$80,$80,$02,$04,$04,$02  ; EA42
        .byte $08,$02,$08,$08,$00,$02,$80,$08,$0A,$02,$80,$00,$04,$04,$02,$0A  ; EA52
        .byte $04,$0A,$0A,$02,$04,$80,$0A,$0C,$04,$80,$02,$04,$03,$04,$0C,$06  ; EA62
        .byte $0C,$0C,$04,$06,$80,$0C,$0E,$80,$05,$03,$03,$10,$12,$10,$06,$06  ; EA72
        .byte $10,$80,$0E,$12,$80  ; EA82
D_EA87:
        .byte $80,$80,$02,$16,$10  ; EA87
        php                             ; EA8C
        .byte $A9  ; EA8D
        rol a                           ; EA8E
        .byte $F4  ; EA8F
        cmp $F4                         ; EA90
        .byte $C9  ; EA92
        sed                             ; EA93
        .byte $D2,$FE,$DF,$FF,$C3,$FF,$C7,$03,$D0,$02,$DF,$FE,$0F,$02,$0F,$04  ; EA94
        .byte $CC,$80,$80,$80,$80,$02,$04,$04,$02,$08,$02,$08,$08,$00,$02,$80  ; EAA4
        .byte $08,$0A,$02,$80,$00,$04,$04,$02,$0A,$04,$0A,$0A,$02,$04,$80,$0A  ; EAB4
        .byte $0C,$04,$80,$02,$04,$03,$04,$0C,$06,$0C,$0C,$04,$06,$80,$0C,$0E  ; EAC4
        .byte $80,$05,$03,$03,$10,$12,$10,$06,$06,$10,$80,$0E,$12,$80,$02,$04  ; EAD4
        .byte $04,$0A,$14,$0C,$08,$08,$0A,$0C,$80,$08,$14,$0C,$80,$80,$80,$02  ; EAE4
        .byte $16,$10,$08,$A9,$2A,$F1,$C8  ; EAF4
        sbc ($CB),y                     ; EAFB
        sed                             ; EAFD  (not seen running)
        .byte $D2,$FE,$DF,$F8,$C4,$F8,$C8,$01,$CF,$02,$DF,$FE,$0F,$02,$0F,$01  ; EAFE
        .byte $CC,$80,$80,$80,$80,$02,$16,$10,$08,$A9,$2A,$EC,$C9,$EC,$CC,$F8  ; EB0E
        .byte $D3,$FE,$DF,$F4,$C5,$F4,$C9,$FF  ; EB1E
        bne D_EB2A                      ; EB26
        .byte $DF,$FE  ; EB28
D_EB2A:
        .byte $0F,$02,$0F,$FF,$CC,$80,$80,$80,$80,$02,$16,$10,$08,$A9,$2A,$EB  ; EB2A
        .byte $CA,$EB,$CF,$F8,$D4,$FE,$DF,$F3  ; EB3A
        dec $F3                         ; EB42
        .byte $CB,$FD,$D0,$02,$DF,$FE,$0F,$02,$0F,$FD,$CC,$80,$80,$80,$80,$02  ; EB44
        .byte $16,$10,$08,$75,$2B,$EA,$CB,$EA,$D1,$F8,$D4,$FE,$DF,$F0,$C7,$F0  ; EB54
        .byte $CC,$FC,$D0,$02,$DF,$FE,$0F,$02,$0F,$FC,$CD,$02,$D9,$80,$80,$80  ; EB64
        .byte $80,$02,$04,$04,$02,$08,$02,$08,$08,$00,$02,$80,$08,$0A,$02,$80  ; EB74
        .byte $00,$04,$04,$02,$0A,$04,$0A,$0A,$02,$04,$80,$0A,$0C,$04,$80,$02  ; EB84
        .byte $04,$03,$04,$0C,$06,$0C,$0C,$04,$06,$80,$0C,$0E,$80,$05,$03,$03  ; EB94
        .byte $10,$12,$10,$06,$06,$10,$80,$0E,$12,$80,$02,$04,$04,$0A,$14,$0C  ; EBA4
        .byte $08,$08,$0A,$0C,$80,$08,$14,$0C,$80,$03,$04,$04,$0C,$16,$0E,$14  ; EBB4
        .byte $14,$0C,$0E,$80,$14,$16,$0E,$80,$80,$80,$02,$16,$10,$08,$75,$2B  ; EBC4
        .byte $E9,$CD,$E9,$D1,$F8,$D5,$FE,$DF,$ED,$C9,$ED,$CD,$FC,$D0,$02,$DF  ; EBD4
        .byte $FE,$0F,$02,$0F,$FC,$CD,$02,$DA,$80,$80,$80,$80,$02,$16,$10,$08  ; EBE4
        .byte $75,$2B,$E9,$CE,$EA,$D4,$F8,$D6,$FE,$DF,$ED,$C9,$ED,$CF,$FA,$D2  ; EBF4
        .byte $02,$DF,$FE,$0F,$02,$0F,$FB,$CD,$02,$DA,$80,$80,$80,$80,$02,$16  ; EC04
        .byte $10,$08,$84,$2B,$EA,$CC,$EA,$D5,$F8,$D6,$FE,$DF,$EA,$CC,$EA,$D0  ; EC14
        .byte $F8,$D1,$02,$DF,$FE,$0F,$02,$0F,$FB,$CE,$02,$DA,$80,$80,$80,$80  ; EC24
        .byte $02,$16,$10,$08,$84,$2B,$E9,$CD,$EA,$D6,$F8,$D6,$FE,$DF,$E9,$CD  ; EC34
        .byte $E9,$D1,$F8,$D2,$02,$DF,$FE,$0F,$02,$0F,$F8,$CE,$02,$DB,$80,$80  ; EC44
        .byte $80,$80,$DC,$29,$30,$2A,$89,$2A,$F3,$2A,$13,$2B,$33,$2B,$53,$2B  ; EC54
        .byte $CE,$2B,$F0,$2B,$12,$2C,$34,$2C,$34,$2C,$34,$2C,$34,$2C,$34,$2C  ; EC64
        .byte $34,$2C,$34,$2C,$34,$2C,$34,$2C,$34,$2C,$34,$2C,$34,$2C,$34,$2C  ; EC74
        .byte $34,$2C,$34,$2C,$34,$6C,$34,$6C,$34,$6C,$34,$6C,$34,$6C,$34,$6C  ; EC84
        .byte $34,$6C,$34,$6C,$34,$6C,$34,$6C,$34,$6C,$34,$6C,$34,$6C,$34,$6C  ; EC94
        .byte $12,$6C,$F0,$6B,$CE,$6B,$53,$6B,$33,$6B,$13,$6B,$F3,$6A,$89,$6A  ; ECA4
        .byte $30,$6A,$02,$0A,$16,$12,$EA,$2C,$F0,$E4,$81,$07,$F0,$E6,$BF,$F6  ; ECB4
        .byte $CA,$07,$F4,$E6,$CA,$F8,$D2,$05,$CC,$D7,$D2,$D7,$D5,$08,$E2,$08  ; ECC4
        .byte $D5,$D9,$E4,$07,$D7,$DE,$DD,$DE,$E2,$05,$E9,$05,$DE,$E0,$EA,$05  ; ECD4
        .byte $F3,$E8,$80,$80,$80,$80,$03,$04,$03,$1C,$22,$20,$1E,$1E,$1C,$20  ; ECE4
        .byte $80,$1E,$22,$80,$00,$03,$05,$1E,$26,$22,$1E,$1E,$22,$80,$1E,$24  ; ECF4
        .byte $26,$22,$80,$03,$03,$05,$02,$04,$08,$00,$00,$02,$80,$00,$04,$06  ; ED04
        .byte $08,$80,$01,$04,$04,$06,$28,$0C,$04,$04,$06,$0C,$80,$04,$28,$0C  ; ED14
        .byte $80,$00,$03,$05,$06,$0E,$08,$06,$06,$08,$80,$06,$0C,$0E,$08,$80  ; ED24
        .byte $00,$04,$04,$00,$28,$28,$00,$00,$04,$28,$80,$00,$0A,$28,$80,$03  ; ED34
        .byte $04,$03,$10,$16,$16,$10,$12,$10,$14,$80,$12,$16,$80,$00,$03,$05  ; ED44
        .byte $12,$1A,$16,$12,$12,$16,$80,$12,$18,$1A,$16,$80,$80,$80,$02,$0A  ; ED54
        .byte $16,$12,$EA,$2C,$ED,$E1,$81,$07,$F0,$E4,$BA,$F6,$C5,$08,$F5,$E4  ; ED64
        .byte $CA,$F8,$D2,$06,$C7,$D4,$D0,$D4,$D0,$08,$DD,$08,$D1,$D4,$E0,$08  ; ED74
        .byte $D7,$DB,$DD,$DB,$DD,$07,$EA,$07,$DE,$DC,$EC,$06,$F5,$E7,$80,$80  ; ED84
        .byte $80,$80,$12,$14,$0C,$0A,$BE,$2D,$0C,$D6,$FB,$06,$10,$D6,$00,$08  ; ED94
        .byte $1B,$CF,$13,$CF,$10,$08,$F0,$E5,$F0,$E2,$F0,$DE,$7F,$0A,$2E,$F4  ; EDA4
        .byte $23,$F5,$18,$06,$20,$08,$80,$80,$80,$80,$03,$03,$03,$02,$04,$02  ; EDB4
        .byte $04,$00,$02,$80,$04,$06,$80,$03,$06,$03,$12,$14,$14,$12,$12,$10  ; EDC4
        .byte $16,$1C,$14,$80,$12,$14,$80,$01,$04,$04,$10,$16,$18,$10,$10,$0E  ; EDD4
        .byte $18,$80,$10,$16,$18,$80,$00,$05,$03,$1A,$16,$1C,$16,$16,$18,$1A  ; EDE4
        .byte $1C,$80,$16,$1C,$80,$03,$03,$03,$06,$08,$06,$08,$0A,$06,$80,$08  ; EDF4
        .byte $0C,$80,$80,$80,$B6,$2C,$62,$2D,$62,$2D,$62,$2D,$62,$2D,$62,$2D  ; EE04
        .byte $62,$2D,$62,$2D,$62,$2D,$62,$2D,$62,$2D,$62,$2D,$62,$2D,$62,$2D  ; EE14
        .byte $62,$2D,$62,$2D,$62,$2D,$62,$2D,$62,$2D,$62,$2D,$62,$2D,$62,$2D  ; EE24
        .byte $62,$2D,$62,$2D,$96,$6D,$96,$6D,$96,$6D,$96,$6D,$96,$6D,$96,$6D  ; EE34
        .byte $96,$6D,$96,$6D,$96,$6D,$96,$6D,$96,$6D,$96,$6D,$96,$6D,$96,$6D  ; EE44
        .byte $96,$6D,$96,$6D,$96,$6D,$96,$6D,$96,$6D,$96,$6D,$96,$6D,$96,$6D  ; EE54
        .byte $96,$6D,$96,$6D,$B6,$6C,$96,$2D,$96,$2D,$96,$2D,$96,$2D,$96,$2D  ; EE64
        .byte $96,$2D,$96,$2D,$96,$2D,$96,$2D,$96,$2D,$96,$2D,$96,$2D,$96,$2D  ; EE74
        .byte $96,$2D,$96,$2D,$96,$2D,$96,$2D,$96,$2D,$96,$2D,$96,$2D,$96,$2D  ; EE84
        .byte $62,$6D,$62,$6D,$62,$6D,$62,$6D,$62,$6D,$62,$6D,$62,$6D,$62,$6D  ; EE94
        .byte $62,$6D,$62,$6D,$62,$6D,$96,$6D,$62,$6D,$62,$6D,$62,$6D,$62,$6D  ; EEA4
        .byte $62,$6D,$62,$6D,$62,$6D,$62,$6D,$62,$6D,$62,$6D,$62,$6D,$62,$6D  ; EEB4
        .byte $62,$6D,$62,$6D,$04,$0A,$26,$06,$06,$2F,$ED,$E4,$E8,$03,$E7,$19  ; EEC4
        .byte $13,$E4,$18,$03,$19,$19,$F1,$E6,$ED,$00,$0F,$E6,$13,$00,$E9,$06  ; EED4
        .byte $E9,$0C,$F3,$06,$F3,$0C,$17,$06,$17,$0C,$0D,$06,$0D,$0C,$E8,$19  ; EEE4
        .byte $E8,$1C,$F0,$19,$F0,$1C,$18,$19,$18,$1C,$10,$19,$10,$1C,$80,$80  ; EEF4
        .byte $80,$80,$01,$03,$03,$02,$08,$02,$06,$00,$02,$80,$06,$08,$80,$03  ; EF04
        .byte $03,$03,$04,$0A,$04,$08,$02,$04,$80,$08,$0A,$80,$00,$03,$03,$16  ; EF14
        .byte $18,$16,$18,$14,$16,$80,$18,$1A,$80,$00,$03,$03,$22,$1C,$22,$1C  ; EF24
        .byte $20,$22,$80,$1C,$1E,$80,$02,$03,$03,$26,$28,$26,$28,$24,$26,$80  ; EF34
        .byte $28,$2A,$80,$02,$03,$03,$32,$2C,$32,$2C,$30,$32,$80,$2C,$2E,$80  ; EF44
        .byte $80,$80,$04,$0A,$26,$06,$94,$2F,$E8,$E9,$DD,$08,$DD,$1E,$10,$E8  ; EF54
        .byte $10,$08,$10,$1F,$ED,$EF,$E5,$04,$0B,$EF,$0B,$04,$E1,$0A,$E1,$11  ; EF64
        .byte $EA,$0A,$EA,$11,$0D,$0B,$0D,$13,$01,$0B,$01,$13,$E2,$1E,$E2,$20  ; EF74
        .byte $EA,$1E,$E0,$16,$10,$1F,$10,$22,$0B,$1F,$0B,$22,$80,$80,$80,$80  ; EF84
        .byte $01,$04,$03,$02,$08,$02,$06,$06,$00,$02,$80,$06,$08,$80,$03,$04  ; EF94
        .byte $03,$04,$0A,$04,$08,$02,$04,$0A,$80,$08,$0A,$80,$00,$03,$03,$16  ; EFA4
        .byte $18,$16,$18,$14,$16,$80,$18,$1A,$80,$00,$03,$03,$22,$1C,$22,$1C  ; EFB4
        .byte $20,$22,$80,$1C,$1E,$80,$02,$03,$03,$26,$28,$26,$28,$24,$26,$80  ; EFC4
        .byte $28,$2A,$80,$02,$03,$03,$32,$2C,$32,$2C,$30,$32,$80,$2C,$2E,$80  ; EFD4
        .byte $80,$80,$04,$0A,$26,$06,$22,$30,$E8,$E9,$D8,$08,$D7,$1C,$0D,$E8  ; EFE4
        .byte $07,$09,$07,$1F,$16,$F1,$16,$03,$16,$0E,$DA,$0A,$DA,$11,$E3,$0A  ; EFF4
        .byte $E3,$12,$F7,$0A,$F7,$12,$05,$0B,$05,$12,$08,$16,$08,$20,$0C,$13  ; F004
        .byte $0C,$1F,$13,$0C,$13,$13,$16,$0A,$16,$11,$80,$80,$80,$80,$01,$05  ; F014
        .byte $03,$02,$06,$02,$06,$06,$00,$02,$08,$80,$06,$08,$80,$03,$04,$04  ; F024
        .byte $04,$08,$04,$08,$02,$04,$0A,$80,$02,$08,$0A,$80,$00,$05,$03,$14  ; F034
        .byte $16,$18,$16,$16,$12,$14,$18,$80,$16,$18,$80,$00,$04,$04,$1C,$1E  ; F044
        .byte $1C,$1A,$1A,$1C,$20,$80,$1A,$1E,$20,$80,$02,$03,$05,$08,$0E,$08  ; F054
        .byte $06,$06,$08,$80,$06,$0C,$0E,$08,$80,$03,$04,$04,$0A,$0E,$0A,$0E  ; F064
        .byte $0E,$08,$0A,$80,$0E,$10,$0A,$80,$02,$04,$04,$24,$26,$24,$26,$26  ; F074
        .byte $22,$24,$80,$26,$28,$24,$80,$02,$04,$04,$2C,$30,$2C,$2E,$2E,$2A  ; F084
        .byte $2C,$80,$2E,$30,$2C,$80,$80,$80,$04,$0A,$26,$06,$22,$30,$E7,$EA  ; F094
        .byte $D1,$07,$D0,$18,$05,$E8,$F3,$09,$F3,$1E,$1E,$EF,$1E,$03,$1E,$0F  ; F0A4
        .byte $D1,$09,$D1,$0F,$D8,$09,$D8,$0F,$E7,$0A,$E7,$11,$F1,$0A,$F1,$12  ; F0B4
        .byte $FB,$15,$FB,$21,$03,$13,$03,$1E,$18,$0C,$18,$14,$1B,$09,$1B,$13  ; F0C4
        .byte $80,$80,$80,$80,$04,$0A,$26,$06,$22,$30,$E5,$EB,$D0,$07,$CD,$17  ; F0D4
        .byte $00,$E8,$EA,$08,$E8,$1E,$23,$EF,$23,$03,$23,$0F,$D0,$09,$D0,$0F  ; F0E4
        .byte $D4,$09,$D4,$0F,$E0,$0A,$E0,$11,$E8,$0A,$E8,$12,$F5,$15,$F5,$21  ; F0F4
        .byte $FB,$13,$FB,$1F,$1B,$0D,$1B,$14,$1E,$0C,$1E,$13,$80,$80,$80,$80  ; F104
        .byte $04,$0A,$26,$06,$22,$30,$E5,$EB,$CD,$06,$CA,$17,$FD,$E8,$E2,$08  ; F114
        .byte $E2,$1D,$26,$EF,$26,$03,$26,$10,$CE,$08,$CE,$0E,$D2,$08,$D2,$0F  ; F124
        .byte $DA,$0A,$DA,$0F,$E0,$0A,$E0,$10,$ED,$14,$ED,$20,$F5,$12,$F5,$1E  ; F134
        .byte $1B,$0C,$1B,$16,$20,$0B,$20,$14,$80,$80,$80,$80,$04,$0A,$26,$06  ; F144
        .byte $22,$30,$E8,$EB,$CD,$06,$CA,$15,$F8,$E8,$DD,$08,$D9,$1C,$2A,$EF  ; F154
        .byte $2A,$03,$2A,$11,$CD,$08,$CD,$0D,$D0,$08,$D0,$0E,$D5,$09,$D5,$10  ; F164
        .byte $D9,$0A,$D9,$0F,$E8,$13,$E8,$20,$F0,$12,$F0,$1E,$1E,$0D,$1E,$16  ; F174
        .byte $23,$0C,$23,$15,$80,$80,$80,$80,$04,$0A,$26,$06,$22,$30,$E8,$EB  ; F184
        .byte $CD,$06,$CD,$14,$F3,$E8,$D5,$08,$D2,$1B,$2D,$EE,$2D,$03,$2D,$11  ; F194
        .byte $CD,$08,$CD,$0C,$D0,$08,$D0,$0D,$D2,$09,$D2,$0F,$D5,$0A,$D5,$10  ; F1A4
        .byte $E2,$12,$E2,$1E,$ED,$11,$EE,$1D,$1E,$0F,$1E,$18,$26,$0E,$26,$17  ; F1B4
        .byte $80,$80,$80,$80,$C8,$2E,$56,$2F,$E6,$2F,$9C,$30,$D8,$30,$14,$31  ; F1C4
        .byte $50,$31,$8C,$31,$8C,$31,$8C,$31,$8C,$31,$8C,$31,$8C,$31,$8C,$31  ; F1D4
        .byte $8C,$31,$8C,$31,$8C,$31,$8C,$31,$8C,$31,$8C,$31,$8C,$31,$8C,$31  ; F1E4
        .byte $8C,$31,$8C,$31,$8C,$71,$8C,$71,$8C,$71,$8C,$71,$8C,$71,$8C,$71  ; F1F4
        .byte $8C,$71,$8C,$71,$8C,$71,$8C,$71,$8C,$71,$8C,$71,$8C,$71,$8C,$71  ; F204
        .byte $8C,$71,$8C,$71,$8C,$71,$8C,$71,$50,$71,$14,$71,$D8,$70,$9C,$70  ; F214
        .byte $E6,$6F,$56,$6F,$00,$08,$02,$00,$3E,$32,$88,$03,$81,$07,$00,$03  ; F224
        .byte $07,$07,$7F,$03,$78,$07,$80,$80,$80,$80,$01,$03,$03,$02,$04,$02  ; F234
        .byte $00,$00,$02,$80,$04,$06,$80,$03,$03,$03,$06,$08,$06,$04,$04,$06  ; F244
        .byte $80,$08,$0A,$80,$80,$80,$28,$32,$28,$32,$28,$32,$28,$32,$28,$32  ; F254
        .byte $28,$32,$28,$32,$28,$32,$28,$32,$28,$32,$28,$32,$28,$32,$28,$32  ; F264
        .byte $28,$32,$28,$32,$28,$32,$28,$32,$28,$32,$28,$32,$28,$32,$28,$32  ; F274
        .byte $28,$32,$28,$32,$28,$32,$28,$72,$28,$72,$28,$72,$28,$72,$28,$72  ; F284
        .byte $28,$72,$28,$72,$28,$72,$28,$72,$28,$72,$28,$72,$28,$72,$28,$72  ; F294
        .byte $28,$72,$28,$72,$28,$72,$28,$72,$28,$72,$28,$72,$28,$72,$28,$72  ; F2A4
        .byte $28,$72,$28,$72,$28,$72,$04,$0A,$04,$0C,$FC,$32,$F8,$F1,$F1,$F5  ; F2B4
        .byte $CA,$0A,$08,$F1,$0F,$F5,$36,$0A,$F2,$E3,$F5,$E3,$F6,$E4,$F6,$F6  ; F2C4
        .byte $F5,$F3,$0B,$E3,$0E,$E3,$0A,$E4,$0A,$F6,$0B,$F3,$F8,$ED,$F9,$ED  ; F2D4
        .byte $FA,$EE,$F8,$F1,$F9,$F1,$FA,$F1,$08,$ED,$07,$ED,$06,$EE,$08,$F1  ; F2E4
        .byte $07,$F1,$06,$F1,$80,$80,$80,$80,$02,$03,$04,$02,$14,$02,$0C,$0C  ; F2F4
        .byte $02,$80,$0E,$14,$02,$80,$03,$03,$05,$14,$12,$14,$0E,$0E,$14,$80  ; F304
        .byte $0E,$10,$12,$14,$80,$03,$05,$03,$1A,$16,$1E,$16,$16,$1A,$1C,$1E  ; F314
        .byte $80,$16,$1E,$80,$02,$04,$03,$16,$18,$08,$18,$16,$1E,$08,$80,$18  ; F324
        .byte $08,$80,$01,$03,$03,$02,$08,$02,$00,$00,$02,$80,$06,$08,$80,$03  ; F334
        .byte $03,$03,$04,$0A,$04,$02,$02,$04,$80,$08,$0A,$80,$02,$03,$03,$26  ; F344
        .byte $28,$26,$20,$20,$26,$80,$22,$28,$80,$03,$03,$04,$28,$2A,$28,$22  ; F354
        .byte $22,$28,$80,$22,$24,$2A,$80,$03,$04,$03,$36,$34,$36,$2E,$2E,$30  ; F364
        .byte $36,$80,$2E,$34,$80,$02,$03,$03,$2E,$2C,$32,$2C,$2E,$34,$80,$2C  ; F374
        .byte $32,$80,$80,$80,$04,$22,$0A,$1C,$C4,$33,$2C,$F1,$1C,$F5,$C3,$0A  ; F384
        .byte $3C,$F1,$3A,$F5,$27,$0E,$23,$E1,$23,$F4,$27,$E1,$27,$F3,$25,$E2  ; F394
        .byte $26,$F1,$3B,$DF,$3C,$FD,$3D,$DF,$3F,$FD,$3E,$E0,$40,$FC,$30,$EB  ; F3A4
        .byte $30,$0F,$32,$EB,$32,$F1,$33,$EC,$33,$F1,$3A,$FF,$80,$80,$80,$80  ; F3B4
        .byte $02,$03,$04,$0E,$12,$0E,$0C,$0C,$0E,$80,$10,$12,$0E,$80,$03,$03  ; F3C4
        .byte $05,$12,$16,$12,$10,$10,$12,$80,$10,$14,$16,$12,$80,$01,$03,$03  ; F3D4
        .byte $02,$06,$02,$00,$00,$02,$80,$06,$08,$80,$03,$04,$04,$04,$08,$0A  ; F3E4
        .byte $08,$02,$04,$0A,$80,$02,$08,$0A,$80,$02,$03,$03,$1A,$1E,$1E,$1C  ; F3F4
        .byte $18,$1A,$80,$1C,$1E,$80,$03,$03,$05,$1E,$22,$1E,$1C,$1C,$1E,$80  ; F404
        .byte $1C,$20,$22,$1E,$80,$02,$03,$03,$26,$2A,$26,$24,$24,$26,$80,$28  ; F414
        .byte $2A,$80,$03,$03,$04,$2A,$2E,$2A,$28,$28,$2A,$80,$28,$2C,$2E,$80  ; F424
        .byte $00,$03,$04,$0A,$30,$0A,$08,$08,$0A,$80,$08,$30,$0A,$80,$80,$80  ; F434
        .byte $BA,$32,$BA,$32,$BA,$32,$88,$33,$88,$33,$88,$33,$88,$33,$88,$33  ; F444
        .byte $88,$33,$88,$33,$88,$33,$88,$33,$88,$33,$88,$33,$88,$33,$88,$33  ; F454
        .byte $88,$33,$88,$33,$88,$33,$88,$33,$88,$33,$88,$33,$88,$33,$88,$33  ; F464
        .byte $88,$33,$88,$33,$88,$73,$88,$73,$88,$73,$88,$73,$88,$73,$88,$73  ; F474
        .byte $88,$73,$88,$73,$88,$73,$88,$73,$88,$73,$88,$73,$88,$73,$88,$73  ; F484
        .byte $88,$73,$88,$73,$88,$73,$88,$73,$88,$73,$88,$73,$BA,$72,$BA,$72  ; F494
        .byte $BA,$32,$0A,$0E,$00,$00,$EC,$34,$00,$00,$9C,$C0,$81,$F1,$9E,$C0  ; F4A4
        .byte $8A,$F1,$A9,$40,$AB,$40,$03,$08,$04,$08,$D3,$E0,$C4,$F8,$D4,$E0  ; F4B4
        .byte $C5,$F8,$28,$C1,$29,$C1,$0F,$FE,$10,$FE,$12,$00,$13,$00,$0F,$0A  ; F4C4
        .byte $10,$0A,$3C,$40,$3D,$40,$64,$C0,$65,$C0,$78,$F8,$7F,$F8,$4B,$FC  ; F4D4
        .byte $52,$FC,$45,$00,$46,$00,$80,$80,$03,$03,$03,$0A,$0E,$00,$00,$02  ; F4E4
        .byte $00,$80,$06,$00,$80,$00,$05,$05,$0A,$0E,$00,$00,$04,$00,$0E,$0A  ; F4F4
        .byte $80,$08,$00,$10,$0C,$80,$00,$03,$03,$0A,$0E,$00,$00,$12,$14,$80  ; F504
        .byte $16,$18,$80,$00,$06,$06,$0A,$0E,$00,$00,$1A,$1E,$22,$26,$2A,$80  ; F514
        .byte $1C,$20,$24,$28,$2C,$80,$00,$05,$05,$0A,$0E,$00,$00,$1E,$00,$0E  ; F524
        .byte $26,$80,$20,$00,$10,$28,$80,$00,$03,$03,$0A,$0E,$00,$00,$2E,$22  ; F534
        .byte $80,$30,$24,$80,$00,$05,$05,$0A,$0E,$00,$00,$32,$36,$3A,$0E,$80  ; F544
        .byte $34,$38,$3C,$10,$80,$80,$80,$A6,$34,$04,$14,$04,$02,$95,$35,$F8  ; F554
        .byte $F1,$E8,$ED,$E2,$23,$ED,$ED,$ED,$23,$F0,$ED,$F0,$1A,$13,$ED,$13  ; F564
        .byte $23,$18,$ED,$1E,$23,$10,$ED,$10,$1A,$E5,$04,$E5,$07,$1B,$04,$1B  ; F574
        .byte $07,$F5,$02,$0B,$02,$F3,$07,$F3,$15,$0D,$07,$0D,$15,$80,$80,$80  ; F584
        .byte $80,$01,$03,$03,$04,$08,$04,$02,$02,$04,$80,$06,$08,$80,$01,$03  ; F594
        .byte $03,$10,$14,$10,$0E,$0E,$10,$80,$12,$14,$80,$04,$03,$05,$06,$0C  ; F5A4
        .byte $08,$06,$06,$08,$80,$06,$0A,$0C,$08,$80,$04,$05,$03,$18,$0E,$10  ; F5B4
        .byte $0E,$0E,$16,$18,$10,$80,$0E,$10,$80,$03,$03,$03,$28,$2C,$28,$26  ; F5C4
        .byte $26,$28,$80,$2A,$2C,$80,$04,$03,$03,$1A,$1E,$1A,$22,$22,$1A,$80  ; F5D4
        .byte $24,$1E,$80,$02,$03,$03,$1C,$20,$1C,$1A,$1A,$1C,$80,$1E,$20,$80  ; F5E4
        .byte $80,$80,$5D,$35,$5D,$35,$5D,$35,$5D,$35,$5D,$35,$5D,$35,$5D,$35  ; F5F4
        .byte $5D,$35,$5D,$35,$5D,$35,$5D,$35,$5D,$35,$5D,$35,$5D,$35,$5D,$35  ; F604
        .byte $5D,$35,$5D,$35,$5D,$35,$5D,$35,$5D,$35,$5D,$35,$5D,$35,$5D,$35  ; F614
        .byte $5D,$35,$5D,$35,$5D,$35,$5D,$75,$5D,$75,$5D,$75,$5D,$75,$5D,$75  ; F624
        .byte $5D,$75,$5D,$75,$5D,$75,$5D,$75,$5D,$75,$5D,$75,$5D,$75,$5D,$75  ; F634
        .byte $5D,$75,$5D,$75,$5D,$75,$5D,$75,$5D,$75,$5D,$75,$5D,$75,$5D,$75  ; F644
        .byte $5D,$75,$5D,$35,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; F654
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; F664
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; F674
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; F684
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; F694
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; F6A4
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; F6B4
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; F6C4
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; F6D4
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; F6E4
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$40,$40  ; F6F4
        .byte $F0,$D4,$D4,$54,$00,$00,$00,$00,$00,$40,$40,$70,$7D,$75,$75,$55  ; F704
        .byte $75,$75,$55,$55,$00,$00,$00,$00,$00,$00,$40,$90,$5D,$75,$55,$75  ; F714
        .byte $55,$55,$D5,$5D,$55,$57,$55,$5D,$55,$55,$55,$55,$15,$15,$55,$55  ; F724
        .byte $55,$55,$55,$57,$55,$D5,$55,$5D,$75,$75,$D5,$D5,$00,$40,$50,$54  ; F734
        .byte $55,$55,$55,$55,$00,$01,$05,$05,$15,$1D,$5D,$75,$B5,$B5,$67,$63  ; F744
        .byte $58,$98,$96,$A6,$65,$A9,$98,$A8,$A3,$A1,$05,$35,$D5,$55,$55,$55  ; F754
        .byte $55,$55,$55,$55,$44,$53,$45,$75,$55,$55,$55,$75,$8A,$8A,$62,$E2  ; F764
        .byte $78,$D8,$72,$52,$65,$A9,$99,$AA,$A6,$AA,$29,$2A,$80,$80,$60,$60  ; F774
        .byte $58,$98,$96,$A6,$65,$A9,$99,$AA,$A6,$AA,$29,$2A,$8A,$8A,$22,$22  ; F784
        .byte $08,$08,$02,$02,$01,$05,$37,$1D,$77,$5D,$D5,$55,$95,$9D,$B5,$B5  ; F794
        .byte $AD,$A7,$AD,$A7,$A9,$2A,$0A,$82,$20,$08,$02,$02,$00,$00,$02,$09  ; F7A4
        .byte $09,$26,$26,$99,$96,$9A,$6A,$A6,$AA,$6A,$AA,$A8,$00,$80,$80,$60  ; F7B4
        .byte $60,$98,$98,$66,$96,$A5,$A9,$9A,$AA,$A9,$AA,$2A,$8A,$20,$80,$00  ; F7C4
        .byte $00,$00,$00,$00,$30,$30,$30,$30,$30,$30,$30,$30,$0C,$0C,$0C,$0C  ; F7D4
        .byte $0C,$0C,$0C,$0C,$A2,$08,$02,$00,$00,$00,$00,$00,$00,$00,$02,$29  ; F7E4
        .byte $95,$56,$6A,$A6,$00,$0A,$A5,$55,$5A,$AA,$66,$AA,$00,$00,$00,$00  ; F7F4
        .byte $00,$00,$00,$00,$D7,$5D,$57,$5D,$57,$5D,$57,$5C,$AA,$55,$55,$AA  ; F804
        .byte $66,$AA,$AA,$AA,$A8,$56,$55,$A9,$66,$AA,$AA,$AA,$00,$A0,$5A,$55  ; F814
        .byte $A5,$6A,$A6,$AA,$00,$00,$80,$68,$56,$95,$69,$A6,$6A,$AA,$A5,$9A  ; F824
        .byte $AA,$AA,$A0,$80,$AA,$99,$AA,$AA,$A0,$02,$28,$80,$9A,$AA,$AA,$80  ; F834
        .byte $0A,$A0,$00,$00,$65,$AA,$AA,$00,$AA,$00,$00,$00,$74,$5C,$74,$5C  ; F844
        .byte $70,$D0,$70,$D0,$A6,$AA,$AA,$02,$A0,$0A,$00,$00,$AA,$59,$AA,$AA  ; F854
        .byte $0A,$80,$28,$02,$AA,$AA,$9A,$AA,$AA,$AA,$2A,$02,$00,$00,$00,$00  ; F864
        .byte $00,$02,$09,$25,$FF,$FF,$FF,$FF,$EA,$EF,$EF,$EF,$FC,$FE,$FE,$FE  ; F874
        .byte $BE,$EE,$EE,$EE,$EF,$EF,$EA,$FF,$FF,$FF,$2A,$00,$EE,$BE,$FE,$FE  ; F884
        .byte $FE,$FE,$AA,$00,$FF,$FF,$FF,$EF,$EF,$EB,$EB,$EE,$FC,$FE,$FE,$EE  ; F894
        .byte $EE,$EE,$EE,$EE,$EF,$EF,$EF,$EF,$FF,$FF,$FF,$2A,$AE,$AE,$EE,$EE  ; F8A4
        .byte $FE,$FE,$FE,$AA,$00,$80,$EA,$FF,$BF,$AA,$AA,$AA,$00,$00,$00,$AA  ; F8B4
        .byte $FF,$FF,$AA,$AA,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$AB,$FF  ; F8C4
        .byte $FE,$AA,$AA,$AA,$0A,$A5,$55,$5A,$AA,$AA,$AA,$AA,$A0,$5A,$55,$A5  ; F8D4
        .byte $AA,$AA,$AA,$AA,$6A,$A8,$A0,$82,$08,$20,$80,$80,$56,$76,$5E,$5E  ; F8E4
        .byte $7A,$DA,$7A,$DA,$FF,$FF,$FF,$FE,$FA,$FE,$FE,$FE,$FC,$FE,$FE,$FE  ; F8F4
        .byte $FE,$FE,$FE,$FE,$FE,$FE,$FA,$FF,$FF,$FF,$2A,$00,$FE,$FE,$BE,$FE  ; F904
        .byte $FE,$FE,$AA,$00,$FF,$FF,$FF,$FA,$EF,$FF,$FA,$FF,$FC,$FE,$FE,$BE  ; F914
        .byte $EE,$EE,$BE,$EE,$FF,$EF,$FA,$FF,$FF,$FF,$2A,$00,$EE,$EE,$BE,$FE  ; F924
        .byte $FE,$FE,$AA,$00,$FF,$FF,$FF,$FA,$EF,$FF,$FF,$FE,$FC,$FE,$FE,$BE  ; F934
        .byte $EE,$EE,$BE,$FE,$FB,$EF,$EA,$FF,$FF,$FF,$2A,$00,$FE,$EE,$AE,$FE  ; F944
        .byte $FE,$FE,$AA,$00,$FF,$FF,$FF,$FF,$FE,$FB,$EF,$EF,$FC,$FE,$FE,$BE  ; F954
        .byte $BE,$BE,$BE,$BE,$EA,$FF,$FE,$FF,$FF,$FF,$2A,$00,$AE,$BE,$AE,$FE  ; F964
        .byte $FE,$FE,$AA,$00,$1D,$35,$1D,$35,$0D,$07,$0D,$07,$D7,$75,$D5,$75  ; F974
        .byte $D5,$75,$D5,$35,$00,$01,$01,$01,$0F,$17,$17,$15,$00,$00,$00,$00  ; F984
        .byte $00,$01,$01,$0D,$7D,$5D,$5D,$55,$5D,$5D,$55,$55,$55,$5D,$57,$DD  ; F994
        .byte $57,$D5,$77,$55,$75,$5D,$55,$5D,$55,$55,$57,$75,$55,$D5,$55,$75  ; F9A4
        .byte $55,$55,$55,$55,$54,$54,$55,$55,$55,$55,$55,$D5,$55,$57,$55,$75  ; F9B4
        .byte $5D,$5D,$57,$57,$00,$01,$05,$15,$55,$55,$55,$55,$00,$40,$50,$50  ; F9C4
        .byte $54,$74,$75,$5D,$5E,$5E,$D9,$C9,$25,$26,$96,$9A,$59,$6A,$26,$2A  ; F9D4
        .byte $CA,$4A,$50,$5C,$57,$55,$55,$55,$55,$55,$55,$55,$11,$C5,$51,$5D  ; F9E4
        .byte $55,$55,$55,$5D,$A2,$A2,$89,$8B,$2D,$27,$8D,$85,$59,$6A,$66,$AA  ; F9F4
        .byte $9A,$AA,$68,$A8,$02,$02,$09,$09,$25,$26,$96,$9A,$5A,$6A,$66,$AA  ; FA04
        .byte $9A,$AA,$68,$A8,$A2,$A2,$88,$88,$20,$20,$80,$80,$40,$50,$DC,$74  ; FA14
        .byte $DD,$75,$57,$55,$20,$60,$50,$50,$78,$88,$CC,$00,$3A,$46,$82,$80  ; FA24
        .byte $80,$42,$3C,$00,$F8,$44,$42,$42,$42,$44,$F8,$00,$FE,$42,$50,$70  ; FA34
        .byte $50,$42,$FE,$00,$EE,$44,$44,$7C,$44,$44,$EE,$00,$38,$10,$10,$10  ; FA44
        .byte $10,$10,$38,$00,$EE,$48,$70,$50,$48,$44,$EE,$00,$E0,$40,$40,$40  ; FA54
        .byte $40,$42,$FE,$00,$C6,$6C,$54,$54,$44,$44,$EE,$00,$CE,$64,$54,$4C  ; FA64
        .byte $4C,$44,$C4,$00,$38,$6C,$82,$82,$82,$6C,$38,$00,$F8,$44,$42,$44  ; FA74
        .byte $78,$40,$E0,$00,$F8,$44,$42,$42,$7C,$48,$E4,$00,$7A,$86,$60,$18  ; FA84
        .byte $84,$C2,$BC,$00,$FE,$92,$10,$10,$10,$10,$38,$00,$E7,$42,$42,$42  ; FA94
        .byte $42,$66,$3C,$00,$EE,$44,$44,$28,$10,$10,$38,$00,$00,$00,$00,$00  ; FAA4
        .byte $00,$00,$60,$60,$18,$18,$18,$18,$18,$18,$18,$18,$00,$00,$00,$FF  ; FAB4
        .byte $FF,$00,$00,$00,$00,$00,$00,$1F,$1F,$18,$18,$18,$00,$00,$00,$F8  ; FAC4
        .byte $F8,$18,$18,$18,$18,$18,$18,$1F,$1F,$00,$00,$00,$18,$18,$18,$F8  ; FAD4
        .byte $F8,$00,$00,$00,$20,$2F,$30,$20,$20,$2F,$30,$20,$20,$20,$20,$20  ; FAE4
        .byte $20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20  ; FAF4
        .byte $20,$20,$20,$20,$20,$3F,$40,$20,$20,$43,$44,$20,$20,$31,$32,$20  ; FB04
        .byte $20,$31,$32,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20  ; FB14
        .byte $20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$41,$42,$20  ; FB24
        .byte $20,$45,$46,$20,$20,$20,$1B,$20,$20,$1C,$20,$20,$20,$20,$20,$20  ; FB34
        .byte $20,$20,$20,$2E,$1E,$1F,$22,$22,$22,$23,$24,$25,$03,$20,$20,$20  ; FB44
        .byte $20,$20,$20,$20,$20,$20,$1B,$20,$20,$1C,$20,$20,$20,$20,$1B,$33  ; FB54
        .byte $34,$1C,$20,$20,$20,$20,$20,$20,$20,$20,$16,$17,$26,$27,$28,$29  ; FB64
        .byte $29,$2B,$2C,$2D,$19,$18,$20,$20,$20,$20,$20,$20,$20,$20,$1B,$33  ; FB74
        .byte $34,$1C,$20,$20,$20,$20,$1B,$35,$36,$1C,$20,$20,$20,$20,$52,$59  ; FB84
        .byte $5A,$61,$62,$3D,$1A,$20,$20,$20,$20,$20,$20,$1D,$15,$11,$10,$09  ; FB94
        .byte $08,$01,$20,$20,$20,$20,$1B,$35,$36,$1C,$20,$20,$20,$20,$1B,$20  ; FBA4
        .byte $20,$1C,$20,$20,$20,$51,$53,$58,$5B,$60,$63,$20,$20,$20,$20,$20  ; FBB4
        .byte $20,$20,$20,$20,$20,$12,$0F,$0A,$07,$02,$00,$20,$20,$20,$1B,$20  ; FBC4
        .byte $20,$1C,$20,$20,$20,$2F,$30,$20,$20,$2F,$30,$20,$20,$50,$54,$57  ; FBD4
        .byte $5C,$5F,$64,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$13,$0E,$0B  ; FBE4
        .byte $06,$54,$21,$20,$20,$47,$48,$20,$20,$4B,$4C,$20,$20,$31,$32,$20  ; FBF4
        .byte $20,$31,$32,$20,$20,$4F,$55,$56,$5D,$5E,$3E,$3C,$37,$38,$38,$38  ; FC04
        .byte $38,$38,$38,$3A,$3B,$14,$0D,$0C,$05,$04,$2A,$20,$20,$49,$4A,$20  ; FC14
        .byte $20,$4D,$4E,$20,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; FC24
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; FC34
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; FC44
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$07,$00,$00,$01,$0F  ; FC54
        .byte $1F,$FF,$F7,$C6,$00,$00,$80,$80,$E0,$F1,$FD,$EE,$00,$03,$0F,$3B  ; FC64
        .byte $6F,$CF,$C5,$A0,$C0,$98,$EE,$C3,$E1,$F3,$F9,$F8,$00,$00,$00,$00  ; FC74
        .byte $80,$40,$C0,$B0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; FC84
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; FC94
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$1E,$6E,$00,$00,$00,$00  ; FCA4
        .byte $E0,$70,$FE,$FF,$00,$00,$00,$00,$00,$00,$00,$80,$00,$00,$00,$00  ; FCB4
        .byte $00,$00,$03,$1F,$00,$00,$00,$01,$0F,$7F,$FF,$F8,$00,$03,$1F,$FE  ; FCC4
        .byte $FF,$BF,$3F,$7B,$00,$00,$C0,$E0,$38,$DC,$FF,$FC,$00,$00,$00,$00  ; FCD4
        .byte $00,$00,$00,$FE,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; FCE4
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; FCF4
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; FD04
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; FD14
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$80,$FF,$00,$00,$00,$00  ; FD24
        .byte $00,$0C,$FF,$E7,$00,$00,$00,$00,$00,$00,$00,$80,$00,$00,$00,$00  ; FD34
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$07,$1F,$00,$00,$0F,$7F  ; FD44
        .byte $EF,$DE,$82,$F1,$1B,$7F,$FF,$AE,$89,$1F,$FE,$FF,$C2,$90,$38,$7E  ; FD54
        .byte $FE,$FE,$61,$87,$6F,$4F,$07,$39,$0A,$79,$FF,$BF,$33,$95,$CF,$89  ; FD64
        .byte $CC,$40,$73,$5F,$FA,$FF,$FF,$F5,$F1,$E4,$B8,$0F,$68,$F8,$FC,$FD  ; FD74
        .byte $FF,$EF,$DB,$D8,$00,$07,$18,$70,$C7,$81,$F0,$FE,$80,$60,$7E,$1F  ; FD84
        .byte $CF,$9F,$71,$00,$00,$00,$00,$C0,$B6,$09,$93,$3F,$01,$02,$0D,$1F  ; FD94
        .byte $F6,$E2,$C4,$88,$87,$BF,$EF,$FA,$FF,$79,$F8,$7D,$CA,$DD,$36,$FF  ; FDA4
        .byte $FF,$FF,$7D,$00,$C0,$F8,$D5,$0D,$9B,$FE,$EF,$7E,$7F,$FC,$E0,$8E  ; FDB4
        .byte $97,$3F,$EF,$67,$70,$78,$31,$03,$07,$57,$A1,$F1,$77,$F7,$FF,$DE  ; FDC4
        .byte $CF,$CF,$D7,$BB,$1E,$0F,$EF,$8F,$CF,$C3,$E1,$F8,$7E,$2D,$B6,$D6  ; FDD4
        .byte $F1,$EF,$F7,$7F,$80,$E0,$F8,$7D,$FF,$FE,$F7,$E7,$00,$00,$00,$C0  ; FDE4
        .byte $C0,$D8,$FE,$FF,$00,$00,$00,$00,$00,$00,$C0,$70,$00,$00,$00,$00  ; FDF4
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; FE04
        .byte $0C,$1F,$37,$C7,$00,$00,$00,$00,$00,$00,$FC,$23,$00,$00,$00,$00  ; FE14
        .byte $00,$00,$00,$FF,$E0,$F3,$F8,$FE,$41,$10,$FF,$00,$03,$78,$F0,$14  ; FE24
        .byte $69,$00,$FF,$00,$E0,$FF,$1F,$73,$4C,$01,$FF,$00,$07,$1B,$7F,$E4  ; FE34
        .byte $D2,$FF,$FC,$00,$FF,$FF,$E7,$4A,$59,$13,$00,$00,$E3,$F9,$F7,$81  ; FE44
        .byte $48,$71,$00,$00,$FF,$BF,$EE,$00,$A4,$FC,$0D,$00,$DE,$FF,$FD,$08  ; FE54
        .byte $00,$40,$1F,$00,$FE,$F4,$E7,$0A,$00,$00,$FB,$00,$9D,$7E,$FF,$8A  ; FE64
        .byte $80,$00,$C8,$00,$A7,$CF,$FF,$91,$04,$07,$7F,$00,$FE,$FF,$FF,$52  ; FE74
        .byte $A0,$FE,$8F,$00,$FF,$7F,$DF,$90,$01,$00,$B2,$00,$84,$F1,$FD,$C8  ; FE84
        .byte $1B,$7F,$FF,$00,$7D,$F6,$F8,$A1,$28,$FF,$FF,$00,$02,$01,$90,$D5  ; FE94
        .byte $FF,$FF,$FF,$00,$7B,$2F,$01,$33,$E8,$F8,$FF,$00,$41,$CC,$00,$5A  ; FEA4
        .byte $2A,$3D,$D4,$0A,$0F,$01,$6F,$AA,$01,$FF,$AA,$00,$7B,$1C,$FF,$45  ; FEB4
        .byte $10,$A2,$B6,$00,$FC,$FE,$75,$22,$04,$F5,$FD,$00,$CB,$E7,$53,$54  ; FEC4
        .byte $A9,$7D,$B6,$00,$9C,$8C,$AA,$80,$EE,$FC,$CE,$00,$7F,$DF,$9B,$40  ; FED4
        .byte $81,$DB,$66,$00,$CF,$FF,$DB,$08,$00,$DD,$67,$00,$FC,$FE,$D7,$99  ; FEE4
        .byte $48,$6E,$FF,$00,$38,$AC,$7C,$62,$52,$92,$FF,$00,$00,$00,$00,$01  ; FEF4
        .byte $C2,$7F,$FF,$00,$0B,$3F,$5E,$BC,$27,$FC,$FF,$00,$0C,$90,$63,$EF  ; FF04
        .byte $DC,$32,$FF,$00,$C8,$5C,$7F,$3F,$65,$3F,$FF,$00,$3F,$07,$03,$A1  ; FF14
        .byte $08,$81,$FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; FF24
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; FF34
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; FF44
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; FF54
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; FF64
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; FF74
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; FF84
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; FF94
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; FFA4
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; FFB4
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; FFC4
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; FFD4
        .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00  ; FFE4
D_FFF0:
        .byte $AA,$55,$AA,$55,$AA,$55,$AA,$55,$00,$00  ; FFF0
D_FFFA:
        .byte $9A  ; FFFA
D_FFFB:
        .byte $AE,$00,$00  ; FFFB
D_FFFE:
        .byte $9E  ; FFFE
D_FFFF:
        .byte $AE  ; FFFF
