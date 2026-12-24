; Cuts the text in pieces. advance takes the next one: tok is one of these,
; a keyword, or the place in optable + OPS.
T_EOF   equ 0
T_NAME  equ 1
T_NUM   equ 2
T_TEXT  equ 3
T_LONG  equ 4           ; a number that does not fit in 16 bits
T_TPL   equ 5           ; `...`
T_FRAC  equ 7           ; 1.5
T_HEX   equ 8           ; a hexadecimal number that does not fit in 16 bits
KEYS    equ 16
K_BREAK equ 16
K_CONST equ 17
K_CONT  equ 18
K_DO    equ 19
K_ELSE  equ 20
K_FALSE equ 21
K_FOR   equ 22
K_FN    equ 23
K_IF    equ 24
K_LET   equ 25
K_NULL  equ 26
K_RETURN equ 27
K_TRUE  equ 28
K_TYPEOF equ 29
K_UNDEF equ 30
K_VAR   equ 31
K_VOID  equ 32
K_WHILE equ 33
K_DELETE equ 34
K_IN    equ 35
K_NEW   equ 36
K_THIS  equ 37
K_THROW equ 38
K_TRY   equ 39
K_CATCH equ 40
K_FINAL equ 41
K_SWITCH equ 42
K_CASE  equ 43
K_DEFAULT equ 44
K_LATER equ 45          ; from here on: not possible
OPS     equ 40h
X_ARROW equ 47h         ; places in optable
X_INC   equ 4Fh
X_DEC   equ 50h
X_PLUS  equ 5Eh
X_MINUS equ 5Fh
X_SET   equ 66h
X_NOT   equ 67h
X_TILDE equ 68h
X_QUEST equ 69h
X_COLON equ 6Ah
X_SEMI  equ 6Bh
X_COMMA equ 6Ch
X_DOT   equ 6Dh
X_LPAR  equ 6Eh
X_RPAR  equ 6Fh
X_LBRA  equ 70h
X_RBRA  equ 71h
X_LCUR  equ 72h
X_RCUR  equ 73h
ASSIGN  equ 80h
keytab:
        dh "break" : dh "const" : dh "continue" : dh "do" : dh "else"
        dh "false" : dh "for" : dh "function" : dh "if" : dh "let"
        dh "null" : dh "return" : dh "true" : dh "typeof" : dh "undefined"
        dh "var" : dh "void" : dh "while" : dh "delete" : dh "in"
        dh "new" : dh "this" : dh "throw" : dh "try" : dh "catch"
        dh "finally" : dh "switch" : dh "case" : dh "default" : dh "class"
        dh "instanceof" : dh "async" : dh "await" : dh "yield" : dh "import"
        dh "export"
        db 0

; The operators, longer ones first: text, how tightly it binds (0: does not
; stand between two values), bytecode
optable:
        dh ">>>=" : db ASSIGN,O_USHR : dh "===" : db 7,O_SEQ : dh "!==" : db 7,O_SNE : dh ">>>" : db 9,O_USHR
        dh "**=" : db ASSIGN,O_POW : dh "<<=" : db ASSIGN,O_SHL : dh ">>=" : db ASSIGN,O_SHR : dh "=>" : db 0,0
        dh "==" : db 7,O_EQ : dh "!=" : db 7,O_NE : dh "<=" : db 8,O_LE : dh ">=" : db 8,O_GE
        dh "&&" : db 3,O_JFK : dh "||" : db 2,O_JTK : dh "??" : db 1,O_JNK : dh "++" : db 0,O_INC
        dh "--" : db 0,O_DEC : dh "**" : db 12,O_POW : dh "+=" : db ASSIGN,O_ADD : dh "-=" : db ASSIGN,O_SUB
        dh "*=" : db ASSIGN,O_MUL : dh "/=" : db ASSIGN,O_DIV : dh "%=" : db ASSIGN,O_MOD : dh "&=" : db ASSIGN,O_AND
        dh "|=" : db ASSIGN,O_OR : dh "^=" : db ASSIGN,O_XOR : dh "<<" : db 9,O_SHL : dh ">>" : db 9,O_SHR
        dh "<" : db 8,O_LT : dh ">" : db 8,O_GT : dh "+" : db 10,O_ADD : dh "-" : db 10,O_SUB
        dh "*" : db 11,O_MUL : dh "/" : db 11,O_DIV : dh "%" : db 11,O_MOD : dh "&" : db 6,O_AND
        dh "|" : db 4,O_OR : dh "^" : db 5,O_XOR : dh "=" : db ASSIGN,255 : dh "!" : db 0,0
        dh "~" : db 0,0 : dh "?" : db 0,0 : dh ":" : db 0,0 : dh ";" : db 0,0
        dh "," : db 0,0 : dh "." : db 0,0 : dh "(" : db 0,0 : dh ")" : db 0,0
        dh "[" : db 0,0 : dh "]" : db 0,0 : dh "{" : db 0,0 : dh "}" : db 0,0
        db 0

advance: xor a : ld (nlb),a : ld (tprec),a
        ld hl,(tp)
ax_1:   ld a,(hl) : or a        ; space, ends of lines, comments
        j z,ax_eof
        cp ' '+1
        j nc,ax_3
        cp 10
        j nz,ax_2
        ld (nlb),a
ax_2:   inc hl
        j ax_1
ax_eof: ld (tstart),hl : ld (tp),hl
        ld (tok),a
        ret
ax_3:   cp '/'
        j nz,ax_tok
        inc hl : ld a,(hl) : dec hl
        cp '/'
        j z,ax_4
        cp '*'
        ld a,'/'
        j nz,ax_tok
        inc hl
ax_5:   inc hl                  ; until */
        ld a,(hl) : or a
        j z,ax_more
        cp 10
        j nz,ax_6
        ld (nlb),a
ax_6:   cp '*'
        j nz,ax_5
        inc hl : ld a,(hl) : dec hl
        cp '/'
        j nz,ax_5
        inc hl
        j ax_2
ax_more: xor a : ld (tok),a     ; no end yet
        jp unexpected
ax_4:   inc hl                  ; until the end of the line
        ld a,(hl) : cp 10
        j nz,ax_4
        j ax_1

ax_tok: ld (tstart),hl
        cp '"'
        j z,ax_text
        cp 39
        j z,ax_text
        cp '`'
        j z,ax_tpl
        call letter
        j nc,ax_name
        call isdigit
        jp nc,ax_num
        cp '.'
        jp nz,ax_op
        inc hl : ld a,(hl) : dec hl
        call isdigit            ; .5
        jp nc,ax_num
        jp ax_op

ax_name: inc hl
        ld a,(hl)
        call letter
        j nc,ax_name
        call isdigit
        j nc,ax_name
        ld (tp),hl
        ld de,(tstart) : or a : sbc hl,de
        ld a,l : ld (tlen),a
        ld a,KEYS : ld (tok),a
        ld hl,keytab
        call find
        j nc,ax_key
        ld a,T_NAME : ld (tok),a
        ret
ax_key: ld a,(tok) : cp K_IN    ; the only word that is an operator between values
        ret nz
        ld hl,O_IN*256+8 : ld (tprec),hl
        ret

ax_text: ld c,a
        ld a,T_TEXT : ld (tok),a
        call skiptext
        j c,ax_bad
        ld (tp),hl
        ret
ax_bad: ld hl,e_quote
        jp cerr
ax_tpl: ld a,T_TPL : ld (tok),a
        call skiptpl
        j c,ax_more
        ld (tp),hl
        ret
; HL = behind the text at HL, which ends with character C. C = 1: it does not.
skiptext: inc hl
        ld a,(hl) : or a
        scf
        ret z
        cp 10
        scf
        ret z
        cp c
        inc hl
        ret z
        dec hl
        cp 5Ch                  ; \: the next one belongs to it
        j nz,skiptext
        inc hl
        ld a,(hl) : or a
        j nz,skiptext
        scf
        ret
; The same for a `...` with ${...} in it, which may have more of them.
skiptpl: inc hl
        ld a,(hl) : or a
        scf
        ret z
        cp '`'
        inc hl
        ret z
        dec hl
        cp 5Ch
        j nz,sk_1
        inc hl
        ld a,(hl) : or a
        j nz,skiptpl
        scf
        ret
sk_1:   cp '$'
        j nz,skiptpl
        inc hl : ld a,(hl)
        cp '{'
        dec hl
        j nz,skiptpl
        inc hl : inc hl
        call skipexpr
        ret c
        j skiptpl
; HL = the } that ends what starts at HL.
skipexpr: ld b,0
se_1:   ld a,(hl) : or a
        scf
        ret z
        cp '}'
        j nz,se_2
        ld a,b : or a
        ret z
        dec b
        j se_x
se_2:   cp '{'
        j nz,se_3
        inc b
        j se_x
se_3:   cp '"'
        j z,se_t
        cp 39
        j z,se_t
        cp '`'
        j nz,se_x
        push bc
        call skiptpl
        pop bc
        ret c
        j se_1
se_t:   ld c,a
        call skiptext
        ret c
        j se_1
se_x:   inc hl
        j se_1

ax_op:  ld c,OPS
        ld de,optable
ox_a1:  ld a,(de) : or a
        j z,ox_bad
        ld hl,(tstart)
ox_a2:  ld a,(de) : inc de
        ld b,a
        and 7Fh : cp (hl)
        j nz,ox_a4
        inc hl
        bit 7,b
        j z,ox_a2
        ld (tp),hl              ; this one
        ex de,hl
        rst 10h : ld (tprec),hl
        ld a,c : ld (tok),a
        ret
ox_a4:  bit 7,b                 ; the next one
        j nz,ox_a6
        ld a,(de) : inc de : ld b,a
        j ox_a4
ox_a6:  inc de : inc de
        inc c
        j ox_a1
ox_bad: ld hl,(tstart) : inc hl : ld (tp),hl
        ld a,OPS : ld (tok),a
        jp unexpected

letter: cp '_'                  ; C = 0: A may start a name. A stays
        ret z
        cp '$'
        ret z
        j isalpha
