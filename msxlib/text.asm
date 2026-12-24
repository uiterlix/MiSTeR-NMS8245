; Text, on the screen or in a new string, for Python and JavaScript.

; A, HL = the string that the routine at HL writes with outc and so on. It grows
; at the end of the heap; when that is full, all over again after gc. vsp must
; be right, and what the routine needs on the stack or in r1 and so on.
build:  ld (bldr),hl
        ld (bsp),sp
        xor a : ld (retry),a : ld (screen),a
ae_a:   ld hl,(hp) : ld de,HEAD : add hl,de
        ld (bp),hl
        ex de,hl
        ld a,(comp) : or a
        ld hl,(cp0)
        j nz,ae_b
        ld hl,(vsp) : ld bc,-MARGIN : add hl,bc ; how far it may go
        ld bc,STACK-RESERVE
        or a : sbc hl,bc : add hl,bc
        j c,ae_b
        ld l,c : ld h,b
ae_b:   ld (blim),hl
        rst 20h
ae_first: j c,ae_full
        ld hl,(bldr) : call jphl
        ld hl,(bp) : ld de,(hp)
        ld (hp),hl
        or a : sbc hl,de
        ex de,hl
        push hl
        ld (hl),e : inc hl : ld (hl),d : inc hl
        inc hl : inc hl : ld (hl),K_STR
        pop hl
        ld a,T_STR
        ret
ae_full: ld sp,(bsp)
        ld a,(comp) : ld b,a
        ld a,(retry) : or b
        j nz,ae_mem
        inc a : ld (retry),a
        call gc
        j ae_a
ae_mem: ld hl,e_mem
        jp error

outc:   push de                 ; the character A; BC, DE, HL stay
        ld d,a
        ld a,(screen) : or a
        ld a,d
        pop de
        jp nz,putc
        push hl : push de
        ld hl,(bp) : ld de,(blim)
        ld (hl),a
        inc hl : ld (bp),hl
        dec hl
        rst 20h
        j nc,ae_full
        pop de : pop hl
        ret

outs:   ld a,(hl) : or a : ret z ; the text at HL, 0 behind it
        inc hl
        call outc
        j outs

outstr: call body               ; the string at HL
outn:   ld a,b : or c           ; BC characters at HL
        ret z
        ld a,(screen) : or a
        j z,on_2
on_1:   ld a,(hl) : inc hl
        call putc
        dec bc
        ld a,b : or c
        j nz,on_1
        ret
on_2:   push hl
        ld hl,(bp) : push hl
        add hl,bc
        j c,ae_full
        ld de,(blim) : rst 20h
        j nc,ae_full
        ld (bp),hl
        pop de : pop hl
        ldir
        ret

onechar: ld h,0 : ld l,a        ; A, HL = the string of the character A; BC, DE stay
        push de
        add hl,hl : ld e,l : ld d,h
        add hl,hl : add hl,de
        ld de,chartab : add hl,de
        pop de
        ld a,T_STR
        ret

outx:   bit 7,h                 ; the number HL
        j z,oi_1
        ld a,'-' : call outc
        call neghl
oi_1:   ld e,0                  ; a digit has been written
        ld bc,-10000 : call oi_2
        ld bc,-1000 : call oi_2
        ld bc,-100 : call oi_2
        ld bc,-10 : call oi_2
        ld a,l : add a,'0'
        jp outc
oi_2:   ld a,'0'-1
oi_3:   inc a : add hl,bc
        j c,oi_3
        sbc hl,bc
        cp '0'
        j nz,oi_4
        inc e : dec e
        ret z
oi_4:   ld e,1
        jp outc

outhex: push af                 ; byte A
        rrca : rrca : rrca : rrca
        call nibble
        pop af
nibble: and 15
        add a,'0' : cp '9'+1
        jp c,outc
        add a,27h
        jp outc

