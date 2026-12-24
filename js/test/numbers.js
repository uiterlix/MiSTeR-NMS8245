0.1 + 0.2
1 / 3
2 / 3
10 / 4
32767 + 1
-32768 - 1
32767 * 32767
100000
1e21
1e20
123456789012
1e-6
1e-7
1.5e-10
0.000001234
-0.5
.5
5.
2 ** 10
2 ** 0.5
2 ** -1
2 ** 3 ** 2
(-2) ** 3
(-8) ** (1 / 3)
0 ** 0
0 ** -1
NaN ** 0
1e30 * 1e30
10 ** 60
(-10) ** 59
1e999
-1e999
5.5 % 2
-5.5 % 2
5.5 % -2
1e10 % 7
0x7fffffff + 1
0xffffffff
0xffffffff | 0
1 << 31
1 << 32
3000000000 | 0
3000000000 >>> 0
-1 >>> 0
~3000000000
2147483648 >> 1
1.9 | 0
-1.9 | 0
let x = 1.5
x++; x
x--; x
x += 0.25; x
x *= 4; x
x === 7
let y = 32767; y++; y
y--; y
y--; y
let a = [1.5, 2.5]; a[0]++; a[1] *= 2; a
Math.floor(2.7)
Math.floor(-2.7)
Math.floor(5)
Math.floor('3.9')
Math.floor(NaN) + Math.floor(Infinity)
Math.ceil(2.1)
Math.ceil(-2.1)
Math.ceil(-0.5)
Math.round(2.5)
Math.round(-2.5)
Math.round(2.4)
Math.round(123456.7)
Math.trunc(-2.9)
Math.trunc(1e10 / 3)
Math.sqrt(2)
Math.sqrt(16)
Math.sqrt(-1)
Math.sqrt(1e10)
Math.pow(2, 8)
Math.pow(2, 0.5)
Math.pow(9)
Math.abs(-2.5)
Math.abs(-32768)
Math.abs(-Infinity)
Math.abs('-7')
Math.sign(-2.5) + Math.sign(100000)
Math.max(1, 2.5, -3)
Math.min(1, 2.5, -3.5)
Math.max()
Math.max(1, NaN, 3)
Math.max(1, undefined)
Math.max(100000, 5, '200000')
Math.sin(1)
Math.cos(1)
Math.tan(1)
Math.atan(1) * 4
Math.atan2(1, 1)
Math.atan2(1, -1)
Math.atan2(-1, -1)
Math.atan2(1, 0)
Math.atan2(-2, 0)
Math.atan2(0, 0)
Math.atan2(0, -1)
Math.atan(Infinity)
Math.exp(1)
Math.exp(1000)
Math.exp(-1000)
Math.exp(-Infinity)
Math.log(10)
Math.log(0)
Math.log(-1)
Math.PI
Math.E
let r = Math.random(); r >= 0 && r < 1
let r2 = Math.random(); r != r2
Math.floor(Math.random() * 6) < 6
(1.005).toFixed(1)
(2.5).toFixed(0)
(-2.5).toFixed(0)
(0.5).toFixed(0)
3.14159.toFixed(2)
(5).toFixed(2)
(0).toFixed(2)
(0.05).toFixed(1)
(-0.04).toFixed(1)
(1234.5678).toFixed(3)
(99.995).toFixed(1)
(1e10).toFixed(2)
NaN.toFixed(2)
(1.5).toFixed(-1)
(255).toString(16)
(255).toString(2)
(-255).toString(36)
(3000000000).toString(16)
(1.5).toString()
true.toString() + 5..toString()
(5).toString(1)
parseInt('42abc')
parseInt('  -17.9')
parseInt('0x1F')
parseInt('ff', 16)
parseInt('0xff', 16)
parseInt('1010', 2)
parseInt('z', 36)
parseInt('abc')
parseInt('')
parseInt('123456789012')
parseInt('-100000')
parseInt('-32768')
parseInt(12.7)
parseInt('12', 40)
parseFloat('3.14abc')
parseFloat('  -.5e1x')
parseFloat('1.5e')
parseFloat('abc')
parseFloat('')
parseFloat('-Infinityx')
parseFloat('1.2.3')
parseFloat('-')
Number('1.5')
Number(' 12e3 ')
Number('1.5x')
Number('0x1F')
Number('')
Number('.')
Number([5])
Number([])
Number({})
+[1, 2]
Number.isInteger(5) + Number.isInteger(5.5) + Number.isInteger(1e10) + Number.isInteger('5')
Number.isInteger(1e10)
Number.isInteger(0.5)
isNaN('x')
isNaN(5.5)
isFinite(1e60)
isFinite(1 / 0)
1.5 + 'x' + 100000
String(0.1) + String(1e21) + String(1e-7)
'1.5' * 2
'1.5' == 1.5
1.5 < '1.6'
1.5 === 1.5
100000 == '100000'
[1.5, 2.5].indexOf(2.5)
[3.5, 1.5, 100000, 2].sort()
[3.5, 1.5, 100000, 2].sort((a, b) => a - b)
let o = { 1.5: 'a' }
o[1.5]
let t = [10, 20, 30]; t[1.5]
t[1.0]
typeof 1.5
1.5 ? 'y' : 'n'
0.0 ? 'y' : 'n'
-0
0 * -1.5
9007199254740 + 1
0.1 * 3
1e60 > 1
let sum = 0; for (let i = 1; i <= 10; i++) sum += 1 / i
sum
let f = 1; for (let i = 1; i <= 20; i++) f *= i
f
let e = 1; for (let i = 0; i < 40; i++) e /= 2
e
[0.5, -1.25, 1e25]
