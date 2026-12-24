; What arrays, strings, numbers, Math and so on can do. A routine finds what it was
; passed at callee - 4 * n, argc of them, and gives the value A, HL; the array or
; string it belongs to is just above the function. The ones that call a function
; they were passed are bytecode.

arg:    push de                 ; HL = where value A is, from 1. BC, DE stay
        ld l,a : ld h,0
        add hl,hl : add hl,hl
        ex de,hl
        ld hl,(callee) : or a : sbc hl,de
        pop de
        ret
argn:   ld hl,argc : cp (hl)    ; HL = where value A is, or undefined; A = its tag
        j z,anx_1
        j nc,an_no
anx_1:   call arg
        ld a,(hl)
        ret
an_no:  ld hl,undef
        ld a,T_UNDEF
        ret
argtext: call argn              ; the same, made a string
        cp T_UNDEF
        jp nz,tostrx
        ld hl,v_undef
        ret
; HL = where value A is, which must be a string.
strarg: call argn
        cp T_STR
        ret z
        ld hl,e_nostr
        jp error
; DE = value A as a whole number; C = 1: it is not there.
intarg: call argn
        ld de,0
        cp T_UNDEF
        scf
        ret z
        call tonum
        or a
        j nz,ia_1
        inc hl : ld e,(hl) : inc hl : ld d,(hl)
        ret
ia_1:   cp T_SPEC
        j nz,ia_2
        inc hl : ld a,(hl) : or a
        ret z
        dec a
        j nz,ia_low
ia_high: ld de,32767
        or a
        ret
ia_low: ld de,-32768
        or a
        ret
ia_2:   push hl                 ; a fraction, or too big
        call tofloat
        pop hl
        ld a,(fx) : ld b,a
        and 7Fh : cp 49h
        j nc,ia_3
        call to32
        ld b,d
        ld a,h : rlca : sbc a,a
        cp e
        j nz,ia_3
        cp d
        j nz,ia_3
        ex de,hl
        or a
        ret
ia_3:   bit 7,b
        j z,ia_high
        j ia_low
nr_arg: call intarg             ; for msxlib/machine.asm
        ret
wide:   call argn               ; DE = value A, 0 to 65535
        call nonum1
        call to32
        ex de,hl
        ret
nonum1: cp T_UNDEF              ; HL = where a number is, also for undefined
        j z,nr_1
        call tonum
        ret
nr_1:   ld hl,v_nan
        ld a,T_SPEC
        ret
or_bad: ld hl,e_char
        jp error
retnone: ld a,T_UNDEF
        ld hl,0
        ret
n_str0: ld hl,o_empty
        ld a,T_STR
        ret
v_undef: db T_STR : dw o_undef
v_nan:  db T_SPEC, 0, 0
e_nostr: dw o_typeerr
        db "not a string",0

self:   ld hl,(callee)          ; HL = where the array or string is; A = its tag
        inc hl : inc hl : inc hl : inc hl
        ld a,(mcall) : or a
        ld a,(hl)
        ret nz
se_bad: ld hl,e_self
        jp error
selfarr: call self              ; HL = the array; oslot too
        cp T_ARR
        j nz,se_bad
        ld (oslot),hl
        inc hl : rst 10h
        ret
selfstr: call self              ; HL = the characters of the string, BC, rlen how many
        cp T_STR
        j nz,se_bad
        call body
        ld (rlen),bc
        ret
selfobj: ld hl,(callee) : ld a,5 : rst 28h : rst 10h ; the object again
        ret

; Values A and A + 1 are a start and an end in something rlen long, below 0
; from its end: rfrom, and rnum of them.
range:  push af
        call intarg
        call clip
        ld (rfrom),de
        pop af : inc a
        call intarg
        j nc,rg_1
        ld de,(rlen)
rg_1:   call clip
rg_2:   ld hl,(rfrom) : ex de,hl
        or a : sbc hl,de
        j nc,rg_3
        ld hl,0
rg_3:   ld (rnum),hl
        ret
clip:   ld hl,(rlen)            ; DE in 0..rlen
        bit 7,d
        j z,cp_1
        add hl,de
        ex de,hl
        ret c
        ld de,0
        ret
cp_1:   rst 20h
        ret nc
        ex de,hl
        ret
clip0:  bit 7,d                 ; the same, below 0 is 0
        j z,clip
        ld de,0
        ret

retbool: ld hl,0                ; C as a boolean
        j nc,rb_1
        inc hl
rb_1:   ld a,T_BOOL
        ret
retnc:  ccf
        j retbool
retr1:  ld hl,r1
        rst 18h
        ret
retint: ex de,hl                ; the number DE
        xor a
        ret

; ------------------------------------------------------------------- arrays
a_push: call selfarr
        ld b,0
aa_1:   ld a,(argc) : cp b
        j z,arrlen
        inc b
        push bc
        ld a,b : call arg : ld (vslot),hl
        call append
        pop bc
        j aa_1
arrlen: call theobj7
        xor a
        ret

a_pop:  call selfarr
        push hl
        ld a,7 : rst 28h
        ld e,(hl) : inc hl : ld d,(hl)
        ld a,d : or e
        j z,a_none
        dec de
        ld (hl),d : dec hl : ld (hl),e
        pop hl
        call elem
        push hl
        rst 18h
        ex (sp),hl
        ld (hl),0
        pop hl
        ret
a_none: pop hl
        jp retnone

a_shift: call selfarr
        push hl
        call count
        ld a,h : or l
        j z,a_none
        pop hl
        ld de,0 : ld (rfrom),de
        inc de : ld (rnum),de
        dec de
        call elem
        rst 18h
        call setr2
        call cut
        ld hl,r2
        rst 18h
        ret

; Takes rnum elements out of the array at oslot, from rfrom on.
cut:    call theobj7
        ld de,(rnum) : or a : sbc hl,de
        push hl                 ; so many stay
        call theobj
        ld a,7 : rst 28h
        pop de
        ld (hl),e : inc hl : ld (hl),d
        call theobj
        push hl
        call elem               ; until here
        ex (sp),hl
        push hl
        ld de,(rfrom) : call elem
        pop de : push hl        ; to here
        ex de,hl
        push hl
        ld hl,(rfrom) : ld de,(rnum) : add hl,de
        ex de,hl
        pop hl
        call elem               ; from here
        pop de : pop bc
        push hl
        ld l,c : ld h,b
        or a : sbc hl,de
        ld c,l : ld b,h
        pop hl
        ld a,b : or c
        j z,cu_1
        ldir
cu_1:   ld hl,(rnum)            ; what is left behind them
        ex de,hl
        push hl
        ex de,hl
        ld e,l : ld d,h
        add hl,hl : add hl,de
        ld c,l : ld b,h
        pop hl
        jp zero

; The last element of the array at oslot moves to place DE, others make room.
insert: ld (want),de
        call theobj7
        dec hl
        ex de,hl
last_to: push de                ; element DE to place want
        call theobj
        push hl
        ld de,(want) : call elem
        ld (tmp),hl
        pop hl : pop de
        call elem
        push hl
        ld de,nbuf
        ldi : ldi : ldi
        pop hl : push hl
        ld de,(tmp) : or a : sbc hl,de
        ld c,l : ld b,h
        pop hl
        ld e,l : ld d,h
        inc de : inc de
        dec hl
        ld a,b : or c
        j z,lt_1
        lddr
lt_1:   ld de,(tmp) : ld hl,nbuf
        ldi : ldi : ldi
        ret

a_unshift: call selfarr
        ld a,(argc) : ld b,a
us_1:   ld a,b : or a
        j z,arrlen
        push bc
        call arg : ld (vslot),hl
        call append
        ld de,0
        call insert
        pop bc
        dec b
        j us_1

a_slice: call selfarr
        call count : ld (rlen),hl
        ld a,1 : call range
piece:  call newr1              ; those elements of this array
pcx_1:   ld hl,(rnum) : ld a,h : or l
        jp z,retr1
        dec hl : ld (rnum),hl
        call selfobj
        ld de,(rfrom)
        push de
        call elem
        rst 18h
        call setr2
        call append
        pop de : inc de : ld (rfrom),de
        j pcx_1

a_splice: call selfarr
        call count : ld (rlen),hl
        ld a,1 : call intarg
        call clip
        ld (rfrom),de : ld (tmp3),de
        ld hl,(rlen) : or a : sbc hl,de
        ld (rnum),hl            ; no number: all of them
        ld a,2 : call intarg
        j c,sp_x
        bit 7,d
        j z,sp_y
        ld de,0
sp_y:   ld hl,(rnum) : rst 20h
        j c,sp_x
        ld (rnum),de
sp_x:   ld hl,(rnum) : push hl
        call piece
        pop hl : ld (rnum),hl
        ld hl,(tmp3) : ld (rfrom),hl
        call selfarr
        call cut
        ld b,3                  ; and the new ones
sp_z:   ld a,(argc) : cp b
        jp c,retr1
        push bc
        ld a,b : call arg : ld (vslot),hl
        call append
        ld de,(tmp3) : push de
        call insert
        pop de : inc de : ld (tmp3),de
        pop bc
        inc b
        j sp_z

a_concat: call selfarr
        call newr1
        ld hl,(callee) : ld a,4 : rst 28h : ld (jslot),hl
        call appall
        ld b,0
ac_1:   ld a,(argc) : cp b
        jp z,retr1
        inc b
        push bc
        ld a,b : call arg
        ld a,(hl) : cp T_ARR
        j z,ac_2
        ld (vslot),hl
        call append
        j ac_3
ac_2:   ld (jslot),hl
        call appall
ac_3:   pop bc
        j ac_1

a_reverse: call selfarr
        push hl
        call count
        ex de,hl
        pop hl
        ld a,d : or e
        j z,rv_x
        dec de
        push hl
        call elem               ; the last one
        ex (sp),hl
        ld de,0 : call elem     ; the first one
        pop de
rvx_1:   rst 20h
        j nc,rv_x
        ld b,3
rvx_2:   ld c,(hl) : ld a,(de)
        ld (hl),a : ld a,c : ld (de),a
        inc hl : inc de : djnz rvx_2
        ld a,e : sub 6 : ld e,a
        j nc,rvx_1
        dec d
        j rvx_1
rv_x:   ld hl,(oslot)
        rst 18h
        ret

a_fill: call selfarr
        call count : ld (rlen),hl
        ld a,2 : call range
        ld a,1 : call argn : ld (vslot),hl
fi_1:   ld hl,(rnum) : ld a,h : or l
        j z,rv_x
        dec hl : ld (rnum),hl
        call theobj
        ld de,(rfrom)
        push de
        call elem
        call putv
        pop de : inc de : ld (rfrom),de
        j fi_1

a_join: call selfarr
        ld a,1 : call argtext
        ld a,(argc) : or a
        j z,jn_1
        ld a,1 : call argn : cp T_UNDEF
        j nz,jn_2
jn_1:   ld hl,v_comma
jn_2:   ld (sepv),hl
a_join1: ld hl,jn_3
        jp build
a_tostr: call selfarr
        j jn_1
jn_3:   ld hl,(sepv) : push hl
        call selfobj
        call putarr
        pop hl : ld (sepv),hl
        ret

; Place of value 1 in the array, or -1.
a_indexof: call a_find
        jp retint
a_includes: call a_find
        ld a,d : rlca
        jp retnc
a_find: call selfarr
        call count : ld (rlen),hl
        ld a,2 : call intarg
        call clip
        ld a,1 : call argn : ld (vslot),hl
af_1:   ld hl,(rlen) : rst 20h
        j z,af_no
        push de
        call theobj
        call elem
        ld de,(vslot)
        call same2
        pop de
        ret z
        inc de
        j af_1
af_no:  ld de,-1
        ret

; The order of a sort without a function: as text, undefined at the end.
n_cmp:  ld hl,(vsp) : inc hl : ld b,(hl)
        ld a,4 : rst 28h : ld a,(hl)
        cp T_UNDEF
        j z,nc_a
        ld a,b : cp T_UNDEF
        j z,nc_low
        call tostrx
        ld hl,(vsp) : inc hl : call tostrx
        call order
        ld hl,0
        cp 2
        j z,nc_x
        j c,nc_low
nc_high: ld hl,1
nc_x:   xor a
        ret
nc_a:   ld a,b : cp T_UNDEF
        ld hl,0
        j z,nc_x
        j nc_high
nc_low: ld hl,-1
        j nc_x

arrtab: db 4,"push",T_NAT : dw a_push
        db 3,"pop",T_NAT : dw a_pop
        db 5,"shift",T_NAT : dw a_shift
        db 7,"unshift",T_NAT : dw a_unshift
        db 5,"slice",T_NAT : dw a_slice
        db 6,"splice",T_NAT : dw a_splice
        db 6,"concat",T_NAT : dw a_concat
        db 7,"reverse",T_NAT : dw a_reverse
        db 4,"fill",T_NAT : dw a_fill
        db 4,"join",T_NAT : dw a_join
        db 8,"toString",T_NAT : dw a_tostr
        db 7,"indexOf",T_NAT : dw a_indexof
        db 8,"includes",T_NAT : dw a_includes
        db 7,"forEach",T_SCR : dw s_each-5
        db 3,"map",T_SCR : dw s_map-5
        db 6,"filter",T_SCR : dw s_filter-5
        db 4,"some",T_SCR : dw s_some-5
        db 5,"every",T_SCR : dw s_every-5
        db 4,"find",T_SCR : dw s_find-5
        db 9,"findIndex",T_SCR : dw s_findx-5
        db 6,"reduce",T_SCR : dw s_reduce-5
        db 4,"sort",T_SCR : dw s_sort-5
        db 0

; Bytecode: no code object, start, parameters, 0. Slot 1 is the function, 2 and 3
; are op_call's; then 4 the array, 5 its length, 6 the place. EACH calls the
; function for that element.
S1      equ -4
S2      equ -8
S4      equ -16
S5      equ -20
S6      equ -24
S7      equ -28
S8      equ -32
S9      equ -36
s_each: dw 0, s_each+6 : db 1, 0, O_BEGIN
ea_1:   db O_MORE : dw ea_2-$
        db O_EACH, O_POP, O_INCL, S6, O_LOOP : dw ea_1-$
ea_2:   db O_RETU
s_map:  dw 0, s_map+6 : db 1, 0, O_BEGIN, O_ARR
ma_1:   db O_MORE : dw ma_2-$
        db O_EACH, O_APPEND, O_INCL, S6, O_LOOP : dw ma_1-$
ma_2:   db O_RET
s_filter: dw 0, s_filter+6 : db 1, 0, O_BEGIN, O_ARR
fk_1:   db O_MORE : dw fk_4-$
        db O_GETL, S4, O_GETL, S6, O_INDEX, O_EACH, O_JF : dw fk_2-$
        db O_APPEND, O_JMP : dw fk_3-$
fk_2:   db O_POP
fk_3:   db O_INCL, S6, O_LOOP : dw fk_1-$
fk_4:   db O_RET
s_some: dw 0, s_some+6 : db 1, 0, O_BEGIN
so_1:   db O_MORE : dw so_3-$
        db O_EACH, O_JF : dw so_2-$
        db O_TRUE, O_RET
so_2:   db O_INCL, S6, O_LOOP : dw so_1-$
so_3:   db O_FALSE, O_RET
s_every: dw 0, s_every+6 : db 1, 0, O_BEGIN
ev_1:   db O_MORE : dw ev_2-$
        db O_EACH, O_JF : dw so_3-$
        db O_INCL, S6, O_LOOP : dw ev_1-$
ev_2:   db O_TRUE, O_RET
s_find: dw 0, s_find+6 : db 1, 0, O_BEGIN
fn_1:   db O_MORE : dw ea_2-$
        db O_GETL, S4, O_GETL, S6, O_INDEX, O_EACH, O_JF : dw fn_2-$
        db O_RET
fn_2:   db O_POP, O_INCL, S6, O_LOOP : dw fn_1-$
s_findx: dw 0, s_findx+6 : db 1, 0, O_BEGIN
fx_1:   db O_MORE : dw fx_3-$
        db O_EACH, O_JF : dw fx_2-$
        db O_GETL, S6, O_RET
fx_2:   db O_INCL, S6, O_LOOP : dw fx_1-$
fx_3:   db O_INT8, -1, O_RET
; Slot 1 function, 2 first value, 5 array, 6 length, 7 place, 8 the answer
s_reduce: dw 0, s_reduce+6
        db 2, 0, O_THIS, O_GETL, S5, O_LENGTH, O_INT8, 0, O_GETL, S2
        db O_GETL, S2, O_UNDEF, O_SEQ, O_JF : dw re_1-$
        db O_GETL, S6, O_JF : dw re_3-$
        db O_GETL, S5, O_GETL, S7, O_INDEX, O_PUTL, S8, O_INCL, S7
re_1:   db O_GETL, S7, O_GETL, S6, O_LT, O_JF : dw re_2-$
        db O_GETL, S1, O_GETL, S8, O_GETL, S5, O_GETL, S7, O_INDEX, O_GETL, S7
        db O_GETL, S5, O_CALL, 4, O_PUTL, S8, O_INCL, S7, O_LOOP : dw re_1-$
re_2:   db O_RET
re_3:   db O_UNDEF, O_CALL, 0   ; nothing at all: an error
; Every element goes to its place among the ones before it, found by halving.
; 4 the array, 5 length, 6 the element, 7 lowest place, 8 highest, 9 between
s_sort: dw 0, s_sort+6
        db 1, 0, O_GETL, S1, O_JNK : dw st_x-$
        db O_NATV : dw n_cmp
st_x:   db O_PUTL, S1, O_BEGIN
srt_1:  db O_MORE : dw srt_e-$
        db O_INT8, 0, O_GETL, S6
srt_n:  db O_GETL, S7, O_GETL, S8, O_LT, O_JF : dw srt_p-$
        db O_GETL, S7, O_GETL, S8, O_ADD, O_INT8, 1, O_SHR
        db O_GETL, S1, O_GETL, S4, O_GETL, S6, O_INDEX
        db O_GETL, S4, O_GETL, S9, O_INDEX, O_CALL, 2, O_INT8, 0, O_LT, O_JF : dw srt_h-$
        db O_GETL, S9, O_PUTL, S8, O_JMP : dw srt_l-$
srt_h:  db O_GETL, S9, O_INC, O_PUTL, S7
srt_l:  db O_POP, O_LOOP : dw srt_n-$
srt_p:  db O_POP, O_MOVE, O_INCL, S6, O_LOOP : dw srt_1-$
srt_e:  db O_GETL, S4, O_RET

op_begin: call enter            ; the array, its length, and 0
        call this
        cp T_ARR
        jp nz,se_bad
        push hl : push af
        call count
        push hl
        xor a : push af
        ld hl,0
        jp pushm
local:  ld hl,(fp)              ; HL = where the variable with operand A is
        add a,l : ld l,a
        ret c
        dec h
        ret
op_more: ld a,S6 : call local   ; place < length? otherwise jump
        inc hl
        push hl
        rst 10h : ex de,hl
        pop hl
        inc hl : inc hl : inc hl : inc hl
        rst 10h
        ex de,hl : rst 20h
        jp c,skip2
        jp op_jmp
op_each: ld a,S1 : call local   ; function(element, place, array)
        rst 18h
        push hl : push af
        ld a,S6 : call local
        inc hl : rst 10h
        push hl
        ex de,hl
        ld a,S4 : call local
        inc hl : rst 10h        ; the array
        push hl
        push de
        call count
        pop de
        ex de,hl : rst 20h
        ex de,hl
        pop hl
        j nc,ec_1               ; it has become shorter
        push hl
        call elem
        rst 18h
        j ec_2
ec_1:   push hl
        ld a,T_UNDEF
        ld hl,0
ec_2:   pop de                  ; the array
        ld (tmp),de
        pop de                  ; the place
        push hl : push af
        push de
        xor a : push af
        ld hl,(tmp) : push hl
        ld a,T_ARR : push af
        xor a : ld (mcall),a
        ld a,3
        jp cl_n
op_move: pop af : pop hl        ; for sort: element slot 6 to place slot 7
        ld (want),hl
        call enter
        ld a,S4 : call local : ld (oslot),hl
        ld a,S6 : call local : inc hl : rst 10h
        ex de,hl
        call last_to
        jp nextm

; ------------------------------------------------------------------ strings
c_slice: call selfstr
        ld a,1 : call range
part:   ld hl,pt_1x             ; a new string: rnum characters from rfrom on
        jp build
pt_1x:  call selfobj
        call body1
        ld de,(rfrom) : add hl,de
        ld bc,(rnum)
        jp outn

c_substring: call selfstr       ; below 0 is 0; the smaller one first
        ld a,1 : call intarg
        call clip0
        ld (rfrom),de
        ld a,2 : call intarg
        j nc,ss_1
        ld de,(rlen)
ss_1:   call clip0
        ld hl,(rfrom)
        rst 20h
        j c,ss_2
        ld (rfrom),de
        ex de,hl
ss_2:   call rg_2
        j part

c_substr: call selfstr          ; start, how many
        ld a,1 : call intarg
        call clip
        ld (rfrom),de
        ld hl,(rlen) : or a : sbc hl,de
        ld (rnum),hl
        ld a,2 : call intarg
        j c,part
        bit 7,d
        j z,sb_1
        ld de,0
sb_1:   ld hl,(rnum) : rst 20h
        j c,part
        ld (rnum),de
        j part

c_charat: call charpos
        jp c,n_str0
        ld a,(hl)
        jp onechar
charpos: ld a,1 : call intarg   ; HL = where character value 1 is; C = 1: nowhere
        push de
        call selfstr
        pop de
        ex de,hl
        or a : sbc hl,bc : add hl,bc
        ccf
        ret c
        add hl,de
        or a
        ret
c_code: call charpos
        jp c,nan
        ld l,(hl) : ld h,0
        xor a
        ret

; Looks for the string at HL in this one, from rfrom on: DE = where; C = 1: nowhere,
; then it is -1.
strfind: call body
        ld (ent),hl : ld (flen),bc
ff_1:   ld hl,(rfrom) : ld de,(flen) : add hl,de
        ex de,hl
        ld hl,(rlen) : rst 20h
        ld de,-1
        ret c
        call strat
        ld de,(rfrom)
        ret z
        inc de : ld (rfrom),de
        j ff_1
strat:  call selfobj            ; Z = 1: the text at ent is at rfrom
        ld de,(rfrom) : add hl,de
        ld a,HEAD : rst 28h
        ld de,(ent) : ld bc,(flen)
fa_1:   ld a,b : or c
        ret z
        ld a,(de) : inc de
        cpi
        j z,fa_1
        ret

c_indexof: call c_find
        jp retint
c_find: ld a,1 : call argtext
        push hl
        call selfstr
        ld a,2 : call intarg
        call clip0
        ld (rfrom),de
        pop hl
        j strfind
c_includes: call c_find
        jp retnc
c_lastidx: ld a,1 : call argtext
        push hl
        call selfstr
        pop hl
        call body : ld (ent),hl : ld (flen),bc
        ld hl,(rlen) : or a : sbc hl,bc
        j c,cl_no
cl_1x:  ld (rfrom),hl
        call strat
        ld de,(rfrom)
        jp z,retint
        ex de,hl
        ld a,h : or l
        dec hl
        j nz,cl_1x
cl_no:  ld hl,-1
        xor a
        ret
c_starts: ld de,0
cw_1:   push de
        ld a,1 : call argtext
        push hl
        call selfstr
        pop hl
        call body : ld (ent),hl : ld (flen),bc
        pop de : ld (rfrom),de
        ex de,hl : add hl,bc : ex de,hl
        ld hl,(rlen) : rst 20h
        ccf
        jp nc,retbool
        call strat
        scf
        jp z,retbool
        or a
        jp retbool
c_ends: ld a,1 : call argtext
        call body
        push bc
        call selfstr
        pop de
        ld l,c : ld h,b
        or a : sbc hl,de
        ex de,hl
        j nc,cw_1
        or a
        jp retbool

c_upper: ld a,'a'
        j ca_1x
c_lower: ld a,'A'
ca_1x:  ld (qchar),a
        call selfstr
        ld hl,ca_2
        jp build
ca_2:   call selfobj
        call body1
        ld a,(qchar) : ld d,a
ca_3:   ld a,b : or c
        ret z
        ld a,(hl) : sub d
        cp 26
        ld a,(hl)
        j nc,ca_4
        xor 20h
ca_4:   call outc
        inc hl : dec bc
        j ca_3

c_trim: ld b,3
ct_1:   push bc
        call selfstr
        pop de
        push hl
        bit 0,d
        call nz,trims
        pop de
        or a : sbc hl,de
        ld (rfrom),hl : ld (rnum),bc
        jp part

c_repeat: call selfstr
        ld a,1 : call intarg
        bit 7,d
        ld hl,e_length
        jp nz,error
        ld (rnum),de
        ld hl,cr_1
        jp build
cr_1:   ld de,(rnum)
cr_2:   ld a,d : or e
        ret z
        ld hl,(rlen) : ld a,h : or l
        ret z
        push de
        call selfobj
        call body1 : call outn
        pop de : dec de
        j cr_2

c_padstart: ld a,1
        j cp_a
c_padend: xor a
cp_a:   ld (argi),a
        ld a,(argc) : cp 2
        ld a,2 : call nc,argtext
        call selfstr
        ld a,1 : call intarg
        ld hl,(rlen) : ex de,hl
        or a : sbc hl,de
        j c,cp_b
        bit 7,h
        j z,cp_c
cp_b:   ld hl,0
cp_c:   ld (rnum),hl
        ld hl,cp_d
        jp build
cp_d:   ld a,(argi) : or a
        call z,cp_self
        ld a,(argc) : cp 2
        ld a,2
        ld hl,v_space
        call nc,arg             ; with what
        call body
        ld a,b : or c
        j z,cp_g
        ld de,(rnum)
cp_e:   push hl : push bc
cp_f:   ld a,d : or e
        j z,cp_h
        ld a,(hl) : inc hl
        call outc
        dec de : dec bc
        ld a,b : or c
        j nz,cp_f
        pop bc : pop hl
        j cp_e
cp_h:   pop bc : pop hl
cp_g:   ld a,(argi) : or a
        ret z
cp_self: call selfobj
        call body1
        jp outn
v_space: db T_STR : dw chartab+32*6

c_split: ld a,1 : call argtext
        call selfstr
        call newr1
        ld a,1 : call argn : cp T_UNDEF
        j z,sl_all
        ld hl,0 : ld (tmp3),hl
        ld a,1 : call arg
        call body
        ld a,b : or c
        j z,sl_ch
slx_a:   ld hl,(tmp3) : ld (rfrom),hl ; the piece that starts here
        ld a,1 : call arg
        call strfind
        j c,sl_end
        ld hl,(tmp3) : ld (rfrom),hl
        push de
        ex de,hl
        or a : sbc hl,de
        call sl_add
        pop de
        ld hl,(flen) : add hl,de
        ld (tmp3),hl
        j slx_a
sl_end: ld de,(tmp3)
slx_b:   ld (rfrom),de
        ld hl,(rlen) : or a : sbc hl,de
        call sl_add
        jp retr1
sl_all: ld de,0
        j slx_b
sl_ch:  ld de,(tmp3)            ; '': the characters
        ld hl,(rlen) : rst 20h
        jp z,retr1
        push de
        call selfobj
        call body1
        pop de
        add hl,de
        inc de : ld (tmp3),de
        ld a,(hl)
        call onechar
        call setr2
        call append
        j sl_ch
sl_add: ld (rnum),hl
        call part
        call setr2
        jp append

; The first place where value 1 is becomes value 2; or all of them.
c_replall: ld a,1
        j rc_1
c_replace: xor a
rc_1:   ld (argi),a
        ld a,1 : call argtext
        ld a,2 : call argtext
        call selfstr
        ld hl,rc_2
        jp build
rc_2:   ld hl,0 : ld (rnum),hl  ; done until here
rc_3:   ld hl,(rnum) : ld (rfrom),hl
        ld a,1 : call argtext
        call strfind
        j c,rc_4
        call rc_5
        ld a,2 : call argtext
        call outstr
        ld hl,(rfrom) : ld de,(flen) : add hl,de : ld (rnum),hl
        ld a,(argi) : or a
        j z,rc_4
        ld a,d : or e
        j nz,rc_3
rc_4:   ld hl,(rlen) : ld (rfrom),hl
rc_5:   call selfobj            ; from rnum to rfrom
        call body1
        ld de,(rnum) : add hl,de
        push hl
        ld hl,(rfrom) : or a : sbc hl,de
        ld c,l : ld b,h
        pop hl
        jp outn

c_tostr: call self
        rst 18h
        ret

n_chr:  ld a,(argc) : or a      ; String.fromCharCode
        jp z,n_str0
        dec a
        j nz,ch_1
        inc a : call intarg
        ld a,e
        jp onechar
ch_1:   ld a,(argc) : ld b,a     ; numbers first: nothing may be made in ch_2
ch_4:   push bc
        ld a,b : call intarg
        pop bc
        djnz ch_4
        ld hl,ch_2
        jp build
ch_2:   ld b,0
ch_3:   ld a,(argc) : cp b
        ret z
        inc b
        push bc
        ld a,b : call intarg
        ld a,e : call outc
        pop bc
        j ch_3

strtab: db 5,"slice",T_NAT : dw c_slice
        db 9,"substring",T_NAT : dw c_substring
        db 6,"substr",T_NAT : dw c_substr
        db 6,"charAt",T_NAT : dw c_charat
        db 10,"charCodeAt",T_NAT : dw c_code
        db 7,"indexOf",T_NAT : dw c_indexof
        db 11,"lastIndexOf",T_NAT : dw c_lastidx
        db 8,"includes",T_NAT : dw c_includes
        db 10,"startsWith",T_NAT : dw c_starts
        db 8,"endsWith",T_NAT : dw c_ends
        db 11,"toUpperCase",T_NAT : dw c_upper
        db 11,"toLowerCase",T_NAT : dw c_lower
        db 4,"trim",T_NAT : dw c_trim
        db 6,"repeat",T_NAT : dw c_repeat
        db 8,"padStart",T_NAT : dw c_padstart
        db 6,"padEnd",T_NAT : dw c_padend
        db 5,"split",T_NAT : dw c_split
        db 7,"replace",T_NAT : dw c_replace
        db 10,"replaceAll",T_NAT : dw c_replall
        db 8,"toString",T_NAT : dw c_tostr
        db 0

; ------------------------------------------------------------------ numbers
numtab: db 7,"toFixed",T_NAT : dw d_fixed
        db 8,"toString",T_NAT : dw d_tostr
        db 0
d_fixed: ld a,1 : call intarg
        ld a,d : or a
        j nz,df_bad
        ld a,e : cp 21
        jp nc,df_bad
        ld (fprec),a
        call self
        call tonum
        cp T_SPEC
        jp z,tostr
        call tofloat
        ld hl,df_2
        jp build
df_2:   ld a,2
        jp of_cut
df_bad: ld hl,e_char
        jp error

d_tostr: ld a,1 : call intarg   ; in base 2 to 36
        j nc,ds_1
        ld e,10
ds_1:   ld a,e : ld (base),a
        cp 10
        j z,ds_2
        cp 2
        j c,df_bad
        cp 37
        j nc,df_bad
        call self
        cp T_BOOL
        j z,ds_2
        cp T_SPEC
        j z,ds_2
        call tofloat
        ld hl,fx
        ld a,(hl) : rlca : and 1 : ld (neg),a
        res 7,(hl)
        call to32f
        ld ix,ftxt+34
        ld (ix+0),0
ds_3:   call divbase
        cp 10
        j c,ds_4
        add a,27h
ds_4:   add a,'0'
        dec ix
        ld (ix+0),a
        ld a,h : or l : or d : or e
        j nz,ds_3
        ld a,(neg) : or a
        j z,ds_5
        dec ix
        ld (ix+0),'-'
ds_5:   ld (tmp3),ix
        ld hl,ds_6
        jp build
ds_6:   ld hl,(tmp3)
        jp outs
ds_2:   call self
        jp tostr
divbase: ld a,(base) : ld c,a   ; DE, HL = DE, HL / base, A = what is left
        ld b,32
        xor a
dv_1:   add hl,hl : rl e : rl d : rla
        cp c
        j c,dv_2
        sub c : inc l
dv_2:   djnz dv_1
        ret

n_number: ld a,(argc) : or a
        ld hl,0
        ret z
        ld a,1
num1:   call argn               ; A, HL = value A as a number
        call nonum1
        rst 18h
        ret

n_isnan: ld a,1 : call num1
        call isnan
        jp retbool
isnan:  cp T_SPEC               ; C = 1: yes
        j nz,in_no
        ld a,l : or a
        j nz,in_no
        scf
        ret
in_no:  or a
        ret
n_isfin: ld a,1 : call num1
        cp T_SPEC
        scf
        jp nz,retbool
        or a
        jp retbool
n_isint: ld a,1 : call argn     ; Number.isInteger
        or a
        scf
        jp z,retbool
        cp T_FLT
        j nz,ii_no
        call tofloat
        call unpack
        cp 14
        ccf
        jp c,retbool
        or a
        j m,ii_no
        ld e,a : ld d,0
        ld hl,ftxt+1 : add hl,de
        ld a,14 : sub e : ld b,a
ii_1:   ld a,(hl) : or a
        j nz,ii_no
        inc hl : djnz ii_1
        scf
        jp retbool
ii_no:  or a
        jp retbool

n_pint: ld a,2 : call intarg    ; parseInt(text, base)
        push de
        ld a,1 : call argtext
        call body
        call trims
        xor a : ld (neg),a
        ld a,b : or c
        j z,pi_nan
        ld a,(hl) : cp '-'
        j nz,pi_1
        ld a,1 : ld (neg),a
        j pi_2
pi_1:   cp '+'
        j nz,pi_3
pi_2:   inc hl : dec bc
pi_3:   pop de
        ld a,e : or a
        j z,pi_4
        cp 16
        j nz,pi_5
pi_4:   ld e,10                 ; 0x...
        or a
        j z,pi_6
        ld e,a
pi_6:   ld a,b : or a
        j nz,pi_7
        ld a,c : cp 2
        j c,pi_5
pi_7:   ld a,(hl) : cp '0'
        j nz,pi_5
        inc hl : ld a,(hl) : dec hl
        or 20h : cp 'x'
        j nz,pi_5
        inc hl : inc hl : dec bc : dec bc
        ld e,16
pi_5:   ld a,e : cp 10
        j z,pi_10
        cp 37
        jp nc,nan
        cp 2
        jp c,nan
        push bc
        call digits
        pop hl
        or a : sbc hl,bc
        jp z,nan                ; no digit at all
        ld hl,(neg) : push hl
        call from32u
        pop de
        bit 0,e
        ret z
signed: call setr2              ; the number A, HL the other way
        ld hl,r2 : call tofloat
        ld a,(fx) : or a
        j z,sd_1
        xor 80h : ld (fx),a
sd_1:   ld hl,fx : ld de,DAC : call copy8
        jp fromdac
pi_10:  push hl                 ; how many digits?
        ld de,0
pi_8:   ld a,b : or c
        j z,pi_9
        ld a,(hl) : inc hl : dec bc
        call isdigit
        j c,pi_9
        inc de
        j pi_8
pi_9:   pop hl
        ld c,e : ld b,d
        ld a,b : or c
        jp z,nan
        call parsed
        ret
pi_nan: pop de
        jp nan

n_pflt: ld a,1 : call argtext   ; parseFloat(text): as much of it as is a number
        call body
        call trims
        ld a,b : or a
        j z,pf_1
        ld c,60
pf_1:   ld a,c : cp 60
        j c,pf_2
        ld c,60
pf_2:   ld b,0
        xor a : ld (neg),a
        ld a,c : or a
        jp z,nan
        ld a,(hl) : cp '-'
        j nz,pf_3
        ld a,1 : ld (neg),a
        j pf_4
pf_3:   cp '+'
        j nz,pf_5
pf_4:   inc hl : dec c
pf_5:   ld a,(hl) : cp 'I'
        j nz,pf_6
        ld a,c : cp 8
        jp c,nan
        ld de,w_inf : ld b,8
pf_8:   ld a,(de) : cp (hl)
        jp nz,nan
        inc hl : inc de : djnz pf_8
        jp infsign
pf_6:   ld a,c : or a
        jp z,nan
        push hl : push bc
        ld a,(neg) : push af
        call parsed
        pop de
        pop bc : ex (sp),hl
        j nc,pf_7
        dec c
        ld a,d : ld (neg),a
        pop de
        j pf_6
pf_7:   pop hl
        ret

; --------------------------------------------------------------------- Math
; First what a call does, or 0.
mathtab: dw 0
        db 3,"abs",T_NAT : dw m_abs
        db 3,"max",T_NAT : dw m_max
        db 3,"min",T_NAT : dw m_min
        db 4,"sign",T_NAT : dw m_sign
        db 5,"floor",T_NAT : dw m_floor
        db 4,"ceil",T_NAT : dw m_ceil
        db 5,"round",T_NAT : dw m_round
        db 5,"trunc",T_NAT : dw m_trunc
        db 6,"random",T_NAT : dw m_random
        db 4,"sqrt",T_NAT : dw m_sqrt
        db 3,"pow",T_NAT : dw m_pow
        db 3,"sin",T_NAT : dw m_sin
        db 3,"cos",T_NAT : dw m_cos
        db 3,"tan",T_NAT : dw m_tan
        db 4,"atan",T_NAT : dw m_atan
        db 5,"atan2",T_NAT : dw m_atan2
        db 3,"exp",T_NAT : dw m_exp
        db 3,"log",T_NAT : dw m_log
        db 2,"PI",T_FLT : dw o_pi
        db 1,"E",T_FLT : dw o_e
        db 0
o_pi:   dw HEAD+8, o_pi : db K_STR, 41h,31h,41h,59h,26h,53h,58h,98h
o_e:    dw HEAD+8, o_e : db K_STR, 41h,27h,18h,28h,18h,28h,45h,90h

m_one:  ld a,1 : call argn      ; HL = where value 1 is, a number; A = its tag. Whole
        call nonum1             ; ones and NaN and so on are the answer of who
        or a                    ; called this
        j z,mo_r
        cp T_FLT
        ret z
mo_r:   pop de
        rst 18h
        ret
m_dac:  call tofloat            ; the number at HL to DAC
        ld hl,fx : ld de,DAC : call copy8
        ld a,8 : ld (VALTYP),a
        ret
m_abs:  ld a,1 : call num1
        or a
        j nz,mb_1
        bit 7,h
        ret z
        jp signed
mb_1:   cp T_SPEC
        j nz,mb_2
        ld a,l : or a
        jp z,nan
        ld a,1
        jp special
mb_2:   call setr2
        ld hl,r2 : call below
        or a
        ld hl,r2
        j nz,mb_3
        rst 18h
        ret
mb_3:   rst 18h
        jp signed
m_sign: ld a,1 : call num1
        call setr2
        call isnan
        jp c,nan
        ld hl,r2 : call iszero
        jp z,fd_z
        ld hl,r2 : call below
        or a
        ld hl,1
        ret z
        ld hl,-1
        xor a
        ret
m_trunc: call m_one
        call m_dac
        ld ix,30BEh
mr_1:   call math
        jp fromdac
m_floor: call m_one
        call m_dac
mr_2:   ld ix,30CFh
        j mr_1
m_ceil: call m_one              ; -floor(-x)
        call m_dac
        ld a,(DAC) : xor 80h : ld (DAC),a
        ld ix,30CFh : call math
        ld a,(DAC) : or a
        j z,mc_1
        xor 80h : ld (DAC),a
mc_1:   jp fromdac
m_round: call m_one             ; floor(x + 0.5)
        ld a,(hl)
        call tofloat
        ld a,(fx) : and 7Fh : cp 4Eh ; it has no fraction
        j nc,mn_2
        ld hl,fx : ld de,DAC : call copy8
        ld hl,half : ld de,ARG : call copy8
        ld a,8 : ld (VALTYP),a
        ld ix,269Ah : call math
        j mr_2
mn_2:   ld a,1 : jp num1

m_random: ld hl,one : ld de,DAC : call copy8
        ld a,8 : ld (VALTYP),a
        ld ix,2BDFh
        call math
        jp fromdac
m_sqrt: ld a,1 : call num1
        cp T_SPEC
        j nz,mq_1
        ld a,l : cp 2
        ret nz
        jp nan
mq_1:   call setr2
        ld hl,r2 : call tofloat
        ld hl,root
        call safe
        jp nz,nan
        jp fromdac
m_pow:  ld a,2 : call argn      ; the two values as pow2 wants them
        ld (ent),hl
        ld a,1 : call argn
        ld de,(vsp) : ld (vsp0),de
        ld de,0 : push de       ; with the return address: 4 bytes, no value for gc
        rst 18h
        push hl : push af
        ld hl,(ent) : rst 18h
        push hl : push af
        ld (vsp),sp
        call pow2
        ex de,hl
        pop hl : pop hl : pop hl : pop hl
        pop hl
        ld hl,(vsp0) : ld (vsp),hl
        ex de,hl
        ret
        var vsp0, 2
        var flen, 2
m_sin:  ld ix,29ACh
        j mfx_1
m_cos:  ld ix,2993h
        j mfx_1
m_tan:  ld ix,29FBh
        j mfx_1
m_atan: ld a,1 : call num1
        ld ix,2A14h
        cp T_SPEC
        j nz,mf_0
        ld a,l : or a
        jp z,nan
        dec a : ld (neg),a
halfpi: ld hl,o_pi2 : ld de,DAC : call copy8
        ld a,(neg) : or a
        jp z,fromdac
        ld a,(DAC) : or 80h : ld (DAC),a
        jp fromdac
o_pi2:  db 41h,15h,70h,79h,63h,26h,79h,49h
m_exp:  ld a,1 : call num1
        ld ix,2B4Ah
        cp T_SPEC
        j nz,mf_0
        ld a,l : cp 2           ; -Infinity
        ld a,T_SPEC
        ret nz
        jp fd_z2
m_log:  ld a,1 : call num1
        ld ix,2A72h
        cp T_SPEC
        j nz,mg_1
        ld a,l : cp 2
        ld a,T_SPEC
        ret nz
        jp nan
mg_1:   push af : push hl
        or h : or l
        pop hl
        j nz,mg_2
        pop af
        ld a,2                  ; log(0)
        jp special
mg_2:   pop af
        j mf_0
mfx_1:   push ix
        ld a,1 : call num1
        pop ix
        cp T_SPEC
        jp z,nan
mf_0:   call setr2
        push ix
        ld hl,r2 : call m_dac
        pop ix
        call math
        jp nc,fromdac
        cp 6
        jp nz,nan
        ld hl,r2 : call below   ; exp(-1000)
        or a
        j nz,fd_z2
        inc a                   ; exp(1000)
        jp special
fd_z2:  xor a : ld h,a : ld l,a
        ret
m_atan2: ld a,1 : call num1     ; the angle of the point y, x
        call setr2
        ld a,2 : call num1
        ld (r3),a : ld (r3+1),hl
        ld hl,r3 : ld (pb),hl : call class
        cp 3
        jp nz,nan
        ld hl,r2 : ld (pa),hl : call class
        cp 3
        jp nz,nan
        ld hl,r2 : call below : ld (neg),a
        ld hl,r3 : call iszero
        j nz,mtx_1
        ld hl,r2 : call iszero
        jp z,fd_z2
        j halfpi
mtx_1:   ld a,(neg) : push af
        call operands
        ld ix,289Fh : call math
        ld ix,2A14h : call math
        ld hl,r3 : call below
        pop bc
        or a
        jp z,fromdac
        ld a,b : or a           ; left: pi more, or less
        ld hl,o_pi+HEAD : ld de,ARG : call copy8
        ld ix,269Ah
        j z,mt_2
        ld ix,268Ch
mt_2:   call math
        jp fromdac

m_max:  ld a,4                  ; which order the new one must have
        ld hl,2                 ; from -Infinity
        j mm_0
m_min:  ld a,1
        ld hl,1
mm_0:   ld (mask),a
        ld a,T_SPEC
        call setr2
        ld b,0
mm_1:   ld a,(argc) : cp b
        j z,mm_x
        inc b
        push bc
        ld a,b : call argn
        cp T_UNDEF
        jp z,mm_nan
        call tonum
        push hl
        rst 18h
        call isnan
        pop hl
        j c,mm_nan
        ld (pa),hl
        ld de,r2 : ld (pb),de
        ld hl,r2+1 : ld a,(r2) : cp T_SPEC
        j nz,mm_2
        ld a,(hl) : or a
        j z,mm_3                ; NaN stays
mm_2:   ld hl,(pa) : call class : ld b,a
        ld hl,r2 : call class : ld c,a
        call or_2
        ld hl,mask : and (hl)
        j z,mm_3
        ld hl,(pa)
        rst 18h
        call setr2
mm_3:   pop bc
        j mm_1
mm_nan: call nan
        call setr2
        j mm_3
mm_x:   ld hl,r2
        rst 18h
        ret

; --------------------------------------------------------- Object and Array
objtab: dw 0
        db 4,"keys",T_NAT : dw j_keys
        db 6,"values",T_NAT : dw j_values
        db 7,"entries",T_NAT : dw j_entries
        db 0
arrmod: dw n_array
        db 7,"isArray",T_NAT : dw j_isarr
        db 0
strmod: dw n_string
        db 12,"fromCharCode",T_NAT : dw n_chr
        db 0
nummod: dw n_number
        db 9,"isInteger",T_NAT : dw n_isint
        db 8,"isFinite",T_NAT : dw n_isfin
        db 5,"isNaN",T_NAT : dw n_isnan
        db 8,"parseInt",T_NAT : dw n_pint
        db 10,"parseFloat",T_NAT : dw n_pflt
        db 0
boolmod: dw n_bool
        db 0
conmod: dw 0
        db 3,"log",T_NAT : dw n_print
        db 0

j_isarr: ld a,1 : call argn
        cp T_ARR
        scf
        jp z,retbool
        or a
        jp retbool

n_array: call newr1             ; Array(5), Array(1, 2, 3)
        ld a,(argc) : dec a
        j nz,ny_1
        inc a : call arg
        ld a,(hl) : or a
        j nz,ny_1
        inc hl : ld e,(hl) : inc hl : ld d,(hl)
        bit 7,d
        ld hl,e_length
        jp nz,error
        ld a,d : or e
        j z,ny_x
        dec de
        ld hl,undef : ld (vslot),hl
        call setel
        j ny_x
ny_1:   ld b,0
ny_2:   ld a,(argc) : cp b
        j z,ny_x
        inc b
        push bc
        ld a,b : call arg : ld (vslot),hl
        call append
        pop bc
        j ny_2
ny_x:   jp retr1

; Object.keys and so on; also for (x in ...), where the value is on the stack.
j_keys: xor a
        j jk_1
j_values: ld a,1
        j jk_1
j_entries: ld a,2
jk_1:   ld (argi),a
        ld a,1 : call argn
        cp T_UNDEF
        jp z,gp_bad
        cp T_NULL
        jp z,gp_bad
        j keysof
op_keys: call enter
        xor a : ld (argi),a
        ld hl,(vsp) : inc hl
        call keysof
        jp one1
; A, HL = a new array with the names in the value at HL; argi 1: values, 2: both.
keysof: ld (kslot),hl
        call newr1
        ld hl,0 : ld (num),hl
ks_1:   ld hl,(kslot)
        rst 18h
        cp T_ARR
        j z,ks_arr
        cp T_STR
        j z,ks_str
        cp T_OBJ
        j nz,ny_x
        push hl
        call count
        ld de,(num) : rst 20h
        pop hl
        j z,ny_x
        call elem
        push hl
        rst 18h
        call ks_r3
        pop hl
        inc hl : inc hl : inc hl
        rst 18h
        call setr2
        ld hl,(num) : inc hl
        j ks_2
ks_str: call body1
        push hl
        ld l,c : ld h,b
        ld de,(num) : rst 20h
        pop hl
        j z,ny_x
        add hl,de
        ld a,(hl)
        call onechar
        j ks_3
ks_arr: push hl
        call count
        ld de,(num) : rst 20h
        pop hl
        j z,ny_x
        call elem
        rst 18h
ks_3:   call setr2
        ld hl,(num)             ; the number, as text
        xor a
        call ks_r3
        ld hl,r3 : call tostrx
        ld hl,(num)
ks_2:   inc hl : ld (num),hl
        ld hl,r1 : ld (oslot),hl
        ld hl,r2
        ld a,(argi) : or a
        j z,ks_key
        dec a
        j z,ks_add
        call newarr             ; [name, value]: a new array
        ld (r4+1),hl
        ld a,T_ARR : ld (r4),a
        ld hl,r4 : ld (oslot),hl
        ld hl,r3 : ld (vslot),hl
        call append
        ld hl,r2 : ld (vslot),hl
        call append
        ld hl,r1 : ld (oslot),hl
        ld hl,r4
        j ks_add
ks_key: ld hl,r3
ks_add: ld (vslot),hl
        call append
        jp ks_1
ks_r3:  ld (r3),a : ld (r3+1),hl
        ret

; -------------------------------------------------- functions on their own
; The variables that are there from the start. A cell gets its value when the
; program names it: see global.
cellinit: push hl               ; HL = the cell
        ld a,(hl) : sub CNAME : ld (slen),a
        xor a : ld (slen+1),a
        ld a,CNAME : rst 28h : ld (sptr),hl
        ld hl,nattab
        call sfind
        ex de,hl
        pop hl
        ld bc,7 : add hl,bc
        ld (hl),0
        cp T_UNDEF
        j z,ci_1
        ld (hl),F_OWN
ci_1:   inc hl : ld (hl),a : inc hl : ld (hl),e : inc hl : ld (hl),d
        ret

nattab: db 5,"print",T_NAT : dw n_print
        db 7,"console",T_MOD : dw conmod
        db 5,"input",T_NAT : dw n_input
        db 6,"String",T_MOD : dw strmod
        db 6,"Number",T_MOD : dw nummod
        db 7,"Boolean",T_MOD : dw boolmod
        db 8,"parseInt",T_NAT : dw n_pint
        db 10,"parseFloat",T_NAT : dw n_pflt
        db 5,"isNaN",T_NAT : dw n_isnan
        db 8,"isFinite",T_NAT : dw n_isfin
        db 3,"NaN",T_SPEC : dw 0
        db 8,"Infinity",T_SPEC : dw 1
        db 4,"Math",T_MOD : dw mathtab
        db 6,"Object",T_MOD : dw objtab
        db 5,"Array",T_MOD : dw arrmod
        db 5,"Error",T_NAT : dw n_error
        db 9,"TypeError",T_NAT : dw n_terror
        db 10,"RangeError",T_NAT : dw n_rerror
        db 3,"run",T_NAT : dw n_run
        db 5,"files",T_NAT : dw n_files
        db 3,"mem",T_NAT : dw n_mem
        db 4,"exit",T_NAT : dw n_exit
        db 3,"cls",T_NAT : dw n_cls
        db 6,"locate",T_NAT : dw n_locate
        db 6,"screen",T_NAT : dw n_screen
        db 5,"color",T_NAT : dw n_color
        db 4,"plot",T_NAT : dw n_plot
        db 4,"line",T_NAT : dw n_line
        db 3,"box",T_NAT : dw n_box
        db 5,"sound",T_NAT : dw n_sound
        db 4,"beep",T_NAT : dw n_beep
        db 3,"psg",T_NAT : dw n_psg
        db 3,"key",T_NAT : dw n_key
        db 5,"stick",T_NAT : dw n_stick
        db 4,"trig",T_NAT : dw n_trig
        db 5,"ticks",T_NAT : dw n_ticks
        db 5,"sleep",T_NAT : dw n_sleep
        db 4,"peek",T_NAT : dw n_peek
        db 4,"poke",T_NAT : dw n_poke
        db 5,"vpeek",T_NAT : dw n_vpeek
        db 5,"vpoke",T_NAT : dw n_vpoke
        db 0

n_print: ld b,0
np_1:   ld a,(argc) : cp b
        j z,np_x
        ld a,b : or a
        ld a,' '
        call nz,putc
        inc b
        push bc
        ld a,1 : ld (screen),a
        ld a,b : call arg
        ld a,(hl) : cp T_STR
        j z,np_2
        call show
        j np_3
np_2:   call outstr
np_3:   pop bc
        j np_1
np_x:   call newline
        jp retnone

n_input: ld a,1 : ld (screen),a
        ld a,(argc) : or a
        j z,nq_1
        ld a,1 : call argtext
        ld a,1 : ld (screen),a
        call outstr
nq_1:   call readline
        jp c,dobreak
        ld (nptr),hl
        ld hl,nq_2
        jp build
nq_2:   ld hl,(nptr)
        jp outs

n_mem:  call gc                 ; free bytes
        ld hl,STACK-RESERVE : ld de,(hp)
        or a : sbc hl,de
        xor a
        ret

n_string: ld a,(argc) : or a
        jp z,n_str0
        ld a,1 : call argtext
        rst 18h
        ret
n_bool: ld a,1 : call argn
        rst 18h
        call truth
        scf
        jp nz,retbool
        or a
        jp retbool

; Errors made in a program. These come last: new works for what is from here on.
n_error: ld hl,o_error
        j nr_e
n_terror: ld hl,o_typeerr
        j nr_e
n_rerror: ld hl,o_rangeerr
nr_e:   push hl
        ld a,1 : call argn : cp T_UNDEF
        ld hl,o_empty
        ld a,T_STR
        j z,nr_f
        ld a,1 : call argtext
        rst 18h
nr_f:   call setr2
        pop hl
        jp newerr
