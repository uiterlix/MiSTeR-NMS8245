let a = [1, 2, 3]
a
a[0] + a[2]
a[3]
a[3] = 'x'
a
a.length
a[1]++
a[1]
++a[1]
a[1] += 10; a
a[0]--; a[0] -= 5; a
[]
[[1, [2, [3, [4]]]], []]
let o = { x: 1, 'y z': 'two', 3: null, f: x => x + 1 }
o
o.x
o['y z']
o[3]
o.nothing
o.f(4)
o.x = 5; o.x += 2; o.x++
o.x
--o.x
o.n = { deep: { er: { est: 1 } } }
o
o.n.deep.er.est
({})
delete o.n
o
delete o.nothing
delete o['x']
'x' in o
'f' in o
1 in a
9 in a
'length' in a
o.x === undefined
let c1 = 1, c2 = 'q', sh = { c1, c2, add(x, y) { return x + y }, ['k' + 1]: 7 }
sh
sh.add(3, 4)
let num = { 10: 'a', 2: 'b', z: 1, 1: 'c', '02': 'd' }
num
num[5] = 'e'; num.b = 2; num[0] = 1; num
a + ''
[1, null, [2, 3], undefined, 'x'] + '!'
({}) + ''
[] + []
[5] * 2
+[]
+{}
+[1, 2]
[1, 2] == '1,2'
[1] == 1
a == a
[] == []
[] === []
a != a
({}) == '[object Object]'
[2] < 10
[2] > '10'
typeof [] + typeof {} + typeof o.f
![]
[] ? 1 : 2
null.x
undefined[0]
let und
und.x = 1
"it's"
"say \"it's\""
['a\nb', "c'd"]
let mk = x => { let n = x; return { inc: () => ++n, get: () => n } }
let c = mk(5), d = mk(10)
c.inc(); c.inc(); d.inc()
c.get() + ' ' + d.get()
function counter() { let n = 0; return function () { n++; return n } }
let k1 = counter(), k2 = counter()
k1(); k1(); k2()
k1()
let fs = []
for (let i = 0; i < 4; i++) fs[i] = () => i
fs[0]() + ',' + fs[1]() + ',' + fs[3]()
for (let i = 0; i < 4; i++) { let j = i * 2; fs[i] = () => { j++; return i + j } }
fs[1]() + ',' + fs[1]() + ',' + fs[3]()
for (let i = 0; i < 6; i++) { fs[i] = () => i; i++ }
fs[0]() + ',' + fs[2]() + ',' + fs[4]()
for (let i = 0, g = () => i; i < 3; i++) { if (i == 2) print(g()) }
let w = 0; while (w < 3) { let q = w * w; fs[w] = () => q; w++; if (w == 2) continue }
fs[0]() + ',' + fs[1]() + ',' + fs[2]()
function outer(a, b) { let c = a + b; function mid(d) { return () => a + b + c + d++ } let m = mid(100); return m() + m() }
outer(1, 2)
function rec(n) { let f = k => k < 2 ? 1 : k * f(k - 1); return f(n) }
rec(6)
function rec2(n) { function g(k) { return k ? k + g(k - 1) : 0 } return g(n) }
rec2(10)
function self() { let s = { n: 3, get() { return s.n } }; s.n = 8; return s.get() }
self()
function tdz() { let x = [() => x][0](); return x }
tdz()
function shadow(x) { { let x = 5; { let x = 6 } x++; } return x }
shadow(1)
let acc = { v: 0, add(n) { this.v += n; return this }, later() { return () => this.v } }
acc.add(3).add(4).v
let lt = acc.later(); acc.add(1); lt()
acc.later()() + acc['add'](2).v
function Pt(x, y) { this.x = x; this.y = y; this.len = function () { return this.x * this.x + this.y * this.y } }
let p1 = new Pt(3, 4)
p1.len()
p1.x + p1.y
function RetO() { return { z: 1 } }
new RetO().z
function RetN() { this.q = 2; return 5 }
new RetN().q
let ns = { P: Pt }; new ns.P(1, 1).len()
function capt(a) { a++; let f = () => a; a++; return f() + a }
capt(1)
function shr() { let n = 0, up = () => n++, get = () => n; up(); up(); n += 5; return get() }
shr()
function many(a, b, c, d) { let r = []; for (let i = 0; i < 3; i++) { let s = a + i; r[i] = z => s + b + c + d + z } return r }
many(1, 2, 3, 4)[2](10) + many('a', 'b', 'c', 'd')[1]('e')
const cc = 5; function chg() { const q = 1; let f = () => { q = 2 }; f() }
chg()
let nest = []; for (let i = 0; i < 3; i++) { nest[i] = []; for (let j = 0; j < 3; j++) nest[i][j] = i * j }
nest
nest[2][1] = nest[1][1] = 'm'; nest
nest[1].length = 1; nest
nest.length = 0; nest
let g2 = []; for (let i = 0; i < 50; i++) g2[i] = 'v' + i
g2[49] + g2.length
let big = {}; for (let i = 0; i < 20; i++) big['k' + i % 7] = i
big
let cyc = { a: 1 }; cyc.b = [cyc.a, cyc.a]; cyc
o.if = 1; o.new = 2; o.if + o.new
let str = 'hello'; str[1] + str['length'] + str['2']
str.nothing
(5).x
a['1'] + a['01']
a.length = 2; a
({ a: 1, b: [1, 2, { c: 3 }] }).b[2].c
[1, 2, 3][1]
[1, 2, 3,]
({ a: 1, })
{ let z = [1]; z[0] = z; print(z[0] === z) }
let deepf = () => () => () => () => this === undefined
let v1 = 1; let v2 = () => { let v1 = 2; return () => { v1++; return v1 } }; let v3 = v2(); v3(); v3() + v1
function lots() { let t = []; for (let i = 0; i < 30; i++) { t[i] = { i, s: 'n' + i, f: () => i } } let s = 0; for (let i = 0; i < 30; i++) s += t[i].f() + t[i].i + t[i].s.length; return s }
lots()
let o5 = { a: [1, 2, 3] }; o5.a[1]++; o5.a[2] *= 2; o5.a[0] = o5.a[1]--; o5
let ii = 0, ar = [5, 6, 7]; ar[ii++] = 9; ar[ii++]++; ar + ':' + ii
let ch = 'abc'; ch[0] == 'a' && { x: 1 }.x
1 in { 1: 2 }
void {}
