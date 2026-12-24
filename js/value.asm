; Values: what they are as a number, as text, as a condition.

; Is the value A, HL false? Z = 1: yes. BC and DE stay.
truth:  cp T_STR
        j z,tr_str
        j nc,tr_yes
        cp T_NAT
        j nc,tr_yes
        cp T_UNDEF
        ret z
        cp T_NULL
        ret z
        ld a,h : or l
        ret
tr_yes: or 1
        ret
tr_str: ld a,(hl) : sub HEAD : inc hl : or (hl)
        ret

op_not: pop af : pop hl
        call truth
        jp z,op_true
        jp op_false

op_typeof: pop af : pop hl
        ld de,o_string
        cp T_STR
        j z,to_1
        ld de,o_number
        cp T_FLT
        j z,to_1
        cp T_UNDEF
        j c,to_1
        ld de,o_undef
        j z,to_1
        ld de,o_boolean
        cp T_BOOL
        j z,to_1
        cp T_MOD
        j nz,to_2
        rst 10h : ld a,h : or l ; a function if it can be called
        ld a,T_OBJ
        j z,to_2
        ld a,T_NAT
to_2:   ld de,o_function
        cp T_NAT
        j z,to_1
        cp T_SCR
        j z,to_1
        cp T_FUN
        j z,to_1
        ld de,o_object
to_1:   ex de,hl
        ld a,T_STR
        jp push

; ---------------------------------------------------------------- as a number
putat:  ex de,hl                ; the value A, HL to DE; HL is that, then
        ld (hl),a : inc hl : ld (hl),e : inc hl : ld (hl),d
        dec hl : dec hl
        ret

; Makes the value at HL a number, there: on the stack or in r1 and so on. A = its
; tag, HL stays. vsp must be right.
tonum:  ld a,(hl) : cp T_SPEC+1
        ret c
        cp T_FLT
        ret z
        cp T_STR
        j z,tn_str
        cp T_NULL
        j z,tn_0
        cp T_BOOL
        j z,tn_int
        cp T_ARR                ; [5] is 5
        j nz,tn_nan
        call tostrx
tn_str: push hl
        call body
        call strnum
        pop de
        j putat
tn_0:   xor a
        inc hl : ld (hl),a : inc hl : ld (hl),a
        dec hl : dec hl
tn_int: xor a : ld (hl),a
        ret
tn_nan: ex de,hl
        call nan
        j putat
nan:    ld hl,0
        ld a,T_SPEC
        ret

; A, HL = the number that the BC characters at HL are.
strnum: xor a : ld (neg),a
        call trims
        ld a,b : or c
        ld a,0
        j nz,sm_a
        ld h,a : ld l,a
        ret
sm_a:   ld a,(hl)
        cp '+'
        j z,sm_b
        cp '-'
        j nz,sm_c
        ld a,1 : ld (neg),a
sm_b:   inc hl : dec bc
        ld a,b : or c
        j z,nan
        ld a,(hl)
        j sm_d
sm_c:   cp '0'                  ; 0x..., only without a sign
        j nz,sm_d
        inc hl : ld a,(hl) : dec hl
        or 20h : cp 'x'
        j nz,sm_d
        ld a,b : or a
        j nz,nan
        ld a,c : cp 3
        j c,sm_e
        inc hl : inc hl : dec c : dec c
        ld a,16
        call digits
        ld a,b : or c
        j nz,nan
        jp from32u
sm_d:   cp 'I'
        j nz,sm_e
        ld a,b : or a
        j nz,nan
        ld a,c : cp 8
        j nz,nan
        ld de,w_inf : ld b,c
sm_f:   ld a,(de) : cp (hl)
        j nz,nan
        inc hl : inc de : djnz sm_f
infsign: ld a,(neg) : or a      ; an infinity, neg says which
        ld hl,1
        ld a,T_SPEC
        ret z
        inc hl
        ret
sm_e:   call parsed
        j c,nan
        ret
; A, HL = the number in the BC characters at HL, without its sign, which is in
; neg. C = 1: it is not one.
parsed: xor a : ld (big),a
        call parse
        ret c
        ld a,(big) : or a
        j z,ps_a
        call infsign
        or a
        ret
ps_a:   ld hl,fx : ld de,DAC : call copy8
        call fromdac
        or a
        ret
fl_big: ld a,1 : ld (big),a     ; msxlib/float.asm comes here
        ret

trims:  ld a,b : or c           ; takes space off both ends of the BC characters at HL
        ret z
        ld a,(hl) : call isspace
        j nz,ts_b
        inc hl : dec bc
        j trims
ts_b:   push hl
        add hl,bc
ts_c:   dec hl
        ld a,(hl) : call isspace
        j nz,ts_d
        dec bc
        j ts_c
ts_d:   pop hl
        ret
isspace: cp ' '                 ; Z = 1: yes
        ret z
        cp 14
        j nc,is_n
        cp 9
        j c,is_n
        cp a
        ret
is_n:   or a
        ret

; acc = the number that the digits at HL are, BC at most, A: the base. HL and BC
; then: what is behind them.
digits: ld (base),a
        ld de,0 : ld (acc),de : ld (acc+2),de
dg_1:   ld a,b : or c
        ret z
        ld a,(hl)
        call isdigit
        j c,dg_2
        sub '0'
        j dg_3
dg_2:   or 20h : sub 'a'
        ret c
        add a,10
dg_3:   ld e,a
        ld a,(base) : ld d,a
        ld a,e : cp d
        ret nc
        push hl : push bc
        call times
        pop bc : pop hl
        inc hl : dec bc
        j dg_1
times:  ld hl,acc : ld b,4      ; acc = acc * D + E
tm_1:   push bc : push hl
        ld a,(hl)
        ld c,e : ld b,0         ; HL = A * D + what is left of the byte before
        ld l,a : ld h,b
        ld e,l : ld a,d
        push de
        ld d,b
        ld hl,0
        ld b,8
tm_2:   add hl,hl
        rlca
        j nc,tm_3
        add hl,de
tm_3:   djnz tm_2
        add hl,bc
        pop de
        ex de,hl
        pop hl
        ld (hl),e
        ld e,d
        ld a,(base) : ld d,a
        inc hl
        pop bc
        djnz tm_1
        ret
        var base, 1
        var acc, 4

; A, HL = the fraction in DAC as a value: a whole number if it is one and fits.
fromdac: ld hl,DAC
        ld a,(hl) : and 7Fh
        j z,fd_z
        sub 41h : cp 5
        j nc,fd_f
        inc a
        ld b,a                  ; so many digits before the point
        ld de,(DAC+4) : ld hl,(DAC+6)
        ld a,d : or e : or h : or l
        j nz,fd_f
        ld de,DAC+1
        ld c,6
fdx_1:   ld a,(de)
        bit 0,c
        j nz,fdx_2
        rrca : rrca : rrca : rrca
        j fdx_3
fdx_2:   inc de
fdx_3:   and 15
        inc b : dec b
        j z,fdx_4
        dec b
        push de
        ld e,a
        ld a,h : cp 0Ch         ; HL * 10 + A
        j nc,fdx_5
fd_6:   ld a,e
        ld e,l : ld d,h
        add hl,hl : add hl,hl : add hl,de : add hl,hl
        rst 28h
        pop de
        j fd_7
fdx_5:   push hl : push de
        ld de,3277 : or a : sbc hl,de
        pop de : pop hl
        j c,fd_6
        pop de
        j fd_f
fdx_4:   or a                    ; a digit behind the point
        j nz,fd_f
fd_7:   dec c
        j nz,fdx_1
        ld a,(DAC) : rlca
        j nc,fd_8
        ex de,hl
        ld hl,0 : or a : sbc hl,de
        bit 7,h
        j z,fd_f
        xor a
        ret
fd_8:   bit 7,h
        j nz,fd_f
        xor a
        ret
fd_z:   ld h,a : ld l,a
        ret
fd_f:   jp mkflt

; fx = the number at HL, which is no T_SPEC.
tofloat: ld a,(hl) : inc hl
        cp T_FLT
        j z,tf_flt
        rst 10h
        ld a,h : or l
        jp z,tf_zero
        ld (DAC+2),hl
        ld a,2 : ld (VALTYP),a
        ld ix,303Ah : call math
        ld hl,DAC : ld de,fx
        jp copy8
tf_flt: rst 10h
        ld a,HEAD : rst 28h
        ld de,fx
        jp copy8

; DE, HL (high, low) = the number at HL in 32 bits, as the operations with bits
; want it.
to32:   ld a,(hl) : or a
        j nz,t3_1
        inc hl : rst 10h
        ld a,h : rlca : sbc a,a
        ld e,a : ld d,a
        ret
t3_1:   cp T_FLT
        j z,t3_4
        ld hl,0                 ; NaN, infinities: 0
        ld d,h : ld e,l
        ret
t3_4:   call tofloat
to32f:                          ; the same for fx
        call unpack
        ld hl,0 : ld d,h : ld e,l
        ret z
        ret m                   ; below 1
        or a : ret z
        ld b,a : ld c,14
        ld ix,ftxt+1
t3_2:   push bc                 ; times 10
        ld c,l : ld b,h
        push de
        add hl,hl : rl e : rl d
        add hl,hl : rl e : rl d
        add hl,bc
        pop bc
        ex de,hl : adc hl,bc : ex de,hl
        add hl,hl : rl e : rl d
        pop bc
        ld a,c : or a
        j z,t3_3
        dec c
        ld a,(ix+0) : inc ix
        add a,l : ld l,a
        j nc,t3_3
        inc h
        j nz,t3_3
        inc de
t3_3:   djnz t3_2
        ld a,(fx) : rlca
        ret nc
neg32:  xor a : sub l : ld l,a
        ld a,0 : sbc a,h : ld h,a
        ld a,0 : sbc a,e : ld e,a
        ld a,0 : sbc a,d : ld d,a
        ret

; A, HL = the value for DE, HL; from32u: for acc, without a sign.
from32u: ld hl,(acc) : ld de,(acc+2)
        xor a : ld (neg),a
        ld a,h : rlca : and 1   ; more than 32767?
        or d : or e
        ret z
        j f3_2
from32: ld a,h : rlca : sbc a,a
        cp d
        j nz,f3_1
        cp e
        j nz,f3_1
        xor a
        ret
f3_1:   ld a,d : rlca : and 1 : ld (neg),a
        call nz,neg32
f3_2:   ld ix,ftxt+16           ; its digits, from the last one
        ld c,0
f3_3:   call div10
        dec ix
        ld (ix+0),a
        inc c
        ld a,h : or l : or d : or e
        j nz,f3_3
        ld b,0 : ld (fexp),bc
        push ix : pop hl
        ld de,ftxt
        ld a,15
f3_4:   ldi
        inc c
        dec c
        j z,f3_5
        dec a
        j f3_4
f3_5:   ld b,a : dec b          ; zeros behind them
        xor a
f3_6:   ld (de),a : inc de : djnz f3_6
        call pack
        jp mkfx
div10:  ld b,32                 ; DE, HL = DE, HL / 10, A = what is left
        xor a
dt_1:   add hl,hl : rl e : rl d : rla
        cp 10
        j c,dt_2
        sub 10 : inc l
dt_2:   djnz dt_1
        ret

; ------------------------------------------------------------------- as text
; Makes the value at HL a string, there. HL stays. vsp must be right.
tostrx: ld a,(hl) : cp T_STR
        ret z
        push hl
        call tostr
        pop de
        jp putat
tostr:  ld a,(hl) : cp T_STR    ; A, HL = the value at HL as a string
        j nz,te_1
        inc hl : rst 10h
        ld a,T_STR
        ret
te_1:   or a
        j nz,te_2
        inc hl : inc hl : ld a,(hl) : dec hl
        or a
        j nz,te_3
        ld a,(hl) : cp 10
        j nc,te_3
        add a,'0'
        jp onechar
te_3:   dec hl
te_2:   ld (tslot),hl
        ld hl,te_4
        jp build
te_4:   ld hl,(tslot)

put:    ld a,(hl)               ; the value at HL, as print shows it
        cp T_STR
        jp z,outstr
        inc hl
        push af : rst 10h : pop af
        cp T_ARR
        j z,pt_arr
        cp T_ERR
        jp z,puterr
        cp T_OBJ
        j nz,prim
        ld hl,w_object
        jp outs
pt_arr: ld de,v_comma : ld (sepv),de
; The elements of array HL, with the string at sepv between them.
putarr: ld de,0
pj_1:   push hl : push de
        ld hl,-60 : add hl,sp
        ld de,(blim) : rst 20h
        ld hl,e_deep
        jp c,error
        pop de : pop hl : push hl : push de
        ld a,7 : rst 28h : rst 10h
        ex de,hl : rst 20h
        j nc,pj_end
        ld a,h : or l
        j z,pj_2
        ld hl,(sepv) : call outstr
pj_2:   pop de : pop hl : push hl : push de
        call elem
        ld a,(hl)
        cp T_UNDEF
        j z,pj_3
        cp T_NULL
        j z,pj_3
        cp T_ARR
        j nz,pj_4
        ld de,(sepv) : push de
        ld de,v_comma : ld (sepv),de
        inc hl : rst 10h
        call putarr
        pop de : ld (sepv),de
        j pj_3
pj_4:   call put
pj_3:   pop de : pop hl
        inc de
        j pj_1
pj_end: pop de : pop hl
        ret

prim:   or a                    ; the value A, HL: no object
        jp z,outx
        cp T_FLT
        j z,outnum
        ld de,w_null
        cp T_NULL
        j z,pi_x
        ld de,o_undef+HEAD
        cp T_UNDEF
        j z,pi_x
        cp T_BOOL
        j z,pi_b
        cp T_SPEC
        ld de,w_fun
        j nz,pi_x
        ld de,w_nan
        dec l
        j m,pi_x
        ld de,w_inf
        j z,pi_x
        ld de,w_ninf
        j pi_x
pi_b:   ld de,w_true
        dec l
        j z,pi_x
        ld de,w_false
pi_x:   ex de,hl
        jp outs
w_ninf: db "-"
w_inf:  db "Infinity",0
w_nan:  db "NaN",0
w_null: db "null",0
w_false: db "false",0
w_true: db "true",0
w_fun:  db "function",0
w_object: db "[object Object]",0

outnum: ld a,HEAD : rst 28h     ; the fraction HL, as JavaScript shows it
        ld de,fx : call copy8
        ld a,(fx) : or a
        ld a,'-' : call m,outc
        call unpack
        ld e,a                  ; so many digits before the point
        ld hl,ftxt+15 : ld d,15
nu_a:   dec hl : dec d
        ld a,(hl) : or a
        j z,nu_a                ; D digits, without zeros behind
        ld hl,ftxt+1
        ld a,e : dec a
        cp 21
        j c,nu_c
        cp -6&255
        j nc,nu_d
        call nu_dig             ; 1.5e+21
        ld a,d : or a
        call nz,nu_frac
        ld a,'e' : call outc
        dec e
        ld a,'+'
        bit 7,e
        j z,nu_b
        xor a : sub e : ld e,a
        ld a,'-'
nu_b:   call outc
        ld l,e : ld h,0
        jp outx
nu_c:   call nu_dig
        dec e
        j nz,nu_c
        ld a,d : or a
        ret z
nu_frac: ld a,'.' : call outc
nu_e:   call nu_dig
        ld a,d : or a
        j nz,nu_e
        ret
nu_d:   ld a,'0' : call outc
        ld a,'.' : call outc
nu_f:   ld a,e : or a
        j z,nu_e
        ld a,'0' : call outc
        inc e
        j nu_f
nu_dig: ld a,d : or a           ; the next digit, or 0
        ld a,'0'
        jp z,outc
        dec d
        add a,(hl) : inc hl
        jp outc

puterr: push hl                 ; error HL: its name and message
        ld hl,s_name : call static
        pop hl : push hl
        call findp
        call nc,put
        ld hl,s_message : call static
        pop hl
        call findp
        ret c
        ld a,(hl) : cp T_STR
        j nz,pe_1
        push hl
        inc hl : rst 10h
        ld a,(hl) : cp HEAD
        inc hl : ld a,(hl)
        pop hl
        j nz,pe_1
        or a
        ret z
pe_1:   push hl
        ld hl,t_colon : call outs
        pop hl
        j put
static: ld a,(hl) : inc hl      ; the text at HL, with its length, to sptr
        ld (sptr),hl
        ld l,a : ld h,0 : ld (slen),hl
        ld l,h : ld (kref),hl
        ret

body:   inc hl : rst 10h        ; HL = the characters of the string at HL, BC = how many
body1:  ld a,(hl) : sub HEAD : ld c,a : inc hl
        ld a,(hl) : sbc a,0 : ld b,a
        inc hl : inc hl : inc hl : inc hl
        ret

; The value at HL, on the screen, as you would write it in a program.
show:   xor a : ld (shlev),a
        inc a : ld (screen),a
show1:  ld a,(hl) : inc hl
        push af : rst 10h : pop af
        cp T_STR
        j z,quoted
        cp T_OBJ
        jp c,prim
        ld e,a
        ld a,(INTFLG) : or a
        j z,sh_1
        call stopped
        jp nz,dobreak
sh_1:   ld a,e
        cp T_ERR
        j nz,sh_2
        ld a,(shlev) : or a
        j z,puterr
        ld a,'[' : call outc
        call puterr
sh_e:   ld a,']'
        jp outc
sh_2:   ld b,'{' : ld c,'}'
        cp T_ARR
        ld de,t_anobj
        j nz,sh_3
        ld b,'[' : ld c,']'
        ld de,t_anarr
sh_3:   push hl                 ; how many elements?
        ld a,7 : rst 28h
        ld a,(hl) : inc hl : or (hl)
        pop hl
        j nz,sh_4
        ld a,b : call outc
        ld a,c
        jp outc
sh_4:   ld a,(shlev) : cp 3
        ex de,hl
        jp nc,outs
        ex de,hl
        inc a : ld (shlev),a
        ld a,b
        ld de,0
        push bc : push hl : push de
sh_5:   call outc               ; [ or ,
        ld a,' ' : call outc
        pop de : pop hl : pop bc : push bc : push hl : push de
        call elem
        ld a,b : cp '{'
        j nz,sh_6
        push hl                 ; name: value
        inc hl : rst 10h
        call putkey
        ld hl,t_colon : call outs
        pop hl
        inc hl : inc hl : inc hl
        pop de : inc de : push de
sh_6:   call show1
        pop de : pop hl
        inc de
        push hl : push de
        ld a,7 : rst 28h : rst 10h
        ex de,hl : rst 20h
        ld a,','
        j c,sh_5
        pop de : pop hl : pop bc
        ld hl,shlev : dec (hl)
        ld a,' ' : call outc
        ld a,c
        jp outc

putkey: push hl                 ; string HL, with quotes if it is no name
        call body1
        ld a,b : or c
        j z,pk_q
pkx_1:   push hl : push bc
        ld a,(hl) : call letter
        j c,pk_n
pkx_2:   inc hl : dec bc
        ld a,b : or c
        j z,pk_y
        ld a,(hl) : call letter
        j nc,pkx_2
        call isdigit
        j nc,pkx_2
pk_n:   pop bc : pop hl
pk_q:   pop hl
        j quoted
pk_y:   pop bc : pop hl
pk_ok:  pop de
        jp outn

quoted: call body1              ; the string HL, with quotes
        push hl : push bc
        ld e,0
qu_a:   ld a,b : or c
        j z,qu_b
        ld a,(hl) : inc hl : dec bc
        cp 39
        j nz,qu_c
        set 0,e
qu_c:   cp '"'
        j nz,qu_d
        set 1,e
qu_d:   cp '`'
        j nz,qu_a
        set 2,e
        j qu_a
qu_b:   ld a,e                  ; ' unless there is one in it, and no "
        ld d,'"'
        and 3 : cp 1
        j z,qu_e
        ld d,'`'                ; that for a text with both
        ld a,e : cp 3
        j z,qu_e
        ld d,39
qu_e:   pop bc : pop hl
        ld a,d : call outc
qu_f:   ld a,b : or c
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
        ld e,'b'
        cp 8
        j z,qu_h
        ld e,'f'
        cp 12
        j z,qu_h

        cp ' '
        j c,qu_x
        cp 7Fh
        j c,qu_g
        cp 0A0h
        j nc,qu_g
qu_x:   push af                 ; \x and two digits
        ld a,5Ch : call outc
        ld a,'x' : call outc
        pop af
        push af
        rrca : rrca : rrca : rrca
        call hexu
        pop af
        call hexu
        j qu_f
hexu:   and 15
        add a,'0' : cp '9'+1
        jp c,outc
        add a,7
        jp outc
qu_h:   ld a,5Ch : call outc
        ld a,e
qu_g:   call outc
        j qu_f
qu_z:   ld a,d
        jp outc

t_colon: db ": ",0
t_anarr: db "[Array]",0
t_anobj: db "[Object]",0
