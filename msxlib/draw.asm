; Drawing with the VDP, in SCREEN 5 to 8, and sound; shared by the languages.
; Goes into vc: 4 x, 6 y, 8 the other x, 10 the other y, 12 colour. From 4 on it is
; what the VDP is told then: x, y, sizes, colour, direction, what to do.
        var vc, 16

drawdot: xor a : ld (vc+13),a
        ld a,50h
        j draw
drawline: call sides
        ld bc,(vc+10)           ; the longest side first
        ld hl,(vc+8)
        ld a,(vc+13)
        or a : sbc hl,bc : add hl,bc
        j nc,dlw_1
        ld (vc+8),bc : ld (vc+10),hl
        or 1
dlw_1:   ld (vc+13),a
        ld a,70h
        j draw
drawbox: call sides
        ld hl,(vc+8) : inc hl : ld (vc+8),hl
        ld hl,(vc+10) : inc hl : ld (vc+10),hl
        ld a,80h
draw:   ld (vc+14),a
        ld a,(SCRMOD) : cp 5
        ret c
drw_1:   di                      ; until it has done the last one
        ld a,2 : out (99h),a : ld a,8Fh : out (99h),a
        nop
        in a,(99h) : ld b,a
        xor a : out (99h),a : ld a,8Fh : out (99h),a
        ei
        ld a,b : rrca
        j c,drw_1
        di
        ld a,36 : out (99h),a
        ld a,91h : out (99h),a
        ld hl,vc+4 : ld b,11 : ld c,9Bh
        otir
        ei
        ret
sides:  ld hl,(vc+8) : ld de,(vc+4) ; how wide and high, and in which direction
        ld b,0
        or a : sbc hl,de
        bit 7,h
        j z,sdw_1
        call negside
        ld b,4
sdw_1:   ld (vc+8),hl
        ld hl,(vc+10) : ld de,(vc+6)
        or a : sbc hl,de
        bit 7,h
        j z,sdw_2
        call negside
        set 3,b
sdw_2:   ld (vc+10),hl
        ld a,b : ld (vc+13),a
        ret
negside: xor a : sub l : ld l,a : ld a,0 : sbc a,h : ld h,a
        ret

; Channel A plays DE Hz, as loud as C, 0 to 15. 0 Hz: silence.
tone:   push af
        ld a,d : or e
        j nz,tnw_1
        ld c,a
        ld de,440
tnw_1:   ld a,c : and 15 : ld c,a
        push bc
        ld b,d : ld c,e
        ld hl,0 : ld de,55930   ; period = 111861 / Hz
        ld a,16
tnw_2:   ex de,hl : add hl,hl : ex de,hl
        adc hl,hl
        j c,tnw_3
        sbc hl,bc
        j nc,tnw_4
        add hl,bc
        j tnw_5
tnw_3:   or a : sbc hl,bc
tnw_4:   inc de
tnw_5:   dec a
        j nz,tnw_2
        ex de,hl : add hl,hl
        ex de,hl : add hl,hl    ; DE twice the answer, HL twice what is left
        j c,tnw_6
        or a : sbc hl,bc
        j c,tnw_7
tnw_6:   inc de
tnw_7:   ex de,hl
        pop bc : pop af
        ld b,a
        add a,a
        ld e,l : call WRTPSG
        inc a
        ld e,h : call WRTPSG
        ld a,7 : ld e,0B8h : call WRTPSG
        ld a,b : add a,8 : ld e,c
        jp WRTPSG
