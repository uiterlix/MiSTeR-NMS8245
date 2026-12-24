; Cuts the text in pieces. advance takes the next one: tok is one of these,
; a keyword, or the place in optable + OPS.
T_EOF   equ 0
T_NAME  equ 1
T_NUM   equ 2
T_TEXT  equ 3
T_LONG  equ 4           ; a number that does not fit in 16 bits
T_NL    equ 5           ; end of the line, then ind is what the next one has
T_FTEXT equ 6           ; f'...'
T_FRAC  equ 7           ; 1.5
T_HEX   equ 8           ; a hexadecimal number that does not fit in 16 bits
KEYS    equ 16
K_AND   equ 16
K_OR    equ 17
K_NOT   equ 18
K_IN    equ 19
K_IS    equ 20
K_BREAK equ 21
K_CONT  equ 22
K_DEF   equ 23
K_DEL   equ 24
K_ELIF  equ 25
K_ELSE  equ 26
K_EXCEPT equ 27
K_FINAL equ 28
K_FOR   equ 29
K_GLOBAL equ 30
K_IF    equ 31
K_LAMBDA equ 32
K_NONLOC equ 33
K_PASS  equ 34
K_RAISE equ 35
K_RETURN equ 36
K_TRY   equ 37
K_WHILE equ 38
K_AS    equ 39
K_ASSERT equ 40
K_FALSE equ 41
K_NONE  equ 42
K_TRUE  equ 43
K_LATER equ 44          ; from here on: not possible
OPS     equ 40h
X_PLUS  equ 56h           ; places in optable
X_MINUS equ 57h
X_SET   equ 5Eh
X_TILDE equ 5Fh
X_COLON equ 60h
X_SEMI  equ 61h
X_COMMA equ 62h
X_DOT   equ 63h
X_LPAR  equ 64h
X_LBRA  equ 65h
X_LCUR  equ 66h
X_RPAR  equ 67h
X_RBRA  equ 68h
X_RCUR  equ 69h
ASSIGN  equ 80h
keytab:
        dh "and" : dh "or" : dh "not" : dh "in" : dh "is"
        dh "break" : dh "continue" : dh "def" : dh "del" : dh "elif"
        dh "else" : dh "except" : dh "finally" : dh "for" : dh "global"
        dh "if" : dh "lambda" : dh "nonlocal" : dh "pass" : dh "raise"
        dh "return" : dh "try" : dh "while" : dh "as" : dh "assert"
        dh "False" : dh "None" : dh "True" : dh "class" : dh "from"
        dh "import" : dh "with" : dh "yield" : dh "async" : dh "await"
        db 0
keyops: db 2, O_JFK, 1, O_JTK, 4, O_NOTIN, 4, O_IN, 4, O_IS

; The operators, longer ones first: text, how tightly it binds (0: does not
; stand between two values), bytecode
optable:
        dh "**=" : db ASSIGN,O_POW : dh "//=" : db ASSIGN,O_DIV : dh ">>=" : db ASSIGN,O_SHR : dh "<<=" : db ASSIGN,O_SHL
        dh "**" : db 12,O_POW : dh "//" : db 10,O_DIV : dh ">>" : db 8,O_SHR : dh "<<" : db 8,O_SHL
        dh "==" : db 4,O_EQ : dh "!=" : db 4,O_NE : dh "<=" : db 4,O_LE : dh ">=" : db 4,O_GE
        dh "+=" : db ASSIGN,O_IADD : dh "-=" : db ASSIGN,O_SUB : dh "*=" : db ASSIGN,O_IMUL : dh "%=" : db ASSIGN,O_MOD
        dh "&=" : db ASSIGN,O_AND : dh "|=" : db ASSIGN,O_OR : dh "^=" : db ASSIGN,O_XOR : dh "/=" : db ASSIGN,O_FDIV
        dh "<" : db 4,O_LT : dh ">" : db 4,O_GT : dh "+" : db 9,O_ADD : dh "-" : db 9,O_SUB
        dh "*" : db 10,O_MUL : dh "/" : db 10,O_FDIV : dh "%" : db 10,O_MOD : dh "&" : db 7,O_AND
        dh "|" : db 5,O_OR : dh "^" : db 6,O_XOR : dh "=" : db ASSIGN,255 : dh "~" : db 0,0
        dh ":" : db 0,0 : dh ";" : db 0,0 : dh "," : db 0,0 : dh "." : db 0,0
        dh "(" : db 0,0 : dh "[" : db 0,0 : dh "{" : db 0,0 : dh ")" : db 0,0
        dh "]" : db 0,0 : dh "}" : db 0,0
        db 0

; Goes back to where a piece started: HL = tstart, A = paren0 of then.
goback: ld (tp),hl
        ld (paren),a

advance: ld a,(paren) : ld (paren0),a
        xor a : ld (tprec),a
        ld hl,(tp)
ax_1:   ld a,(hl) : or a        ; space, comments
        j z,ax_eof
        cp ' '+1
        j nc,ax_3
        cp 10
        j z,ax_nl
ax_2:   inc hl
        j ax_1
ax_eof: ld (tstart),hl : ld (tp),hl
        ld (tok),a
        ret
ax_3:   cp '#'
        j z,ax_4
        cp 5Ch                  ; \ at the end of a line: it goes on
        j nz,ax_tok
        inc hl : ld a,(hl) : cp 10
        j z,ax_2
        dec hl
        j ax_tok
ax_4:   inc hl                  ; until the end of the line
        ld a,(hl) : cp 10
        j nz,ax_4
        j ax_1
ax_nl:  ld a,(paren) : or a     ; inside brackets it is just space
        j nz,ax_2
        ld (tstart),hl
        inc hl
        call indent
        ld a,T_NL : ld (tok),a
        ret
; tp = where the next line with something on it starts, from HL on; ind = how
; many spaces it has.
indent: ld b,0
id_a:   ld a,(hl) : or a
        j z,id_c
        inc hl : inc b
        cp 10
        j z,indent
        cp '#'
        j z,id_b
        cp ' '+1
        j c,id_a
        dec hl : dec b
        ld (tp),hl
        ld a,b : ld (ind),a
        ret
id_b:   ld a,(hl) : inc hl
        cp 10
        j nz,id_b
        j indent
id_c:   ld (ind),a
        ld (tp),hl
        ret

ax_tok: ld (tstart),hl
        ld b,T_TEXT
        cp '"' : j z,ax_text
        cp 39 : j z,ax_text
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
        dec a
        j nz,ax_n1
        ld a,(de) : cp 'f'      ; f'...'?
        j nz,ax_n1
        ex de,hl : inc hl
        ld a,(hl)
        ld b,T_FTEXT
        cp '"' : j z,ax_text
        cp 39 : j z,ax_text
ax_n1:  ld a,KEYS : ld (tok),a
        ld hl,keytab
        call find
        j nc,ax_key
        ld a,T_NAME : ld (tok),a
        ret
ax_key: ld a,(tok)              ; the ones that are operators
        cp K_IS+1
        ret nc
        sub KEYS : add a,a
        ld hl,keyops : rst 28h
        rst 10h : ld (tprec),hl
        ret

ax_text: ld c,a
        ld a,b : ld (tok),a
ax_6:   inc hl
        ld a,(hl) : or a
        j z,ax_bad
        cp 10
        j z,ax_bad
        cp 5Ch                  ; \: the next one belongs to it
        j nz,ax_7
        inc hl
        ld a,(hl) : or a
        j nz,ax_6
ax_bad: ld hl,e_quote
        jp cerr
ax_7:   cp c
        j nz,ax_6
        inc hl
        ld (tp),hl
        ret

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
        cp X_LPAR
        ret c
        ld hl,paren
        cp X_RPAR
        j nc,ox_a3
        inc (hl)
        ret
ox_a3:  ld a,(hl) : or a
        jp z,unexpected
        dec (hl)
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
        j isalpha
