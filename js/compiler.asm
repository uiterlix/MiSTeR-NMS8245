; The compiler, expressions first. It goes through the text once and writes the
; bytecode at cp1, in the middle of free memory; new strings and variables go to
; the heap meanwhile.

; Compiles the text. C = 0: fn is a function to run, C = 1: the text is not
; complete. What is wrong ends up in cerr.
compile: ld (csp),sp
        ld hl,(hp) : ld (hp0),hl
        ld de,(globals) : ld (glob0),de
        ex de,hl
        ld hl,STACK-CSTACK : ld (cend),hl
        or a : sbc hl,de        ; a third of what is left
        ld c,l : ld b,h
        srl b : rr c : srl b : rr c
        ex de,hl
        add hl,bc
        ld (cp0),hl : ld (cp1),hl
        ld a,1 : ld (comp),a : ld (nloc),a
        xor a
        ld (infn),a : ld (inloop),a : ld (depth),a : ld (fdepth),a : ld (lvk),a
        ld (levels+3),a
        ld h,a : ld l,a : ld (fctx),hl
        ld a,2 : ld (levels+2),a
        ld hl,levels : ld (lev),hl
        ld hl,trys-TRYSIZE : ld (trec),hl
        ld hl,ctab : ld (ctop),hl : ld (levels),hl
        ld hl,text : ld (tp),hl
        call nolast
        call advance
cox_2:   ld a,(tok) : or a
        j z,cox_3
        call stmt
        j cox_2
cox_3:   ld a,O_HALT : call emit
        jp mkcode
co_mem: ld hl,e_mem+2
        j cerr

; Something is wrong: the message at HL. New strings and variables go again.
unexpected: ld hl,0
cerr:   ld sp,(csp)
        ld de,(glob0) : ld (globals),de
        ld de,(hp0) : ld (hp),de
        xor a : ld (comp),a
        ld a,h : or l
        j nz,er_2
        ld a,(tok) : or a
        scf                     ; the end: more may follow
        ret z
        call er_syn
        ld hl,t_unexp : call puts
        ld hl,(tp) : ld de,(tstart) ; the piece itself
        or a : sbc hl,de
        ld c,l : ld b,h
        ex de,hl
        ld a,1 : ld (screen),a
        call outn
        j er_4
er_2:   push hl
        call er_syn
        pop hl
        call puts
er_4:   call newline
        jp repl
er_syn: call textline
        ld hl,t_syntax
        jp puts

t_syntax: db "SyntaxError: ",0
t_unexp: db "unexpected ",0
e_quote: db "text without end",0
e_later: db "not possible here",0
e_early: db "it has no value yet",0
e_left: db "not a variable",0
e_cplx: db "too complicated",0
e_block: db "use let here",0
e_loop: db "not possible here",0
e_const0: db "no value",0
e_esc:  db "no such \ in text",0


nolast: push hl                 ; a jump comes here: leave what is before
        ld hl,0
        ld (lastop),hl : ld (incend),hl
        pop hl
        ret
patchn: call nolast             ; the jump at HL comes here
        jp patch

; --------------------------------------------------------------- variables
; Looks up the name tstart, tlen: sets lvk, lva, lvc.
lookup: xor a : ld (lvk),a : ld (lvc),a
        ld hl,ctab
lo_1:   ld de,(ctop) : rst 20h
        j z,lo_end
        push hl
        ld a,(tlen) : xor (hl) : and 1Fh
        j nz,lo_2
        inc hl : inc hl
        call sameword
        j nz,lo_2
        pop hl : push hl        ; the last one counts
        ld (lent),hl
        ld a,1 : ld (lvk),a
lo_2:   pop hl
        ld a,(hl) : and 1Fh : add a,2 : rst 28h
        j lo_1
lo_end: ld a,(lvk) : or a
        jp z,global
        ld hl,(lent)
        ld a,(hl) : and 80h : ld (lvc),a
        inc hl : ld a,(hl)      ; its operand: 256 - 4 * slot
        call slotop
        ld a,e : ld (ldesc),a
        ld hl,(lev)
lo_4:   ld (lcur),hl            ; which function is it in?
        rst 10h : ex de,hl
        ld hl,(lent) : rst 20h
        ld hl,(lcur)
        j nc,lo_5
        ld de,-LEVSIZE : add hl,de
        j lo_4
lo_5:   ld de,(lev) : rst 20h
        ld hl,(lent)
        j nz,lo_6
        bit 5,(hl)
        ld hl,e_early
        jp nz,cerr
        ld a,1
        j lo_x
lo_6:   set 6,(hl)
        inc hl : bit 7,(hl)
        jp nz,e_cx
outside: ld hl,(lcur)           ; every function from there to here gets it
        ld a,LEVSIZE : rst 28h : ld (lcur),hl
        call addcap
        ld hl,(lcur) : ld de,(lev) : rst 20h
        j nz,outside
        ld a,3
lo_x:   ld (lvk),a
        ld a,(ldesc) : ld (lva),a
        ret

; this: in an arrow function the one of the function around it.
thisval: ld hl,(lev)
tv_1:   inc hl : inc hl : ld a,(hl) : dec hl : dec hl
        or a
        j nz,tv_2
        ld de,-LEVSIZE : add hl,de
        j tv_1
tv_2:   cp 2
        ld a,O_UNDEF
        jp z,emit
        ld de,(lev) : rst 20h
        ld a,O_THIS
        jp z,emit
        ld (lcur),hl
        ld a,4 : ld (ldesc),a
        call outside
        xor a : ld (lvc),a
        j rval

; A new local variable, with that name: iscon 80h for a constant, 20h: it has no
; value yet. Its value is the next thing on the stack. lent is where it is in ctab.
newlocal: ld a,(iscon) : ld c,a
        ld a,(nloc) : cp SLOTS
        j nc,nl_many
        ld b,a
        ld a,(tlen) : cp 32
        j nc,nl_many
        ld hl,(ctop) : ld de,ctab+CTAB-34 : rst 20h
        j nc,nl_many
        ld (lent),hl
        or c : ld (hl),a : inc hl
        ld (hl),b : inc hl
        ld a,b : inc a : ld (nloc),a
        ex de,hl
        ld hl,(tstart)
        ld a,(tlen) : ld c,a : ld b,0
        ldir
        ld (ctop),de
        ret
nl_many: ld hl,e_cplx
        jp cerr

; Does routine IX for the name HL, A instead of the one that is there now.
asname: ld c,a
        ld de,(tstart) : push de
        ld a,(tlen) : push af
        ld (tstart),hl
        ld a,c : ld (tlen),a
        call jpix
        pop af : ld (tlen),a
        pop de : ld (tstart),de
        ret

; ------------------------------------------------------------- expressions
; An expression leaves its value, or in lvk a variable of which the value has
; not been fetched: it may still get one. rval fetches it.
rval:   ld a,(lvk) : ld d,a
        or a
        ret z
        xor a : ld (lvk),a
        ld a,O_GETL
        dec d
        j z,rv_1
        ld a,O_GETG
        dec d
        j z,rv_2
        ld a,O_GETU
        dec d
        j z,rv_1
        ld a,O_INDEX
        dec d
        jp nz,emit
        ld hl,(lva)             ; .length has its own instruction
        push bc
        call body1
        ld (sptr),hl : ld (slen),bc
        ld hl,s_length : call isname
        pop bc
        ld a,O_LENGTH
        jp z,emit
        ld a,O_GETP
rv_2:   ld hl,(lva)
        jp emitw
rv_1:   ld hl,(lva) : ld e,l
        jp emit2

store:  ld a,(lvc) : or a       ; the value on the stack to the variable
        ld a,(lvk) : ld d,a
        ld a,0 : ld (lvk),a
        ld a,O_CTHROW
        jp nz,emit
        ld hl,(cp1) : ld (lastop),hl
        ld a,O_SETL
        dec d
        j z,rv_1
        ld a,O_SETG
        dec d
        j z,rv_2
        ld a,O_SETU
        dec d
        j z,rv_1
        ld a,O_SETP
        dec d
        j z,rv_2
        ld a,O_SETI
        jp emit
dupobj: ld a,(lvk) : sub 4      ; for += and ++: the object, and its key, again
        ret c
        ld a,O_DUP
        jp z,emit
        ld a,O_DUP2
        jp emit

; Drops the value, or does not even make it.
popval: ld hl,(incend) : ld de,(cp1) : rst 20h
        j nz,po_1
        ld hl,(incat) : ld (cp1),hl ; ++ or --
        call nolast
        ld hl,(inca) : ld e,l
        ld a,(inck) : ld d,a
        ld a,O_INCL
        dec d
        j z,po_l
        ld a,O_INCG
        dec d
        j z,po_g
        ld a,O_INCU
        dec d
        j z,po_l
        ld hl,(incl) : ld (lastop),hl ; .x++: what follows the set is not needed
po_1:   ld hl,(lastop) : ld a,h : or l
        ld a,O_POP
        jp z,emit
        ld c,(hl)               ; an assignment
        ld a,c
        inc hl
        cp ONE
        j c,po_2
        inc hl
        cp TWO
        j c,po_2
        inc hl
po_2:   ld de,(cp1) : rst 20h
        ld a,O_POP
        jp nz,emit
        ld hl,(lastop)
        inc (hl) : inc (hl)
        jp nolast
po_l:   call po_dec
        jp emit2
po_g:   call po_dec
        jp emitw
po_dec: ld d,a                  ; that, or the next one for --
        ld a,(incop) : cp O_INC
        ld a,d
        ret z
        add a,2
        ret

cexpr:  call assign             ; with commas between
cx_1:   ld a,(tok) : cp X_COMMA
        ret nz
        call popval
        call advance
        call assign
        j cx_1

e_cx:   ld hl,e_cplx
        jp cerr
room120: ld hl,-(STACK-CSTACK+200) : add hl,sp ; is there room on the stack?
        j nc,e_cx
        ret

assign: call room120            ; one expression
        call isarrow
        jp z,arrow
        call unary
        ld a,(tprec) : rlca
        j nc,as_2
        ld a,(lvk) : or a
        ld hl,e_left
        jp z,cerr
        ld e,a                  ; variable = or variable +=
        ld a,(lvc) : ld d,a : push de
        ld hl,(lva) : push hl
        ld a,(topc) : push af
        inc a
        j z,as_4
        call dupobj
        call rval
as_4:   xor a : ld (lvk),a
        call advance
        call assign
        pop af : pop hl : pop de
        ld (lva),hl
        ld hl,lvk : ld (hl),e
        ld hl,lvc : ld (hl),d
        inc a
        j z,store
        dec a
        call emit
        jp store
as_2:   call rval
        ld c,0
        call binary
        ld a,(tok) : cp X_QUEST
        ret nz
        call advance            ; ? :
        ld a,O_JF : call emitj
        push hl
        call assign
        ld a,X_COLON : call expect
        ld a,O_JMP : call emitj
        ex (sp),hl
        call patchn
        call assign
        pop hl
        jp patchn

; More operators that bind tighter than C.
binary: ld a,(tprec) : or a
        ret m
        cp c
        ret z
        ret c
        ld b,a
        ld a,(topc)
        push bc
        ld c,a                  ; B how tight, C which one
        ld a,b : cp 4
        j c,bi_log
        push bc
        call advance
        call unary
        call rval
        pop bc : push bc
        ld a,b : ld c,b
        cp 12                   ; ** from right to left
        j nz,bi_3
        dec c
bi_3:   call binary
        pop bc
        ld a,c : call emit
bi_1:   pop bc
        j binary
bi_log: push bc                 ; && || ??
        call advance
        pop bc : push bc
        ld a,c : call emitj
        pop bc
        push hl
        push bc
        call unary
        call rval
        pop bc
        ld c,b
        call binary
        pop hl : call patchn
        j bi_1

unary:  ld a,(tok)
        ld e,O_NEG
        cp X_MINUS : j z,un_neg
        ld e,O_TONUM
        cp X_PLUS : j z,un_1
        ld e,O_BITNOT
        cp X_TILDE : j z,un_1
        ld e,O_NOT
        cp X_NOT : j z,un_1
        cp X_INC : jp z,un_inc
        cp X_DEC : jp z,un_inc
        cp K_TYPEOF : j z,un_type
        cp K_DELETE : j z,un_del
        cp K_VOID : jp nz,postfix
        call advance
        call unary
        call rval
        call popval
        ld a,O_UNDEF
        jp emit
un_1:   push de
        call room120            ; - - - - 1
        call advance
        call unary
        call rval
        pop de
        ld a,e
        jp emit
un_neg: ld hl,(tp) : ld a,(hl)  ; a number below 0
        call isdigit
        j c,un_1
        push de
        call advance
        pop de
        ld a,(tok) : cp T_NUM
        j nz,un_2
        xor a : ld (lvk),a
        ld hl,(tval) : call neghl
        call number
        call advance
        jp postfix2
un_2:   push de
        call unary
        call rval
        pop de
        ld a,e
        jp emit
un_del: call advance
        call unary
        ld a,(lvk)
        cp 5
        j z,ud_1x
        cp 4
        ld hl,e_left
        jp nz,cerr
        ld a,O_TEXT
        ld hl,(lva) : call emitw
ud_1x:  xor a : ld (lvk),a
        ld a,O_DELETE
        jp emit
un_type: call advance
        call unary
        ld a,(lvk) : cp 2
        j nz,ut_1
        xor a : ld (lvk),a
        ld a,O_TYPG
        ld hl,(lva) : call emitw
        j ut_2
ut_1:   call rval
ut_2:   ld a,O_TYPEOF
        jp emit

un_inc: ld a,(topc) : push af   ; ++x
        call advance
        call unary
        ld hl,(cp1) : ld (incat),hl
        ld a,(lvk) : or a
        ld hl,e_left
        jp z,cerr
        ld (inck),a
        cp 4
        j c,ui_1
        call dupobj
        ld hl,0 : ld (incat),hl ; an ordinary assignment
ui_1:   ld hl,(lva) : ld (inca),hl
        ld a,(lvc) : ld (iscon),a
        call rval
        call px_back
        pop af
        ld (incop),a
        call emit
incdone: ld a,(lvc) : push af
        call store
        pop af
        ld hl,(incat)
        ld de,(cp1)
        or a
        j nz,ui_2               ; a constant: that must stay an error
        ld a,h : or l
        j nz,ui_3
ui_2:   ld de,0
ui_3:   ld (incend),de
        ret
px_back: ld hl,(inca) : ld (lva),hl
        ld a,(iscon) : ld (lvc),a
        ld a,(inck) : ld (lvk),a
        ret

postfix: call primary
postfix2: ld a,(tok)
        cp X_LPAR
        jp z,px_call
        call member
        j nc,postfix2
        cp X_INC
        j z,px_inc
        cp X_DEC
        ret nz
px_inc: ld a,(nlb) : or a       ; x++, on one line
        ret nz
        ld hl,(cp1) : ld (incat),hl
        ld a,(lvk) : or a
        ld hl,e_left
        jp z,cerr
        ld (inck),a
        ld hl,(lva) : ld (inca),hl
        ld a,(lvc) : ld (iscon),a
        ld a,(inck) : cp 4
        j nc,px_prop
        call rval
        ld a,O_TONUM : ld e,O_DUP : call emit2
        ld a,(topc) : ld (incop),a
        call emit
        call px_back
        call incdone
        ld hl,(incend)
        ld a,h : or l
        j z,px_2
        inc hl                  ; and O_POP
px_2:   ld a,O_POP : call emit
px_3:   ld (incend),hl
        ld hl,0 : ld (lastop),hl
        jp advance
px_prop: call dupobj            ; o.x++: the new value there, and then back again
        call rval
        ld a,(topc)
        push af
        call emit
        call px_back
        call store
        ld hl,(lastop) : ld (incl),hl
        ld hl,(cp1) : ld (incat),hl
        pop af
        cp O_DEC
        ld a,O_INC
        j z,px_4
        ld a,O_DEC
px_4:   call emit
        ld hl,(cp1)
        j px_3

; .name or [ ]: C = 1: there is none; A = tok.
member: ld a,(tok)
        cp X_LBRA
        j z,px_idx
        cp X_DOT
        scf
        ret nz
        call rval
        call advance
        call propname
        push hl
        call advance
        pop hl : ld (lva),hl
        ld a,4
px_5:   ld (lvk),a
        xor a : ld (lvc),a
        ret
px_idx: call rval
        call advance
        call cexpr
        ld a,X_RBRA : call expect
        ld a,5
        j px_5

; HL = the word here, also a keyword, as a string.
propname: ld a,(tok)
        cp T_NAME
        j z,pn_1
        cp KEYS
        jp c,unexpected
        cp OPS
        jp nc,unexpected
pn_1:   ld hl,(hp0)             ; perhaps it is there already
pn_2:   ld de,(hp) : rst 20h
        j z,pn_new
        ld c,(hl) : inc hl : ld b,(hl) : dec hl
        push hl
        ld a,4 : rst 28h
        ld a,(hl) : or b        ; a string
        j nz,pn_3
        ld a,(tlen) : add a,HEAD : cp c
        j nz,pn_3
        inc hl
        push bc
        call sameword
        pop bc
        pop hl
        ret z
        push hl
pn_3:   pop hl
        add hl,bc
        j pn_2
pn_new: ld a,(tlen) : ld c,a : ld b,0
        ld hl,(tstart)
mkstr:  push hl : push bc       ; HL = a new string: BC characters at HL
        xor a : ld (akind),a
        ld hl,HEAD : add hl,bc
        call alloc
        pop bc : pop de
        push hl
        ld a,HEAD : rst 28h
        ex de,hl
        ld a,b : or c
        j z,ms_1
        ldir
ms_1:   pop hl
        ret

px_call: ld a,(lvk)             ; a method?
        cp 4
        j z,px_7
        cp 5
        j z,px_8
        call rval
        ld a,O_CALL
        j px_9
px_7:   ld a,O_METH
        ld hl,(lva) : call emitw
        ld a,O_CALLM
        j px_9
px_8:   ld a,O_METHI : call emit
        ld a,O_CALLM
px_9:   push af
        xor a : ld (lvk),a
        call args
        pop af
        call emit2
        jp postfix2

args:   ld e,0                  ; (...): E values
        push de
        call advance
        ld a,(tok) : cp X_RPAR
        j z,ar_2
ar_1:   call assign
        pop de : inc e : push de
        ld a,e : cp 20
        jp nc,e_cx
        ld a,(tok) : cp X_COMMA
        j nz,ar_2
        call advance
        ld a,(tok) : cp X_RPAR
        j nz,ar_1
ar_2:   ld a,X_RPAR : call expect
        pop de
        ret

expect: ld hl,tok : cp (hl)     ; the next piece must be A
        jp z,advance
        jp unexpected

primary: xor a : ld (lvk),a
        ld a,(tok)
        cp T_NAME : jp z,pr_name
        cp T_NUM : jp z,pr_num
        cp T_TEXT : jp z,pr_text
        cp T_TPL : jp z,pr_tpl
        cp T_LONG : jp z,pr_long
        cp T_FRAC : jp z,pr_long
        cp T_HEX : jp z,pr_long
        cp X_LPAR : jp z,pr_par
        ld e,O_TRUE
        cp K_TRUE : j z,pr_1
        ld e,O_FALSE
        cp K_FALSE : j z,pr_1
        ld e,O_NULL
        cp K_NULL : j z,pr_1
        ld e,O_UNDEF
        cp K_UNDEF : j z,pr_1
        cp K_FN : jp z,pr_fn
        cp X_LBRA : j z,pr_arr
        cp X_LCUR : j z,pr_obj
        cp K_NEW : j z,pr_new
        cp K_THIS
        j nz,pr_2
        call advance
        jp thisval
pr_2:   cp K_LATER
        jp c,unexpected
        cp OPS
        jp nc,unexpected
        ld hl,e_later
        jp cerr
pr_1:   ld a,e : call emit
        jp advance

pr_new: ld a,O_OBJ : call emit  ; its this comes first
        call advance
        call primary
pr_n1:  call member
        j nc,pr_n1
        call rval
        ld e,0
        ld a,(tok) : cp X_LPAR
        call z,args
        ld a,O_CALLN
        jp emit2

pr_arr: ld a,O_ARR : call emit
        call advance
pr_a1:  ld a,(tok) : cp X_RBRA
        jp z,advance
        call assign
        ld a,O_APPEND : call emit
        ld a,(tok) : cp X_COMMA
        ld a,X_RBRA
        jp nz,expect
        call advance
        j pr_a1

pr_obj: ld a,O_OBJ : call emit
        call advance
pr_o1:  ld a,(tok)
        cp X_RCUR : jp z,advance
        cp X_LBRA : jp z,pr_comp
        cp T_TEXT : jp z,pr_ot
        cp T_NUM : j z,pr_on
        cp T_LONG : j z,pr_on
        cp T_FRAC : j z,pr_on
        cp T_HEX : j z,pr_on
        call propname
        push hl
        ld hl,(tstart) : push hl
        ld a,(tlen) : ld d,a
        ld a,(tok) : ld e,a
        push de
        call advance
        pop de : pop hl
        ld a,(tok)
        cp X_LPAR
        j z,pr_om
        ld b,a
        ld a,e : cp T_NAME
        ld a,b
        j nz,pr_o4
        cp X_COMMA
        j z,pr_osh
        cp X_RCUR
        j nz,pr_o4
pr_osh: ld a,d                  ; { name }
        ld ix,lookup : call asname
        call rval
        j pr_o5
pr_om:  call function           ; name(...) { }
        j pr_o5
pr_ot:  call string
        j pr_o3
pr_on:  call numval             ; 1: ...
        ld (r2),a : ld (r2+1),hl
        ld hl,r2 : call tostr
pr_o3:  push hl
        call advance
pr_o4:  ld a,X_COLON : call expect
        call assign
pr_o5:  pop hl
        ld a,O_INIT : call emitw
pr_o6:  ld a,(tok) : cp X_RCUR
        j z,pr_o1
        ld a,X_COMMA : call expect
        jp pr_o1
pr_comp: call advance           ; [...]: ...
        call assign
        ld a,X_RBRA : call expect
        ld a,X_COLON : call expect
        call assign
        ld a,O_INITI : call emit
        j pr_o6
pr_name: call lookup
        jp advance
pr_par: call advance
        call cexpr
        ld a,X_RPAR : call expect
        ld hl,0 : ld (lastop),hl ; (x = 1): not to be changed any more
        ret
pr_fn:  call advance
        ld a,(tok) : cp T_NAME  ; its name does nothing here
        call z,advance
        jp function
pr_num: ld hl,(tval)
        call number
        jp advance
number: ld a,l : rlca : sbc a,a : cp h ; the number HL
        ld a,O_INT16
        jp nz,emitw
        ld a,O_INT8 : ld e,l
        jp emit2
; A, HL = the number that is here.
numval: ld a,(tok)
        cp T_NUM
        ld hl,(tval)
        ld a,0
        ret z
        ld a,(tok) : cp T_HEX
        j z,nv_hex
        ld hl,(tp) : ld de,(tstart) : or a : sbc hl,de
        ld c,l : ld b,h
        ex de,hl
        xor a : ld (neg),a
        jp parsed
nv_hex: ld hl,(tstart) : inc hl : inc hl
        ld bc,20
        ld a,16 : call digits
        jp from32u
pr_long: call numval
        or a
        j z,pr_l2
        cp T_FLT
        ld a,O_FLT
        j z,pr_l1
        ld hl,1 : call number   ; too big: 1 / 0
        ld l,h : call number
        ld a,O_DIV : call emit
        jp advance
pr_l1:  call emitw
        jp advance
pr_l2:  call number
        jp advance

pr_text: call string
        ld a,O_TEXT : call emitw
        jp advance
; A, HL = the piece of text as a string.
string: ld hl,(tp) : dec hl : ld (limit),hl
        ld hl,(tstart) : inc hl
piecestr: ld (nptr),hl
        ld hl,st_a
        jp build
st_a:   ld hl,(nptr)
; The characters from HL to limit, as they are in a program.
chars:  ld de,(limit) : rst 20h
        ret z
        ld a,(hl) : inc hl
        cp 5Ch
        j nz,aq_4
        ld a,(hl) : inc hl
        cp 10
        j z,chars               ; \ at the end of a line
        push hl
        ld hl,esctab : ld b,7
aq_1:   cp (hl)
        inc hl
        j z,aq_2
        inc hl : djnz aq_1
        pop hl
        cp 'x' : j z,aq_hex
        cp 'u' : j z,aq_uni
aq_4:   call outc               ; also \" and so on
        j chars
aq_2:   ld a,(hl)
        pop hl
        j aq_4
aq_uni: ld a,(hl) : inc hl : cp '0' ; \u00..: there are 256 characters
        j nz,aq_bad
        ld a,(hl) : inc hl : cp '0'
        j nz,aq_bad
aq_hex: ld a,(hl) : inc hl
        call hexdigit
        j c,aq_bad
        rlca : rlca : rlca : rlca : ld b,a
        ld a,(hl) : inc hl
        call hexdigit
        j c,aq_bad
        or b
        j aq_4
aq_bad: ld hl,e_esc
        jp cerr
esctab: db "n",10,"t",9,"r",13,"0",0,"b",8,"f",12,"v",11

; `text ${value} text`
pr_tpl: ld hl,(tp) : push hl    ; where it ends
        ld hl,(tstart) : inc hl
        ld c,0                  ; no piece yet
tl_1:   push hl
tl_2:   ld a,(hl) : cp '`'
        j z,tl_3
        cp 5Ch
        j nz,tl_4
        inc hl
tl_5:   inc hl
        j tl_2
tl_4:   cp '$'
        j nz,tl_5
        inc hl : ld a,(hl) : dec hl
        cp '{'
        j nz,tl_5
tl_3:   ld (limit),hl           ; a piece until here
        pop de
        push hl
        rst 20h
        ld a,c
        j nz,tl_6
        or a
        j nz,tl_7               ; nothing between two values
tl_6:   push af
        ex de,hl
        call piecestr
        ld a,O_TEXT : call emitw
        pop af : or a
        ld a,O_ADD
        call nz,emit
tl_7:   pop hl
        ld a,(hl) : cp '`'
        j z,tl_8
        inc hl : inc hl : ld (tp),hl
        call room120
        call advance
        call cexpr
        ld a,(tok) : cp X_RCUR
        jp nz,unexpected
        ld a,O_ADD : call emit
        ld hl,(tp)
        ld c,1
        j tl_1
tl_8:   pop hl : ld (tp),hl
        call nolast
        jp advance

; --------------------------------------------------------------- functions
; Does an arrow function start here? Z = 1: yes.
isarrow: ld hl,(tp)
        ld a,(tok)
        cp T_NAME
        j z,ia_a
        cp X_LPAR
        ret nz
        ld b,1                  ; until its )
ia_b:   ld a,(hl) : or a
        j z,ia_no
        cp '('
        j nz,ia_c
        inc b
ia_c:   cp ')'
        j nz,ia_d
        dec b
        inc hl
        j z,ia_a
        dec hl
ia_d:   cp '"'
        j z,ia_t
        cp 39
        j z,ia_t
        cp '`'
        j nz,ia_e
        push bc : call skiptpl : pop bc
        j ia_f
ia_t:   ld c,a
        call skiptext
ia_f:   j nc,ia_b
ia_no:  or 1
        ret
ia_e:   inc hl
        j ia_b
ia_a:   ld a,(hl) : inc hl
        cp ' '
        j z,ia_a
        cp '='
        ret nz
        ld a,(hl) : cp '>'
        ret

arrow:  xor a
        j fu_1
function: ld a,1
; Saves what belongs to the function around it. A: 0 for an arrow function.
fu_1:   ld c,a
        ld hl,(lev) : ld a,LEVSIZE : rst 28h
        ld de,levend : rst 20h
        jp nc,e_cx
        ld (lev),hl
        ld de,(ctop) : push de
        ld (hl),e : inc hl : ld (hl),d : inc hl
        ld (hl),c : inc hl
        ld (hl),0
        ld hl,(brk) : push hl
        ld hl,(cnt) : push hl
        ld hl,(fctx) : push hl
        ld hl,(nloc) : push hl  ; (one byte counts)
        ld hl,(depth) : push hl
        ld hl,(fdepth) : push hl
        ld hl,(infn) : push hl
        ld hl,(inloop) : push hl
        ld hl,(lnl) : push hl
        ld hl,(cnl) : push hl
        push bc
        ld hl,0 : ld (fctx),hl
        xor a : ld (inloop),a : ld (iscon),a
        inc a : ld (nloc),a : ld (infn),a
        ld hl,depth : inc (hl)
        ld a,(hl) : ld (fdepth),a
        ld a,O_JMP : call emitj ; past it
        push hl
        call nolast
        ld a,(tok) : cp T_NAME  ; x => ...
        j nz,fu_2
        call newlocal
        call advance
        j fu_5
fu_2:   ld a,X_LPAR : call expect
fu_3:   ld a,(tok) : cp X_RPAR
        j z,fu_4
        cp T_NAME
        jp nz,unexpected
        ld a,(nloc) : push af
        call newlocal
        call advance
        pop af
        ld d,a
        ld a,(tok) : cp X_SET
        call z,default
        ld a,(tok) : cp X_COMMA
        j nz,fu_4
        call advance
        j fu_3
fu_4:   ld a,X_RPAR : call expect
fu_5:   ld a,(nloc) : dec a
        ld hl,(lev) : inc hl : inc hl : inc hl : inc hl
        ld (hl),a
        add a,3 : ld (nloc),a
        call nolast
        pop hl : pop bc : push bc : push hl
        ld a,c : or a
        j nz,fu_7
        ld a,X_ARROW : call expect
        ld a,(tok) : cp X_LCUR
        j z,fu_7
        call assign             ; x => value
        ld a,O_RET : call emit
        j fu_9
fu_7:   ld a,X_LCUR : call expect
fu_8:   ld a,(tok) : cp X_RCUR
        j z,fu_10
        call stmt
        j fu_8
fu_10:  ld a,O_RETU : call emit
        call advance
fu_9:   pop hl : push hl
        call patchn
        ld a,O_FUNC : call emit
        pop de : inc de : inc de ; where it starts
        ld hl,(cp1) : or a : sbc hl,de
        ld a,l : ld e,h : call emit2
        ld hl,(lev) : inc hl : inc hl : inc hl
        ld b,(hl) : inc hl
        ld a,(hl) : ld e,b : call emit2
        xor a : call emit
        inc hl : inc hl : inc hl
        inc b
fu_11:  dec b
        j z,fu_12
        ld a,(hl) : inc hl
        call emit
        j fu_11
fu_12:  ld hl,(lev) : ld de,-LEVSIZE : add hl,de : ld (lev),hl
        pop bc
        pop hl : ld a,l : ld (cnl),a
        pop hl : ld a,l : ld (lnl),a
        pop hl : ld a,l : ld (inloop),a
        pop hl : ld a,l : ld (infn),a
        pop hl : ld a,l : ld (fdepth),a
        pop hl : ld a,l : ld (depth),a
        pop hl : ld a,l : ld (nloc),a
        pop hl : ld (fctx),hl
        pop hl : ld (cnt),hl
        pop hl : ld (brk),hl
        pop hl : ld (ctop),hl
        xor a : ld (lvk),a
        ret

; (x = value): parameter D gets it if it is undefined.
default: push de
        call advance
        pop af : push af
        call slotop
        push de
        ld a,O_GETL : call emit2
        ld a,O_UNDEF : ld e,O_SEQ : call emit2
        ld a,O_JF : call emitj
        pop de
        push hl : push de
        call assign
        xor a : ld (iscon),a
        pop de
        ld a,O_PUTL : call emit2
        pop hl : call patchn
        pop de
        ret
