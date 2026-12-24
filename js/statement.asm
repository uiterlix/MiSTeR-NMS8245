; The compiler: statements.

stmt:   call room120
        ld a,(tok)
        cp X_LCUR : jp z,block
        cp X_SEMI : jp z,advance
        cp K_LET : j z,sm_decl
        cp K_CONST : j z,sm_decl
        cp K_VAR : j z,sm_decl
        cp K_IF : jp z,sm_if
        cp K_WHILE : jp z,while
        cp K_DO : jp z,dowhile
        cp K_FOR : jp z,for
        cp K_FN : jp z,fndecl
        cp K_RETURN : jp z,return
        cp K_BREAK : jp z,breakst
        cp K_CONT : jp z,contst
        cp K_THROW : jp z,throwst
        cp K_TRY : jp z,trystmt
        cp K_SWITCH : jp z,switch
        call cexpr
        ld a,(infn) : or a
        j nz,xs_1
        ld a,O_SETRES : call emit ; the prompt shows it
        j semi
xs_1:   call popval
        j semi
sm_decl: call decl

; The end of a statement: ; or something else that will do.
semi:   ld a,(tok) : or a
        ret z
        cp X_SEMI
        jp z,advance
        cp X_RCUR
        ret z
        ld a,(nlb) : or a
        ret nz
        jp unexpected

block:  ld hl,(ctop) : push hl
        ld a,(nloc) : push af
        ld hl,depth : inc (hl)
        call advance
bk_1:   ld a,(tok) : cp X_RCUR
        j z,bk_2
        call stmt
        j bk_1
bk_2:   call advance
bk_3:   ld hl,depth : dec (hl)  ; the variables made in it go
        pop af : ld b,a
        ld a,(nloc) : sub b
        ld hl,nloc : ld (hl),b
        call drops
        pop hl : ld (ctop),hl
        ret

drops:  or a                    ; A values off the stack
        ret z
        add a,a : add a,a : ld e,a
        ld a,O_POPN
        jp emit2

; A statement in an if or a loop: not one that makes a variable.
inner:  ld a,(tok)
        cp K_LET : j z,in_bad
        cp K_CONST : j z,in_bad
        cp K_FN
        jp nz,stmt
in_bad: jp unexpected

; if and loops have no value for the prompt, unless something in them has.
novalue: ld a,(infn) : or a
        ret nz
        ld a,O_UNDEF : ld e,O_SETRES
        jp emit2

cond:   ld a,X_LPAR : call expect ; (...)
        call cexpr
        ld a,X_RPAR
        jp expect

sm_if:  call novalue
        call advance
        call cond
        ld a,O_JF : call emitj
        push hl
        call inner
        ld a,(tok) : cp K_ELSE
        j nz,if_1
        ld a,O_JMP : call emitj
        ex (sp),hl
        call patchn
        call advance
        call inner
if_1:   pop hl
        jp patchn

; ------------------------------------------------------------------- loops
LOOPS   equ 10                  ; bytes that loopin leaves on the stack
loopin: pop ix                  ; keeps what belongs to the loop around
        ld hl,(brk) : push hl
        ld hl,(cnt) : push hl
        ld hl,(inloop) : push hl
        ld hl,(lnl) : push hl
        ld hl,(cnl) : push hl
        ld hl,0 : ld (brk),hl : ld (cnt),hl
        ld a,3 : ld (inloop),a
        ld a,(nloc) : ld (lnl),a : ld (cnl),a
        jp (ix)
loopout: pop ix
        call brkhere
        pop hl : ld a,l : ld (cnl),a
        pop hl : ld a,l : ld (lnl),a
        pop hl : ld a,l : ld (inloop),a
        pop hl : ld (cnt),hl
        pop hl : ld (brk),hl
        jp (ix)
brkhere: ld hl,(brk)            ; break comes here
        j ch_a
conthere: ld hl,(cnt)           ; continue comes here
ch_a:   push hl
        call here
        call nolast
        pop hl
        jp patchall
back:   push hl                 ; O_LOOP to HL
        ld a,O_LOOP : call emitj
        pop de : ld (target),de
        jp patchto

while:  call novalue
        call advance
        call loopin
        ld hl,(cp1) : push hl
        call nolast
        call cond
        ld a,O_JF : call emitj
        push hl
        call inner
        pop de : pop hl
        push de
        ld (target),hl
        push hl
        ld hl,(cnt) : call patchall
        pop hl : call back
        pop hl : call patchn
        call loopout
        ret

dowhile: call novalue
        call advance
        call loopin
        ld hl,(cp1) : push hl
        call nolast
        call inner
        call conthere
        ld a,K_WHILE : call expect
        call cond
        ld a,O_JF : call emitj
        ex (sp),hl
        call back
        pop hl : call patchn
        call loopout
        ld a,(tok) : cp X_SEMI
        jp z,advance
        ret

for:    ld hl,(ctop0) : push hl
        ld a,(forcap) : push af
        ld hl,(ctop) : ld (ctop0),hl
        call for1
        pop af : ld (forcap),a
        pop hl : ld (ctop0),hl
        ret
for1:   call novalue
        call advance
        ld hl,(ctop) : push hl
        ld a,(nloc) : push af
        ld hl,depth : inc (hl)
        ld a,X_LPAR : call expect
        ld a,(tok)
        cp X_SEMI : jp z,fox_2
        cp K_LET : j z,fox_1
        cp K_CONST : j z,fox_1
        cp K_VAR : j z,fox_1
        call cexpr
        call popval
        jp fox_2
fox_1:   push af                 ; let: x of ..., x in ... or something else?
        ld hl,(tstart) : push hl
        call advance
        ld hl,(tstart) : push hl
        ld a,(tlen) : push af
        ld a,(tok) : cp T_NAME
        j nz,fo_n
        call advance
        ld b,1
        ld a,(tok) : cp K_IN
        j z,fo_it
        cp T_NAME
        j nz,fo_n
        ld a,(tlen) : cp 2
        j nz,fo_n
        ld hl,(tstart)
        ld a,(hl) : cp 'o'
        j nz,fo_n
        inc hl : ld a,(hl) : cp 'f'
        ld b,0
        j z,fo_it
fo_n:   pop af : pop hl
        pop hl : ld (tp),hl     ; once more from there
        pop af
        call advance
        call decl
        jp fox_2
; Two places on the stack: what it goes through, and how far it is.
fo_it:  push bc
        call advance
        call cexpr
        pop bc
        ld a,b : or a
        ld a,O_KEYS
        call nz,emit
        ld a,X_RPAR : call expect
        ld a,O_INT8 : ld e,0 : call emit2
        ld hl,nloc : inc (hl) : inc (hl)
        call nolast
        pop af : pop hl
        pop de
        pop de                  ; D: let, const or var
        ld bc,(cp1) : push bc
        push hl : push af
        ld a,d : cp K_VAR
        ld hl,e_block
        jp z,cerr
        cp K_CONST
        ld a,80h
        j z,fo_i1
        xor a
fo_i1:  ld (iscon),a
        ld a,O_ITER : call emitj
        ex de,hl
        pop af : pop hl
        push de
        ld ix,newlocal : call asname
        call loopin
        call inner
        call conthere
        ld a,1 : call drops
        ld hl,LOOPS+2 : add hl,sp : rst 10h
        call back
        call loopout
        ld a,1 : call drops
        pop hl : call patchn
        pop hl
        ld hl,nloc : dec (hl)
        jp bk_3
fox_2:   call ownvars            ; functions made so far keep the first ones
        ld a,X_SEMI : call expect
        call loopin
        ld hl,(cp1) : push hl
        call nolast
        ld hl,0
        ld a,(tok) : cp X_SEMI
        j z,fox_3
        call cexpr
        ld a,O_JF : call emitj
fox_3:   push hl
        ld a,X_SEMI : call expect
        ld hl,(tstart) : push hl ; the last part comes after the body
        ld b,0
fox_4:   ld a,(tok) : or a
        jp z,unexpected
        cp X_LPAR
        j nz,fox_5
        inc b
fox_5:   cp X_RPAR
        j nz,fox_6
        ld a,b : or a
        j z,fox_7
        dec b
fox_6:   push bc
        call advance
        pop bc
        j fox_4
fox_7:   call advance
        call inner
        call conthere
        call ownvars : ld (forcap),a
        pop hl
        ld a,(nlb) : push af
        ld de,(tstart) : push de
        ld (tp),hl
        call advance
        ld a,(tok) : cp X_RPAR
        j z,fo_8
        call cexpr
        call popval
fo_8:   call usedvars           ; a function made here only: too late
        ld hl,forcap : cp (hl)
        jp nz,e_cx
        pop hl : ld (tp),hl     ; on with what follows the body
        call advance
        pop af : ld (nlb),a
        pop de : pop hl
        push de
        call back
        pop hl
        ld a,h : or l
        call nz,patchn
        call loopout
        jp bk_3

; Is a variable of this for used by a function? A = 1: yes. The next turn has
; its own then.
ownvars: call usedvars
        or a
        ret z
        inc hl : ld a,(hl) : call slotop
        ld a,O_CLOSE : call emit2
        ld a,1
        ret
usedvars: ld hl,(ctop0)
uv_1:   ld de,(ctop) : rst 20h
        ld a,0
        ret z
        bit 6,(hl)
        ld a,1
        ret nz
        ld a,(hl) : and 1Fh : add a,2 : rst 28h
        j uv_1

breakst: ld b,1
        ld a,(lnl) : ld c,a
        call quit
        ld de,(brk) : ld (brk),hl
        ld (hl),e : inc hl : ld (hl),d
        jp semi
contst: ld b,2
        ld a,(cnl) : ld c,a
        call quit
        ld de,(cnt) : ld (cnt),hl
        ld (hl),e : inc hl : ld (hl),d
        jp semi
quit:   ld a,(inloop) : and b   ; a jump out of the body, where C variables are
        ld hl,e_loop            ; left: HL
        jp z,cerr
        push bc
        call advance
        ld a,(nloc) : ld (lvl),a
        ld hl,(fctx)            ; what finally says first
lv_1:   ld a,h : or l
        j z,lv_2
        pop bc : push bc
        inc hl : inc hl : ld a,(hl) : dec hl : dec hl
        cp c
        j c,lv_2
        call tofinal
        rst 10h
        j lv_1
lv_2:   pop bc
        ld a,(lvl) : sub c
        call drops
        ld a,O_JMP
        jp emitj
tofinal: push hl                ; drops what comes after the value of the try HL, and
        inc hl : inc hl         ; does its finally
        ld a,(lvl) : sub (hl) : dec a
        ld b,(hl)
        push bc
        call drops
        pop bc
        ld a,b : inc a : ld (lvl),a
        ld a,O_GOSUB : call emitj
        ex de,hl                ; into the list
        pop hl : push hl
        inc hl : inc hl : inc hl
        ld c,(hl) : ld (hl),e : inc hl
        ld b,(hl) : ld (hl),d
        ex de,hl
        ld (hl),c : inc hl : ld (hl),b
        pop hl
        ret
vput:   ld c,O_PUTL             ; to and from the value of the try HL
        j vg_1
vget:   ld c,O_GETL
vg_1:   push hl
        inc hl : inc hl
        ld a,(hl) : call slotop
        ld a,c : call emit2
        pop hl
        ret

return: ld a,(infn) : or a
        ld hl,e_loop
        jp z,cerr
        call advance
        ld a,(tok) : or a
        j z,rn_2
        cp X_SEMI : j z,rn_2
        cp X_RCUR : j z,rn_2
        ld a,(nlb) : or a
        j nz,rn_2
        call cexpr
        j rn_4
rn_2:   ld hl,(fctx) : ld a,h : or l
        ld a,O_RETU
        j z,rn_3
        ld a,O_UNDEF : call emit
rn_4:   ld a,(nloc) : ld (lvl),a
        ld hl,(fctx)
rn_6:   ld a,h : or l
        j z,rn_7
        call vput
        call tofinal
        call vget
        rst 10h
        j rn_6
rn_7:   ld a,O_RET
rn_3:   call emit
        jp semi

throwst: call advance
        call cexpr
        ld a,O_THROW : call emit
        jp semi

; switch. What it is about has a place on the stack. Every case compares it, and
; if it is not equal goes to the next one; a body that goes on does so past that.
; On the stack: the default's place, 0 at first, and the jump of the last case.
switch: call novalue
        call advance
        ld a,(nloc) : push af
        call cond
        ld a,X_LCUR : call expect
        ld hl,nloc : inc (hl)
; What loopin would do, but continue still belongs to the loop around it.
        ld hl,(brk) : push hl
        ld hl,(inloop) : push hl
        ld hl,(lnl) : push hl
        ld hl,0 : ld (brk),hl
        ld hl,inloop : set 0,(hl)
        ld a,(nloc) : ld (lnl),a
        ld hl,0 : push hl
        ld a,O_JMP : call emitj ; to the first case
        push hl
swx_1:   ld a,(tok)
        cp X_RCUR : jp z,sw_end
        cp K_DEFAULT : j z,sw_def
        ld a,K_CASE : call expect
        ld a,O_JMP : call emitj ; from the body before this one
        pop bc
        push hl
        ld l,c : ld h,b
        ld a,h : or l
        call nz,patchn
        call nolast
        ld a,O_DUP : call emit
        call cexpr
        ld a,X_COLON : call expect
        ld a,O_SEQ : call emit
        ld a,O_JF : call emitj
        ex (sp),hl
        call patchn
        j sw_2
sw_def: call advance
        ld a,X_COLON : call expect
        pop bc : pop de
        ld a,d : or e
        jp nz,unexpected        ; there is one already
        ld a,O_JMP : call emitj
        push hl
        ld l,c : ld h,b
        ld a,h : or l
        call nz,patchn
        ld a,O_JMP : call emitj
        ex (sp),hl
        call patchn
        pop hl
        ld de,(cp1) : push de
        push hl
sw_2:   ld a,(tok)              ; the statements of a case
        cp X_RCUR : j z,swx_1
        cp K_CASE : j z,swx_1
        cp K_DEFAULT : j z,swx_1
        call inner
        j sw_2
sw_end: call advance
        pop hl : pop de
        ld a,d : or e
        j z,sw_3
        push de                 ; nothing was equal: to the default
        push hl
        ld a,O_JMP : call emitj ; the last body goes past that
        ex (sp),hl
        ld a,h : or l
        call nz,patchn
        pop hl
        ex (sp),hl
        call back
        pop hl
sw_3:   ld a,h : or l
        call nz,patchn
        call brkhere
        pop hl : ld a,l : ld (lnl),a
        pop hl : ld a,l : ld (inloop),a
        pop hl : ld (brk),hl
        pop af : ld (nloc),a
        ld a,1
        jp drops

; try. With a finally, a place on the stack comes first for a value that has to
; wait for it: what is returned or thrown. The finally itself is a subroutine,
; done from every place that leaves the try. trec is its entry in trys.
trystmt: call novalue
        ld hl,(trec) : ld de,TRYSIZE : add hl,de
        ld de,tryend : rst 20h
        jp nc,e_cx
        ld (trec),hl
        call advance
        ld hl,(tstart) : push hl ; is there a finally?
        call skipblk
        ld a,(tok) : cp K_CATCH
        j nz,ty_1
        call advance
        ld a,(tok) : cp X_LPAR
        j nz,ty_0
        call advance
        call advance
        ld a,X_RPAR : call expect
ty_0:   call skipblk
ty_1:   ld a,(tok) : ld c,a
        pop hl : ld (tp),hl
        push bc
        call advance
        pop bc
        ld hl,(trec) : push hl
        ld de,(fctx)
        ld (hl),e : inc hl : ld (hl),d : inc hl
        ld a,(nloc) : ld (hl),a : inc hl
        xor a
        ld (hl),a : inc hl : ld (hl),a : inc hl
        ld (hl),c : inc hl
        ld (hl),a : inc hl : ld (hl),a : inc hl
        ld (hl),a : inc hl : ld (hl),a
        pop hl
        ld a,c : cp K_FINAL
        j nz,ty_2
        ld (fctx),hl
        ld hl,nloc : inc (hl)
        ld a,O_UNDEF : call emit
ty_2:   call guarded
        push hl
        call isfinal
        j nz,ty_3
        ld a,(nloc) : ld (lvl),a
        ld hl,(trec) : call tofinal
ty_3:   ld a,O_JMP : call emitj
        ld a,6 : call tyset
        pop hl : call patchn
        ld a,(tok) : cp K_CATCH
        j z,ty_catch
        call isfinal
        jp nz,unexpected        ; at least one of the two
        ld hl,(trec) : call vput
        jp ty_x
isfinal: ld hl,(trec) : ld a,5 : rst 28h
        ld a,(hl) : cp K_FINAL
        ret
tyset:  ex de,hl                ; the word HL to place A of the entry
        ld hl,(trec) : rst 28h
        ld (hl),e : inc hl : ld (hl),d
        ret

guarded: ld a,O_TRY : call emitj ; a block that something watches over: HL = the
        push hl                 ; jump to what that is
        ld hl,nloc : inc (hl) : inc (hl) : inc (hl)
        call tblock
        ld hl,nloc : dec (hl) : dec (hl) : dec (hl)
        ld a,O_ENDTRY : call emit
        pop hl
        ret
tblock: ld a,(tok) : cp X_LCUR
        jp z,block
        jp unexpected
skipblk: ld a,(tok) : cp X_LCUR ; past { and what belongs to it
        jp nz,unexpected
        ld b,0
sb_a:   ld a,(tok) : or a
        jp z,unexpected
        cp X_LCUR
        j nz,sb_b
        inc b
sb_b:   cp X_RCUR
        j nz,sb_c
        dec b
sb_c:   push bc
        call advance
        pop bc
        ld a,b : or a
        j nz,sb_a
        ret

ty_catch: ld hl,(ctop)
        ld a,10 : call tyset
        call advance
        ld hl,depth : inc (hl)
        xor a : ld (iscon),a
        ld a,(tok) : cp X_LPAR
        j nz,ty_4
        call advance
        ld a,(tok) : cp T_NAME
        jp nz,unexpected
        call newlocal
        call advance
        ld a,X_RPAR : call expect
        j ty_5
ty_4:   ld hl,nloc : inc (hl)
ty_5:   call isfinal
        j z,ty_6
        call tblock
        call ty_drop
        call ty_scope
        j ty_e
ty_6:   call guarded            ; what goes wrong in the catch
        push hl
        call ty_drop
        ld a,(nloc) : dec a : ld (lvl),a
        ld hl,(trec) : call tofinal
        ld a,O_JMP : call emitj
        ld a,8 : call tyset
        pop hl : call patchn
        ld hl,(trec) : call vput
        call ty_drop
        call ty_scope
ty_x:   ld a,(nloc) : ld (lvl),a ; thrown: after the finally, once more
        ld hl,(trec) : call tofinal
        call vget
        ld a,O_THROW : call emit
        ld hl,(trec)            ; the finally itself
        push hl
        rst 10h : ld (fctx),hl
        pop hl
        ld a,3 : rst 28h : rst 10h
        call here
        call patchall
        call nolast
        ld a,K_FINAL : call expect
        ld hl,nloc : inc (hl)
        call tblock
        ld hl,nloc : dec (hl)
        ld a,O_RETSUB : call emit
ty_e:   ld hl,(trec) : ld a,6 : rst 28h : rst 10h
        call patchn
        ld hl,(trec) : ld a,8 : rst 28h : rst 10h
        ld a,h : or l
        call nz,patchn
        call isfinal
        j nz,ty_9
        call ty_drop
        ld hl,nloc : dec (hl)
ty_9:   ld hl,(trec) : ld de,-TRYSIZE : add hl,de : ld (trec),hl
        ret
ty_drop: ld a,1                 ; one value off the stack
        jp drops
ty_scope: ld hl,nloc : dec (hl) ; the catch's own variable goes
        ld hl,depth : dec (hl)
        ld hl,(trec) : ld a,10 : rst 28h : rst 10h
        ld (ctop),hl
        ret

; ------------------------------------------------------------ declarations
; let, const and var. A variable is global at the prompt, also var in a block
; there; the others are local.
decl:   ld a,(tok) : ld c,a
        push bc
        call advance
dl_1:   ld a,(tok) : cp T_NAME
        jp nz,unexpected
        pop bc : push bc
        ld a,(depth) : or a
        j z,dl_glob
        ld a,c : cp K_VAR
        j nz,dl_loc
        ld a,(infn) : or a
        j z,dl_glob
        ld a,(depth) : ld hl,fdepth : cp (hl) ; var belongs to the function, not to
        ld hl,e_block           ; a block
        jp nz,cerr
dl_loc: ld a,c : cp K_CONST     ; a function in the value may use the variable
        ld a,20h
        j nz,dl_2
        ld a,0A0h
dl_2:   ld (iscon),a
        call newlocal
        ld hl,(lent) : push hl
        call advance
        pop hl : pop bc : push bc : push hl
        ld a,(tok) : cp X_SET
        j z,dl_3
        ld a,c : cp K_CONST
        ld hl,e_const0
        jp z,cerr
        ld a,O_UNDEF : call emit
        j dl_4
dl_3:   call advance
        call isarrow            ; that is the value: it will be in its place
        j z,dl_5
        call hasfn
        j nc,dl_6
        pop hl : push hl
        inc hl : set 7,(hl)     ; no place yet
dl_5:   call assign
        j dl_4
dl_6:   ld a,O_TDZ : call emit
        call assign
        pop hl : push hl
        inc hl : ld a,(hl) : call slotop
        ld a,O_PUTL : call emit2
dl_4:   pop hl
        res 5,(hl) : inc hl : res 7,(hl)
        j dl_8

dl_glob: ld hl,(tstart) : push hl
        ld a,(tlen) : ld b,a : push bc
        call advance
        pop bc : push bc
        ld a,(tok) : cp X_SET
        j z,dl_10
        ld a,c : cp K_CONST
        ld hl,e_const0
        jp z,cerr
        cp K_VAR
        ld e,O_VARG             ; var x: it may have a value already
        j z,dl_9
        ld a,O_UNDEF : call emit
        j dl_12
dl_10:  call advance
        call assign
dl_12:  pop bc : push bc
        ld e,O_DEFG
        ld a,c : cp K_CONST
        j nz,dl_9
        ld e,O_DEFC
dl_9:   pop bc : pop hl
        push de
        ld a,b
        ld ix,global : call asname
        pop de
        ld a,e
        ld hl,(lva) : call emitw
dl_8:   xor a : ld (lvk),a
        ld a,(tok) : cp X_COMMA
        j nz,dl_ret
        call advance
        jp dl_1
dl_ret: pop bc
        ret

; Is there a function in the value from here on? C = 0: perhaps.
hasfn:  ld hl,(tstart)
        ld b,0
hf_1:   ld a,(hl) : or a
        j z,hf_no
        inc hl
        cp '{'
        ret z
        cp '='
        j nz,hf_2
        ld a,(hl) : cp '>'
        ret z
        j hf_1
hf_2:   cp '('
        j z,hf_in
        cp '['
        j z,hf_in
        cp ')'
        j z,hf_out
        cp ']'
        j z,hf_out
        ld c,a
        ld a,b : or a
        j nz,hf_1
        ld a,c
        cp 10
        j z,hf_no
        cp ';'
        j z,hf_no
        cp ','
        j nz,hf_1
hf_no:  scf
        ret
hf_in:  inc b
        j hf_1
hf_out: ld a,b : or a
        j z,hf_no
        dec b
        j hf_1

fndecl: call advance
        ld a,(tok) : cp T_NAME
        jp nz,unexpected
        ld a,(depth) : or a
        j z,fd_g
        xor a : ld (iscon),a    ; first the variable, for its slot
        call newlocal
        call advance
        jp function
fd_g:   ld hl,(tstart) : push hl
        ld a,(tlen) : push af
        call advance
        call function
        pop af : pop hl
        ld ix,global : call asname
        ld hl,(lva)
        ld a,O_DEFG : call emitw
        xor a : ld (lvk),a
        ret
