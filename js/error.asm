; Errors. msxlib/try.asm has try.

; What went wrong: HL = the name of the kind of error, or 0, and a text. A try may
; catch it, but not when there is no memory left, and not BREAK.
error:  ld a,(comp) : or a
        j nz,er_comp
        ld de,(handler) : ld a,d : or e
        j z,er_msg
        ld (msgp),hl
        rst 10h : ld (etyp),hl
        ld a,h : or l
        j z,er_m2
        ld hl,er_text
er_go:  ld (erout),hl           ; makes an object of it
        call land
        ld (vsp),sp
        ld hl,(erout) : call build
        call setr2
        ld hl,(etyp)
        call newerr
        jp pushm
er_comp: inc hl : inc hl        ; while compiling
        jp cerr
er_msg: ld a,(comp) : or a
        j nz,er_comp
        ld (msgp),hl
        rst 10h : ld (etyp),hl
er_m2:  ld hl,er_text
er_show: ld (erout),hl          ; or shows it
        ld a,1 : ld (screen),a
        call textline
        ld hl,(etyp) : ld a,h : or l
        j z,er_1x
        call body1 : call outn
        ld hl,t_colon : call outs
er_1x:  ld hl,(erout) : call jphl
errend: call newline
        ld de,STACK             ; what functions still use of the stack
        call unwind
        jp repl
er_text: ld hl,(msgp) : inc hl : inc hl
        jp outs
textline: call textmode         ; errors start on a line of their own
        ld a,(CSRX) : dec a
        jp nz,newline
        ret
CSRX    equ 0F3DDh

notdef: ld a,T_STR : ld (keyv),a ; HL: the cell of a variable that does not exist
        ld (keyv+1),hl
        ld hl,o_referr : ld (etyp),hl
        ld hl,(handler) : ld a,h : or l
        ld hl,er_name
        j z,er_show
        j er_go
er_name: ld hl,(keyv+1)
        ld a,(hl) : sub CNAME : ld c,a : ld b,0
        ld a,CNAME : rst 28h
        call outn
        ld hl,t_notdef
        jp outs

; A, HL = r1 = a new error, with name HL and message r2.
newerr: push hl
        call newr1
        ld a,T_ERR : ld (r1),a
        pop hl
        ld (r3+1),hl : ld a,T_STR : ld (r3),a
        ld hl,r3 : ld (vslot),hl
        ld hl,o_name
        call ne_1
        ld hl,r2 : ld (vslot),hl
        ld hl,o_message
        call ne_1
        ld hl,r1
        rst 18h
        ret
ne_1:   ld (keyv+1),hl : ld a,T_STR : ld (keyv),a
        ld hl,r1 : ld (oslot),hl
        jp setprop

op_throw: call enter
        pop af : pop hl
        call setr2
        ld hl,(handler) : ld a,h : or l
        j z,th_1
        call land
        ld a,(r2) : ld hl,(r2+1)
        jp pushm
th_1:   ld a,1 : ld (screen),a
        call textline
        ld a,(r2) : cp T_ERR
        ld hl,t_uncaught
        call nz,outs
        ld hl,r2
        call show
        jp errend

t_uncaught: db "Uncaught ",0
t_notdef: db " is not defined",0

; Strings that are part of this program: they say that they move to where they
; are.
o_name: dw HEAD+4, o_name : db K_STR, "name"
o_message: dw HEAD+7, o_message : db K_STR, "message"
o_length: dw HEAD+6, o_length : db K_STR, "length"
o_empty: dw HEAD, o_empty : db K_STR
o_comma: dw HEAD+1, o_comma : db K_STR, ","
o_undef: dw HEAD+9, o_undef : db K_STR, "undefined",0
o_string: dw HEAD+6, o_string : db K_STR, "string"
o_number: dw HEAD+6, o_number : db K_STR, "number"
o_boolean: dw HEAD+7, o_boolean : db K_STR, "boolean"
o_function: dw HEAD+8, o_function : db K_STR, "function"
o_object: dw HEAD+6, o_object : db K_STR, "object"
o_error: dw HEAD+5, o_error : db K_STR, "Error"
o_typeerr: dw HEAD+9, o_typeerr : db K_STR, "TypeError"
o_rangeerr: dw HEAD+10, o_rangeerr : db K_STR, "RangeError"
o_referr: dw HEAD+14, o_referr : db K_STR, "ReferenceError"
o_synerr: dw HEAD+11, o_synerr : db K_STR, "SyntaxError"

e_mem:  dw 0
        db "out of memory",0
e_break: dw 0
        db "BREAK",0
e_io:   dw o_error
        db "disk error",0
e_file: dw o_error
        db "no such file",0
e_line: dw o_synerr
        db "line too long",0
e_fun:  dw o_typeerr
        db "not a function",0
e_const: dw o_typeerr
        db "it is a const",0
e_index: dw o_typeerr
        db "not an object",0
e_aprop: dw o_typeerr
        db "no such property",0
e_self: dw o_typeerr
        db "not an array or a string",0
e_iter: dw o_typeerr
        db "not iterable",0
e_early2: dw o_referr
        db "no value yet",0
e_length: dw o_rangeerr
        db "invalid length",0
e_char: dw o_rangeerr
        db "number out of range",0
e_deep: dw o_rangeerr
        db "too many calls",0
