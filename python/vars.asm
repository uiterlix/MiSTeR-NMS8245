; Variables, in page 3 behind those of msxlib.
        var vars, 0
        var ip, 2           ; next bytecode; BC while instructions run
        var fp, 2           ; the function that runs, on the stack
        var code, 2         ; its code object
        var hp, 2           ; end of the heap
        var vsp, 2          ; stack pointer, while a routine uses the stack too
        var globals, 2      ; first cell
        var open, 2         ; variables on the stack that functions use: function.asm
        var handler, 2      ; the last try on the stack, or 0
        var callee, 2       ; the function on the stack that is called
        var argc, 1
        var mcall, 1        ; 1: it is called as a method
        var keyv, 3         ; a value; this and the next ones gc knows about, for
        var r1, 3           ; who needs them
        var r2, 3
NTEMPS  equ 3
        var tmp, 2
        var tmp2, 2
        var tmp3, 2
        var sptr, 2         ; a text, and its length
        var slen, 2
        var asize, 2        ; alloc
        var akind, 1
        var neg, 1
        var digit, 1
        var nbuf, 8
        var fn, 2
        var bp, 2           ; text.asm: where the text goes, if screen is 0
        var screen, 1
        var bsp, 2
        var blim, 2
        var bldr, 2
        var retry, 1
        var tslot, 2
        var pa, 2           ; compare.asm: the two values
        var pb, 2
        var eqm, 1          ; 1: only whether they are equal
        var want, 2
        var oslot, 2        ; where the object and the value are
        var vslot, 2
        var kslot, 2
        var jslot, 2
        var need, 2
        var left, 2
        var ent, 2
        var argi, 1
        var rfrom, 2        ; string.asm: a piece, and how long the whole is
        var rnum, 2
        var rlen, 2
        var nptr, 2
        var psep, 2         ; print
        var pend, 2
        var pnow, 1
        var fnum, 1
        var falign, 1
        var fzero, 1
        var fwidth, 1
        var fprec, 1
        var ftype, 1
        var limit, 2
        var capn, 1
        var capi, 1
        var msgp, 2         ; error.asm
        var erout, 2
        var etyp, 2
        var ltgt, 2
        var qchar, 1
        var na, 1           ; big.asm: two numbers: length, sign, address
        var sa, 1
        var xa, 2
        var nb, 1
        var sb, 1
        var xb, 2
        var bufa, 2
        var bufb, 2
        var nr, 1           ; and the answer
        var sr, 1
        var ro, 2
        var bmod, 1
        var sfrom, 2        ; array.asm: a slice
        var sto, 2
        var sstep, 2
        var gmode, 1        ; gc: 0 mark, 1 update
        var gover, 1
        var msp, 2
        var mlim, 2
        var gend, 2
        var gto, 2
        var iprel, 2
        var kwbuf, 100      ; names and values of a call
        var kwend, 2
        var ftxt, 40        ; float.asm
        var fx, 8
        var fy, 8
        var haveln, 1
        var running, 1
        var comp, 1         ; compiling: do not collect garbage
        var textlen, 2      ; what is typed
        var lastlen, 1
        var compnd, 1       ; there is an if, a loop or the like in it
        var cp0, 2          ; the bytecode: its start, where it goes, its end
        var cp1, 2
        var cend, 2
        var tp, 2           ; lexer: next character
        var tok, 1          ; what kind of piece this is
        var tstart, 2       ; where it starts
        var tlen, 1         ; of a name
        var tval, 2         ; number
        var tprec, 1        ; operator: see optable
        var topc, 1         ; right behind tprec
        var paren, 1        ; brackets open after this piece, and before it
        var paren0, 1
        var pbase, 1        ; brackets around the targets that are looked at
        var ind, 1          ; spaces before the line
        var curind, 1       ; and before the lines of this block
        var lvk, 1          ; what the last expression was: 0 a value, 1 a local
        var lva, 2          ; variable, 2 a global one, 3 one of a function
                            ; around it, 5 x[y]; not fetched yet
        var infn, 1         ; in a function
        var nloc, 1         ; next free slot
        var ctop, 2         ; end of the local variables' names
        var inloop, 1
        var brk, 2          ; jumps to the end of the loop, linked
        var cnt, 2          ; and to its next turn
        var lnl, 1          ; nloc at the start of the body
        var fctx, 2         ; the try with a finally that this is in: see tryfin
        var lvl, 1
        var ldesc, 1
        var lcur, 2
        var lev, 2
        var csp, 2          ; stack when it started
        var hp0, 2          ; heap and globals then
        var glob0, 2
        var target, 2
        var lent, 2         ; the variable that was found or made last
        var exslot, 1       ; slot of the exception that is dealt with, or 0
        var eqpos, 2        ; the last = of a statement, how many, and which operator
        var eqcnt, 1
        var eqop, 1
        var lamb, 1
        var sind, 1
        var skb, 1          ; skipexpr
        var skif, 1
        var ndef, 1
        var fterm, 1
        var ckind, 1        ; comprehension: 0 list, 1 dictionary
        var celem, 2        ; where its element is, and what it goes through
        var cpar, 1
        var citer, 2
        var cipar, 1
        var clst, 1         ; slot of the answer
        var cfirst, 1
        var forpos, 2
        var fstart, 2       ; f'...'
        var fend, 2
        var varend, 1
; Tables of the compiler. The names of variables: length (bit 7: global, 5:
; nonlocal), slot, name.
CTAB    equ 400
        var ctab, CTAB
; The functions around this place, the program itself first. Each has: 0 where
; its names start in ctab, 2 how many default values, 3 how many variables from
; outside, 4 parameters, 5 where it starts, 7 those variables: see op_func
LEVSIZE equ 23
CAPS    equ 16
        var levels, LEVSIZE*8
        var levend, 0
        var lbuf, 262
        var text, 0         ; what is typed: the rest of this part of memory
textend equ P3END
