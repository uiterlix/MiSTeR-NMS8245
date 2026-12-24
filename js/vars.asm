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
        var mcall, 1        ; how: 0, 1 as a method, 2 with new
        var keyv, 3         ; a value, the name of a property; this and the next
        var r1, 3           ; ones gc knows about, for who needs them
        var r2, 3
        var r3, 3
        var r4, 3
        var result, 3       ; of the last expression at the prompt
NTEMPS  equ 6
        var tmp, 2
        var tmp2, 2
        var tmp3, 2
        var sptr, 2         ; a text, and its length
        var slen, 2
        var kref, 2         ; the string it is, or 0
        var asize, 2        ; alloc
        var akind, 1
        var neg, 1
        var digit, 1
        var nbuf, 8
        var fn, 2
        var bp, 2           ; msxlib/text.asm
        var screen, 1
        var bsp, 2
        var blim, 2
        var bldr, 2
        var retry, 1
        var tslot, 2
        var pa, 2           ; arith.asm: the two values
        var pb, 2
        var mask, 1
        var incv, 2
        var incrt, 2
        var incip, 2
        var want, 2
        var oslot, 2        ; where the object and the value are
        var vslot, 2
        var kslot, 2
        var jslot, 2
        var need, 2
        var left, 2
        var ent, 2
        var argi, 1
        var rfrom, 2        ; library.asm: a piece, and how long the whole is
        var rnum, 2
        var rlen, 2
        var nptr, 2
        var sepv, 2
        var shlev, 1
        var qchar, 1
        var fprec, 1
        var big, 1          ; a number was too big for a fraction
        var limit, 2
        var capn, 1
        var capi, 1
        var msgp, 2         ; error.asm
        var erout, 2
        var etyp, 2
        var ltgt, 2
        var pslot, 2
        var num, 2
        var gmode, 1        ; gc: 0 mark, 1 update
        var gover, 1
        var msp, 2
        var mlim, 2
        var gend, 2
        var gto, 2
        var iprel, 2
        var ftxt, 40        ; msxlib/float.asm
        var fx, 8
        var fy, 8
        var haveln, 1
        var running, 1
        var depthf, 1       ; brackets that are open in the file
        var instr, 1        ; and in what text or comment it is
        var comp, 1         ; compiling: do not collect garbage
        var textlen, 2      ; what is typed
        var lastlen, 1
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
        var nlb, 1          ; it is on a new line
        var tquote, 1
        var lvk, 1          ; what the last expression was: 0 a value, 1 a local
        var lva, 2          ; variable, 2 a global one, 3 one of a function
        var lvc, 1          ; around it, 4 x.y, 5 x[y]; not fetched yet. lvc: const
        var lastop, 2       ; place of the last O_SET
        var incat, 2        ; ++ or --: start, end, bytecode, variable, kind
        var incend, 2
        var incop, 1
        var inca, 2
        var inck, 1
        var incl, 2         ; .x++: where the set is
        var infn, 1         ; in a function
        var depth, 1        ; blocks around this
        var fdepth, 1       ; the same at the function's start
        var nloc, 1         ; next free slot
        var ctop, 2         ; end of the local variables' names
        var inloop, 1       ; 1 break is possible, 2 continue too
        var brk, 2          ; jumps to the end of the loop, linked
        var cnt, 2          ; and to its next turn
        var lnl, 1          ; nloc at the start of the body, for break
        var cnl, 1          ; and for continue
        var fctx, 2         ; the try with a finally that this is in: see trystmt
        var trec, 2
        var lvl, 1
        var iscon, 1
        var forcap, 1
        var ctop0, 2        ; for: where its own variables start in ctab
        var ldesc, 1
        var lcur, 2
        var lev, 2
        var csp, 2          ; stack when it started
        var hp0, 2          ; heap and globals then
        var glob0, 2
        var target, 2
        var lent, 2         ; the variable that was found or made last
        var tplend, 2       ; `...`: where it ends
        var varend, 1
; Tables of the compiler. The names of variables: length (bit 7: const, 6: a
; function inside uses it, 5: no value yet), slot (bit 7: and it has no place on
; the stack yet), name.
CTAB    equ 400
        var ctab, CTAB
; The functions around this place, the program itself first. Each has: 0 where
; its names start in ctab, 2 kind: 0 arrow, 1 function, 2 program, 3 how many
; variables from outside, 4 parameters, 7 those variables: see op_func
LEVSIZE equ 23
CAPS    equ 16
        var levels, LEVSIZE*8
        var levend, 0
; Each try: 0 the finally around it (fctx is the list of them), 2 slot of the
; value, 3 jumps to the finally, 5 K_FINAL if there is one, 6 and 8 jumps to the
; end, 10 ctop
TRYSIZE equ 12
        var trys, TRYSIZE*8
        var tryend, 0
        var lbuf, 262
        var text, 0         ; what is typed: the rest of this part of memory
textend equ P3END
