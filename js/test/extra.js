let name = 'MSX', n = 5
`hello`
`hello ${name}!`
`${n}`
``
`${name}${n}`
`a${1 + 2}b${`c${n}d`}e`
`two
lines ${n}`
`\`\${} $ {} \x41 \u0042`
`${{ a: 1 }} ${[1, 2]} ${null} ${undefined}`
`${[1, 2, 3].map(x => `<${x}>`).join('')}`
`${'}'}`
let f = (a, b = 2) => a + b
f(1)
f(1, 5)
f(1, undefined)
f(1, null)
function g(a = 1, b = a + 1, c = [a, b]) { let d = 9; return [a, b, c, d] }
g()
g(5)
g(5, 6, 7)
let h = (x = () => n) => x()
h()
h(() => 8)
function sw(x) { switch (x) { case 1: return 'one'; case 2: case 3: return 'few'; default: return 'many' } }
sw(1) + sw(2) + sw(3) + sw(4) + sw('1')
function s2(x) { let r = ''; switch (x) { case 1: r += 'a'; case 2: r += 'b'; break; default: r += 'd'; case 3: r += 'c' } return r }
s2(1) + ' ' + s2(2) + ' ' + s2(3) + ' ' + s2(4)
switch (n) { case 5: print('five'); break; case 6: print('six') }
switch (n) { }
switch (n) { default: print('d') }
switch (9) { case 1: print('no') }
for (let i = 0; i < 5; i++) { switch (i) { case 1: continue; case 3: break; default: print(i) } if (i == 3) break }
function s3(x) { for (let i = 0; i < 3; i++) { let q = i; switch (x) { case i: { let z = q * 2; return z } } } return 'none' }
s3(2) + '' + s3(7)
switch (1) { case 1: switch (2) { case 2: print('in'); break } print('out'); break; default: print('no') }
function s4(x) { switch (x) { case 1: try { return 'r' } finally { print('fin') } case 2: try { break } finally { print('f2') } } return 'end' }
s4(1)
s4(2)
function s5(x) { switch (typeof x) { case 'number': return x > 5 ? 'big' : 'small'; case 'string': return x.length } }
s5(9) + s5(1) + s5('abc') + s5(null)
'a-b-c'.replaceAll('-', '+')
'aXbX'.replaceAll('X', '')
'abcabc'.lastIndexOf('bc')
'abc'.lastIndexOf('x')
'abcdef'.substr(2, 3)
'abcdef'.substr(-2)
[1, [2, 3]].toString()
String([1, 2]) + String({})
'x'.toString()
console.log('a', 1, [2])
typeof console + typeof Math + typeof String + typeof parseInt
new Array(3).fill(0)
new Array(1, 2)
Boolean('') || Boolean('a')
String.fromCharCode(72, 105)
'\u00e9'.charCodeAt(0)
'\b\f\v\x01'
let i8 = 0; i8 += 1, i8 += 2; i8
let ch = { a: [1, { b: 2 }] }; ch.a[1].b++; ch.a[1].b **= 2; ch
let k = 2; k **= 3; k
`abc${
n}`
let c1 = [1, 2, 3], c2 = c1; c2.push(4); c1.length = 2; c2
c1[5] = 1; c1.length
let z = 1; { let z = 2; var q = z } q
