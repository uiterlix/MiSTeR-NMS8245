; A Java virtual machine for the MSX2, after the one for the Epson HX-20. link.py
; puts it in front of a program: only the parts, between lines that start with
; ";:", that the program needs. O_name is the number of the instruction that
; o_name does, M_NAME a method of the class msx.VM that the machine itself calls.
;
; BC is the place of the next instruction, IX is lb. The stack of the processor
; is the stack of the Java machine. Everything on it takes four bytes, the lowest
; first: an int, or a reference as address and TAG. A call leaves its arguments
; there: they are the first local variables of the method; then come the other
; ones, and eight bytes with what goes on after it. Local variable n is at
; lb - 4 - 4n; its operand is the low byte of that distance.
;
; Memory (msxlib/boot.asm): 0000h this program | heap, up | free | stack, down |
; C000h variables.
; A block of the heap: 0 its size, a multiple of 4, bit 0: in use; 2 the object.
; A reference is the address of the object: 0 its class, 2 the fields; or of an
; array: 0 class, 2 length, 4 the elements.
; A class: 0 the one it extends, 2 size, 4 offsets of references in it, then 0;
; of an array the class of its elements, 6 interfaces, then 0, 8 their methods:
; number, address, then 0, 10 name, 12 what it is: K_, 14 the methods.
; A method: 0 how much stack it needs, or 0: machine code, 2 size of the
; arguments, 3 of all local variables, 4 exception table, or the machine code,
; 6 the instructions.
TAG     equ 0A55Ah      ; an unlikely number
K_BYTE  equ 1           ; arrays; 0 is a class
K_CHAR  equ 2
K_SHORT equ 3
K_INT   equ 4
K_REF   equ 5
K_IFACE equ 40h
C_SIZE  equ 2
C_REFS  equ 4
C_ELEM  equ 4
C_IFACE equ 6
C_ITAB  equ 8
C_NAME  equ 10
C_KIND  equ 12
GAP     equ 420         ; free bytes between heap and stack: for what an error
                        ; needs, and for gc, with 1/32 of the heap
RESERVE equ 3000        ; garbage is collected before the heap takes these

        var ip, 2       ; BC, while it is needed for something else
        var lb, 2       ; local variables
        var meth, 2     ; method that runs
        var hp, 2       ; end of the heap
        var top, 2      ; hp + GAP + 1/32 of the heap: the stack stays above it
        var free, 4     ; first free block in the heap, 0 none; the next is at 2
        var vsp, 2      ; stack pointer, for gc
        var size, 2
        var prev, 2
        var num, 4      ; four bytes each
        var dvs, 4
        var sign, 1
        var cnt, 2
        var src, 2
        var dst, 2
        var cls, 2
        var obj, 2
        var bits, 2     ; gc: end of the map of objects
        var msp, 2
        var mlim, 2
        var gover, 1
        var room, 2     ; bump leaves this much for the stack
        var cur, 2
        var fr, 2
        var ptr, 2

;: next
jnext:  ld bc,(ip)
next:   ld a,(bc) : inc bc
        ld l,a : ld h,optab/256
        ld a,(hl) : inc l
        ld h,(hl) : ld l,a
        jp (hl)

;: start
main:   call screen0
        ld sp,STACK
        ld hl,HEAP : ld (hp),hl
        ld hl,0 : ld (free),hl
        call settop
        ld hl,BOOT              ; a method that calls main
        jp invoke
; The end: what is on the screen stays there until a key is pressed.
o_halt: ld sp,STACK
jhalt:  call quiet
        call KILBUF
        call CHGET
quit:   call quiet
        jp leave
dobreak: ld (ip),bc
        call stopped
        jp z,jnext
jbreak: ld hl,t_break
stop:   call textmode
        call puts
        ld sp,STACK
        j quit
t_break: db "BREAK",10,0

;: call
; Calls the method at HL.
invoke: ld e,(hl) : inc hl : ld d,(hl)
        ld a,d : or e
        j nz,ca_1
        inc hl : inc hl : inc hl
        rst 10h
        jp (hl)
ca_1:   dec hl : ld (obj),hl
        ld hl,0 : add hl,sp
        or a : sbc hl,de
        j c,ca_so
        ld de,(top)
        sbc hl,de
        j c,ca_so
ca_4:   ld hl,(obj) : inc hl : inc hl
        ld e,(hl) : ld d,0
        inc hl : ld a,(hl) : sub e
        ld hl,0 : add hl,sp : add hl,de ; its lb
        or a
        j z,ca_3
ca_2:   push hl : push hl       ; the other local variables
        sub 4
        j nz,ca_2
ca_3:   push hl
        ld de,(meth) : push de
        ld de,(lb) : push de
        push bc
        ld (lb),hl
        push hl : pop ix
        ld hl,(obj) : ld (meth),hl
        ld de,6 : add hl,de
        ld c,l : ld b,h
        jp next
ca_so:  ld (vsp),sp             ; can the heap be smaller?
        ld (ip),bc
        ld hl,(obj) : push hl
        call gc
        pop hl : ld (obj),hl
        ld bc,(ip)
        ld e,(hl) : inc hl : ld d,(hl)
        ld hl,0 : add hl,sp
        or a : sbc hl,de
        j c,ca_5
        ld de,(top)
        sbc hl,de
        j nc,ca_4
ca_5:   ld hl,OBJ_SO
        jp throw

;: static
o_static:
        ld a,(bc) : inc bc : ld l,a
        ld a,(bc) : inc bc : ld h,a
        jp invoke

;: special
; The method at the operand, if the object is not null.
o_special:
        ld a,(bc) : inc bc : ld l,a
        ld a,(bc) : inc bc : ld h,a
        ex de,hl
        ld hl,2 : add hl,de
        ld a,(hl) : sub 4       ; size of the arguments, the object the first
        ld l,a : ld h,0 : add hl,sp
        ld a,(hl) : inc hl : or (hl)
        jp z,x_npe
        ex de,hl
        jp invoke

;: virtual
; Operand: place of the method in the class, size of the arguments - 4.
o_virtual: ld a,(bc) : inc bc : ld e,a
        ld a,(bc) : inc bc
        ld l,a : ld h,0 : add hl,sp
        rst 10h
        ld a,h : or l
        jp z,x_npe
        rst 10h
        ld d,0 : add hl,de
        rst 10h
        jp invoke

;: interface
; Operand: size of the arguments - 4, number of the method.
o_interface: ld a,(bc) : inc bc
        ld l,a : ld h,0 : add hl,sp
        rst 10h
        ld a,h : or l
        jp z,x_npe
        ld a,(bc) : inc bc : ld e,a
        ld a,(bc) : inc bc : ld d,a
        rst 10h
        ld a,C_ITAB : rst 28h
        rst 10h
if_1:   ld a,(hl) : inc hl
        cp e
        j nz,if_2
        ld a,(hl) : cp d
        j nz,if_2
        inc hl : rst 10h
        jp invoke
if_2:   inc hl : inc hl : inc hl ; it is there: link.py has seen to that
        j if_1

;: return
o_return: pop bc
        pop de
        pop hl : ld (meth),hl
        ld hl,(lb) : ld sp,hl
        ld (lb),de
        push de : pop ix
        jp next

;: vreturn
o_vreturn: pop hl : ld (num),hl
        pop hl : ld (num+2),hl
        pop bc
        pop de
        pop hl : ld (meth),hl
        ld hl,(lb) : ld sp,hl
        ld (lb),de
        push de : pop ix
        ld hl,(num+2) : push hl
        ld hl,(num) : push hl
        jp next

; ---------------------------------------------------------------- exceptions
;: athrow
o_athrow: pop hl : pop de
        ld a,h : or l
        jp z,x_npe
        jp throw

;: throw
; Throws the object at HL: looks for a handler here, then in the callers.
throw:  ld (ip),bc
        ld (obj),hl
th_1:   ld hl,(meth) : ld a,4 : rst 28h : rst 10h
        ld a,h : or l
        j z,th_4
th_2:   ld e,(hl) : inc hl : ld d,(hl) : inc hl ; start, end, handler, class
        ld a,d : or e
        j z,th_4
        push hl
        ld hl,(ip) : dec hl
        rst 20h
        pop hl
        ld e,(hl) : inc hl : ld d,(hl) : inc hl
        j c,th_3
        push hl
        ld hl,(ip) : dec hl
        rst 20h
        pop hl
        j nc,th_3
        ld (ptr),hl
        inc hl : inc hl : rst 10h
        ld a,h : or l
        j z,th_5
        ld (cls),hl
        ld hl,(obj) : rst 10h
        call isa
        j nz,th_5
        ld hl,(ptr)
th_3:   inc hl : inc hl : inc hl : inc hl
        j th_2
th_4:   ld hl,(meth) : ld de,BOOT : rst 20h
        j z,th_6
        call frame              ; the caller. The first method catches all
        ld sp,hl
        pop hl : ld (ip),hl
        pop hl : ld (lb),hl
        push hl : pop ix
        pop hl : ld (meth),hl
        j th_1
th_6:   ld hl,t_fatal           ; no memory to say what it was
        jp stop
t_fatal: db "Out of memory",10,0
th_5:   ld hl,(ptr) : ld c,(hl) : inc hl : ld b,(hl)
        call frame
        ld sp,hl
        ld hl,TAG : push hl
        ld hl,(obj) : push hl
        jp next
; HL for SP: nothing of this method on the stack but its eight bytes.
frame:  ld hl,(meth) : inc hl : inc hl : inc hl
        ld e,(hl) : ld d,0
        ld hl,(lb) : or a : sbc hl,de
        ld de,-8 : add hl,de
        ret

;: x_npe
x_npe:  ld hl,M_NPE
        jp invoke
;: x_zero
x_zero: ld bc,(ip)
        ld hl,M_ZERO
        jp invoke

;: isa
; Z = 0: the class at HL is the class or interface at cls, or extends it.
; An array of something: the elements are looked at. BC stays.
isa:    ld de,(cls) : rst 20h
        j z,ia_yes
        push hl
        ld hl,C_KIND : add hl,de : ld a,(hl)
        pop hl
        or a
        j z,ia_2
        cp K_IFACE
        j z,ia_3
        cp K_REF
        j nz,ia_no
        push hl                 ; array of objects
        ld a,C_KIND : rst 28h : ld a,(hl)
        pop hl
        cp K_REF
        j nz,ia_no
        push hl
        ld hl,C_ELEM : add hl,de : rst 10h
        ld (cls),hl
        pop hl
        ld a,C_ELEM : rst 28h : rst 10h
        j isa
ia_2:   rst 10h                 ; class
        ld a,h : or l
        ret z
        rst 20h
        j nz,ia_2
ia_yes: or 1
        ret
ia_3:   ld a,C_IFACE : rst 28h : rst 10h ; interface
        ld a,h : or l
        ret z
ia_4:   ld a,(hl) : inc hl
        cp e
        j nz,ia_5
        ld a,(hl) : cp d
        j z,ia_yes
ia_5:   dec hl
        ld a,(hl) : inc hl : or (hl)
        ret z
        inc hl
        j ia_4
ia_no:  xor a
        ret

;: checkcast
o_checkcast:
        ld a,(bc) : inc bc : ld l,a
        ld a,(bc) : inc bc : ld h,a
        ld (cls),hl
        pop hl : push hl
        ld a,h : or l
        jp z,next
        rst 10h
        call isa
        jp nz,next
        ld hl,M_CAST
        jp invoke

;: instanceof
o_instanceof:
        ld a,(bc) : inc bc : ld l,a
        ld a,(bc) : inc bc : ld h,a
        ld (cls),hl
        pop hl : pop de
        ld a,h : or l
        j z,io_1
        rst 10h
        call isa
        j z,io_1
        ld a,1
io_1:   ld hl,0 : push hl
        ld l,a : push hl
        jp next

;: initclass
; Operand: 0 done, 1 its method, 3 the same for the class it extends, or 0.
; What must be done first is called, and this is done again after that.
o_initclass: ld l,c : ld h,b : rst 10h
        ld a,(hl) : or a
        j nz,ic_3
ic_1:   ld e,l : ld d,h
        inc hl : inc hl : inc hl
        rst 10h
        ld a,h : or l
        j z,ic_2
        ld a,(hl) : or a
        j z,ic_1
ic_2:   dec bc
        ex de,hl
        inc (hl)
        inc hl : rst 10h
        jp invoke
ic_3:   dec bc                  ; never again here
        ld a,O_skip2 : ld (bc),a
        inc bc
        inc bc : inc bc
        jp next
;: skip2
o_skip2: inc bc : inc bc
        jp next

; ------------------------------------------------- constants and the stack
;: push8
o_push8: ld a,(bc) : inc bc
        ld e,a : rla : sbc a,a
        ld l,a : ld h,a : push hl
        ld l,e : push hl
        jp next
;: push0
o_push0: ld hl,0 : push hl : push hl
        jp next
;: push1
o_push1: ld hl,0 : push hl
        inc l : push hl
        jp next
;: push16
o_push16: ld a,(bc) : inc bc : ld e,a
        ld a,(bc) : inc bc : ld d,a
        rla : sbc a,a
        ld l,a : ld h,a : push hl
        push de
        jp next
;: push32
o_push32:
        ld a,(bc) : inc bc : ld l,a
        ld a,(bc) : inc bc : ld h,a
        ld a,(bc) : inc bc : ld e,a
        ld a,(bc) : inc bc : ld d,a
        push de : push hl
        jp next
;: pushref
o_pushref: ld hl,TAG : push hl
        ld a,(bc) : inc bc : ld l,a
        ld a,(bc) : inc bc : ld h,a
        push hl
        jp next
;: pop
o_pop:  pop hl : pop hl
        jp next
;: pop2
o_pop2: pop hl : pop hl : pop hl : pop hl
        jp next
;: monitor
; synchronized: there is one thread. Only looks if there is an object.
o_monitor: pop hl : pop de
        ld a,h : or l
        jp nz,next
        jp x_npe
;: dup
o_dup:  pop hl : pop de
        push de : push hl
        push de : push hl
        jp next
;: dup_x1
o_dup_x1: pop hl : pop de       ; b a -> a b a
        exx
        pop hl : pop de
        exx
        push de : push hl
        exx
        push de : push hl
        exx
        push de : push hl
        jp next
;: dup_x2
o_dup_x2: pop hl : pop de       ; c b a -> a c b a
        exx
        pop hl : pop de
        pop bc : ld (num),bc
        pop bc
        exx
        push de : push hl
        exx
        push bc : ld bc,(num) : push bc
        push de : push hl
        exx
        push de : push hl
        jp next
;: dup2
o_dup2: pop hl : pop de
        exx
        pop hl : pop de
        push de : push hl
        exx
        push de : push hl
        exx
        push de : push hl
        exx
        push de : push hl
        jp next
;: dup2_x1
o_dup2_x1: pop hl : pop de      ; c b a -> b a c b a
        exx
        pop hl : pop de
        pop bc : ld (num),bc
        pop bc
        push de : push hl
        exx
        push de : push hl
        exx
        push bc : ld bc,(num) : push bc
        push de : push hl
        exx
        push de : push hl
        jp next
;: swap
o_swap: pop hl : pop de
        exx
        pop hl : pop de
        exx
        push de : push hl
        exx
        push de : push hl
        exx
        jp next

; --------------------------------------------------------- local variables
;: load
o_load: ld a,(bc) : inc bc
        ld e,a : ld d,255
        ld hl,(lb) : add hl,de
        ld e,(hl) : inc hl : ld d,(hl) : inc hl
        rst 10h
        push hl : push de
        jp next
;: load0
o_load0: ld l,(ix-2) : ld h,(ix-1) : push hl
        ld l,(ix-4) : ld h,(ix-3) : push hl
        jp next
;: load1
o_load1: ld l,(ix-6) : ld h,(ix-5) : push hl
        ld l,(ix-8) : ld h,(ix-7) : push hl
        jp next
;: load2
o_load2: ld l,(ix-10) : ld h,(ix-9) : push hl
        ld l,(ix-12) : ld h,(ix-11) : push hl
        jp next
;: load3
o_load3: ld l,(ix-14) : ld h,(ix-13) : push hl
        ld l,(ix-16) : ld h,(ix-15) : push hl
        jp next
;: store
o_store: ld a,(bc) : inc bc
        ld e,a : ld d,255
        ld hl,(lb) : add hl,de
        pop de : ld (hl),e : inc hl : ld (hl),d : inc hl
        pop de : ld (hl),e : inc hl : ld (hl),d
        jp next
;: iinc
o_iinc: ld a,(bc) : inc bc
        ld e,a : ld d,255
        ld hl,(lb) : add hl,de
        ld a,(bc) : inc bc
        bit 7,a
        j nz,ii_1
        add a,(hl) : ld (hl),a
        jp nc,next
        inc hl : inc (hl)
        jp nz,next
        inc hl : inc (hl)
        jp nz,next
        inc hl : inc (hl)
        jp next
ii_1:   add a,(hl) : ld (hl),a
        jp c,next
        inc hl : ld a,(hl) : dec (hl) : or a
        jp nz,next
        inc hl : ld a,(hl) : dec (hl) : or a
        jp nz,next
        inc hl : dec (hl)
        jp next

; ------------------------------------------------------------------ numbers
;: iadd
o_iadd: pop de : pop hl
        ex (sp),hl
        add hl,de
        pop de
        ex (sp),hl
        adc hl,de
        pop de
        push hl : push de
        jp next
;: isub
o_isub: pop de : pop hl
        ex (sp),hl
        or a : sbc hl,de
        pop de
        ex (sp),hl
        sbc hl,de
        pop de
        push hl : push de
        jp next
;: iand
o_iand: pop de : exx : pop de : exx
        pop hl
        ld a,l : and e : ld l,a
        ld a,h : and d : ld h,a
        exx
        pop hl
        ld a,l : and e : ld l,a
        ld a,h : and d : ld h,a
        push hl
        exx
        push hl
        jp next
;: ior
o_ior: pop de : exx : pop de : exx
        pop hl
        ld a,l : or e : ld l,a
        ld a,h : or d : ld h,a
        exx
        pop hl
        ld a,l : or e : ld l,a
        ld a,h : or d : ld h,a
        push hl
        exx
        push hl
        jp next
;: ixor
o_ixor: pop de : exx : pop de : exx
        pop hl
        ld a,l : xor e : ld l,a
        ld a,h : xor d : ld h,a
        exx
        pop hl
        ld a,l : xor e : ld l,a
        ld a,h : xor d : ld h,a
        push hl
        exx
        push hl
        jp next
;: ineg
o_ineg: pop de : ld hl,0
        or a : sbc hl,de
        ex de,hl
        pop hl
        ld a,0 : sbc a,l : ld l,a
        ld a,0 : sbc a,h : ld h,a
        push hl : push de
        jp next
;: imul
o_imul: ld (ip),bc
        pop bc : ld (dvs),bc    ; low half of the second
        pop hl
        pop bc : ld (num),bc    ; low half of the first
        call mu_1
        ex (sp),hl
        ld bc,(dvs)
        call mu_1
        pop de : add hl,de      ; both of them go into the high half
        push hl
        ld de,(num) : ld hl,0   ; DE, HL = DE * BC
        ld a,16
mu_5:   add hl,hl
        rl e : rl d
        j nc,mu_6
        add hl,bc
        j nc,mu_6
        inc de
mu_6:   dec a
        j nz,mu_5
        ex (sp),hl
        add hl,de
        pop de
        push hl : push de
        jp jnext
; HL = HL * BC, 16 bits; BC stays.
mu_1:   ld a,h : or l
        ret z
        ld a,h : and l : inc a
        j z,mu_4
        ex de,hl : ld hl,0
        ld a,16
mu_2:   add hl,hl
        rl e : rl d
        j nc,mu_3
        add hl,bc
mu_3:   dec a
        j nz,mu_2
        ret
mu_4:   ld l,a : ld h,a         ; -1 * BC
        sbc hl,bc
        ret
;: idiv
o_idiv: call divide             ; BC, BC': the answer
        ld a,(sign) : rla
        j nc,di_1
        ld hl,0 : or a : sbc hl,bc
        ld c,l : ld b,h
        exx
        ld hl,0 : sbc hl,bc
        ld c,l : ld b,h
        exx
di_1:   exx : push bc : exx
        push bc
        jp jnext
;: irem
o_irem: call divide             ; HL, HL': what is left
        ex de,hl
        ld a,(sign) : add a,a : add a,a
        j nc,re_1
        ld hl,0 : or a : sbc hl,de
        ex de,hl
        exx
        ex de,hl
        ld hl,0 : sbc hl,de
        exx
re_1:   exx : push hl : exx
        push de
        jp jnext
;: divide
; Takes two numbers from the stack. BC, BC' = the first divided by the second, HL,
; HL' = what is left (low, high half); sign, bit 7: the first must be negative,
; bit 6: the second must be.
divide: ld (ip),bc
        pop hl : ld (ptr),hl
        pop hl : pop de         ; low, high
        ld a,h : or l : or d : or e
        jp z,dv_0
        ld a,d : and 80h : ld (sign),a
        call nz,dv_neg
        push de : exx : pop de : exx
        ld (dvs),hl
        pop hl : pop de
        bit 7,d
        j z,dv_1
        ld a,(sign) : xor 0C0h : ld (sign),a
        call dv_neg
dv_1:   ld c,l : ld b,h
        push de : exx : pop bc : ld hl,0 : ld a,b : or c : exx
        ld de,(dvs)
        ld hl,0
        ld a,32
        j nz,dv_2
        exx                     ; a small number is done in fewer turns
        ld a,d : or e
        exx
        j z,dv_5
        push bc : exx : pop bc : exx
        ld bc,0
        ld a,16
dv_2:   sla c : rl b
        exx : rl c : rl b : exx
        adc hl,hl
        exx : adc hl,hl : exx
        or a : sbc hl,de
        exx : sbc hl,de : exx
        j nc,dv_3
        add hl,de
        exx : adc hl,de : exx
        dec a
        j nz,dv_2
        j dv_4
dv_3:   inc c
        dec a
        j nz,dv_2
dv_4:   push hl
        ld hl,(ptr) : ex (sp),hl
        ret
dv_5:   ld a,16                 ; both have 16 bits
dv_6:   sla c : rl b
        adc hl,hl
        j c,dv_7
        sbc hl,de
        j nc,dv_8
        add hl,de
        dec a
        j nz,dv_6
        j dv_4
dv_7:   or a : sbc hl,de
dv_8:   inc c
        dec a
        j nz,dv_6
        j dv_4
dv_0:   jp x_zero               ; (the other number is still on the stack)
dv_neg: xor a : sub l : ld l,a
        ld a,0 : sbc a,h : ld h,a
        ld a,0 : sbc a,e : ld e,a
        ld a,0 : sbc a,d : ld d,a
        ret
;: shift
; Takes a number and a count from the stack: DE, HL high and low half, B 0 to 31,
; and leaves BC there. Z = 1: 0.
shift:  pop hl : ld (ptr),hl
        pop hl : pop de
        ld a,l
        pop hl : pop de
        push bc
        and 31 : ld b,a
        push hl
        ld hl,(ptr) : ex (sp),hl
        ld a,b : or a
        ret
;: ishl
o_ishl: call shift
        j z,sl_9
sl_1:   ld a,b : sub 8
        j c,sl_3
        ld b,a
        ld d,e : ld e,h : ld h,l : ld l,0
        j nz,sl_1
        j sl_9
sl_3:   add hl,hl : rl e : rl d
        djnz sl_3
sl_9:   pop bc
        push de : push hl
        jp next
;: ishr
o_ishr: call shift
        j z,sr_9
sr_1:   ld a,b : sub 8
        j c,sr_3
        ld b,a
        ld l,h : ld h,e : ld e,d
        ld a,d : rla : sbc a,a : ld d,a
        ld a,b : or a
        j nz,sr_1
        j sr_9
sr_3:   sra d : rr e : rr h : rr l
        djnz sr_3
sr_9:   pop bc
        push de : push hl
        jp next
;: iushr
o_iushr: call shift
        j z,su_9
su_1:   ld a,b : sub 8
        j c,su_3
        ld b,a
        ld l,h : ld h,e : ld e,d : ld d,0
        j nz,su_1
        j su_9
su_3:   srl d : rr e : rr h : rr l
        djnz su_3
su_9:   pop bc
        push de : push hl
        jp next
;: i2b
o_i2b:  pop hl : pop de
        ld a,l : rla : sbc a,a
        ld h,a : ld e,a : ld d,a
        push de : push hl
        jp next
;: i2s
o_i2s:  pop hl : pop de
        ld a,h : rla : sbc a,a
        ld e,a : ld d,a
        push de : push hl
        jp next
;: i2c
o_i2c:  pop hl : pop de
        ld de,0
        push de : push hl
        jp next

; -------------------------------------------------------------------- jumps
;: goto
o_goto:
        ld a,(bc) : inc bc : ld l,a
        ld a,(bc) : inc bc : ld h,a
        ld c,l : ld b,h
        ld a,(INTFLG) : or a
        jp z,next
        jp dobreak
nogo:   inc bc : inc bc
        jp next
;: ifeq
o_ifeq: pop hl : pop de
        ld a,h : or l : or d : or e
        jp z,o_goto
        jp nogo
;: ifne
o_ifne: pop hl : pop de
        ld a,h : or l : or d : or e
        jp nz,o_goto
        jp nogo
;: iflt
o_iflt: pop hl : pop de
        bit 7,d
        jp nz,o_goto
        jp nogo
;: ifge
o_ifge: pop hl : pop de
        bit 7,d
        jp z,o_goto
        jp nogo
;: ifgt
o_ifgt: pop hl : pop de
        bit 7,d
        jp nz,nogo
        ld a,h : or l : or d : or e
        jp nz,o_goto
        jp nogo
;: ifle
o_ifle: pop hl : pop de
        bit 7,d
        jp nz,o_goto
        ld a,h : or l : or d : or e
        jp z,o_goto
        jp nogo
;: if_icmpeq
o_if_icmpeq: call same
        jp z,o_goto
        jp nogo
;: if_icmpne
o_if_icmpne: call same
        jp nz,o_goto
        jp nogo
;: same
; Takes two numbers from the stack. Z = 1: they are the same.
same:   pop hl : ld (ptr),hl
        pop de : pop hl
        ex (sp),hl
        or a : sbc hl,de
        pop de : pop hl
        j nz,sm_1
        sbc hl,de
sm_1:   ld hl,(ptr)
        jp (hl)
;: if_icmplt
o_if_icmplt:
        pop de : pop hl         ; first - second
        ex (sp),hl
        or a : sbc hl,de
        pop de : pop hl
        sbc hl,de
        jp pe,if_icmplt_v
        jp m,o_goto
        jp nogo
if_icmplt_v:  jp p,o_goto
        jp nogo
;: if_icmpge
o_if_icmpge:
        pop de : pop hl         ; first - second
        ex (sp),hl
        or a : sbc hl,de
        pop de : pop hl
        sbc hl,de
        jp pe,if_icmpge_v
        jp m,nogo
        jp o_goto
if_icmpge_v:  jp p,nogo
        jp o_goto
;: if_icmpgt
o_if_icmpgt:
        pop de : pop hl         ; second - first
        ex (sp),hl
        ex de,hl
        or a : sbc hl,de
        pop hl : pop de
        sbc hl,de
        jp pe,if_icmpgt_v
        jp m,o_goto
        jp nogo
if_icmpgt_v:  jp p,o_goto
        jp nogo
;: if_icmple
o_if_icmple:
        pop de : pop hl         ; second - first
        ex (sp),hl
        ex de,hl
        or a : sbc hl,de
        pop hl : pop de
        sbc hl,de
        jp pe,if_icmple_v
        jp m,nogo
        jp o_goto
if_icmple_v:  jp p,nogo
        jp o_goto
;: ifnull
o_ifnull: pop hl : pop de
        ld a,h : or l
        jp z,o_goto
        jp nogo
;: ifnonnull
o_ifnonnull: pop hl : pop de
        ld a,h : or l
        jp nz,o_goto
        jp nogo
;: if_acmpeq
o_if_acmpeq: pop hl : pop de : pop de
        or a : sbc hl,de
        pop de
        jp z,o_goto
        jp nogo
;: if_acmpne
o_if_acmpne: pop hl : pop de : pop de
        or a : sbc hl,de
        pop de
        jp nz,o_goto
        jp nogo
;: tableswitch
; Operand: lowest number, how many, address for the others, addresses.
o_tableswitch: ld l,c : ld h,b
        pop de : pop bc
        ld a,e : sub (hl) : ld e,a : inc hl
        ld a,d : sbc a,(hl) : ld d,a : inc hl
        ld a,c : sbc a,(hl) : ld c,a : inc hl
        ld a,b : sbc a,(hl) : inc hl
        or c
        j nz,ts_1
        ld a,e : sub (hl) : inc hl
        ld a,d : sbc a,(hl) : dec hl
        j nc,ts_1
        inc hl : inc hl
        inc de
        add hl,de : add hl,de
        j ts_2
ts_1:   inc hl : inc hl
ts_2:   ld c,(hl) : inc hl : ld b,(hl)
        jp next
;: lookupswitch
; Operand: how many, address for the others, numbers with their addresses.
o_lookupswitch: ld l,c : ld h,b
        pop de : pop bc : ld (num),bc
        ld c,(hl) : inc hl : ld b,(hl) : inc hl
        push hl
ls_1:   inc hl : inc hl
        ld a,b : or c
        j z,ls_4
        dec bc
        ld a,(hl) : inc hl
        cp e
        j nz,ls_2
        ld a,(hl) : inc hl
        cp d
        j nz,ls_3
        ld a,(num) : cp (hl) : inc hl
        j nz,ls_5
        ld a,(num+1) : cp (hl) : inc hl
        j nz,ls_1
        pop de
        j ls_6
ls_2:   inc hl
ls_3:   inc hl
ls_5:   inc hl
        j ls_1
ls_4:   pop hl
ls_6:   ld c,(hl) : inc hl : ld b,(hl)
        jp next

; ------------------------------------------------------------------- fields
;: getb
o_getb:
        pop hl : pop af         ; the object
        ld a,h : or l
        jp z,x_npe
        ld a,(bc) : inc bc
        add a,l : ld l,a
        j nc,fgb_1
        inc h
fgb_1:
        ld a,(hl)
        jp pushsb
;: gets
o_gets:
        pop hl : pop af         ; the object
        ld a,h : or l
        jp z,x_npe
        ld a,(bc) : inc bc
        add a,l : ld l,a
        j nc,fgs_1
        inc h
fgs_1:
        rst 10h
        jp pushsd
;: getc
o_getc:
        pop hl : pop af         ; the object
        ld a,h : or l
        jp z,x_npe
        ld a,(bc) : inc bc
        add a,l : ld l,a
        j nc,fgc_1
        inc h
fgc_1:
        rst 10h
        jp pushcd
;: geti
o_geti:
        pop hl : pop af         ; the object
        ld a,h : or l
        jp z,x_npe
        ld a,(bc) : inc bc
        add a,l : ld l,a
        j nc,fgi_1
        inc h
fgi_1:
        ld e,(hl) : inc hl : ld d,(hl) : inc hl
        rst 10h
        push hl : push de
        jp next
;: geta
o_geta:
        pop hl : pop af         ; the object
        ld a,h : or l
        jp z,x_npe
        ld a,(bc) : inc bc
        add a,l : ld l,a
        j nc,fga_1
        inc h
fga_1:
        ld e,(hl) : inc hl : ld d,(hl)
        ld hl,TAG : push hl
        push de
        jp next
;: pushsb
pushsb: ld e,a                  ; the byte A
        rla : sbc a,a
        ld l,a : ld h,a : push hl
        ld l,e : push hl
        jp next
;: pushsd
pushsd: ld a,h                  ; the short HL
        rla : sbc a,a
        ld e,a : ld d,a
        push de : push hl
        jp next
;: pushcd
pushcd: ld de,0                 ; the char HL
        push de : push hl
        jp next
;: put1
o_put1: pop de : pop hl
        pop hl : pop af         ; the object
        ld a,h : or l
        jp z,x_npe
        ld a,(bc) : inc bc
        add a,l : ld l,a
        j nc,fpa_1
        inc h
fpa_1:
        ld (hl),e
        jp next
;: put2
o_put2: pop de : pop hl
        pop hl : pop af         ; the object
        ld a,h : or l
        jp z,x_npe
        ld a,(bc) : inc bc
        add a,l : ld l,a
        j nc,fpb_1
        inc h
fpb_1:
        ld (hl),e : inc hl : ld (hl),d
        jp next
;: put4
o_put4: exx : pop de : pop hl : exx
        pop hl : pop af         ; the object
        ld a,h : or l
        jp z,x_npe
        ld a,(bc) : inc bc
        add a,l : ld l,a
        j nc,fpc_1
        inc h
fpc_1:
        push hl
        exx
        ex (sp),hl
        ld (hl),e : inc hl : ld (hl),d : inc hl
        pop de
        ld (hl),e : inc hl : ld (hl),d
        exx
        jp next
;: gsb
o_gsb:
        ld a,(bc) : inc bc : ld l,a
        ld a,(bc) : inc bc : ld h,a
        ld a,(hl)
        jp pushsb
;: gss
o_gss:
        ld a,(bc) : inc bc : ld l,a
        ld a,(bc) : inc bc : ld h,a
        rst 10h
        jp pushsd
;: gsc
o_gsc:
        ld a,(bc) : inc bc : ld l,a
        ld a,(bc) : inc bc : ld h,a
        rst 10h
        jp pushcd
;: gsi
o_gsi:
        ld a,(bc) : inc bc : ld l,a
        ld a,(bc) : inc bc : ld h,a
        ld e,(hl) : inc hl : ld d,(hl) : inc hl
        rst 10h
        push hl : push de
        jp next
;: gsa
o_gsa:
        ld a,(bc) : inc bc : ld l,a
        ld a,(bc) : inc bc : ld h,a
        ld e,(hl) : inc hl : ld d,(hl)
        ld hl,TAG : push hl
        push de
        jp next
;: ps1
o_ps1:
        ld a,(bc) : inc bc : ld l,a
        ld a,(bc) : inc bc : ld h,a
        pop de : ld (hl),e
        pop de
        jp next
;: ps2
o_ps2:
        ld a,(bc) : inc bc : ld l,a
        ld a,(bc) : inc bc : ld h,a
        pop de : ld (hl),e : inc hl : ld (hl),d
        pop de
        jp next
;: ps4
o_ps4:
        ld a,(bc) : inc bc : ld l,a
        ld a,(bc) : inc bc : ld h,a
        pop de : ld (hl),e : inc hl : ld (hl),d : inc hl
        pop de : ld (hl),e : inc hl : ld (hl),d
        jp next

; ------------------------------------------------------------------- arrays
;: arraylength
o_arraylength: pop hl : pop de
        ld a,h : or l
        jp z,x_npe
        inc hl : inc hl : rst 10h
        jp pushcd
;: aindex
; An index DE that is not there. HL: the high byte of the length.
ai_oob: ld a,(hl) : dec hl : ld l,(hl) : ld h,a
        exx : ld hl,0 : push hl : exx
        push de
        exx : push hl : exx
        push hl
        ld hl,M_INDEX
        jp invoke
; The same, HL is its high half; the array is on the stack.
ai_high: ld (num+2),hl
        pop hl : pop af
        ld a,h : or l
        jp z,x_npe
        inc hl : inc hl : rst 10h
        push hl
        ld hl,(num+2) : ex (sp),hl
        push de
        ld de,0 : push de
        push hl
        ld hl,M_INDEX
        jp invoke
;: baload
o_baload:
        pop de : pop hl         ; the index
        ld a,h : or l
        jp nz,ai_high
        pop hl : pop af         ; the array
        ld a,h : or l
        jp z,x_npe
        inc hl : inc hl
        ld a,e : sub (hl) : inc hl
        ld a,d : sbc a,(hl)
        jp nc,ai_oob
        inc hl
        add hl,de
        ld a,(hl)
        jp pushsb
;: saload
o_saload:
        pop de : pop hl         ; the index
        ld a,h : or l
        jp nz,ai_high
        pop hl : pop af         ; the array
        ld a,h : or l
        jp z,x_npe
        inc hl : inc hl
        ld a,e : sub (hl) : inc hl
        ld a,d : sbc a,(hl)
        jp nc,ai_oob
        inc hl
        add hl,de : add hl,de
        rst 10h
        jp pushsd
;: caload
o_caload:
        pop de : pop hl         ; the index
        ld a,h : or l
        jp nz,ai_high
        pop hl : pop af         ; the array
        ld a,h : or l
        jp z,x_npe
        inc hl : inc hl
        ld a,e : sub (hl) : inc hl
        ld a,d : sbc a,(hl)
        jp nc,ai_oob
        inc hl
        add hl,de : add hl,de
        rst 10h
        jp pushcd
;: iaload
o_iaload:
        pop de : pop hl         ; the index
        ld a,h : or l
        jp nz,ai_high
        pop hl : pop af         ; the array
        ld a,h : or l
        jp z,x_npe
        inc hl : inc hl
        ld a,e : sub (hl) : inc hl
        ld a,d : sbc a,(hl)
        jp nc,ai_oob
        inc hl
        ex de,hl : add hl,hl : add hl,hl : add hl,de
        ld e,(hl) : inc hl : ld d,(hl) : inc hl
        rst 10h
        push hl : push de
        jp next
;: aaload
o_aaload:
        pop de : pop hl         ; the index
        ld a,h : or l
        jp nz,ai_high
        pop hl : pop af         ; the array
        ld a,h : or l
        jp z,x_npe
        inc hl : inc hl
        ld a,e : sub (hl) : inc hl
        ld a,d : sbc a,(hl)
        jp nc,ai_oob
        inc hl
        add hl,de : add hl,de
        ld e,(hl) : inc hl : ld d,(hl)
        ld hl,TAG : push hl
        push de
        jp next
;: bastore
o_bastore: pop hl : ld (dvs),hl : pop hl
        pop de : pop hl         ; the index
        ld a,h : or l
        jp nz,ai_high
        pop hl : pop af         ; the array
        ld a,h : or l
        jp z,x_npe
        inc hl : inc hl
        ld a,e : sub (hl) : inc hl
        ld a,d : sbc a,(hl)
        jp nc,ai_oob
        inc hl
        add hl,de
        ld a,(dvs) : ld (hl),a
        jp next
;: sastore
o_sastore: pop hl : ld (dvs),hl : pop hl
        pop de : pop hl         ; the index
        ld a,h : or l
        jp nz,ai_high
        pop hl : pop af         ; the array
        ld a,h : or l
        jp z,x_npe
        inc hl : inc hl
        ld a,e : sub (hl) : inc hl
        ld a,d : sbc a,(hl)
        jp nc,ai_oob
        inc hl
        add hl,de : add hl,de
        ld de,(dvs)
        ld (hl),e : inc hl : ld (hl),d
        jp next
;: iastore
o_iastore: pop hl : ld (dvs),hl : pop hl : ld (dvs+2),hl
        pop de : pop hl         ; the index
        ld a,h : or l
        jp nz,ai_high
        pop hl : pop af         ; the array
        ld a,h : or l
        jp z,x_npe
        inc hl : inc hl
        ld a,e : sub (hl) : inc hl
        ld a,d : sbc a,(hl)
        jp nc,ai_oob
        inc hl
        ex de,hl : add hl,hl : add hl,hl : add hl,de
        ld de,(dvs)
        ld (hl),e : inc hl : ld (hl),d : inc hl
        ld de,(dvs+2)
        ld (hl),e : inc hl : ld (hl),d
        jp next
;: aastore
o_aastore: pop hl : ld (dvs),hl : pop hl
        pop de : pop hl         ; the index
        ld a,h : or l
        jp nz,ai_high
        pop hl : pop af         ; the array
        ld a,h : or l
        jp z,x_npe
        inc hl : inc hl
        ld a,e : sub (hl) : inc hl
        ld a,d : sbc a,(hl)
        jp nc,ai_oob
        inc hl
        push hl
        add hl,de : add hl,de
        ld (ptr),hl
        pop hl
        ld de,(dvs) : ld a,d : or e ; may it be in there?
        j z,as_1
        dec hl : dec hl : dec hl : dec hl
        rst 10h
        ld a,C_ELEM : rst 28h : rst 10h
        ld (cls),hl
        ex de,hl : rst 10h
        call isa
        j z,as_2
as_1:   ld hl,(ptr)
        ld de,(dvs)
        ld (hl),e : inc hl : ld (hl),d
        jp next
as_2:   ld hl,TAG : push hl
        ld hl,(dvs) : push hl
        ld hl,M_STORE
        jp invoke
;: newarray
; Operand: the class of the array. The number of elements is on the stack.
o_newarray:
        ld a,(bc) : inc bc : ld l,a
        ld a,(bc) : inc bc : ld h,a
        ld (cls),hl
        ld (ip),bc
        pop hl : pop de
        push de : push hl
        bit 7,d
        j nz,na_neg
        ld (vsp),sp
        ld a,d : or e
        jp nz,oom
        call arrsize
        call alloc
        ld de,(cls)
        ld (hl),e : inc hl : ld (hl),d : inc hl
        pop de
        ld (hl),e : inc hl : ld (hl),d
        dec hl : dec hl : dec hl
        pop de
        ld de,TAG : push de
        push hl
        jp jnext
na_neg: ld hl,M_NEG
        jp invoke
;: arrsize
; HL: elements of an array of class cls. HL = bytes for alloc.
arrsize: ex de,hl
        ld hl,(cls) : ld a,C_KIND : rst 28h
        ld a,(hl)
        ex de,hl
        cp K_BYTE
        j z,az_1
        add hl,hl
        jp c,oom
        cp K_INT
        j nz,az_1
        add hl,hl
        jp c,oom
az_1:   ld de,4 : add hl,de
        ret nc
        jp oom
;: new
o_new:
        ld a,(bc) : inc bc : ld l,a
        ld a,(bc) : inc bc : ld h,a
        ld (cls),hl
        ld (ip),bc
        inc hl : inc hl : rst 10h
        ld (vsp),sp
        call alloc
        ld de,(cls)
        ld (hl),e : inc hl : ld (hl),d
        dec hl
        ld de,TAG : push de
        push hl
        jp jnext

; ------------------------------------------------------------------- memory
;: alloc
; HL = a new object of HL bytes, all 0. vsp: the stack of the Java machine.
alloc:  ld de,5 : add hl,de     ; its size with it, a multiple of 4
        j c,oom
        ld a,l : and 0FCh : ld l,a
        ld (size),hl
        call find
al_first: j nc,al_9             ; (the tests make it collect here)
        ld hl,RESERVE : ld (room),hl
        call bump
        j nc,al_9
al_gc:  ld hl,(cls) : push hl
        call gc
        pop hl : ld (cls),hl
        call find
        j nc,al_9
        ld hl,0 : ld (room),hl
        call bump
        j nc,al_9
oom:    ld sp,(vsp)
        ld bc,(ip)
        ld hl,OBJ_OOM
        jp throw
al_9:   ld c,(hl) : inc hl : ld b,(hl) ; HL: the block
        dec hl
        set 0,(hl)
        inc hl : inc hl
        push hl
        ld (hl),0
        ld e,l : ld d,h : inc de
        dec bc : dec bc : dec bc
        ldir
        pop hl
        ret

; A free block that is large enough: HL, or C = 1.
find:   ld hl,free-2
fn_1:   ld (prev),hl
        inc hl : inc hl : rst 10h
        ld a,h : or l
        scf
        ret z
        ld c,l : ld b,h
        rst 10h
        ld de,(size)
        or a : sbc hl,de
        j z,fn_5
        j nc,fn_3
        ld l,c : ld h,b
        j fn_1
fn_3:   ld a,l : ld (bc),a : inc bc ; the end of it, the rest stays
        ld a,h : ld (bc),a : dec bc
        add hl,bc
        ld (hl),e : inc hl : ld (hl),d
        dec hl
        or a
        ret
fn_5:   ld l,c : ld h,b
        inc hl : inc hl
        ld e,(hl) : inc hl : ld d,(hl)
        ld hl,(prev) : inc hl : inc hl
        ld (hl),e : inc hl : ld (hl),d
        ld l,c : ld h,b
        or a
        ret

; Makes the heap larger, if there is room: HL the block, or C = 1.
bump:   ld hl,(size)
        ld a,h : ld l,h : ld h,0 ; size / 32, and a bit
        add hl,hl : add hl,hl : add hl,hl
        ld de,10 : add hl,de
        ld de,(size) : add hl,de
        ret c
        ld de,(room) : add hl,de
        ret c
        ld de,(top) : add hl,de
        ret c
        ex de,hl
        ld hl,(vsp) : or a : sbc hl,de
        ret c
        ld hl,(hp) : ld de,(size)
        push hl
        ld (hl),e : inc hl : ld (hl),d : dec hl
        add hl,de : ld (hp),hl
        call settop
        pop hl
        or a
        ret
settop: ld hl,(hp) : ld de,HEAP
        or a : sbc hl,de
        call by32
        ld de,(hp) : add hl,de
        ld de,GAP : add hl,de
        ld (top),hl
        ret
by32:   xor a                   ; HL = HL / 32
        add hl,hl : rla
        add hl,hl : rla
        add hl,hl : rla
        ld l,h : ld h,a
        ret

;: gc
; Finds what is in use, from the stack and the static fields; the rest is free.
; Above the heap, for now: a map with a bit for every four bytes of the heap, 1
; where a block in use begins, and then the objects that are to be looked at.
gc:     ld hl,(hp) : ld de,HEAP ; clear the map
        or a : sbc hl,de
        call by32
        ld c,l : ld b,h
        ld hl,(hp)
        ld (hl),0
        ld e,l : ld d,h : inc de
        ld a,b : or c
        j z,gc_1
        ldir
gc_1:   ld (bits),de : ld (msp),de
        ld hl,HEAP
gc_2:   ld de,(hp) : rst 20h
        j z,gc_4
        ld (cur),hl
        bit 0,(hl)              ; in use
        j z,gc_3
        inc hl : inc hl
        call where
        or (hl) : ld (hl),a
gc_3:   call after
        j gc_2
gc_4:   ld hl,-120 : add hl,sp : ld (mlim),hl
        xor a : ld (gover),a
        ld hl,(vsp)             ; the stack
gc_5:   ld de,STACK : rst 20h
        j nc,gc_7
        ld e,(hl) : inc hl : ld d,(hl) : inc hl
        ld a,(hl) : inc hl
        cp TAG&255
        j nz,gc_6
        ld a,(hl) : cp TAG/256
        j nz,gc_6
        push hl
        ex de,hl
        call maybe
        call drain
        pop hl
gc_6:   inc hl
        j gc_5
gc_7:   ld hl,STATICS           ; the static fields
gc_8:   ld de,STATEND : rst 20h
        j z,gc_9
        push hl
        rst 10h
        call mark
        call drain
        pop hl
        inc hl : inc hl
        j gc_8
gc_9:   ld a,(gover) : or a     ; it did not all fit there
        j z,gc_13
        xor a : ld (gover),a
        ld hl,HEAP
gc_10:  ld de,(hp) : rst 20h
        j z,gc_9
        ld (cur),hl
        ld a,(hl) : and 3 : cp 3 ; marked: look at it again
        j nz,gc_11
        inc hl : inc hl
        call scan
        call drain
gc_11:  call after
        j gc_10
; Bit 0 stays where bit 1 is. Free blocks next to each other become one.
gc_13:  ld hl,free-2 : ld (prev),hl
        ld hl,0 : ld (fr),hl
        ld hl,HEAP
gc_14:  ld de,(hp) : rst 20h
        j z,gc_18
        ld (cur),hl
        ld c,(hl) : inc hl : ld b,(hl) : dec hl
        bit 1,c
        j z,gc_15
        res 1,(hl)
        ld de,0 : ld (fr),de
        j gc_17
gc_15:  res 0,c
        ld de,(fr)
        ld a,d : or e
        j z,gc_16
        ex de,hl                ; the block before it is free too
        ld a,(hl) : add a,c : ld (hl),a
        inc hl
        ld a,(hl) : adc a,b : ld (hl),a
        j gc_17
gc_16:  ld (fr),hl
        ld (hl),c
        ex de,hl
        ld hl,(prev) : inc hl : inc hl
        ld (hl),e : inc hl : ld (hl),d
        ld (prev),de
gc_17:  ld a,c : and 0FCh : ld c,a
        ld hl,(cur) : add hl,bc
        j gc_14
gc_18:  ld hl,(prev) : inc hl : inc hl
        ld (hl),0 : inc hl : ld (hl),0
        ld de,(fr)              ; free at the end: the heap gets smaller
        ld a,d : or e
        jp z,settop
        ld (hp),de
        ld hl,free-2
gc_20:  inc hl : inc hl
        ld c,l : ld b,h
        rst 10h
        rst 20h
        j nz,gc_20
        xor a : ld (bc),a : inc bc : ld (bc),a
        jp settop
after:  ld hl,(cur)             ; the block after cur
        ld a,(hl) : and 0FCh : ld e,a
        inc hl : ld d,(hl) : dec hl
        add hl,de
        ret

; Where the bit is for the object at HL: HL, and A.
where:  ld de,-(HEAP+2) : add hl,de
        ld a,l : rrca : rrca : and 7
        ld e,a
        call by32
        push de
        ld de,(hp) : add hl,de
        pop de
        ld a,e
        ld de,powers
        add a,e : ld e,a
        j nc,wh_1
        inc d
wh_1:   ld a,(de)
        ret
powers: db 1, 2, 4, 8, 16, 32, 64, 128

; HL comes from the stack: mark it if it is an object.
maybe:  ld de,HEAP+2 : rst 20h
        ret c
        ld a,l : sub (HEAP+2)&255 : and 3
        ret nz
        ld de,(hp) : rst 20h
        ret nc
        push hl
        call where
        and (hl)
        pop hl
        ret z

; Marks the object at HL, and remembers to look at it.
mark:   ld de,HEAP : rst 20h
        ret c                   ; null, or in the program
        dec hl : dec hl
        bit 1,(hl)
        ret nz
        set 1,(hl)
        inc hl : inc hl
        push hl
        ld hl,(msp) : ld de,(mlim) : rst 20h
        pop de
        j nc,mk_1
        ld (hl),e : inc hl : ld (hl),d : inc hl
        ld (msp),hl
        ret
mk_1:   ld a,1 : ld (gover),a
        ret

drain:  ld hl,(msp) : ld de,(bits) : rst 20h
        ret z
        dec hl : ld d,(hl) : dec hl : ld e,(hl)
        ld (msp),hl
        ex de,hl
        call scan
        j drain

; Marks what the object at HL refers to.
scan:   ld e,l : ld d,h
        rst 10h
        push hl
        ld a,C_KIND : rst 28h : ld a,(hl)
        pop hl
        or a
        j nz,sc_3
        ld a,C_REFS : rst 28h : rst 10h
        ld a,h : or l
        ret z
sc_1:   ld a,(hl) : or a
        ret z
        inc hl
        push hl : push de
        ex de,hl
        rst 28h : rst 10h
        call mark
        pop de : pop hl
        j sc_1
sc_3:   cp K_REF
        ret nz
        ex de,hl
        inc hl : inc hl
        ld c,(hl) : inc hl : ld b,(hl) : inc hl
sc_4:   ld a,b : or c
        ret z
        dec bc
        push hl
        rst 10h
        call mark
        pop hl
        inc hl : inc hl
        j sc_4

; ------------------------------------------------------------ native methods
;: n_write
; static void write(byte[] b, int offset, int count)
n_write: ld (ip),bc
        pop bc : pop de
        pop hl : pop de
        pop de : inc sp : inc sp
        add hl,de
        inc hl : inc hl : inc hl : inc hl
nw_1:   ld a,b : or c
        j z,nw_9
        dec bc
        ld a,(hl) : inc hl
        call putc
        j nw_1
nw_9:   ld bc,(ip)
        ld a,(INTFLG) : or a
        jp z,next
        jp dobreak

;: n_copy
; static void copy(Object from, int, Object to, int, int count): bytes or
; elements of arrays of the same kind; the method that calls it has checked.
n_copy: ld (ip),bc
        pop hl : ld (cnt),hl : pop hl
        pop hl : ld (dst),hl : pop hl
        pop hl : ld (cur),hl
        ld e,l : ld d,h
        pop hl
        pop hl : ld (src),hl : pop hl
        ex de,hl
        rst 10h : ld a,C_KIND : rst 28h : ld a,(hl)
        cp K_BYTE
        j z,ac_1
        call ac_dbl
        cp K_INT
        call z,ac_dbl
ac_1:   ld de,(cur) : ld hl,(dst) : add hl,de
        ld de,4 : add hl,de
        ex de,hl
        ld hl,(src)
        pop bc : inc sp : inc sp
        add hl,bc
        inc hl : inc hl : inc hl : inc hl
        ld bc,(cnt)
        ld a,b : or c
        jp z,jnext
        rst 20h
        j c,ac_5
        ldir                    ; from the first
        jp jnext
ac_5:   add hl,bc : dec hl      ; from the last
        ex de,hl
        add hl,bc : dec hl
        ex de,hl
        lddr
        jp jnext
ac_dbl: ld hl,(src) : add hl,hl : ld (src),hl
        ld hl,(dst) : add hl,hl : ld (dst),hl
        ld hl,(cnt) : add hl,hl : ld (cnt),hl
        ret

;: n_kind
; static int kind(Object o): K_, 0 for an object that is not an array
n_kind: pop hl : pop de
        rst 10h
        ld a,C_KIND : rst 28h : ld a,(hl)
        jp pushsb
;: n_name
; static String name(Object o): the name of its class
n_name: pop hl : pop de
        rst 10h
        ld a,C_NAME : rst 28h : rst 10h
        ld de,TAG : push de
        push hl
        jp next
;: n_address
; static int address(Object o)
n_address: pop hl : pop de
        jp pushcd
;: n_free
; static int free(): bytes of memory that are free
n_free: ld (ip),bc
        ld (vsp),sp
        call gc
        ld hl,(vsp) : ld de,(top) : or a : sbc hl,de
        j nc,nf_1
        ld hl,0
nf_1:   ex de,hl
        ld hl,(free)
nf_2:   ld a,h : or l
        j z,nf_3
        ld a,(hl) : add a,e : ld e,a : inc hl
        ld a,(hl) : adc a,d : ld d,a : inc hl
        rst 10h
        j nf_2
nf_3:   ex de,hl
        ld bc,(ip)
        jp pushcd
;: n_exit
n_exit: ld sp,STACK
        jp jhalt
;: n_clone
; static Object clone(Object array)
n_clone: ld (ip),bc
        pop hl : push hl
        ld e,(hl) : inc hl : ld d,(hl) : inc hl
        ld (cls),de
        rst 10h
        ld (vsp),sp
        call arrsize
        ld (cnt),hl
        call alloc
        pop de : push hl
        ex de,hl
        ld bc,(cnt)
        ldir
        jp jnext
;: n_digits
; static int digits(int n, byte[] b): the text of n at the end of b, from the
; place that it returns.
n_digits: ld (ip),bc
        pop hl : pop de
        ld (dst),hl
        inc hl : inc hl
        ld a,(hl) : inc hl : ld h,(hl) : ld l,a
        ld (ptr),hl             ; how many, still
        pop hl : pop de         ; the number: DE, HL
        ld a,d : ld (sign),a
        bit 7,d
        j z,nd_1
        xor a : sub l : ld l,a
        ld a,0 : sbc a,h : ld h,a
        ld a,0 : sbc a,e : ld e,a
        ld a,0 : sbc a,d : ld d,a
nd_1:   ld a,d : or e           ; divide by 10: A is left
        ld b,32
        j nz,nd_2
        ex de,hl                ; 16 bits are enough
        ld b,16
        ld h,d : ld l,e
        xor a
nd_5:   add hl,hl : rla
        cp 10
        j c,nd_6
        sub 10 : inc l
nd_6:   djnz nd_5
        ld de,0
        j nd_7
nd_2:   xor a
nd_3:   add hl,hl : rl e : rl d : rla
        cp 10
        j c,nd_4
        sub 10 : inc l
nd_4:   djnz nd_3
nd_7:   call digit
        ld a,h : or l : or d : or e
        j nz,nd_1
        ld a,(sign) : rla
        ld a,'-'-'0'
        call c,digit
        ld hl,(ptr)
        ld bc,(ip)
        jp pushcd
digit:  push hl : push de
        ld hl,(ptr) : dec hl : ld (ptr),hl
        ld de,(dst) : add hl,de
        ld de,4 : add hl,de
        add a,'0' : ld (hl),a
        pop de : pop hl
        ret

; ------------------------------------------------------ the class msx.MSX
;: n_key
; static native int key(): 0 if there is none
n_key:  ld (ip),bc
        ld a,(INTFLG) : cp 3
        jp z,jbreak
        call CHSNS
        ld a,0
        call nz,CHGET
        ld bc,(ip)
        ld l,a : ld h,0
        jp pushcd
;: n_waitKey
n_waitKey: ld (ip),bc
        call CHGET
        ld bc,(ip)
        ld l,a
        ld a,(INTFLG) : cp 3
        jp z,jbreak
        ld h,0
        jp pushcd
;: n_stick
n_stick: pop hl : pop de
        ld a,l
        push bc
        call GTSTCK
        pop bc
        ld l,a : ld h,0
        jp pushcd
;: n_trig
n_trig: pop hl : pop de
        ld a,l
        push bc
        call GTTRIG
        pop bc
        and 1
        ld l,a : ld h,0
        jp pushcd
;: n_input
; static native int input(byte[] b): what is typed, how much of it there is
n_input: ld (ip),bc
        call readline
        jp c,jbreak
        pop de : inc sp : inc sp ; the array
        inc de : inc de : inc de : inc de
        ld b,255
        ld c,0
nl_1:   ld a,(hl) : or a
        j z,nl_2
        ld (de),a
        inc hl : inc de : inc c
        djnz nl_1
nl_2:   ld l,c : ld h,0
        ld bc,(ip)
        jp pushcd
;: n_peek
n_peek: pop hl : pop de
        ld l,(hl) : ld h,0
        jp pushcd
;: n_poke
n_poke: pop de : pop hl
        pop hl : pop af
        ld (hl),e
        jp next
;: n_vpeek
n_vpeek: pop hl : pop de
        push bc
        call NRDVRM
        pop bc
        ld l,a : ld h,0
        jp pushcd
;: n_vpoke
n_vpoke: pop de : pop hl
        pop hl : pop af
        ld a,e
        push bc
        call NWRVRM
        pop bc
        jp next
;: n_in
n_in:   pop hl : pop de
        ld e,c : ld d,b
        ld c,l : ld b,h
        in a,(c)
        ld c,e : ld b,d
        ld l,a : ld h,0
        jp pushcd
;: n_out
n_out:  pop de : pop hl
        pop hl : pop af
        push bc
        ld c,l : ld b,h
        out (c),e
        pop bc
        jp next
;: n_mode
; static native void mode(int mode)
n_mode: pop hl : pop de
        ld a,l
        push bc : push ix
        or a
        push af
        call z,screen0
        pop af
        call nz,CHGMOD
        pop ix : pop bc
        jp next
;: n_color
; static native void color(int text, int back, int border)
n_color: pop hl : pop de : ld a,l : ld (BDRCLR),a
        pop hl : pop de : ld a,l : ld (BAKCLR),a
        pop hl : pop de : ld a,l : ld (FORCLR),a
        push bc : push ix
        ld a,(SCRMOD)
        call CHGCLR
        pop ix : pop bc
        jp next
;: n_cursor
; static native void cursor(int x, int y)
n_cursor: pop de : pop hl
        pop hl : pop af
        ld a,(SCRMOD) : cp 2
        j c,cu_1
        ld (GRPACX),hl          ; on a picture: dots
        ld (GRPACY),de
        jp next
cu_1:   ld h,l : ld l,e
        inc h : inc l
        push bc
        call POSIT
        pop bc
        jp next
;: n_tone
; static native void tone(int channel, int hz, int volume)
n_tone: ld (ip),bc
        pop bc : pop de
        pop de : pop hl
        pop hl : pop af
        ld a,l
        call tone
        jp jnext
;: n_plot
; static native void plot(int x, int y, int colour)
n_plot: ld (ip),bc
        pop hl : pop de : ld a,l : ld (vc+12),a
        pop hl : pop de : ld (vc+6),hl
        pop hl : pop de : ld (vc+4),hl
        call drawdot
        jp jnext
;: n_line
; static native void line(int x1, int y1, int x2, int y2, int colour)
n_line: call corners
        call drawline
        jp jnext
;: n_box
n_box:  call corners
        call drawbox
        jp jnext
;: corners
corners: ld (ip),bc
        pop bc
        pop hl : pop de : ld a,l : ld (vc+12),a
        pop hl : pop de : ld (vc+10),hl
        pop hl : pop de : ld (vc+8),hl
        pop hl : pop de : ld (vc+6),hl
        pop hl : pop de : ld (vc+4),hl
        push bc
        ret
;: n_ticks
n_ticks: ld hl,(JIFFY)
        jp pushcd
;: n_pause
; static native void pause(int ticks): 50 in a second
n_pause: pop hl : pop de
        bit 7,d
        jp nz,next
pa_1:   ld a,h : or l : or d : or e
        jp z,next
        ld a,h : or l
        dec hl
        j nz,pa_2
        dec de
pa_2:   push de
        ld de,(JIFFY)
pa_3:   ld a,(JIFFY) : cp e
        j z,pa_3
        pop de
        ld a,(INTFLG) : cp 3
        jp z,jbreak
        j pa_1
