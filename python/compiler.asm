; The compiler, expressions first. It goes through the text and writes the
; bytecode at cp1, in the middle of free memory; new strings and variables go to
; the heap meanwhile. Some pieces of text are looked at first, and compiled
; later: goback.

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
        ld (infn),a : ld (inloop),a : ld (paren),a : ld (pbase),a
        ld (compnd),a : ld (curind),a : ld (exslot),a
        ld (levels+3),a
        ld h,a : ld l,a : ld (fctx),hl
        ld hl,levels : ld (lev),hl
        ld hl,ctab : ld (ctop),hl : ld (levels),hl
        ld hl,text : call indent
        ld a,(ind) : or a
        j nz,co_ind
        call advance
co_2:   ld a,(tok) : or a
        j z,co_3
        call stmt
        ld a,(ind) : or a
        j z,co_2
co_ind: ld hl,e_indent
        jp cerr
co_3:   ld a,(compnd) : or a    ; until an empty line
        j z,co_4
        ld a,(lastlen) : or a
        jp nz,co_more
co_4:   ld a,O_HALT : call emit
        jp mkcode
co_more: xor a : ld (tok),a
        j unexpected
co_mem: ld hl,e_mem2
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
        j z,er_1
        call er_syn
        ld hl,t_unexp : call puts
        ld a,(tok) : cp T_NL
        ld hl,t_eol
        j z,er_5
        ld hl,(tp) : ld de,(tstart) ; the piece itself
        or a : sbc hl,de
        ld c,l : ld b,h
        ex de,hl
        ld a,1 : ld (screen),a
        call outn
        j er_4
er_1:   scf                     ; the end: more may follow
        ret
er_2:   push hl
        call er_syn
        pop hl
er_5:   call puts
er_4:   call newline
        jp repl
er_syn: call textline
        ld hl,t_syntax
        jp puts

t_syntax: db "SyntaxError: ",0
t_unexp: db "unexpected ",0
t_eol:  db "end of line",0
e_quote: db "text without end",0
e_left: db "cannot assign to that",0
e_cplx: db "too complicated",0
e_loop: db "not in a loop",0
e_outside: db "not in a function",0
e_esc:  db "no such \ in text",0
e_indent: db "wrong indent",0
e_mem2: db "no memory left",0
e_dot:  db "only name.method()",0

; --------------------------------------------------------------- variables
; Looks up the name tstart, tlen: sets lvk, lva.
lookup: xor a : ld (lvk),a
        ld hl,ctab
lo_1:   ld de,(ctop) : rst 20h
        j z,lo_end
        push hl
        bit 5,(hl)              ; nonlocal: not this one
        j nz,lo_2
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
        bit 7,(hl)
        jp nz,global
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
        ld a,1
        j z,lo_x
outside: ld hl,(lcur)           ; every function from there to here gets it
        ld a,LEVSIZE : rst 28h : ld (lcur),hl
        call addcap
        ld hl,(lcur) : ld de,(lev) : rst 20h
        j nz,outside
        ld a,3
lo_x:   ld (lvk),a
        ld a,(ldesc) : ld (lva),a
        ret
; A new local variable with that name; C = 0, 80h: it is global, 20h: nonlocal.
newlocal: ld c,0
newname: ld a,(nloc) : cp SLOTS
        j nc,nl_many
        ld b,a
        ld a,(tlen) : cp 32
        j nc,nl_many
        ld hl,(ctop) : ld de,ctab+CTAB-34 : rst 20h
        j nc,nl_many
        or c : ld (hl),a : inc hl
        ld (hl),b : inc hl
        ld a,c : and 0A0h
        j nz,nw_1
        ld a,b : inc a : ld (nloc),a
nw_1:   ex de,hl
        ld hl,(tstart)
        ld a,(tlen) : ld c,a : ld b,0
        ldir
        ld (ctop),de
        ret
nl_many: ld hl,e_cplx
        jp cerr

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
        jp emit
rv_2:   ld hl,(lva)
        jp emitw
rv_1:   ld hl,(lva) : ld e,l
        jp emit2

store:  ld a,(lvk) : ld d,a     ; the value on the stack to the variable
        xor a : ld (lvk),a
        ld a,O_PUTL
        dec d
        j z,rv_1
        ld a,O_PUTG
        dec d
        j z,rv_2
        ld a,O_PUTU
        dec d
        j z,rv_1
        ld hl,e_left
        jp cerr

; One or more with commas between: then it is a tuple.
exprlist: call test
        ld a,(tok) : cp X_COMMA
        ret nz
        ld b,1
el_1:   push bc
        call advance
        pop bc
        ld a,(tok) : or a       ; may the list end here?
        j z,el_2
        cp T_NL : j z,el_2
        cp X_SET : j z,el_2
        cp X_COLON : j z,el_2
        cp X_SEMI : j z,el_2
        cp X_RPAR : j nc,el_2
        push bc
        call test
        pop bc
        inc b
        ld a,b : cp 30
        jp nc,e_cx
        ld a,(tok) : cp X_COMMA
        j z,el_1
el_2:   ld a,O_TUP : ld e,b
        jp emit2

e_cx:   ld hl,e_cplx
        jp cerr
room120: ld hl,-(STACK-CSTACK+200) : add hl,sp ; is there room on the stack?
        j nc,e_cx
        ret
; One expression. x if c else y comes in another order: x moves up a little, for
; a jump to c.
test:   call room120
        ld a,(tok) : cp K_LAMBDA
        jp z,lambda
        ld hl,(cp1) : push hl
        call ortest
        pop hl
        ld a,(tok) : cp K_IF
        ret nz
        push hl
        ex de,hl                ; DE: where x starts
        ld hl,(cp1) : push hl
        or a : sbc hl,de
        ld c,l : ld b,h
        xor a : call emit : call emit : call emit
        pop de : ld hl,2 : add hl,de : ex de,hl
        dec hl
        lddr
        pop hl : push hl
        ld (hl),O_JMP
        ld a,O_JMP : call emitj ; behind x: to the end
        pop de : push de
        push hl
        ex de,hl : inc hl
        call patch
        call advance
        call ortest
        ld a,O_JF : call emitj
        push hl
        ld a,O_JMP : call emitj ; back to x
        ex de,hl
        ld hl,4 : add hl,sp : rst 10h
        inc hl : inc hl : inc hl : ld (target),hl
        ex de,hl
        call patchto
        pop hl : call patch
        ld a,K_ELSE : call expect
        call test
        pop hl : call patch
        pop hl
        ret

ortest: call unary              ; without if
        call rval
        ld c,0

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
        ld a,b
        cp 3
        j c,bi_log
        cp 4
        j z,bi_cmp
        push bc
        call advance
        call unary
        call rval
        pop bc : push bc
        ld c,b
        ld a,b : cp 12          ; ** from right to left
        j nz,bi_3
        dec c
bi_3:   call binary
        pop bc
        ld a,c : call emit
bi_1:   pop bc
        j binary
bi_log: push bc                 ; and, or
        call advance
        pop bc : push bc
        ld a,c : call emitj
        pop bc
        push hl
        ld a,c : ld c,2
        cp O_JFK
        j z,bi_4
        dec c
bi_4:   push bc
        call unary
        call rval
        pop bc
        call binary
        pop hl : call patch
        j bi_1

; a < b < c: as long as it is true; b stays for the next one.
bi_cmp: ld hl,0
        push hl
bc_1:   ld a,(topc) : ld c,a    ; which one is it?
        ld a,(tok) : ld b,a
        push bc
        call advance
        pop bc
        ld a,b : cp K_NOT
        j nz,bc_2
        push bc
        ld a,K_IN : call expect
        pop bc
        j bc_3
bc_2:   cp K_IS
        j nz,bc_3
        ld a,(tok) : cp K_NOT
        j nz,bc_3
        ld c,O_ISNOT
        push bc
        call advance
        pop bc
bc_3:   push bc
        call unary
        call rval
        ld c,4
        call binary
        pop bc
        ld a,(tprec) : cp 4
        j z,bc_4
        ld a,c : call emit
        pop hl
        ld a,h : or l
        j z,bi_1
        push hl                 ; false on the way: without the last value
        ld a,O_JMP : call emitj
        ex (sp),hl
        call here
        call patchall
        ld a,O_NIP : call emit
        pop hl : call patch
        j bi_1
bc_4:   ld a,O_TUCK : call emit
        ld a,c : call emit
        ld a,O_JFK : call emitj
        pop de
        ld (hl),e : inc hl : ld (hl),d : dec hl ; the list of these jumps
        push hl
        j bc_1

unary:  ld a,(tok)
        ld e,O_NEG
        cp X_MINUS : j z,un_1
        ld e,O_POS
        cp X_PLUS : j z,un_1
        ld e,O_BITNOT
        cp X_TILDE : j z,un_1
        ld e,O_NOT
        cp K_NOT : jp nz,postfix
un_1:   ld d,a
        push de
        call room120            ; - - - - 1
        call advance
        pop de : push de
        ld a,d : cp X_MINUS     ; a number below 0
        j nz,un_2
        ld a,(tok) : cp T_NUM
        j nz,un_2
        call advance
        ld a,(tprec) : cp 12    ; but not -2 ** 2
        ld hl,(tval)
        j z,un_4
        call neghl
        call number
        xor a : ld (lvk),a
        pop de
        ret
un_4:   call number
        j un_5
un_2:   call unary
        call rval
un_5:   pop de : push de
        ld a,d : ld c,11
        cp K_NOT
        j nz,un_3
        ld c,3
un_3:   call binary
        pop de
        ld a,e
        jp emit

number: ld a,l : rlca : sbc a,a : cp h ; the number HL
        ld a,O_INT16
        jp nz,emitw
        ld a,O_INT8 : ld e,l
        jp emit2

postfix: call primary
px_1:   ld a,(tok)
        cp X_LPAR : j z,px_call
        cp X_LBRA : j z,px_idx
        cp X_DOT : j z,px_dot
        ret
px_call: call rval
        ld a,O_CALL
px_c1:  call args
        jp emit2x
emit2x: call emit2
        j px_1
px_dot: call rval
        call advance
        ld a,(tok) : cp T_NAME
        jp nz,unexpected
        call method
        ld a,O_METH : call emitw
        call advance
        ld a,(tok) : cp X_LPAR
        ld a,O_CALLM
        j z,px_c1
        ld hl,e_dot
        jp cerr

px_idx: call rval               ; [x], or [x:y:z]
        call advance
        ld a,(tok) : cp X_COLON
        j z,px_s1
        call exprlist
        ld a,(tok) : cp X_COLON
        j z,px_s2
        ld a,X_RBRA : call expect
        ld a,5 : ld (lvk),a
        j px_1
px_s1:  ld a,O_NONE : call emit
px_s2:  call advance
        call px_part
        ld a,(tok) : cp X_COLON
        j nz,px_s3
        call advance
        call px_part
        j px_s4
px_s3:  ld a,O_NONE : call emit
px_s4:  ld a,X_RBRA : call expect
        ld a,O_SLICE : call emit
        jp px_1
px_part: ld a,(tok) : cp X_COLON
        j z,px_p1
        cp X_RBRA
        jp nz,test
px_p1:  ld a,O_NONE
        jp emit

expect: ld hl,tok : cp (hl)     ; the next piece must be A
        jp nz,unexpected
        jp advance

method: ld hl,methtab           ; HL = where the types of method tstart are
mh_1:   ld a,(hl) : or a
        ret z                   ; no such name: HL is a 0
        inc hl
        ld c,a
        ld a,(tlen) : cp c
        j nz,mh_3
        push hl
        call sameword
        pop hl
        j nz,mh_3
        ld a,c : rst 28h
        ret
mh_3:   ld a,c : rst 28h
mh_4:   ld a,(hl) : or a
        j z,mh_5
        inc hl : inc hl : inc hl
        j mh_4
mh_5:   inc hl
        j mh_1

; (...): E = how many values, A the instruction for the call, which was A.
args:   ld d,a : ld e,0
        push de
        call advance
ag_1:   ld a,(tok)
        cp X_RPAR
        j z,ag_9
        cp T_NAME               ; name=value?
        j nz,ag_2
        ld hl,(tp)
ag_3:   ld a,(hl) : inc hl
        cp ' ' : j z,ag_3
        cp '='
        j nz,ag_2
        ld a,(hl) : cp '='
        j z,ag_2
        call nameref
        ld a,O_KW : call emitw
        call advance
        call advance
        call test
        pop de
        inc e : inc e
        ld a,d : cp O_CALLK     ; the instruction: with names
        j nc,ag_4
        add a,4 : ld d,a
        j ag_4
ag_2:   pop de : push de
        ld a,d : cp O_CALLK
        jp nc,unexpected        ; these come last
        call iscomp             ; f(x for x in ...)
        j nz,ag_6
        xor a : call compre
        j ag_7
ag_6:   call test
ag_7:   pop de
        inc e
ag_4:   push de
        ld a,e : cp 24
        jp nc,e_cx
        ld a,(tok) : cp X_COMMA
        j nz,ag_9
        call advance
        j ag_1
ag_9:   ld a,X_RPAR : call expect
        pop de
        ld a,d
        ret

; HL = the name here as a string, perhaps one that is there already.
nameref: ld hl,(hp0)
nm_a:   ld de,(hp) : rst 20h
        j z,nm_new
        push hl
        ld c,(hl) : inc hl : ld b,(hl)
        inc hl : inc hl : inc hl
        ld a,(hl) : or b        ; a string, not too long
        j nz,nm_b
        ld a,(tlen) : add a,HEAD : cp c
        j nz,nm_b
        inc hl
        push bc
        call sameword
        pop bc
        j nz,nm_b
        pop hl
        ret
nm_b:   pop hl
        add hl,bc
        j nm_a
nm_new: ld hl,nm_c
        jp build
nm_c:   ld hl,(tstart)
        ld a,(tlen) : ld c,a : ld b,0
        jp outn

primary: xor a : ld (lvk),a
        ld a,(tok)
        cp T_NAME
        j nz,pr_1
        call lookup
        jp advance
pr_1:   cp T_NUM
        j nz,pr_2
        ld hl,(tval) : call number
        jp advance
pr_2:   cp T_TEXT
        j nz,pr_3
pr_t0:  ld hl,string : call build
        ld a,O_TEXT : call emitw
        call advance
pr_t1:  ld a,(tok) : cp T_TEXT  ; one more: it belongs to it
        j nz,pr_t2
        call pr_t0
        j pr_t3
pr_t2:  cp T_FTEXT
        ret nz
        call ftext
pr_t3:  ld a,O_ADD
        jp emit
pr_3:   cp T_LONG
        j z,pr_long
        cp T_FRAC
        j z,pr_frac
        cp T_HEX
        j z,pr_hex
        cp T_FTEXT
        jp z,ftext
        cp X_LPAR
        j z,pr_par
        cp X_LBRA
        j z,pr_list
        cp X_LCUR
        jp z,pr_dict
        ld b,O_TRUE
        cp K_TRUE : j z,pr_6
        ld b,O_FALSE
        cp K_FALSE : j z,pr_6
        ld b,O_NONE
        cp K_NONE : jp nz,unexpected
pr_6:   ld a,b : call emit
        jp advance
pr_long: call piece
        ld (sptr),hl : ld (slen),bc
        call decimal
        or a
        j z,pr_l1
        ld a,O_BIG : call emitw
        jp advance
pr_l1:  call number             ; zeros in front
        jp advance
pr_hex: call piece              ; two digits in a byte, from the last one on
pr_h1:  inc hl : dec bc         ; past the 0x, and zeros in front
        ld a,(hl) : cp '0'
        j z,pr_h1
        cp 'x'
        j z,pr_h1
        cp 'X'
        j z,pr_h1
        add hl,bc : push hl
        push bc
        xor a : ld (akind),a
        ld l,c : ld h,b : inc hl : srl h : rr l
        ld de,HEAD+1 : add hl,de
        call alloc
        pop bc : pop de
        push hl
        ld a,HEAD : rst 28h
        ld (hl),0 : inc hl      ; the sign
pr_h2:  dec de : dec bc
        ld a,(de) : call hexdigit : ld (hl),a
        ld a,b : or c
        j z,pr_h3
        dec de : dec bc
        ld a,(de) : call hexdigit
        rlca : rlca : rlca : rlca
        or (hl) : ld (hl),a
        inc hl
        ld a,b : or c
        j nz,pr_h2
pr_h3:  pop hl
        ld a,O_BIG : call emitw
        jp advance
pr_frac: call piece
        call parse
        jp c,unexpected
        call mkfx
        ld a,O_FLT : call emitw
        jp advance
piece:  ld hl,(tp) : ld de,(tstart) ; HL, BC = this piece of text
        or a : sbc hl,de
        ld c,l : ld b,h
        ex de,hl
        xor a : ld (neg),a
        ret

pr_par: call advance            ; (x), (x, y), ()
        ld a,(tok) : cp X_RPAR
        j nz,pr_p1
        ld a,O_TUP : ld e,0 : call emit2
        jp advance
pr_p1:  call iscomp             ; what goes through it is not kept: a list will do
        j nz,pr_p2
        xor a : call compre
        j pr_p3
pr_p2:  call exprlist
pr_p3:  ld a,X_RPAR
        jp expect
pr_list: call advance
        call iscomp
        j nz,pr_a0
        xor a : call compre
        j pr_a2
pr_a0:  ld a,O_LIST : call emit
pr_a1:  ld a,(tok) : cp X_RBRA
        j z,pr_a2
        call test
        ld a,O_APPEND : call emit
        ld a,(tok) : cp X_COMMA
        j nz,pr_a2
        call advance
        j pr_a1
pr_a2:  ld a,X_RBRA
        jp expect
pr_dict: call advance
        call iscomp
        j nz,pr_d0
        ld a,1 : call compre
        j pr_d2
pr_d0:  ld a,O_DICT : call emit
pr_d1:  ld a,(tok) : cp X_RCUR
        j z,pr_d2
        call test
        ld a,X_COLON : call expect
        call test
        ld a,O_ITEM : call emit
        ld a,(tok) : cp X_COMMA
        j nz,pr_d2
        call advance
        j pr_d1
pr_d2:  ld a,X_RCUR
        jp expect

; For build: the piece of text without its quotes.
string: ld hl,(tp) : dec hl : ld (limit),hl
        ld hl,(tstart) : inc hl
; The characters from HL to limit, as they are in a program.
chars:  ld de,(limit) : rst 20h
        ret z
        ld a,(hl) : inc hl
        cp 5Ch
        j nz,aq_4
        ld a,(hl) : inc hl
        cp 10 : j z,chars       ; \ at the end of a line
        ld b,10
        cp 'n' : j z,aq_3
        ld b,9
        cp 't' : j z,aq_3
        ld b,13
        cp 'r' : j z,aq_3
        ld b,0
        cp '0' : j z,aq_3
        cp 'x' : j z,aq_hex
        cp 5Ch : j z,aq_4
        cp 39 : j z,aq_4
        cp '"' : j z,aq_4
        push af                 ; no such thing: the \ stays
        ld a,5Ch : call outc
        pop af
        j aq_4
aq_bad: ld hl,e_esc
        jp cerr
aq_hex: ld a,(hl) : inc hl
        call hexdigit
        j c,aq_bad
        rlca : rlca : rlca : rlca : ld b,a
        ld a,(hl) : inc hl
        call hexdigit
        j c,aq_bad
        or b
        ld b,a
aq_3:   ld a,b
aq_4:   call outc
        j chars

; f'...': the pieces, one behind the other. On the stack: where it goes on,
; where it ends, paren.
ftext:  ld a,(paren) : push af
        ld hl,(tp) : push hl
        ld hl,(tstart) : inc hl : inc hl : push hl
        ld hl,ft_none           ; it is a string, whatever comes
        call fttext
ft_a:   pop hl : pop de : push de : push hl
        dec de : ld (fend),de   ; the last quote
        ld (fstart),hl
ft_b:   ld de,(fend) : rst 20h  ; until { or the end
        j z,ft_c
        ld a,(hl) : inc hl
        cp '{'
        j z,ft_d
        cp '}'
        j nz,ft_b
        cp (hl)                 ; }}: one of them
        j z,ft_e
ft_bad: jp unexpected
ft_d:   cp (hl)
        j nz,ft_f
ft_e:   ld (limit),hl
        inc hl
        pop de : push hl
        call ftpiece
        j ft_a
ft_c:   ld (limit),hl           ; the last piece
        call ftpiece
        pop hl : pop hl : pop af
        call goback
        jp pr_t1
ft_f:   pop de : push hl        ; {x} or {x:how}
        dec hl : ld (limit),hl
        call ftpiece
        pop hl : push hl
        ld a,1 : call goback
        call exprlist
        ld a,(tok)
        cp X_COLON
        j z,ft_g
        cp X_RCUR
        j nz,ft_bad
        ld a,O_STR : call emit
        ld hl,(tp)
        j ft_j
ft_g:   ld hl,(tp) : ld (fstart),hl
ft_h:   ld a,(hl)
        cp 10
        j z,ft_bad
        cp '}'
        j z,ft_i
        inc hl
        j ft_h
ft_i:   ld (limit),hl
        inc hl
        push hl
        ld hl,ft_out : call fttext
        ld a,O_FORMAT : call emit
        pop hl
ft_j:   pop de : push hl
        ld a,O_ADD : call emit
        jp ft_a
ftpiece: ld hl,(fstart) : ld de,(limit) : rst 20h ; the text from fstart to limit
        ret z
        ld hl,ft_out : call fttext
        ld a,O_ADD
        jp emit
fttext: call build
        ld a,O_TEXT
        jp emitw
ft_out: ld hl,(fstart)
        jp chars
ft_none: ret
