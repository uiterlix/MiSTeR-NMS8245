; The types: they make a value of theirs. What is from here to n_types is shown
; as a class.
        db 01h
n_int:  ld a,(argc) : or a
        j z,ar_0
        call arg1
        ld a,(hl) : cp T_BOOL+1
        j c,ar_1
        cp T_BIG
        j z,ar_1
        cp T_STR
        j z,ar_3
        cp T_FLT
        jp z,fint
        ld hl,e_type
        jp error
ar_0:   ld hl,0
        xor a
        ret
ar_1:   rst 18h
        cp T_BOOL
        ret nz
        xor a
        ret
ar_3:   call haystack
        call trim
        call sign
        j z,ar_bad
        ld (sptr),hl : ld (slen),bc
ar_6:   ld a,(hl) : inc hl
        call isdigit
        j c,ar_bad
        dec bc
        ld a,b : or c
        j nz,ar_6
        jp decimal
ar_bad: ld hl,e_lit
        jp error
sign:   ld hl,(ent) : ld bc,(rlen) ; takes a sign off; Z = 1: nothing is left
        xor a : ld (neg),a
        ld a,b : or c
        ret z
        ld a,(hl) : cp '+'
        j z,sg_1
        cp '-'
        j nz,sg_2
        ld a,1 : ld (neg),a
sg_1:   inc hl : dec bc
sg_2:   ld a,b : or c
        ret

        db 01h
n_float: ld a,(argc) : or a
        ld hl,v_zero
        call nz,arg1
        jp float

        db 01h
n_str:  ld a,(argc) : or a
        j z,n_str0
        call arg1
        jp tostr
n_str0: ld hl,o_none
        ld a,T_STR
        ret

        db 01h
n_bool: ld a,(argc) : or a
        ld hl,0
        j z,bo_1
        call arg1
        rst 18h
        call truth
        ld hl,0
        j z,bo_1
        inc hl
bo_1:   ld a,T_BOOL
        ret

        db 13h
n_range: ld hl,0 : ld (sfrom),hl ; from 0, by 1
        inc hl : ld (sstep),hl
        ld a,1 : call nr_arg
        ld (sto),de
        ld a,(argc) : dec a
        j z,nra_1
        ld hl,(sto) : ld (sfrom),hl
        ld a,2 : call nr_arg
        ld (sto),de
        ld a,(argc) : cp 3
        j nz,nra_1
        call nr_arg
        ld (sstep),de
        ld a,d : or e
        ld hl,e_step
        jp z,error
nra_1:   xor a : ld (akind),a
        ld hl,HEAD+6 : call alloc
        push hl
        ld a,HEAD : rst 28h : ex de,hl
        ld hl,sfrom : ld bc,6
        ldir
        pop hl
        ld a,T_RNG
        ret
nr_arg: call arg                ; DE = value A: no number of more than 16 bits
        ld a,(hl) : call in16
        inc hl : ld e,(hl) : inc hl : ld d,(hl)
        ret

; Functions in bytecode. Each starts with its code object, 0, and where it is,
; then how many parameters and how many of those may be left out: they are an
; empty tuple then. Slots: 1 first parameter; two slots behind the last one are
; op_call's; from there on, what is on the stack.
S1      equ -4
S2      equ -8
S3      equ -12
S4      equ -16
S5      equ -20
S6      equ -24
S7      equ -28
S8      equ -32
S9      equ -36
S10     equ -40
l_list: dw 0, l_list+6 ; list(x)
scripts equ l_list-5
s_list  equ l_list-5
        db 1, 1
        db O_LIST, O_GETL, S1, O_GETIT
li_1:   db O_ITER : dw li_2-$
        db O_LAPP, S4, O_LOOP : dw li_1-$
li_2:   db O_GETL, S4, O_RET
l_tuple: dw 0, l_tuple+6
s_tuple equ l_tuple-5
        db 1, 1, O_FN : dw s_list
        db O_GETL, S1, O_CALL, 1, O_TOTUP, O_RET
l_dict: dw 0, l_dict+6 ; dict(pairs)
s_dict  equ l_dict-5
        db 1, 1, O_DICT, O_FN : dw n_pairs
        db O_GETL, S1, O_CALL, 1, O_GETIT
di_1:   db O_ITER : dw di_2-$
        db O_UNPACK, 2, O_TUCK, O_POP, O_LPUT, S4, O_LOOP : dw di_1-$
di_2:   db O_GETL, S4, O_RET
l_sorted: dw 0, so_a ; sorted(x, key, reverse)
n_types equ l_sorted-5
s_sorted equ l_sorted-5
        db 3, 2, O_TEXT : dw o_x
        db O_TEXT : dw o_key
        db O_TEXT : dw o_reverse
so_a:   db O_FN : dw s_order
        db O_FN : dw s_list
        db O_GETL, S1, O_CALL, 1, O_GETL, S2, O_GETL, S3, O_CALL, 3, O_RET
l_sort: dw 0, so_b ; list.sort(key, reverse)
s_sort  equ l_sort-5
        db 2, 2, O_TEXT : dw o_key
        db O_TEXT : dw o_reverse
so_b:   db O_FN : dw s_order
        db O_SELF, O_GETL, S1, O_GETL, S2, O_CALL, 3, O_POP, O_NONE, O_RET
l_order: dw 0, l_order+6 ; for both: list, key, reverse
s_order equ l_order-5
        db 3, 0, O_GETL, S2, O_JF : dw or_3-$
        db O_LIST, O_GETL, S1, O_GETIT
or_1:   db O_ITER : dw or_2-$
        db O_GETL, S2, O_GETL, S9, O_CALL, 1, O_LAPP, S6, O_POP, O_LOOP : dw or_1-$
or_2:   db O_GETL, S3, O_GETL, S1, O_GETL, S6, O_SORT, O_GETL, S1, O_RET
or_3:   db O_GETL, S3, O_GETL, S1, O_DUP, O_SORT, O_GETL, S1, O_RET
l_enum: dw 0, l_enum+6 ; enumerate(x, start)
s_enum  equ l_enum-5
        db 2, 1, O_GETL, S2, O_JTK : dw en_1-$
        db O_INT8, 0
en_1:   db O_PUTL, S2, O_LIST, O_GETL, S1, O_GETIT
en_2:   db O_ITER : dw en_3-$
        db O_GETL, S2, O_GETL, S8, O_TUP, 2, O_LAPP, S5, O_POP
        db O_GETL, S2, O_INT8, 1, O_ADD, O_PUTL, S2, O_LOOP : dw en_2-$
en_3:   db O_GETL, S5, O_RET
l_zip:  dw 0, l_zip+6 ; zip(a, b)
s_zip   equ l_zip-5
        db 2, 0, O_LIST, O_INT8, 0, O_FN : dw s_list
        db O_GETL, S2, O_CALL, 1, O_GETL, S1, O_GETIT
zi_1:   db O_ITER : dw en_3-$
        db O_GETL, S6, O_FN : dw n_len
        db O_GETL, S7, O_CALL, 1, O_LT, O_JF : dw en_3-$
        db O_GETL, S10, O_GETL, S7, O_GETL, S6, O_INDEX, O_TUP, 2, O_LAPP, S5
        db O_POP, O_INCL, S6, O_LOOP : dw zi_1-$
l_map:  dw 0, l_map+6 ; map(f, x)
s_map   equ l_map-5
        db 2, 0, O_LIST, O_GETL, S2, O_GETIT
mp_1:   db O_ITER : dw en_3-$
        db O_GETL, S1, O_GETL, S8, O_CALL, 1, O_LAPP, S5, O_POP, O_LOOP : dw mp_1-$
l_filter: dw 0, l_filter+6 ; filter(f, x)
s_filter equ l_filter-5
        db 2, 0, O_LIST, O_GETL, S2, O_GETIT
flt_1:   db O_ITER : dw en_3-$
        db O_GETL, S1, O_GETL, S8, O_CALL, 1, O_JF : dw flt_2-$
        db O_LAPP, S5, O_LOOP : dw flt_1-$
flt_2:   db O_POP, O_LOOP : dw flt_1-$
l_sum:  dw 0, l_sum+6 ; sum(x, start)
s_sum   equ l_sum-5
        db 2, 1, O_GETL, S2, O_JTK : dw su_a-$
        db O_INT8, 0
su_a:   db O_GETL, S1, O_GETIT
su_b:   db O_ITER : dw en_3-$
        db O_GETL, S5, O_GETL, S8, O_ADD, O_PUTL, S5, O_POP, O_LOOP : dw su_b-$
l_abs:  dw 0, l_abs+6
s_abs   equ l_abs-5
        db 1, 0, O_GETL, S1, O_INT8, 0, O_LT, O_JF : dw ab_1-$
        db O_GETL, S1, O_NEG, O_RET
ab_1:   db O_GETL, S1, O_POS, O_RET
l_rev:  dw 0, l_rev+6 ; reversed(x)
s_rev   equ l_rev-5
        db 1, 0, O_FN : dw s_list
        db O_GETL, S1, O_CALL, 1, O_NONE, O_NONE, O_INT8, -1, O_SLICE, O_RET
l_pow:  dw 0, l_pow+6 ; a ** b, by squares
s_pow   equ l_pow-5
        db 2, 0, O_GETL, S2, O_INT8, 0, O_LT, O_JF : dw pw_1-$
        db O_FN : dw n_negerr
        db O_CALL, 0
pw_1:   db O_INT8, 1
pw_2:   db O_GETL, S2, O_JF : dw en_3-$
        db O_GETL, S2, O_INT8, 1, O_AND, O_JF : dw pw_3-$
        db O_GETL, S5, O_GETL, S1, O_MUL, O_PUTL, S5
pw_3:   db O_GETL, S2, O_INT8, 1, O_SHR, O_PUTL, S2, O_GETL, S2, O_JF : dw en_3-$
        db O_GETL, S1, O_DUP, O_MUL, O_PUTL, S1, O_LOOP : dw pw_2-$
l_shl:  dw 0, l_shl+6 ; a << b, when it is not simple
s_shl   equ l_shl-5
        db 2, 0, O_GETL, S1, O_POS, O_INT8, 2, O_GETL, S2, O_POW, O_MUL, O_RET
l_shr:  dw 0, l_shr+6
s_shr   equ l_shr-5
        db 2, 0, O_GETL, S1, O_INT8, 2, O_GETL, S2, O_POW, O_DIV, O_RET
scrend  equ l_shr

; The types of exceptions: the one it belongs to, name.
exts    equ $
x_base: dw 0 : db "BaseException",0
x_exc:  dw x_base : db "Exception",0
x_kbd:  dw x_base : db "KeyboardInterrupt",0
x_mem:  dw x_exc : db "MemoryError",0
x_os:   dw x_exc : db "OSError",0
x_nofile: dw x_os : db "FileNotFoundError",0
x_arith: dw x_exc : db "ArithmeticError",0
x_over: dw x_arith : db "OverflowError",0
x_zero: dw x_arith : db "ZeroDivisionError",0
x_value: dw x_exc : db "ValueError",0
x_type: dw x_exc : db "TypeError",0
x_look: dw x_exc : db "LookupError",0
x_index: dw x_look : db "IndexError",0
x_key:  dw x_look : db "KeyError",0
x_attr: dw x_exc : db "AttributeError",0
x_name: dw x_exc : db "NameError",0
x_unbound: dw x_name : db "UnboundLocalError",0
x_run:  dw x_exc : db "RuntimeError",0
x_recur: dw x_run : db "RecursionError",0
x_assert: dw x_exc : db "AssertionError",0
x_syntax: dw x_exc : db "SyntaxError",0
exend   equ $
