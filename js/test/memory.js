let s0 = ''
for (let i = 0; i < 300; i++) s0 = 'x' + i + s0.length
s0
let keep = 'keep', long = ''
for (let i = 0; i < 60; i++) { long += 'abc' + i; let junk = long + long + i }
long.length
long[100] + long[200]
keep
function mk(i) { return x => x + 1 }
let fs1 = mk(1), fs2 = mk(2)
for (let i = 0; i < 200; i++) fs1 = mk(i)
fs1(5) + fs2(6)
function build(n) { return n == 0 ? '' : build(n - 1) + n % 10 }
build(30)
build(30).length + build(25).length
function deep(n) { let a = 'v' + n; let b = n ? deep(n - 1) : 0; return a.length + b }
deep(40)
function many(a, b, c, d) { let e = a + b, f = c + d, g = e + f; for (let i = 0; i < 20; i++) { let h = g + i; g = h.length } return e + f + g }
many('a', 'b', 'c', 'd')
let hex = '0123456789ABCDEF'
function tohex(n) { let r = ''; do { r = hex[n & 15] + r; n >>= 4 } while (n); return r }
tohex(32767) + tohex(255) + tohex(0)
function rev(s) { let r = ''; for (let i = s.length - 1; i >= 0; i--) r += s[i]; return r }
rev('hello world')
rev(rev(long)) == long
function primes(n) { let r = ''; for (let i = 2; i <= n; i++) { let p = true; for (let j = 2; j * j <= i; j++) if (i % j == 0) { p = false; break } if (p) r += i + ' ' } return r }
primes(60)
function collatz(n) { let c = 0; while (n != 1) { n = n % 2 ? 3 * n + 1 : n / 2; c++ } return c }
collatz(27)
keep + s0 + tohex(4660)
let ob = []; for (let i = 0; i < 20; i++) ob.push({ n: i, f: () => 'f' + i })
ob = ob.filter(x => x.n % 3 == 0).map(x => ({ n: x.n * 2, f: x.f }))
ob[3].f() + ob[3].n + ob.length
for (let i = 0; i < 150; i++) { let t = [i, 'x' + i, { i }]; ob[i % 7].t = t }
ob[2].t
let cy = { v: 1 }; cy.me = cy; cy.me.me.v
for (let i = 0; i < 100; i++) { let a = {}, b = { a }; a.b = b; i }
let txt = []; for (let i = 0; i < 40; i++) txt.unshift(i); txt.join('')
let tree = null; function ins(t, v) { if (!t) return { v, l: null, r: null }; if (v < t.v) t.l = ins(t.l, v); else t.r = ins(t.r, v); return t }
for (let x of [5, 2, 8, 1, 9, 3]) tree = ins(tree, x)
function walk(t) { return t ? walk(t.l).concat(t.v, walk(t.r)) : [] }
walk(tree)
