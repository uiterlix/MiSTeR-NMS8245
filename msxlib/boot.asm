; The cartridge, shared by the languages. The 32 KB of the ROM are copied to RAM
; and run there, with all four pages RAM: the first 16 KB of the ROM (4000h)
; become 0000h, the others (8000h) 4000h. The MSX's own ROM comes back in page 0
; for every call to it, and for interrupts.
;
; The RAM is that of the mapper which BASIC does not use: segments 4, 5 and 6.
; What is in C000h-D9FFh waits in segment 7. So BASIC, and the program that was
; in it, are still there after exit.
;
; The program defines main, and cmdname: what CALL has to be followed by.

PAGE3   equ 0C000h      ; page 3: this file's routines, variables, buffers
P3END   equ 0DA00h
P3SIZE  equ P3END-PAGE3
STACK   equ 0C000h      ; the stack goes down from here

HIMEM   equ 0FC4Ah      ; BASIC: end of its memory
EXPTBL  equ 0FCC1h
SLTTBL  equ 0FCC5h
INTFLG  equ 0FC9Bh      ; 3: CTRL+STOP has been pressed, 4: STOP
SCRMOD  equ 0FCAFh
LINL40  equ 0F3AEh
LINLEN  equ 0F3B0h
CNSDFG  equ 0F3DEh
CSRY    equ 0F3DCh
FORCLR  equ 0F3E9h
BAKCLR  equ 0F3EAh
BDRCLR  equ 0F3EBh
GRPACX  equ 0FCB7h
GRPACY  equ 0FCB9h
JIFFY   equ 0FC9Eh
CLIKSW  equ 0F3DBh
BUF     equ 0F55Eh
PROCNM  equ 0FD89h
H_STKE  equ 0FEDAh
H_ERRO  equ 0FFB1h
H_PHYD  equ 0FFA7h
BDOS    equ 0F37Dh
DISKVE  equ 0F323h

        org 4000h
        db "AB"
        dw init, statement, 0, 0, 0, 0, 0
; The restart instructions: short calls for what is done most. At 0010h later.
; rst 10h: HL = the word at HL
        ld a,(hl) : inc hl : ld h,(hl) : ld l,a : ret
        ds 3
; rst 18h: A, HL = the value at HL: a tag and a word
        ld a,(hl) : inc hl : ld e,(hl) : inc hl : ld d,(hl) : ex de,hl : ret
        ds 1
; rst 20h: compares HL with DE
        or a : sbc hl,de : add hl,de : ret
        ds 3
; rst 28h: HL = HL + A
        add a,l : ld l,a : ret nc : inc h : ret
        ds 3
; rst 30h: free
        ret
        ds 7
        ds 3                    ; 0038h: interrupts, see load2

; At power-up: disks do not work yet, so start when BASIC is about to.
init:   call cartslot
        ld hl,H_STKE
        ld (hl),0F7h : inc hl : ld (hl),a : inc hl
        ld (hl),start & 255 : inc hl : ld (hl),start/256 : inc hl
        ld (hl),0C9h
        ret
start:  ld a,0C9h               ; only once
        ld (H_STKE),a
        push hl : push de : push bc ; BASIC needs them
        call go
        pop bc : pop de : pop hl
        ret

; CALL PYTHON and so on
statement: push hl
        ld hl,PROCNM : ld de,cmdname+4000h
st_1:   ld a,(de) : cp (hl)
        jr nz,st_2
        inc hl : inc de : or a
        jr nz,st_1
        call go
        pop hl : or a : ret
st_2:   pop hl : scf : ret

cartslot: in a,(0A8h)           ; A = the slot of page 1: this ROM
        rrca : rrca : and 3
        ld c,a : ld b,0
        ld hl,EXPTBL : add hl,bc
        ld a,(hl) : and 80h : or c : ld c,a
        inc hl : inc hl : inc hl : inc hl
        ld a,(hl) : and 0Ch : or c
        ret

go:     ld hl,(HIMEM) : ld de,P3END
        or a : sbc hl,de
        jr c,go_no
        di                      ; is there a segment 7?
        ld hl,8000h
        ld a,3 : out (0FEh),a : ld b,(hl) : ld (hl),0AAh
        ld a,7 : out (0FEh),a : ld (hl),55h
        ld a,3 : out (0FEh),a : ld a,(hl) : ld (hl),b
        ld b,a
        ld a,1 : out (0FEh),a
        ld a,b : cp 0AAh
        jr nz,go_no
        ld (BUF),sp
        ld a,7 : out (0FEh),a
        ld hl,PAGE3 : ld de,8000h : ld bc,P3SIZE
        ldir
        call cartslot
        ld hl,p3img+4000h : ld de,PAGE3 : ld bc,p3size
        ldir
        ld hl,(BUF) : ld (svsp),hl
        jp load2
go_no:  ei
        ld hl,go_text
go_1:   ld a,(hl) : or a : ret z
        call 00A2h
        inc hl
        jr go_1
go_text: db "128 KB RAM needed",13,10,0

        org $-4000h
p3img:                          ; what goes to page 3
        org PAGE3
load2:  ld sp,P3END             ; A = this ROM's slot
        ld c,a
        ld a,(0FFFFh) : cpl : ld (svff),a
        in a,(0A8h) : ld (sva8),a
        push bc
        ld a,4 : out (0FEh),a
        ld hl,4000h : ld de,8000h : ld b,h : ld c,l
        ldir
        pop bc : ld a,c
        ld h,80h : call 0024h   ; the ROM's second half
        di
        in a,(0A8h) : rlca : rlca : and 3 : ld c,a
        ld a,(0FFFFh) : cpl : and 0C0h : rrca : rrca : rrca : rrca
        or c : ld e,a           ; the RAM is where page 3 is
        ld b,0 : ld hl,EXPTBL : add hl,bc
        ld a,(hl) : and 80h
        jr z,ld_1
        or e : ld c,a
ld_1:   ld a,c
        push af
        ld h,40h : call 0024h
        di
        ld a,5 : out (0FDh),a
        ld hl,8000h : ld de,4000h : ld bc,4000h
        ldir
        pop af
        ld h,80h : call 0024h
        di
        ld a,6 : out (0FEh),a
        in a,(0A8h) : ld b,a
        and 0F0h : ld (a8math),a
        ld a,b : and 0FCh : ld (a8bios),a
        ld a,b : and 0C0h : rlca : rlca : ld c,a
        ld a,b : and 0FCh : or c : ld (a8run),a
        ld a,(0FFFFh) : cpl : ld b,a
        and 0C0h : rlca : rlca : ld c,a
        ld a,b : and 0FCh : or c
        ld (ffrun),a : call setsec
        ld hl,(DISKVE) : ld (svdsk),hl
        ld a,(a8run) : out (0A8h),a
        ld a,4 : out (0FCh),a
        ld hl,H_ERRO : ld de,hksave : ld bc,3
        ldir
        ld a,0C3h : ld (0038h),a
        ld hl,isr : ld (0039h),hl
        ld sp,STACK
        ei
        jp main

; The secondary slots of page 3's slot are A. The ROM believes what is in SLTTBL.
setsec: ld (0FFFFh),a
        ld l,a
        in a,(0A8h) : rlca : rlca : and 3
        ld e,a : ld d,0
        ld a,l
        ld hl,SLTTBL : add hl,de
        ld (hl),a
        ret

; Back to BASIC. The last part runs in BUF, for page 3 goes too.
leave:  ld a,(SCRMOD) : cp 2
        call nc,INITXT          ; SCREEN 0
        di
        ld hl,(svdsk) : ld (DISKVE),hl
        ld hl,(svsp) : ld (lv_sp+1),hl
        ld a,(sva8) : ld (lv_a8+1),a
        ld a,(svff) : ld (lv_ff+1),a
        call setsec
        ld a,(ffrun) : ld (0FFFFh),a
        ld hl,lv_go : ld de,BUF : ld bc,lv_end-lv_go
        ldir
        jp BUF
lv_go:  ld sp,BUF+250
        ld a,7 : out (0FEh),a
        ld hl,8000h : ld de,PAGE3 : ld bc,P3SIZE
        ldir
        ld a,1 : out (0FEh),a
        inc a : out (0FDh),a
        inc a : out (0FCh),a
lv_ff:  ld a,0 : ld (0FFFFh),a
lv_a8:  ld a,0 : out (0A8h),a
lv_sp:  ld sp,0
        ei
        ret
lv_end:

; The MSX's ROM and the disk's have other things in pages 1 and 2 at times, where
; the stack may be. So they get one in page 3.
isr:    push af                 ; an interrupt while page 0 is RAM
        ld (isrsp),sp
        ld sp,romstk
        ld a,(a8bios) : out (0A8h),a
        call 0038h
        di
        ld a,(a8run) : out (0A8h),a
        ld sp,(isrsp)
        pop af
        ei
        ret

; Calls routine IX of the MSX's ROM.
bios:   di
        ld (romsp),sp
        ld sp,romstk
        push af
        ld a,(a8bios) : out (0A8h),a
        pop af
        ei
        call jpix
        di
        push af
        ld a,(a8run) : out (0A8h),a
        pop af
        ld sp,(romsp)
        ei
        ret
jpix:   push ix
        ret
jphl:   jp (hl)
CHPUT:  push ix : ld ix,00A2h : call bios : pop ix : ret
CHGET:  push ix : ld ix,009Fh : call bios : pop ix : ret
CHSNS:  push ix : ld ix,009Ch : call bios : pop ix : ret
ERAFNK: push ix : ld ix,00CCh : call bios : pop ix : ret
KILBUF: push ix : ld ix,0156h : call bios : pop ix : ret
INLIN:  push ix : ld ix,00B1h : call bios : pop ix : ret
CHGMOD: push ix : ld ix,005Fh : call bios : pop ix : ret
CHGCLR: push ix : ld ix,0062h : call bios : pop ix : ret
WRTPSG: push ix : ld ix,0093h : call bios : pop ix : ret
RDPSG:  push ix : ld ix,0096h : call bios : pop ix : ret
GTSTCK: push ix : ld ix,00D5h : call bios : pop ix : ret
GTTRIG: push ix : ld ix,00D8h : call bios : pop ix : ret
NRDVRM: push ix : ld ix,0174h : call bios : pop ix : ret
NWRVRM: push ix : ld ix,0177h : call bios : pop ix : ret
GRPPRT: push ix : ld ix,008Dh : call bios : pop ix : ret
CLS:    push ix : ld ix,00C3h : xor a : call bios : pop ix : ret
POSIT:  push ix : ld ix,00C6h : call bios : pop ix : ret
INITXT: push ix : ld ix,006Ch : call bios : pop ix : ret

; Routine IX of the calculating part, in page 0, with BASIC in page 1: that is
; where it goes when the answer is too big, or there is none. C = 1: that was so,
; and A is BASIC's number for the error.
math:   di
        ld (romsp),sp
        ld sp,romstk
        push af
        push hl
        ld a,0C3h : ld (H_ERRO),a
        ld hl,mt_err : ld (H_ERRO+1),hl
        pop hl
        ld a,(a8math) : out (0A8h),a
        pop af
        ei
        call jpix
        or a
        jr mt_1
mt_err: ld sp,romstk
        ld a,e
        scf
mt_1:   push af
        di
        ld a,(a8run) : out (0A8h),a
        push hl
        ld hl,(hksave) : ld (H_ERRO),hl
        ld a,(hksave+2) : ld (H_ERRO+2),a
        pop hl
        pop af
        ld sp,(romsp)
        ei
        ret

; Disk function C. C = 1: something is wrong with the disk.
bdos:   ld a,(H_PHYD) : cp 0C9h
        scf
        ret z                   ; no disk drive
        ld (dskve),hl
        ld hl,dskptr : ld (DISKVE),hl
        ld hl,(dskve)
        di
        ld (romsp),sp
        ld sp,romstk
        ld a,(a8bios) : out (0A8h),a
        ei
        call BDOS
        or a
        jr bd_1
bd_err: ld sp,romstk
        scf
bd_1:   push af
        di
        ld a,(a8run) : out (0A8h),a
        ld a,(ffrun) : ld (0FFFFh),a
        ld a,(a8run) : out (0A8h),a
        pop af
        ld sp,(romsp)
        ei
        ret
dskptr: dw bd_err
p3end:
        varorg p3end
p3size  equ p3end-PAGE3
        var svsp, 2
        var sva8, 1
        var svff, 1
        var svdsk, 2
        var a8run, 1
        var ffrun, 1
        var a8bios, 1
        var a8math, 1
        var isrsp, 2
        var romsp, 2
        var romroom, 400
        var romstk, 0
        var dskve, 2
        var hksave, 3
        org p3img+p3size
