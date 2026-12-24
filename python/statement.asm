; The compiler: statements, functions and comprehensions.

stmt:   ld a,(tok)
        cp K_IF : jp z,ifst
        cp K_WHILE : jp z,whilest
        cp K_FOR : jp z,forst
        cp K_DEF : jp z,fndef
        cp K_TRY : jp z,trystmt

stline: call simple             ; one or more on a line
        ld a,(tok) : cp X_SEMI
        j nz,ln_a
        call advance
        ld a,(tok) : or a
        ret z
        cp T_NL
        j nz,stline
ln_a:   ld a,(tok) : or a
        ret z
        cp T_NL
        jp z,advance
ln_bad: jp unexpected

simple: ld a,(tok)
        cp K_PASS : jp z,advance
        cp K_BREAK : jp z,breakst
        cp K_CONT : jp z,contst
        cp K_RETURN : jp z,retst
        cp K_RAISE : jp z,raisest
        cp K_DEL : jp z,delst
        cp K_ASSERT : jp z,asserts
        cp K_GLOBAL : j z,si_glob
        cp K_NONLOC
        j nz,si_8
        ld a,(infn) : or a
        j nz,si_glob
        ld hl,e_outside
        jp cerr
si_glob: call advance           ; scanbody has seen to it
        ld a,(tok) : or a
        ret z
        cp T_NL
        ret z
        cp X_SEMI
        j nz,si_glob
        ret
si_8:   ld hl,(tstart) : push hl ; is there an = in it?
        call scanst
        xor a
        pop hl
        call goback
        ld hl,(eqpos) : ld a,h : or l
        j nz,assign
        call exprlist
        ld a,(infn) : ld hl,running : or (hl)
        ld a,O_POP
        jp nz,emit
        ld a,O_SHOW             ; the prompt shows it
        jp emit

; a = b = c: first c, then a, then b.
assign: ld a,(eqop) : cp 255
        j nz,augment
        ld hl,(tstart) : push hl
        ld hl,(eqpos)
        xor a : call goback
        call advance
        call exprlist
        xor a : ld (lamb),a     ; it must end here
        call ends
        j nz,ln_bad
        pop de
        ld hl,(tstart) : push hl
        ld a,(eqcnt) : push af
        ex de,hl
        xor a : ld (pbase),a
        call goback
aj_1:   pop af : push af
        dec a
        ld a,O_DUP
        call nz,emit
        call targets
        ld a,X_SET : call expect
        pop af : dec a : push af
        j nz,aj_1
        pop af : pop hl
        xor a
        jp goback

; a += b
augment: push af
        call postfix
        ld hl,(lva) : push hl
        ld a,(lvk) : push af
        cp 5
        ld a,O_DUP2
        call z,emit
        ld a,(tprec) : or a     ; nothing else before the =
        j p,au_bad
        call rval
        call advance
        call exprlist
        pop bc : pop hl : pop af
        push bc
        call emit
        ld (lva),hl
        pop bc
        ld a,b : cp 5
        ld a,O_PUTI
        jp z,emit
        ld a,b : ld (lvk),a
        jp store
au_bad: ld hl,e_left
        jp cerr

; ------------------------------------------------------------------ targets
; One or more variables with commas between, for the value on the stack. pbase
; is how many brackets there are around them.
targets: ld hl,(tstart) : push hl
        ld a,(paren0) : push af
        ld bc,0                 ; B how many commas, C is one the last?
tg_1:   ld a,(tok) : or a
        j z,tg_3
        cp T_NL
        j z,tg_3
        ld d,a
        ld a,(pbase) : ld e,a
        ld a,(paren) : cp e
        j c,tg_3
        j nz,tg_2
        ld a,d
        cp K_IN
        j z,tg_3
        cp X_SET
        j z,tg_3
        cp X_COMMA
        j nz,tg_2
        inc b
        ld c,1
        j tg_0
tg_2:   ld c,0
tg_0:   push bc
        call advance
        pop bc
        j tg_1
tg_3:   ld a,b : or a
        j z,tg_4
        inc a : sub c : ld e,a
        ld a,O_UNPACK : call emit2
tg_4:   pop af : pop hl
        call goback
tg_6:   call target1
        ld a,(tok) : cp X_COMMA
        ret nz
        call advance
        ld a,(tok) : cp X_SET
        ret z
        cp X_RPAR
        ret nc
        cp K_IN
        j nz,tg_6
        ret
target1: ld a,(tok)             ; (a, b) or [a, b]
        cp X_LPAR
        j z,tg_8
        cp X_LBRA
        j nz,tg_9
tg_8:   add a,3
        push af
        ld hl,pbase : inc (hl)
        call advance
        call targets
        ld hl,pbase : dec (hl)
        pop af
        jp expect
tg_9:   call postfix
        ld a,(lvk) : cp 5
        jp nz,store
        xor a : ld (lvk),a
        ld a,O_STOI
        jp emit

; Looks through a statement: eqpos = the last = of an assignment, or 0, eqcnt =
; how many, eqop = its operator, 255 for a plain =. tok is what ends it.
scanst: ld hl,0 : ld (eqpos),hl
        xor a : ld (eqcnt),a : ld (lamb),a
sc_a:   call ends
        ret z
        ld a,(tok) : cp K_LAMBDA
        ld hl,lamb
        j nz,sc_b
        inc (hl)
sc_b:   ld a,(paren) : or (hl)
        j nz,sc_c
        ld a,(tprec) : or a
        j p,sc_c
        ld hl,(tstart) : ld (eqpos),hl
        ld hl,eqcnt : inc (hl)
        ld a,(topc) : ld (eqop),a
sc_c:   call advance
        j sc_a
ends:   ld a,(tok) : or a       ; Z = 1: a statement ends here
        ret z
        cp T_NL
        ret z
        ld b,a
        ld a,(paren) : or a
        ret nz
        ld a,b : cp X_SEMI
        ret z
        ld a,(lamb) : or a
        ret nz
        ld a,b : cp X_COLON
        ret

delst:  call advance
        call postfix
        call delvar
        ld a,(tok) : cp X_COMMA
        j z,delst
        ret
delvar: ld a,(lvk) : ld b,a
        xor a : ld (lvk),a
        ld hl,(lva)
        ld a,b
        cp 5
        j z,de_1
        cp 2
        j z,de_2
        dec a
        jp nz,au_bad
        ld a,O_DELL : ld e,l
        jp emit2
de_2:   ld a,O_DELG
        jp emitw
de_1:   ld a,O_DELI
        jp emit

asserts: call advance
        call test
        ld a,(tok) : cp X_COMMA
        j nz,at_1
        call advance
        call test
        j at_2
at_1:   ld a,O_NONE : call emit
at_2:   ld a,O_ASSERT
        jp emit

raisest: call advance
        ld a,(tok) : or a
        j z,ra_1
        cp T_NL
        j z,ra_1
        call test
        j ra_2
ra_1:   ld a,(exslot) : or a    ; the one that is dealt with, once more
        jp z,unexpected
        ld e,a
        ld a,O_GETL : call emsl
ra_2:   ld a,O_THROW
        jp emit
emsl:   ld d,a                  ; A for slot E; keeps BC, HL
        ld a,e : call slotop
        ld a,d
        jp emit2

; ------------------------------------------------------------------- blocks
suite:  ld a,X_COLON : call expect
        ld a,1 : ld (compnd),a
        ld a,(tok) : cp T_NL
        jp nz,stline
        call advance
        ld a,(tok) : or a
        jp z,unexpected         ; nothing yet
        ld a,(curind) : ld b,a
        ld a,(ind) : cp b
        j z,am_ind
        j c,am_ind
        push bc
        ld (curind),a
am_2:   call stmt
        ld a,(curind) : ld b,a
        ld a,(ind) : cp b
        j c,am_3
        j nz,am_ind
        ld a,(tok) : or a
        j nz,am_2
am_3:   pop af : ld (curind),a
        ret
am_ind: ld hl,e_indent
        jp cerr

follows: ld hl,tok : cp (hl)    ; Z = 1: A comes next, and belongs to this
        ret nz
        ld a,(ind) : ld hl,curind : cp (hl)
        ret

ifst:   call advance
        call test
        ld a,O_JF : call emitj
        push hl
        call suite
        ld a,K_ELIF : call follows
        j z,if_1
        ld a,K_ELSE : call follows
        j nz,if_2
if_1:   ld a,O_JMP : call emitj
        ex (sp),hl
        call patch
        ld a,(tok) : cp K_ELIF
        j nz,if_3
        call ifst
        j if_2
if_3:   call advance
        call suite
if_2:   pop hl
        jp patch

; ------------------------------------------------------------------- loops
loopin: pop ix                  ; keeps what belongs to the loop around
        ld hl,(brk) : push hl
        ld hl,(cnt) : push hl
        ld a,(inloop) : ld b,a
        ld a,(lnl) : ld c,a
        push bc
        ld hl,0 : ld (brk),hl : ld (cnt),hl
        ld a,1 : ld (inloop),a
        ld a,(nloc) : ld (lnl),a
        jp (ix)
loopout: pop ix                 ; the else, then break comes here
        ld de,(brk)
        pop bc
        ld a,b : ld (inloop),a
        ld a,c : ld (lnl),a
        pop hl : ld (cnt),hl
        pop hl : ld (brk),hl
        push ix
        push de
        ld a,K_ELSE : call follows
        j nz,lp_1
        call advance
        call suite
lp_1:   pop hl
        call here
        jp patchall
conthere: ld hl,(cnt)           ; continue comes here
        call here
        jp patchall
back:   push hl                 ; O_LOOP to HL
        ld a,O_LOOP : call emitj
        pop de : ld (target),de
        jp patchto

whilest: call advance
        call loopin
        ld hl,(cp1) : push hl
        call test
        ld a,O_JF : call emitj
        push hl
        call suite
        call conthere
        pop de : pop hl : push de
        call back
        pop hl
        call patch
        call loopout            ; not jp: it takes its return address off the stack
        ret

; On the stack: what it goes through, and how far it is.
forst:  call advance
        ld hl,(tstart) : push hl ; the variables come later
fo_a:   ld a,(tok) : or a
        jp z,unexpected
        cp T_NL
        jp z,unexpected
        cp K_IN
        j z,fo_b
        call advance
        j fo_a
fo_b:   call advance
        call exprlist
        ld a,O_GETIT : call emit
        ld hl,nloc : inc (hl) : inc (hl)
        pop de
        ld hl,(cp1) : push hl   ; where a turn starts
        ld a,O_ITER : call emitj
        push hl
        ld hl,(tstart) : push hl
        ex de,hl
        xor a : ld (pbase),a
        call goback
        call targets
        pop hl
        xor a
        call goback
        call loopin
        call suite
        call conthere
        ld hl,8 : add hl,sp : rst 10h
        call back
        ld hl,6 : add hl,sp : rst 10h
        call patch
        call loopout
        pop hl : pop hl
        ld hl,nloc : dec (hl) : dec (hl)
        ld a,2

drops:  add a,a : add a,a       ; A values off the stack
        ret z
        ld e,a
        ld a,O_POPN
        jp emit2

breakst: call leavst
        ld de,(brk)
        ld (brk),hl
        j cnt_1
contst: call leavst
        ld de,(cnt)
        ld (cnt),hl
cnt_1:   ld (hl),e : inc hl : ld (hl),d
        ret
leavst: ld a,(inloop) : or a    ; a jump out of the body: HL
        ld hl,e_loop
        jp z,cerr
        call advance
        ld a,(nloc) : ld (lvl),a
        ld hl,(fctx)            ; what finally says first
lv_1:   ld a,h : or l
        j z,lv_2
        inc hl : inc hl : inc hl
        ld a,(lnl) : ld b,a
        ld a,(hl) : dec hl : dec hl : dec hl
        cp b
        j c,lv_2
        call tofinal
        rst 10h
        j lv_1
lv_2:   ld a,(lnl) : ld b,a
        ld a,(lvl) : sub b
        call drops
        ld a,O_JMP
        jp emitj
; Drops what comes after the value of the try HL, and does its finally. HL stays.
tofinal: push hl
        inc hl : inc hl : inc hl
        ld a,(lvl) : sub (hl) : dec a
        call drops
        ld a,(hl) : inc a : ld (lvl),a
        inc hl
        push hl
        ld a,O_GOSUB : call emitj
        pop de
        ld a,(de) : ld (hl),a : inc hl : inc de
        ld a,(de) : ld (hl),a : dec hl
        ex de,hl
        ld (hl),d : dec hl : ld (hl),e
        pop hl
        ret
vput:   ld a,O_PUTL             ; to and from the value of the try HL
        j vg_a
vget:   ld a,O_GETL
vg_a:   inc hl : inc hl : inc hl
        ld e,(hl)
        dec hl : dec hl : dec hl
        jp emsl

retst:  ld a,(infn) : or a
        ld hl,e_outside
        jp z,cerr
        call advance
        xor a : ld (lamb),a
        call ends
        j z,rn_2
        call exprlist
        j rn_4
rn_2:   ld a,O_NONE : call emit
rn_4:   ld a,(nloc) : ld (lvl),a
        ld hl,(fctx)
rn_6:   ld a,h : or l
        ld a,O_RET
        jp z,emit
        call vput
        call tofinal
        call vget
        rst 10h
        j rn_6

; --------------------------------------------------------------------- try
; With a finally, a place on the stack comes first for a value that has to wait
; for it: what is returned or raised. The finally itself is a subroutine, done
; from every place that leaves the try. On the compiler's stack is: 0 the
; finally around it (fctx is the list of them), 3 slot of the value, 4 jumps to
; the finally.
trystmt: call advance
        ld hl,(tstart) : push hl ; is there a finally? an except?
        call skipsuite
        ld a,K_EXCEPT : call follows
        push af
ao_1:   ld a,K_EXCEPT : call follows
        j z,ao_2
        ld a,K_ELSE : call follows
        j nz,ao_3
ao_2:   call skiphead
        call skipsuite
        j ao_1
ao_3:   ld a,K_FINAL : call follows
        j z,tryfin
        pop af
        jp nz,unexpected        ; at least one of the two
        pop hl
        xor a
        call goback
        jp tryexc

tryfin: pop af : pop hl
        push af
        xor a
        call goback
        pop af
        ld bc,0 : push bc
        ld d,a                  ; Z = 1: there is an except
        ld a,(nloc) : ld b,a
        ld c,0
        j z,tf_0
        inc c
tf_0:   push bc
        ld a,c : ld (nflag),a
        ld hl,(fctx) : push hl
        ld hl,0 : add hl,sp : ld (fctx),hl
        ld a,O_NONE : call emit
        ld hl,nloc : inc (hl)
        ld a,O_TRY : call emitj
        push hl
        ld hl,nloc : inc (hl) : inc (hl) : inc (hl)
        ld a,(nflag) : or a
        j nz,tf_1
        call tryexc
        j tf_2
tf_1:   call suite
tf_2:   call endtry
        call tf_do
        ld a,O_JMP : call emitj
        ex (sp),hl
        call patch              ; something was raised: once more after it
        ld hl,(fctx) : call vput
        call tf_do
        call vget
        ld a,O_THROW : call emit
        ld hl,(fctx)            ; the finally itself
        ld de,4 : add hl,de : rst 10h
        call here
        call patchall
        ld hl,(fctx) : rst 10h : ld (fctx),hl
        call advance
        ld hl,nloc : inc (hl)
        call suite
        ld hl,nloc : dec (hl)
        ld a,O_RETSUB : call emit
        pop hl : call patch
        pop hl : pop hl : pop hl
        ld hl,nloc : dec (hl)
        ld a,1
        jp drops
tf_do:  ld a,(nloc) : ld (lvl),a
        ld hl,(fctx)
        jp tofinal
endtry: ld hl,nloc : dec (hl) : dec (hl) : dec (hl)
        ld a,O_ENDTRY
        jp emit
        var nflag, 1

; try with except, and perhaps else.
tryexc: ld a,(exslot) : push af
        ld a,O_TRY : call emitj
        push hl
        ld hl,nloc : inc (hl) : inc (hl) : inc (hl)
        call suite
        call endtry
        ld a,O_JMP : call emitj
        ex (sp),hl
        call patch
        ld a,(nloc) : ld (exslot),a ; the exception is on the stack
        ld hl,nloc : inc (hl)
        ld hl,0 : push hl       ; jumps to the end
tx_1:   ld a,K_EXCEPT : call follows
        jp nz,tx_5
        call advance
        ld hl,0 : push hl       ; the jump to the next one
        ld a,(tok) : cp X_COLON
        j z,tx_3
        call getex
        call test
        ld a,O_MATCH : call emit
        ld a,O_JF : call emitj
        ex (sp),hl
        ld a,(tok) : cp K_AS
        j nz,tx_3
        call advance
        ld a,(tok) : cp T_NAME
        jp nz,unexpected
        ld hl,(tstart) : push hl
        ld a,(tlen) : push af
        call getex
        call lookup
        call store
        call advance
        call suite
        call swap               ; the name goes again
        ld a,O_NONE : call emit
        call lookup
        call store
        call lookup
        call delvar
        call swap
        pop af : pop hl
        j tx_4
tx_3:   call suite
tx_4:   ld a,1 : call drops
        ld a,O_JMP : call emitj
        pop de : pop bc
        ld (hl),c : inc hl : ld (hl),b : dec hl
        push hl
        ex de,hl
        ld a,h : or l
        call nz,patch
        j tx_1
getex:  ld a,(exslot) : ld e,a
        ld a,O_GETL
        jp emsl
tx_5:   call getex              ; none of them
        ld a,O_THROW : call emit
        ld hl,nloc : dec (hl)
        pop de : pop hl : push de
        call patch
        ld a,K_ELSE : call follows
        j nz,tx_6
        call advance
        call suite
tx_6:   pop hl
        call here
        call patchall
        pop af : ld (exslot),a
        ret

; Skips to the : of this line, and from there past the block.
skiphead: call advance
        ld a,(tok) : or a
        ret z
        ld b,a
        ld a,(paren) : or a
        j nz,skiphead
        ld a,b : cp X_COLON
        j nz,skiphead
        ret
skipsuite: ld a,(tok) : or a
        ret z
        cp T_NL
        j nz,sk_1
        ld a,(curind) : ld hl,ind : cp (hl)
        jp nc,advance
sk_1:   call advance
        j skipsuite

; --------------------------------------------------------------- functions
; Exchanges tstart and tlen with those on the stack, below the return address.
swap:   pop de
        pop bc : pop hl
        ld ix,(tstart) : ld (tstart),hl
        ld a,(tlen) : ld c,a
        ld a,b : ld (tlen),a
        ld b,c
        push ix : push bc
        push de
        ret

fndef:  call advance
        ld a,(tok) : cp T_NAME
        jp nz,unexpected
        ld hl,(tstart) : push hl
        ld a,(tlen) : push af
        call advance
        ld a,X_LPAR : call expect
        ld b,X_RPAR
        call func
        call swap
        call lookup
        call store
        call swap
        pop af : pop hl
        ret

lambda: call advance
        ld b,X_COLON

; The parameters, until B, and the function itself. First only the default
; values, which are made outside the function.
func:   ld hl,(tstart) : push hl
        ld a,(paren0) : push af
        ld c,0                  ; C: how many
fa_a:   push bc
        ld a,(tok) : cp b
        j z,fa_d
        cp T_NAME
        j nz,fa_bad
        call advance
        ld a,(tok) : cp X_SET
        j nz,fa_b
        call advance
        call test
        pop bc
        inc c
        push bc
        j fa_c
fa_b:   pop bc : push bc
        ld a,c : or a
        j nz,fa_bad
fa_c:   pop bc
        ld a,(tok) : cp X_COMMA
        j nz,fa_a2
        push bc
        call advance
        pop bc
        j fa_a
fa_a2:  push bc
        cp b
        j z,fa_d
fa_bad: jp unexpected
fa_d:   pop bc
        ld a,c : ld (ndef),a
        ld a,b : ld (fterm),a
        ld a,c : or a
        ld e,a
        ld a,O_TUP
        call nz,emit2
        pop af : pop hl
        call goback
        call enterf
        ld hl,(lev) : inc hl : inc hl
        ld a,(ndef) : ld (hl),a
fb_1:   ld hl,fterm             ; now the names
        ld a,(tok) : cp (hl)
        j z,fb_3
        call nameref
        ld a,O_TEXT : call emitw
        call newlocal
        call advance
        ld a,(tok) : cp X_SET
        j nz,fb_2
        xor a : ld (skif),a
        call skipexpr
fb_2:   ld a,(tok) : cp X_COMMA
        j nz,fb_1
        call advance
        j fb_1
fb_3:   ld a,(nloc) : dec a
        call flevel
        call advance
        ld a,(fterm) : cp X_COLON
        j nz,fb_4
        call test
        j fb_5
fb_4:   call scanbody
        call suite
        ld a,O_NONE : call emit
fb_5:   ld a,O_RET : call emit
        call leavef             ; not jp: it takes its return address off the stack
        xor a : ld (lvk),a
        ret
flevel: ld hl,(lev) : ld de,4 : add hl,de ; A parameters, and here it starts
        ld (hl),a : inc hl
        add a,3 : ld (nloc),a
        ld de,(cp1)
        ld (hl),e : inc hl : ld (hl),d
        ret

; Keeps what belongs to the function around it on the stack, and starts a new
; one: a jump past it comes first.
enterf: pop hl : ld (fret),hl
        ld hl,(ctop) : push hl
        ld hl,(brk) : push hl
        ld hl,(cnt) : push hl
        ld hl,(fctx) : push hl
        ld hl,(infn) : push hl  ; and nloc
        ld a,(inloop) : ld h,a
        ld a,(lnl) : ld l,a : push hl
        ld a,(exslot) : push af
        ld hl,(lev) : ld de,LEVSIZE : add hl,de
        ld de,levend : rst 20h
        jp nc,e_cx
        ld (lev),hl
        ld de,(ctop)
        ld (hl),e : inc hl : ld (hl),d
        inc hl : inc hl : ld (hl),0
        ld hl,0 : ld (fctx),hl
        xor a : ld (inloop),a : ld (exslot),a
        inc a : ld (nloc),a : ld (infn),a
        ld a,O_JMP : call emitj
        push hl
        ld hl,(fret)
        jp (hl)
leavef: pop hl : ld (fret),hl
        pop hl
        call patch
        ld a,O_FUNC : call emit
        ld hl,(lev) : ld de,5 : add hl,de
        ld e,(hl) : inc hl : ld d,(hl)
        ld hl,(cp1) : or a : sbc hl,de
        ld a,l : call emit
        ld a,h : call emit
        ld hl,(lev) : inc hl : inc hl
        ld c,(hl) : inc hl      ; default values
        ld b,(hl) : inc hl      ; from outside
        ld a,(hl) : call emit
        ld a,b : call emit
        ld a,c : call emit
        inc hl : inc hl : inc hl
        ld a,b : or a
        j z,lf_2
lf_1:   ld a,(hl) : inc hl : call emit
        djnz lf_1
lf_2:   ld hl,(lev) : ld de,-LEVSIZE : add hl,de : ld (lev),hl
        pop af : ld (exslot),a
        pop hl : ld a,l : ld (lnl),a
        ld a,h : ld (inloop),a
        pop hl : ld (infn),hl
        pop hl : ld (fctx),hl
        pop hl : ld (cnt),hl
        pop hl : ld (brk),hl
        pop hl : ld (ctop),hl
        ld hl,(fret)
        jp (hl)
        var fret, 2

; Every name that gets a value somewhere in a function is its own variable,
; everywhere in it: this looks for them, from the : on, and goes back there.
scanbody: ld hl,(tstart) : push hl
        ld a,(nloc) : push af
        ld a,(curind) : ld (sind),a
        xor a : ld (pbase),a
        call advance
sb_1:   ld a,(tok) : or a
        j z,sb_end
        cp T_NL
        j nz,sb_2
sb_nl:  ld a,(sind) : ld hl,ind : cp (hl)
        j nc,sb_end
sb_adv: call advance
        j sb_1
sb_end: pop bc
        ld a,(nloc) : sub b : ld e,a
        ld a,O_LOCALS
        call nz,emit2
        pop hl
        xor a
        jp goback
sb_2:   cp K_DEF
        j nz,sb_4
        ld a,(ind) : push af
        call advance
        call addlocal
        call skiphead
        pop bc
sb_3:   push bc                 ; past its body
        call advance
        pop bc
        ld a,(tok) : or a
        j z,sb_1
        cp T_NL
        j nz,sb_3
        ld hl,ind
        ld a,b : cp (hl)
        j c,sb_3
        j sb_nl
sb_4:   cp K_FOR
        j nz,sb_5
        call advance
        ld hl,0 : ld (eqpos),hl
        call addnames
        j sb_9
sb_5:   ld c,80h
        cp K_GLOBAL
        j z,sb_6
        ld c,20h
        cp K_NONLOC
        j nz,sb_8
sb_6:   push bc
        call advance
        pop bc
        ld a,(tok) : cp T_NAME
        j nz,sb_7
        push bc
        call newname
        call advance
        pop bc
sb_7:   ld a,(tok) : cp X_COMMA
        j z,sb_6
        j sb_9
sb_8:   ld hl,(tstart) : push hl
        call scanst
        pop hl
        xor a : call goback
        ld hl,(eqpos) : ld a,h : or l
        call nz,addnames
sb_9:   xor a : ld (lamb),a     ; the rest of it
sb_10:  call ends
        j z,sb_12
        ld a,(tok) : cp K_LAMBDA
        j nz,sb_11
        ld hl,lamb : inc (hl)
sb_11:  cp K_AS
        j nz,sb_13
        call advance
        call addlocal
sb_13:  call advance
        j sb_10
sb_12:  ld a,(tok) : or a
        j z,sb_1
        cp T_NL
        j nz,sb_adv
        j sb_1

; The names that get a value, from here to in or eqpos.
addnames: ld b,1
an_a:   ld hl,(tstart) : ld de,(eqpos) : rst 20h
        ret z
        ld a,(tok) : or a
        ret z
        cp K_IN
        ret z
        cp T_NAME
        j nz,an_c
        dec b
        j nz,an_c1
        ld a,(pbase) : ld hl,paren : cp (hl)
        j nz,an_c1
        ld hl,(tstart) : push hl
        ld a,(tlen) : push af
        call advance
        ld hl,(tstart) : ld de,(eqpos) : rst 20h ; alone?
        j z,an_b
        ld a,(tok)
        cp X_COMMA : j z,an_b
        cp X_SET : j z,an_b
        cp X_RPAR : j nc,an_b
        cp K_IN
        j nz,an_d
an_b:   call swap
        call addlocal
        call swap
an_d:   pop af : pop hl
        ld b,0
        j an_a
an_c1:  ld b,0
an_c:   ld c,a                  ; (a, b) or [a, b] in it
        ld hl,pbase
        ld a,b : or a
        j z,an_g
        ld a,(tok)
        cp X_LPAR
        j z,an_h
        cp X_LBRA
        j nz,an_g
an_h:   inc (hl)
        j an_e
an_g:   ld b,0
        ld a,(paren) : cp (hl)
        j z,an_i
        j nc,an_e
        dec (hl)
        j an_e
an_i:   ld a,(tok)
        cp X_COMMA
        j z,an_f
        cp X_SET
        j nz,an_e
an_f:   inc b
an_e:   push bc
        call advance
        pop bc
        j an_a

addlocal: ld hl,(lev) : rst 10h ; unless this function has it already
al_a:   ld de,(ctop) : rst 20h
        jp nc,newlocal
        push hl
        ld a,(hl) : and 1Fh : ld c,a
        ld a,(tlen) : cp c
        j nz,al_b
        inc hl : inc hl
        call sameword
        pop hl
        ret z
        push hl
al_b:   pop hl
        ld a,c : add a,2 : rst 28h
        j al_a

; ---------------------------------------------------------- comprehensions
; Goes on to what ends this expression: a comma, a bracket, for, a colon, and,
; with skif, if.
skipexpr: ld a,(paren0) : ld (skb),a
        xor a : ld (lamb),a
sk_a:   ld a,(tok) : or a
        ret z
        cp T_NL
        ret z
        ld b,a
        ld hl,skb
        ld a,(paren) : cp (hl)
        ret c
        j nz,sk_c
        ld hl,lamb
        ld a,b
        cp X_COMMA
        j nz,sk_e
        ld a,(hl) : or a
        ret z
        j sk_c
sk_e:   cp K_FOR
        ret z
        cp K_LAMBDA
        j nz,sk_b
        inc (hl)
sk_b:   cp X_COLON
        j nz,sk_d
        ld a,(hl) : or a
        ret z
        ld (hl),0
        j sk_c
sk_d:   cp K_IF
        j nz,sk_c
        ld a,(skif) : or a
        ret nz
sk_c:   call advance
        j sk_a

; Z = 1: a for follows this expression, or x: y; it is at forpos.
iscomp: ld hl,(tstart) : push hl
        ld a,(paren0) : push af
        xor a : ld (skif),a
        call skipexpr
        ld a,(tok) : cp X_COLON
        j nz,ic_1
        call advance
        call skipexpr
ic_1:   ld hl,(tstart) : ld (forpos),hl
        ld a,(tok) : sub K_FOR : ld b,a
        pop af : pop hl
        push bc
        call goback
        pop bc
        ld a,b : or a
        ret

; [x for y in z if ...]: a function of its own, which gets z and makes the list,
; or dictionary if A is 1.
compre: ld b,a
        ld hl,(celem) : push hl
        ld hl,(citer) : push hl
        ld a,(cpar) : ld h,a : ld a,(cipar) : ld l,a : push hl
        ld a,(clst) : ld h,a : ld a,(pbase) : ld l,a : push hl
        ld a,(ckind) : push af
        ld a,b : ld (ckind),a
        ld hl,(tstart) : ld (celem),hl
        ld a,(paren0) : ld (cpar),a : ld (pbase),a
        ld hl,(forpos)
        call goback
        call enterf
        ld hl,(lev) : inc hl : inc hl : ld (hl),0
        ld a,1 : call flevel
        ld hl,(tstart) : push hl
cm_a:   call advance            ; its variables
        ld hl,0 : ld (eqpos),hl
        call addnames
        xor a : ld (skif),a
        call skipexpr
        ld a,(tok) : cp K_FOR
        j z,cm_a
        pop hl
        ld a,(cpar) : call goback
        ld a,(nloc) : sub 4 : ld e,a
        ld a,O_LOCALS
        call nz,emit2
        ld hl,nloc : ld a,(hl) : ld (clst),a
        inc (hl)
        ld a,(ckind) : add a,a : add a,O_LIST
        call emit
        xor a : ld (cfirst),a
        call compfor
        ld a,(clst) : ld e,a
        ld a,O_GETL : call emsl
        ld a,O_RET : call emit
        call leavef
        ld hl,(tstart) : push hl
        ld a,(paren0) : push af
        ld hl,(citer)
        ld a,(cipar)
        call goback
        call ortest
        ld a,O_CALL : ld e,1 : call emit2
        pop af : pop hl
        call goback
        pop af : ld (ckind),a
        pop hl : ld a,h : ld (clst),a : ld a,l : ld (pbase),a
        pop hl : ld a,h : ld (cpar),a : ld a,l : ld (cipar),a
        pop hl : ld (citer),hl
        pop hl : ld (celem),hl
        xor a : ld (lvk),a
        ret

compfor: call advance           ; one for, and what is inside it
        ld hl,(tstart) : push hl
cg_1:   ld a,(tok) : or a
        jp z,unexpected
        cp K_IN
        j z,cg_1a
        call advance
        j cg_1
cg_1a:  call advance
        ld a,(cfirst) : or a
        j nz,cg_2
        inc a : ld (cfirst),a   ; the first one is made outside
        ld (skif),a
        ld hl,(tstart) : ld (citer),hl
        ld a,(paren0) : ld (cipar),a
        call skipexpr
        ld a,O_GETL : ld e,1 : call emsl
        j cg_3
cg_2:   call ortest
cg_3:   ld a,O_GETIT : call emit
        ld hl,nloc : inc (hl) : inc (hl)
        pop de
        ld hl,(cp1) : push hl
        ld a,O_ITER : call emitj
        push hl
        ld hl,(tstart) : push hl
        ld a,(paren0) : push af
        ex de,hl
        ld a,(cpar)
        call goback
        call targets
        pop af : pop hl
        call goback
        ld hl,0 : push hl
cg_4:   ld a,(tok) : cp K_IF
        j nz,cg_5
        call advance
        call ortest
        ld a,O_JF : call emitj
        pop de
        ld (hl),e : inc hl : ld (hl),d : dec hl
        push hl
        j cg_4
cg_5:   cp K_FOR
        j nz,cg_6
        call compfor
        j cg_8
cg_6:   ld hl,(tstart) : push hl ; the element
        ld a,(paren0) : push af
        ld hl,(celem)
        ld a,(cpar)
        call goback
        call test
        ld a,(ckind) : or a
        ld a,O_LAPP
        j z,cg_7
        ld a,X_COLON : call expect
        call test
        ld a,O_LPUT
cg_7:   ld hl,clst : ld e,(hl)
        call emsl
        pop af : pop hl
        call goback
cg_8:   pop hl
        call here
        call patchall
        pop de : pop hl : push de
        call back
        pop hl
        call patch
        ld hl,nloc : dec (hl) : dec (hl)
        ld a,2
        jp drops
