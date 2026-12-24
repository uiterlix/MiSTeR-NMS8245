; Values as text, on the screen or in a new string.

; A, HL = the value at HL as a string: str() of it, or repr().
tostr:  ld a,(hl) : cp T_STR
        j z,ts_1
        ld (tslot),hl
        ld hl,ts_2
        j build
ts_1:   inc hl : rst 10h
        ld a,T_STR
        ret
ts_2:   ld hl,(tslot)
        j put
torepr: ld (tslot),hl
        ld hl,ts_4
        j build
ts_4:   ld hl,(tslot)
        j putr

put:    ld a,(hl)               ; the value at HL, as print shows it
        cp T_STR
        j z,outstr
        cp T_EXC
        j nz,putr
        inc hl : rst 10h        ; an exception: what goes with it
        push hl
        ld a,7 : rst 28h
        ld a,(hl) : cp 2
        pop hl
        ret nz
        ld de,1 : call elem
        push hl
        dec hl : ld a,(hl) : dec hl : ld l,(hl) : ld h,a
        ld de,x_key : rst 20h   ; KeyError has a key
        pop hl
        j nz,put

; The value at HL, as in a program.
putr:   ld a,(hl)
        inc hl
        push af : rst 10h : pop af
        or a
        j z,outx
        jp m,pr_heap
        dec a
        j z,pr_bool
        dec a
        j z,pr_none
        cp T_EXT-2
        j z,pr_ext
        ex de,hl                ; one of ours: its name
        push de
        ex de,hl : ld de,n_types : rst 20h
        ld hl,t_class
        j c,pr_n1
        ld hl,t_builtin
pr_n1:  call outs
        pop de
        ld hl,nattab
pr_n2:  ld a,(hl) : or a
        j z,pr_n4
        inc hl : push hl
        ld c,a : ld b,0 : add hl,bc
        ld a,(hl) : inc hl : cp e
        ld a,(hl) : inc hl
        j nz,pr_n5
        cp d
pr_n5:  ex (sp),hl
        j z,pr_n6
        pop hl
        j pr_n2
pr_n6:  push de : call outn : pop de
        pop hl
pr_n4:  ld hl,n_types-1 : rst 20h
        ld hl,t_clend
        jp nc,outs
        inc hl
pr_n3:  jp outs
pr_ext: push hl
        ld hl,t_class : call outs
        pop hl
        call outext
        ld hl,t_clend
        j pr_n3
pr_none: ld hl,t_none
        j pr_n3
pr_bool: ld a,l : or a
        ld hl,t_true
        j nz,pr_n3
        ld hl,t_false
        j pr_n3
outext: inc hl : inc hl         ; the name of exception type HL
        j pr_n3

pr_heap: cp T_STR
        jp z,quoted
        cp T_FLT
        jp z,outflt
        jp c,outbig
        cp T_FUN
        ld de,t_fun
        j z,pr_fun
        cp T_EXC
        j z,pr_exc
        cp T_RNG
        j nz,putarr
        push hl                 ; range(1, 2)
        ld hl,t_range : call outs
        pop hl
        ld a,HEAD : rst 28h
        push hl : rst 10h : call outx : call comma
        pop hl : inc hl : inc hl
        push hl : rst 10h : call outx
        pop hl : inc hl : inc hl
        rst 10h
        ld de,1 : rst 20h
        j z,pr_rp
        push hl : call comma : pop hl
        call outx
pr_rp:  ld a,')'
        jp outc
comma:  ld hl,t_comma
        jp outs
pr_fun: ex de,hl
        jp outs
pr_exc: push hl                 ; ValueError('x')
        ld de,0 : call elem
        inc hl : rst 10h
        call outext
        ld a,'(' : call outc
        pop hl : push hl
        ld a,7 : rst 28h
        ld a,(hl) : cp 2
        pop hl
        j nz,pr_rp
        ld de,1 : call elem
        call putr
        j pr_rp

; List, tuple or dictionary HL with tag A. On the stack: how far, it, tag.
putarr: push af
        push hl
        ld hl,0 : push hl
        push af
        call deep
        ld a,(INTFLG) : or a
        j z,py_0
        call stopped
        jp nz,dobreak
py_0:   pop af
        ld b,'['
        cp T_LIST
        j z,py_1
        ld b,'('
        cp T_TUP
        j z,py_1
        ld b,'{'
py_1:   ld a,b : call outc
py_2:   pop de : pop hl : push hl : push de
        ld a,7 : rst 28h : rst 10h
        ex de,hl : rst 20h
        j nc,py_end
        ld a,h : or l
        j z,py_3
        ld a,l
        ld hl,5 : add hl,sp
        rrca
        j nc,py_4
        ld a,(hl) : cp T_DICT   ; the second of two: a value
        j nz,py_4
        ld hl,t_colon : call outs
        j py_3
py_4:   call comma
py_3:   pop de : pop hl : push hl : push de
        call elem
        call putr
        pop hl : inc hl : push hl
        j py_2
py_end: ex de,hl                ; DE how many
        pop hl : pop hl : pop af
        cp T_LIST
        ld b,']'
        j z,py_x
        cp T_DICT
        ld b,'}'
        j z,py_x
        dec de
        ld a,d : or e
        ld a,',' : call z,outc  ; (1,)
        ld b,')'
py_x:   ld a,b
        jp outc

quoted: call body1              ; the string HL, with quotes
        push hl : push bc
        ld de,0
qu_a:   ld a,b : or c
        j z,qu_b
        ld a,(hl) : inc hl : dec bc
        cp 39
        j nz,qu_c
        ld d,1
qu_c:   cp '"'
        j nz,qu_a
        ld e,1
        j qu_a
qu_b:   ld a,d : cp e           ; ' unless there is one in it, and no "
        ld a,39
        j z,qu_d
        ld a,d : or a
        ld a,39
        j z,qu_d
        ld a,'"'
qu_d:   pop bc : pop hl
        ld d,a
        call outc
qu_e:   ld a,b : or c
        j z,qu_z
        ld a,(hl) : inc hl : dec bc
        ld e,'n'
        cp 10
        j z,qu_h
        ld e,'r'
        cp 13
        j z,qu_h
        ld e,'t'
        cp 9
        j z,qu_h
        ld e,a
        cp 5Ch
        j z,qu_h
        cp d
        j z,qu_h
        cp ' '
        j c,qu_x
        cp 7Fh
        j c,qu_g
qu_x:   push af                 ; \x and two digits
        ld a,5Ch : call outc
        ld a,'x' : call outc
        pop af
        call outhex
        j qu_e
qu_h:   ld a,5Ch : call outc
        ld a,e
qu_g:   call outc
        j qu_e
qu_z:   ld a,d
        jp outc
outbig: ld a,HEAD : push hl : rst 28h
        ld a,(hl) : or a
        ld a,'-' : call nz,outc
        pop hl
        ld de,(hp)
        ld a,(screen) : or a
        j nz,og_1
        ld de,(bp)
og_1:   call bigtext
        jp nc,outn
        ld a,(screen) : or a
        jp z,ae_full
        ld hl,e_mem
        jp error

; HL, BC = the digits of number HL, which does not fit in 16 bits. Its bytes go to
; free memory, from DE on, and are divided by 100 until nothing is left. C = 1:
; there is no room.
bigtext: ld a,(hl) : sub HEAD+1 : ld (nr),a
        ld c,a : ld b,0
        ld a,HEAD+1 : rst 28h
        push hl
        ld l,c : ld h,b         ; so many digits at most: 5 for 2 bytes
        add hl,hl : add hl,hl : add hl,bc : srl h : rr l
        inc hl : inc hl
        add hl,de
        ld (sptr),hl : ld (ent),hl
        ex de,hl
        ld hl,(vsp) : ld bc,-280 : add hl,bc
        rst 20h
        pop hl
        ret c
        ld a,(nr) : ld c,a : ld b,0
        ldir
og_2:   ld hl,(ent) : ld a,(nr) : ld c,a
        rst 28h
        ld a,c : ld e,100
        call divbyte
        ld a,d : ld b,'0'-1
og_3:   inc b : sub 10
        j nc,og_3
        add a,'0'+10
        ld hl,(sptr)
        dec hl : ld (hl),a
        dec hl : ld (hl),b
        ld (sptr),hl
        ld hl,(ent) : ld a,(nr) : rst 28h
og_4:   dec hl
        ld a,(hl) : or a
        j nz,og_2
        ld a,(nr) : dec a : ld (nr),a
        j nz,og_4
        ld de,(sptr) : ld a,(de) : cp '0'
        j nz,og_5
        inc de
og_5:   ld hl,(ent) : or a : sbc hl,de
        ld c,l : ld b,h
        ex de,hl
        or a : ret

t_class: db "<class '",0
t_clend: db "'>",0
t_builtin: db "<built-in function ",0
t_fun:  db "<function>",0
t_range: db "range(",0
t_none: db "None",0
t_true: db "True",0
t_false: db "False",0
t_comma: db ", ",0
t_colon: db ": ",0
