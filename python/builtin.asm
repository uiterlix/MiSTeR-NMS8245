; Functions that are always there. See array.asm for how they are called.

        db 11h
n_pairs: call arg1              ; for dict(): what it is given
        ld a,(hl) : cp T_DICT
        ld hl,e_type
        jp z,error
        call arg1
        rst 18h
        ret
        db 00h
n_negerr: ld hl,e_neg
        jp error

        db UNLIM
n_print: ld hl,0                ; sep and end: not given
        ld (psep),hl : ld (pend),hl
        ld a,1 : ld (screen),a
        ld a,(argc) : ld (argi),a
np_1:   ld a,(argi) : cp 2      ; name=value: two each, at the end
        j c,np_4
        dec a
        call arg
        ld a,(hl) : cp T_KW
        j nz,np_4
        inc hl : rst 10h : ld (ent),hl
        ld a,(argi) : call arg
        ld (tmp3),hl
        ld a,(hl) : cp T_NONE
        j z,np_3
        call strchk
        ld hl,o_sep : call eqname
        ld hl,(tmp3)
        j nz,np_2
        ld (psep),hl
        j np_3
np_2:   ld hl,o_end : call eqname
        j nz,np_kw
        ld hl,(tmp3) : ld (pend),hl
np_3:   ld hl,argi : dec (hl) : dec (hl)
        j np_1
np_kw:  ld hl,e_kw
        jp error
np_4:   xor a : ld (pnow),a
np_5:   ld a,(argi) : ld b,a
        ld a,(pnow) : cp b
        j z,np_7
        or a
        j z,np_6
        ld hl,(psep) : ld a,h : or l
        j z,np_8
        call outstr
        j np_6
np_8:   ld a,' ' : call putc
np_6:   ld a,(pnow) : inc a : ld (pnow),a
        call arg
        call put
        j np_5
np_7:   ld hl,(pend) : ld a,h : or l
        j z,np_9
        call outstr
        jp retnone
np_9:   call newline
        jp retnone

; Z = 1: string HL has the same characters as string ent.
eqname: ld de,(ent)
        ld a,(de) : cp (hl)
        ret nz
        sub HEAD : ld b,a
        inc hl : inc de
        ld a,(de) : cp (hl)
        ret nz
        ld a,HEAD-1 : rst 28h
        ex de,hl : ld a,HEAD-1 : rst 28h
        ld a,b : or a
        ret z
eq_a:   ld a,(de) : cp (hl)
        ret nz
        inc hl : inc de : djnz eq_a
        ret

        db 01h
n_input: ld a,1 : ld (screen),a
        ld a,(argc) : or a
        j z,nq_1
        call arg1
        call put
nq_1:   call readline
        jp c,dobreak
        ld (nptr),hl
        ld hl,nq_2
        jp build
nq_2:   ld hl,(nptr)
        jp outs

        db 00h
n_mem:  call gc                 ; free bytes
        ld hl,STACK-RESERVE : ld de,(hp)
        or a : sbc hl,de
        xor a
        ret

        db 11h
n_len:  call arg1
        rst 18h
        cp T_LIST
        j z,nl_arr
        cp T_TUP
        j z,nl_arr
        cp T_STR
        j z,nl_str
        cp T_DICT
        j z,nl_dict
        cp T_RNG
        j z,nl_r
        ld hl,e_iter
        jp error
nl_str: rst 10h
        ld de,-HEAD : add hl,de
        xor a
        ret
nl_dict: call count
        srl h : rr l
        xor a
        ret
nl_arr: call count
        xor a
        ret
nl_r:   call nl_rng
        bit 7,h
        ld a,0
        ret z
        ld hl,e_big
        jp error
nl_rng: ld a,HEAD : rst 28h     ; HL = how many numbers range HL has
        ld c,(hl) : inc hl : ld b,(hl) : inc hl
        ld e,(hl) : inc hl : ld d,(hl) : inc hl
        rst 10h
        push hl
        ex de,hl
        bit 7,d
        ld e,c : ld d,b         ; HL end, DE start
        j z,nl_1
        ex de,hl
nl_1:   call scmp               ; is there anything?
        j c,nl_0
        j z,nl_0
        or a : sbc hl,de
        dec hl
        ex de,hl
        pop hl
        bit 7,h : call nz,neghl
        call udiv
        ex de,hl
        inc hl
        ret
nl_0:   pop hl
        ld hl,0
        ret

        db 1Fh
n_max:  ld a,4
        j mm_0
        db 1Fh
n_min:  ld a,1
mm_0:   ld (qchar),a
        ld a,(argc) : dec a
        j nz,mm_1
        call listarg
        inc hl : rst 10h
        push hl
        call count : ld (left),hl
        ld a,h : or l
        ld hl,e_empty
        jp z,error
        pop hl
        ld de,0 : call elem
        ld de,3
        j mm_2
mm_1:   inc a : ld l,a : ld h,0 : ld (left),hl
        call arg1
        ld de,-4
mm_2:   ld (want),de
mm_3:   ld (rnum),hl            ; the best one
        ld (rfrom),hl
mm_4:   ld hl,(left) : dec hl : ld (left),hl
        ld a,h : or l
        j z,mm_5
        ld hl,(rfrom) : ld de,(want) : add hl,de
        ld (rfrom),hl : ld (pa),hl
        ld hl,(rnum) : ld (pb),hl
        xor a : ld (eqm),a
        call cmp
        ld hl,qchar : cp (hl)
        ld hl,(rfrom)
        j z,mm_3
        j mm_4
mm_5:   ld hl,(rnum)
        rst 18h
        ret

        db 11h
n_any:  ld a,1
        j aa_1
        db 11h
n_all:  xor a
aa_1:   ld (qchar),a
        call listarg
        inc hl : rst 10h
        push hl
        call count : ld c,l : ld b,h
        pop hl
        ld de,0 : call elem
aa_2:   ld a,b : or c
        j z,aa_4
        dec bc
        rst 18h
        push de
        call truth
        pop hl : inc hl
        ld a,0
        j z,aa_3
        inc a
aa_3:   ld e,a
        ld a,(qchar) : cp e
        j nz,aa_2
        j aa_6
aa_4:   ld a,(qchar) : xor 1
aa_6:   ld l,a : ld h,0
        ld a,T_BOOL
        ret

        db 11h
n_ord:  ld a,1 : call strarg
        call body
        ld a,b : or a
        j nz,or_bad
        dec c
        j nz,or_bad
        ld l,(hl) : ld h,0
        xor a
        ret
or_bad: ld hl,e_char
        jp error
        db 11h
n_chr:  ld a,1 : call nr_arg
        ld a,d : or a
        j nz,or_bad
        ld a,e
        jp onechar

        db 11h
n_repr: call arg1
        jp torepr
        db 11h
n_hex:  call arg1
        ld a,(hl) : cp T_BIG
        ld (tslot),hl
        ld hl,nh_big
        jp z,build
        ld hl,(tslot)
        ld a,(hl) : call in16
        ld (tslot),hl
        ld hl,nh_1
        jp build
nh_1:   ld hl,(tslot) : inc hl : rst 10h
        bit 7,h
        j z,nh_2
        ld a,'-' : call outc
        call neghl
nh_2:   ld a,'0' : call outc
        ld a,'x' : call outc
        jp oh_1
nh_big: ld hl,(tslot) : inc hl : rst 10h
        ld c,(hl) : ld a,HEAD : rst 28h
        ld a,(hl) : or a
        ld a,'-'
        call nz,outc
        ld a,'0' : call outc
        ld a,'x' : call outc
        ld a,c : sub HEAD+1 : ld b,a ; so many bytes
        rst 28h
        ld a,(hl) : cp 16       ; no 0 in front
        j c,nh_3
nh_4:   ld a,(hl) : rrca : rrca : rrca : rrca : call nibble
nh_3:   ld a,(hl) : dec hl : call nibble
        djnz nh_4
        ret

        db 11h
n_type: call arg1
typeof: ld a,(hl)               ; A, HL = the type of the value at HL
        cp T_EXC
        j z,ty_exc
        ld b,a
        ld hl,typetab
ty_1:   ld a,(hl) : inc hl
        cp 255
        j z,ty_no
        cp b
        j z,ty_2
        inc hl : inc hl
        j ty_1
ty_2:   rst 10h
        jp fntag
ty_exc: inc hl : rst 10h
        ld de,0 : call elem
        rst 18h
        ret
ty_no:  ld hl,e_type
        jp error
typetab: db T_INT : dw n_int
        db T_BOOL : dw n_bool
        db T_STR : dw n_str
        db T_BIG : dw n_int
        db T_FLT : dw n_float
        db T_RNG : dw n_range
        db T_LIST : dw s_list
        db T_TUP : dw s_tuple
        db T_DICT : dw s_dict
        db 255

        db 22h
n_isinst: call arg1
        ld a,(hl) : cp T_NONE
        j z,ii_no
        call typeof
        ld (tmp3),hl
        ld a,2 : call arg
        ld a,(hl) : cp T_TUP    ; one of several
        j z,ii_tup
        call ii_one
        j nz,ii_no
ii_yes: ld hl,1
        j ii_b
ii_no:  ld hl,0
ii_b:   ld a,T_BOOL
        ret
ii_tup: inc hl : rst 10h
        push hl
        call count : ld b,l
        pop hl
        ld de,0 : call elem
        ld a,b : or a
        j z,ii_no
ii_1:   push bc : push hl
        call ii_one
        pop hl : pop bc
        j z,ii_yes
        inc hl : inc hl : inc hl
        djnz ii_1
        j ii_no
ii_one: rst 18h
        cp T_EXT                ; that, or what it belongs to
        j nz,ii_2
        ex de,hl
        ld hl,exts
        ld bc,(tmp3)
        or a : sbc hl,bc : add hl,bc
        ld l,c : ld h,b
        j z,it_a1
        jp c,it_a1
        or 1
        ret
it_a1:  jp it_a
ii_2:   ld de,n_types : rst 20h
        j nc,ty_no
        ld de,(tmp3) : rst 20h
        ret z
        ld bc,n_int             ; a boolean is a number too
        or a : sbc hl,bc
        ret nz
        ld hl,n_bool : rst 20h
        ret

; What the names are. A variable gets its value from here when a program names
; it for the first time.
cellinit: push hl               ; HL = the cell
        ld a,(hl) : sub CNAME : ld b,a
        ld a,CNAME : rst 28h
        ex de,hl                ; DE its name
        ld hl,nattab
ci_1:   ld a,(hl) : or a
        j z,ci_no
        inc hl
        ld c,a
        cp b
        j nz,ci_3
        push hl : push de : push bc
ci_2:   ld a,(de) : cp (hl)
        j nz,ci_4
        inc hl : inc de : djnz ci_2
        pop bc : pop de : pop bc
        rst 10h
        call fntag
        ex de,hl
        pop hl
        ld bc,7 : add hl,bc
        ld (hl),F_OWN
        inc hl : ld (hl),a : inc hl : ld (hl),e : inc hl : ld (hl),d
        ret
ci_4:   pop bc : pop de : pop hl
ci_3:   ld a,c : add a,2 : rst 28h
        j ci_1
ci_no:  pop hl
        ld a,7 : rst 28h
        ld (hl),0 : inc hl : ld (hl),0
        ret

nattab:
        db 5,"print" : dw n_print
        db 5,"range" : dw n_range
        db 3,"len" : dw n_len
        db 5,"input" : dw n_input
        db 3,"int" : dw n_int
        db 5,"float" : dw n_float
        db 3,"str" : dw n_str
        db 4,"bool" : dw n_bool
        db 4,"list" : dw s_list
        db 5,"tuple" : dw s_tuple
        db 4,"dict" : dw s_dict
        db 3,"abs" : dw s_abs
        db 5,"round" : dw n_round
        db 3,"min" : dw n_min
        db 3,"max" : dw n_max
        db 3,"sum" : dw s_sum
        db 3,"any" : dw n_any
        db 3,"all" : dw n_all
        db 6,"sorted" : dw s_sorted
        db 8,"reversed" : dw s_rev
        db 9,"enumerate" : dw s_enum
        db 3,"zip" : dw s_zip
        db 3,"map" : dw s_map
        db 6,"filter" : dw s_filter
        db 3,"ord" : dw n_ord
        db 3,"chr" : dw n_chr
        db 3,"hex" : dw n_hex
        db 4,"repr" : dw n_repr
        db 4,"type" : dw n_type
        db 10,"isinstance" : dw n_isinst
        db 4,"sqrt" : dw n_sqrt
        db 3,"sin" : dw n_sin
        db 3,"cos" : dw n_cos
        db 3,"tan" : dw n_tan
        db 4,"atan" : dw n_atan
        db 3,"exp" : dw n_exp
        db 3,"log" : dw n_log
        db 6,"random" : dw n_random
        db 7,"randint" : dw n_randint
        db 3,"mem" : dw n_mem
        db 4,"exit" : dw n_exit
        db 3,"run" : dw n_run
        db 5,"files" : dw n_files
        db 3,"cls" : dw n_cls
        db 6,"locate" : dw n_locate
        db 6,"screen" : dw n_screen
        db 5,"color" : dw n_color
        db 4,"plot" : dw n_plot
        db 4,"line" : dw n_line
        db 3,"box" : dw n_box
        db 5,"sound" : dw n_sound
        db 4,"beep" : dw n_beep
        db 3,"psg" : dw n_psg
        db 3,"key" : dw n_key
        db 5,"stick" : dw n_stick
        db 4,"trig" : dw n_trig
        db 5,"ticks" : dw n_ticks
        db 5,"sleep" : dw n_sleep
        db 4,"peek" : dw n_peek
        db 4,"poke" : dw n_poke
        db 5,"vpeek" : dw n_vpeek
        db 5,"vpoke" : dw n_vpoke
        db 9,"Exception" : dw x_exc
        db 10,"ValueError" : dw x_value
        db 9,"TypeError" : dw x_type
        db 10,"IndexError" : dw x_index
        db 8,"KeyError" : dw x_key
        db 11,"LookupError" : dw x_look
        db 9,"NameError" : dw x_name
        db 17,"ZeroDivisionError" : dw x_zero
        db 15,"ArithmeticError" : dw x_arith
        db 13,"OverflowError" : dw x_over
        db 14,"AttributeError" : dw x_attr
        db 14,"AssertionError" : dw x_assert
        db 12,"RuntimeError" : dw x_run
        db 14,"RecursionError" : dw x_recur
        db 7,"OSError" : dw x_os
        db 17,"FileNotFoundError" : dw x_nofile
        db 17,"KeyboardInterrupt" : dw x_kbd
        db 0

; The methods: name, then for every type that has one the routine, 0.
methtab:
        db 6,"append" : db T_LIST : dw a_append : db 0
        db 6,"extend" : db T_LIST : dw a_extend : db 0
        db 3,"pop" : db T_LIST : dw a_pop : db T_DICT : dw d_pop : db 0
        db 6,"insert" : db T_LIST : dw a_insert : db 0
        db 6,"remove" : db T_LIST : dw a_remove : db 0
        db 5,"index" : db T_LIST : dw a_index : db T_TUP : dw a_index : db T_STR : dw c_index : db 0
        db 5,"count" : db T_LIST : dw a_count : db T_TUP : dw a_count : db T_STR : dw c_count : db 0
        db 7,"reverse" : db T_LIST : dw a_reverse : db 0
        db 5,"clear" : db T_LIST : dw a_clear : db T_DICT : dw a_clear : db 0
        db 4,"copy" : db T_LIST : dw a_copy : db T_DICT : dw a_copy : db 0
        db 4,"sort" : db T_LIST : dw s_sort : db 0
        db 3,"get" : db T_DICT : dw d_get : db 0
        db 4,"keys" : db T_DICT : dw d_keys : db 0
        db 6,"values" : db T_DICT : dw d_values : db 0
        db 5,"items" : db T_DICT : dw d_items : db 0
        db 4,"find" : db T_STR : dw c_find : db 0
        db 4,"join" : db T_STR : dw c_join : db 0
        db 5,"split" : db T_STR : dw c_split : db 0
        db 5,"strip" : db T_STR : dw c_strip : db 0
        db 6,"lstrip" : db T_STR : dw c_lstrip : db 0
        db 6,"rstrip" : db T_STR : dw c_rstrip : db 0
        db 7,"replace" : db T_STR : dw c_replace : db 0
        db 5,"upper" : db T_STR : dw c_upper : db 0
        db 5,"lower" : db T_STR : dw c_lower : db 0
        db 10,"startswith" : db T_STR : dw c_starts : db 0
        db 8,"endswith" : db T_STR : dw c_ends : db 0
        db 7,"isdigit" : db T_STR : dw c_digit : db 0
        db 7,"isalpha" : db T_STR : dw c_alpha : db 0
        db 7,"isspace" : db T_STR : dw c_space : db 0
        db 0,0

; Strings that are part of this program, and the empty tuple. They say that
; they move to where they are.
o_none:    dw HEAD+0, o_none : db K_STR
o_x:       dw HEAD+1, o_x : db K_STR,"x"
o_key:     dw HEAD+3, o_key : db K_STR,"key"
o_reverse: dw HEAD+7, o_reverse : db K_STR,"reverse"
o_sep:     dw HEAD+3, o_sep : db K_STR,"sep"
o_end:     dw HEAD+3, o_end : db K_STR,"end"
v_zero: db T_INT : dw 0
v_empty: db T_TUP : dw o_empty
o_empty: dw 9, o_empty : db K_ARR : dw 0, 0
