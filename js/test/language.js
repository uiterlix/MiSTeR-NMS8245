let a = 5, b = 7
const c = 'text'
a * b - 3
a = b = 12; a + b
c = 1
c += 'x'
c
undefinedname
typeof undefinedname
typeof 1 + typeof 'x' + typeof true + typeof undefined + typeof null + typeof print + typeof NaN
typeof typeof 1
c.length
c[0] + c[3]
c[4]
'a\tb\x41\'"\\'.length
"it's"
0x7fff
-32768
-0x10
5 - -5
- - 5
!0 + 1
+true
+'  12 '
+'12 3'
+''
+'-'
~5
void 0
null == undefined
null === undefined
null == 0
'5' == 5
'5' === 5
'' == 0
true == '1'
NaN == NaN
NaN !== NaN
'abc' < 'abd'
'b' > 'abc'
'ab' < 'abc'
'10' < '9'
'10' < 9
undefined < 1
Infinity > 32767
-Infinity < -32768
Infinity - Infinity
1 / Infinity
-5 / 0
0 / 0
Infinity * -2
Infinity * 0
5 % Infinity
Infinity % 5
-7 % 3
7 % -3
1 << 4 | 3
-1 >>> 17
-1 >> 3
300 & 100 ^ 7
1 + 2 * 3 - 4 / 2
(1 + 2) * 3
2 - 3 - 4
1 < 2 == true
1 ? 2 : 3 ? 4 : 5
0 ? 2 : 0 ? 4 : 5
0 || 'x'
0 && 'x'
1 && 2 || 3
null ?? 4
0 ?? 4
1, 2, 3
let i = 5
i++
i
++i + i++
i--
--i
i += 3; i -= 1; i *= 2; i /= 2; i %= 5; i <<= 3; i >>= 1; i |= 1; i &= 13; i ^= 2; i
i++; i
let s = ''
for (let i = 0; i < 5; i++) s += i
s
s + null + undefined + true + false + NaN + -Infinity
'x' + 1 + 2
1 + 2 + 'x'
'3' * '4'
'3' - 1
'3' + 1
true + true
undefined + 1
null + 1
x1 = 3
x1
var v1
v1
var v1 = 6
var v1
v1
let t1
t1
if (a > 3) print('yes'); else print('no')
if (a < 3) print('yes')
else print('no')
if (0) ; else { print(1); print(2) }
{ let a = 1; { let a = 2; print(a) } print(a) }
a
while (a > 9) a--
a
do a++; while (a < 15)
a
let n = 0
for (;;) { n++; if (n > 100) break; if (n % 2) continue; if (n > 10) break }
n
for (let i = 0; i < 3; i++) for (let j = 0; j < 3; j++) { if (j == 1) continue; if (i == 2) break; print(i, j) }
for (var k = 0, m = 9; k < m; k++, m--);
k + ':' + m
for (let i = 0; i < 4; i++) { let sq = i * i; const d = sq + 1; if (sq == 4) continue; print(i, sq, d) }
let w = 0; while (true) { let q = w; w++; if (q == 3) break; }
w
do { let z = w; w++; if (z < 6) continue; } while (w < 8)
w
for (n = 0; n < 5; ) n += 2
n
function add(x, y) { return x + y }
add(2, 3)
add('a', 'b')
add(1)
add(1, 2, 3)
add
  (4, 5)
function none() { }
none()
function early(x) { if (x > 5) return 'big'; print('small'); }
early(9)
early(1)
function fib(n) { return n < 2 ? n : fib(n - 1) + fib(n - 2) }
fib(12)
function locals(n) {
  let r = 0;
  for (let i = 1; i <= n; i++) {
    let sq = i * i
    if (i % 2) { const odd = sq; r += odd } else r -= sq
  }
  return r
}
locals(9)
let sq = x => x * x
sq(12)
let two = (x, y) => { let z = x - y; return z * z }
two(9, 4)
let zero = () => 42
zero() + zero()
let par = (x) => (x, x + 1)
par(5)
const fe = function (x) { return x + '!' }
fe('hey')
const fn = function name(x) { return -x }
fn(3)
sq(two(5, 3)) + add(sq(2), 1)
function ap(f, x) { return f(x) }
ap(sq, 9)
ap(x => x + 1, 9)
function even(n) { return n == 0 ? true : odd(n - 1) }
function odd(n) { return n == 0 ? false : even(n - 1) }
even(20)
function curry(x) { return y => y + 1 }
curry(1)(2)
5()
'x'(1)
none().length
null.length
let r1 = 1, r2, r3 = r1 + 1
r1 + '' + r2 + r3
/* a comment */ 1 // and more
/* over
two lines */ 2
let longer =
  1 +
  2
longer
function f1() {
  var a = 1, b
  var c = a + 2
  return c
}
f1()
String(12) + String(true) + String()
Number('42') + Number(true) + Number()
print()
print(1, 'a', null, undefined, true, NaN)
print(-32768, 32767, 10000, 1000, 100, 10, 0, 20305)
function swap2(a, b) { let t = a; a = b; b = t; return a + ',' + b }
swap2(1, 2)
function cnt(n) { let c = 0; while (n) { n--; c++; } return c }
cnt(500)
function pop1(x) { x++; x; --x; x--; return x }
pop1(4)
function strs(n) { let s = ''; for (let i = 0; i < n; i++) s = s + 'ab' + i; return s.length }
strs(100)
function con() { const q = 1; q++; return q }
con()
function con2() { const q = 1; q = 2; return q }
con2()
function un() { return nothere }
un()
nothere++
nothere += 1
function vv() { let a = 1; { let b = 2; { let c = 3; a += b + c } let d = 4; a += d } let e = 5; return a + e }
vv()
let g1 = 'a' < 'b' ? 'less' : 'more'; g1
if (1 < 2 && 2 < 3 || nothere) 'ok'
!(1 < 2) || !('a' == 'a')
let e1 = ''; e1 == false
e1 ? 1 : 2
' ' ? 1 : 2
1 +
2
(1 +
2) * 3
)
let 5
a b
var
}
1 +* 2
const nov
break
return 1
5 = 3
a + b = 3
'\q'.length
add.length
a.length
true.length
5 .length
(5)[0]
null[0]
+'Infinity' + -' -Infinity'
+'Infinit' + +'1Infinity'
+'99999x'
