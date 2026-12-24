; Words and numbers, for the compilers of Python and JavaScript.

; Looks in the list at HL for the name at tstart. C = 0: tok counts to it.
find:   ld a,(hl) : or a
        scf
        ret z
        ld de,(tstart)
        ld a,(tlen) : ld b,a
fd_1:   ld a,(hl) : inc hl
        ld c,a
        ld a,(de) : inc de
        xor c
        j nz,fd_2               ; other, or the word ends here
        djnz fd_1
        j fd_3                  ; the name ends, the word does not
fd_2:   cp 80h
        j nz,fd_4
        djnz fd_5
        or a : ret
fd_4:   bit 7,c
        j nz,fd_5
fd_3:   ld a,(hl) : inc hl      ; on to the next word
        rlca
        j nc,fd_3
fd_5:   ld a,(tok) : inc a : ld (tok),a
        j find

ax_num: ld a,T_NUM : ld (tok),a
        ld (tp),hl
        ld de,0
        ld a,(hl) : cp '0'
        j nz,av_2
        inc hl : ld a,(hl) : dec hl
        or 20h : cp 'x'
        j z,av_hex
av_2:   ld a,(hl)
        call isdigit
        j c,av_end
        inc hl
        ld a,(tok) : cp T_LONG
        j z,av_2
        push hl                 ; times 10
        ld hl,3276 : or a : sbc hl,de
        ld l,e : ld h,d
        j c,av_3
        add hl,hl : add hl,hl : add hl,de : add hl,hl
        ex de,hl
        pop hl : push hl
        dec hl : ld a,(hl) : sub '0'
        ld l,a : ld h,0 : add hl,de
        ex de,hl
        bit 7,d
        j z,av_4
av_3:   ld a,T_LONG : ld (tok),a ; the digits themselves will do
av_4:   pop hl
        j av_2
av_end: ld a,(hl)
        cp '.' : j z,av_frac
        or 20h : cp 'e' : j z,av_e
av_x:   ld (tp),hl
        ld (tval),de
        ld a,(hl)
        call letter
        ret c
av_bad: inc hl
        ld (tp),hl
        jp unexpected
av_frac: inc hl                 ; behind the point
        ld a,(hl)
        call isdigit
        j nc,av_frac
        or 20h : cp 'e'
        j z,av_e
av_f:   ld a,T_FRAC : ld (tok),a
        j av_x
av_e:   inc hl
        ld a,(hl)
        cp '+' : j z,av_e1
        cp '-' : j nz,av_e2
av_e1:  inc hl : ld a,(hl)
av_e2:  call isdigit
        j c,av_bad
av_e3:  inc hl : ld a,(hl)
        call isdigit
        j nc,av_e3
        j av_f
av_hex: inc hl : inc hl
        ld a,(hl)
        call hexdigit
        j c,av_bad
        ex de,hl
av_h1:  ld a,(de)
        call hexdigit
        j c,av_h2
        inc de
        ld c,a
        ld a,h : cp 8
        j nc,av_big
        add hl,hl : add hl,hl : add hl,hl : add hl,hl
        ld a,c : or l : ld l,a
        j av_h1
av_h2:  ex de,hl
        j av_x
av_big: ld a,T_HEX : ld (tok),a
        ld a,(de)
        call hexdigit
        j c,av_h2
        inc de
        j av_big

isalpha: push bc
        ld b,a
        or 20h
        cp 'a'
        j c,let_1
        cp 'z'+1
        ccf
let_1:   ld a,b
        pop bc
        ret
isdigit: cp '0'
        ret c
        cp '9'+1
        ccf
        ret
hexdigit: call isdigit          ; A = the number of A
        j c,hx_1
        sub '0'
        ret
hx_1:   or 20h
        cp 'a'
        ret c
        cp 'f'+1
        ccf
        ret c
        sub 'a'-10
        ret
