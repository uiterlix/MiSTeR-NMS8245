let a = [3, 1, 2]
a.push(4, 5)
a
a.pop() + a.pop()
[].pop()
a.shift(); a
[].shift()
a.unshift(7, 8); a
a.unshift()
a.slice(1)
a.slice(1, 3)
a.slice(-2)
a.slice(-3, -1)
a.slice(3, 1)
a.slice()
a.slice(0, 100)
let sp = [0, 1, 2, 3, 4, 5, 6]
sp.splice(2, 2)
sp
sp.splice(1, 1, 'a', 'b', 'c')
sp
sp.splice(-2)
sp.splice(1, 0, 'z'); sp
sp.splice(100, 1, 'end'); sp
[1, 2].concat([3, [4]], 5)
[1, 2].concat()
[1, 2, 3].reverse() + [1, 2, 3, 4].reverse() + [].reverse()
[1, 2, 3].fill(0)
[1, 2, 3, 4].fill('x', 1, 3)
new Array(4).fill(7)
Array(1, 2, 'x')
Array.isArray([]) + '' + Array.isArray('x') + Array.isArray({})
[1, 2, 3].join()
[1, 2, 3].join('-') + [1, [2, 3], null].join(' + ') + [].join('x') + ['q'].join()
['a', 'b'].join('')
[1, 2, 3, 2].indexOf(2) + ',' + [1, 2].indexOf('2') + ',' + ['x', 'yy'].indexOf('y' + 'y')
[1, 2, 3, 2].indexOf(2, 2) + ',' + [1, 2, 1].indexOf(1, -1)
[1, 'b'].includes('b') + '' + [1].includes(3)
let t = 0; [1, 2, 3].forEach((x, i, arr) => { t += x * i + arr.length }); t
[1, 2, 3].forEach(x => x)
[1, 2, 3].map(x => x * x)
[1, 2, 3].map((x, i) => [i, x])
['a', 'b'].map(x => x + x).map(x => x.length)
[1, 2, 3, 4, 5].filter(x => x % 2)
[1, 2, 3].some(x => x > 2) + '' + [1, 2, 3].some(x => x > 3) + [].some(x => 1)
[1, 2, 3].every(x => x > 0) + '' + [1, 2, 3].every(x => x > 1) + [].every(x => 0)
[5, 6, 7].find(x => x > 5)
[5, 6, 7].find(x => x > 9)
[5, 6, 7].findIndex(x => x > 5) + ',' + [5].findIndex(x => x > 5)
[1, 2, 3, 4].reduce((x, y) => x + y)
[1, 2, 3, 4].reduce((x, y, i) => x + y * i, 100)
[].reduce((x, y) => x, 5)
[].reduce((x, y) => x)
[[1, 2], [3]].reduce((x, y) => x.concat(y), [])
[3, 1, 2].sort()
[10, 9, 1, 100, 'b', 'a', undefined, 'B'].sort()
[10, 9, 1, 100].sort((x, y) => x - y)
[10, 9, 1, 100].sort((x, y) => y - x)
['pear', 'fig', 'apple', 'kiwi'].sort((x, y) => x.length - y.length)
let rs = []; for (let i = 0; i < 40; i++) rs.push(i * 37 % 41); rs.sort((a, b) => a - b).join()
[1, 2, 3].map(5)
[1, 2, 3].nothing(5)
let ff = a.push; ff(1)
[3, 4].map(function (x) { return this === undefined ? 1 : x })[0] >= 1
'hello'.slice(1, 3) + 'hello'.slice(-3) + 'hello'.slice(2) + 'hello'.slice(3, 1)
'hello'.substring(3, 1) + 'hello'.substring(-3, 2) + 'hello'.substring(2)
'hello'.charAt(1) + 'hello'.charAt(9) + 'hello'.charAt()
'hello'.charCodeAt(1) + 'A'.charCodeAt()
'hello'.charCodeAt(10)
'hello'.indexOf('l') + ',' + 'hello'.indexOf('lo') + ',' + 'hello'.indexOf('x') + ',' + 'hello'.indexOf('') + ',' + 'hello'.indexOf('l', 3)
'hello'.includes('ell') + '' + 'hello'.includes('elo')
'hello'.startsWith('he') + '' + 'hello'.startsWith('hellooo') + 'hello'.endsWith('lo') + 'hello'.endsWith('hh') + 'hello'.endsWith('hhello')
'Hello World 1!'.toUpperCase() + 'Hello World [@'.toLowerCase()
'[' + '  a b \n'.trim() + ']' + '   '.trim() + ''.trim()
'ab'.repeat(3) + 'x'.repeat(0) + ''.repeat(5)
'x'.repeat(-1)
'5'.padStart(3, '0') + '5'.padStart(3) + 'abcd'.padStart(2, 'x') + '7'.padStart(6, 'ab')
'[' + '5'.padEnd(3) + ']' + '5'.padEnd(6, '12') + '5'.padEnd(4, '')
'a,b,,c'.split(',')
'abc'.split('')
'abc'.split()
'abc'.split('abc')
''.split(',')
'one two three'.split(' ').map(w => w[0].toUpperCase() + w.slice(1)).join(' ')
'a--b--'.split('--')
'hello'.replace('l', 'LL') + 'hello'.replace('x', 'y') + 'hello'.replace('hello', '')
String.fromCharCode(72, 105) + String.fromCharCode()
Math.abs(-5) + Math.abs(5) + Math.sign(-3) + Math.sign(0)
Math.abs(-Infinity)
Math.max(1, 5, 3) + ',' + Math.min(4, 2, 8) + ',' + Math.max(-5, -9)
Math.max() + '' + Math.min()
Math.max(1, NaN, 5) + Math.min('3', 7)
Math.max(30000, -30000) + ',' + Math.min(30000, -30000)
Math.nothing
typeof Math + typeof Object.keys
let ob = { x: 1, y: [2], 3: 'z' }
Object.keys(ob)
Object.values(ob)
Object.entries(ob)
Object.keys([7, 8])
Object.keys('ab')
Object.keys({}).length
Object.keys(null)
for (let k in ob) print(k, ob[k])
for (let x of [1, 'b', [3]]) print(x)
for (const c of 'abc') print(c)
for (let i in [5, 6]) print(i + 1)
for (let k in null) print(k)
for (let x of 5) print(x)
let fo = []; for (let x of [1, 2, 3, 4]) { if (x == 2) continue; if (x == 4) break; fo.push(() => x) }
fo.map(f => f())
function nest(r) { let s = ''; for (let x of r) { for (let k in x) s += k + x[k] + ' ' } return s }
nest([{ a: 1 }, { b: 2, c: 3 }, [9]])
function early(r) { for (let x of r) { let y = x * 2; if (y > 5) return () => x + y } }
early([1, 2, 3, 4])()
let of = 3; of + 1
for (let of of [1, 2]) print(of)
throw 5
throw 'text'
throw new Error('oops')
throw Error('oops')
throw { a: 1 }
try { throw 5 } catch (e) { print('caught', e) }
try { nothere } catch (e) { print(e.name, e.message) }
try { null.x } catch (e) { print(e.name) }
try { [1](2) } catch (e) { e.name }
try { print(1) } finally { print(2) }
try { print(1); throw 3 } catch { print('c') } finally { print(2) }
try { throw 1 } finally { print('f') }
print('still here')
function f1() { try { return 'a' } finally { print('fin') } }
f1()
function f2() { try { return 'a' } finally { return 'b' } }
f2()
function f3() { for (let i = 0; i < 5; i++) { try { if (i == 1) continue; if (i == 3) break; print(i) } finally { print('f' + i) } } return 'done' }
f3()
function f4() { try { try { throw 1 } finally { print('in') } } catch (e) { return 'got ' + e } finally { print('out') } }
f4()
function f5() { try { throw 1 } catch (e) { throw e + 1 } finally { print('x') } }
try { f5() } catch (e) { print(e) }
function f6(n) { if (n == 0) throw new RangeError('deep'); let k = n; f6(n - 1); return k }
try { f6(20) } catch (e) { print(String(e)) }
function f7() { let fs = []; for (let i = 0; i < 3; i++) { let j = i; fs.push(() => j++); try { if (i == 1) throw () => j + 100 } catch (g) { fs.push(g) } } return fs.map(f => f()) }
f7()
function f8() { try { try { return 'r' } finally { print(1) } } finally { print(2) } }
f8()
function f9() { let r = ''; for (let x of [1, 2, 3]) { try { for (let y of [1, 2]) { try { if (y == 2) continue; if (x == 2) return r + '!'; r += x } finally { r += 'i' } } } finally { r += 'o' } } }
f9()
function g1() { try { return g1() } catch (e) { return e.name } }
g1()
function g2() { let v = 1; try { v = 2; throw 0 } catch (e) { let w = v + e; v = w + 10 } finally { v++ } return v }
g2()
function g3() { while (true) { try { return 1 } finally { break } } return 2 }
g3()
let er = new TypeError('bad'); er
er.name + er.message + er
er.code = 5; er.code
new Error()
String(new Error())
[new Error('q')]
new print()
new Math()
try { } 5
try { [3, 2, 1].map(x => { if (x == 2) throw 'two'; return x }) } catch (e) { e }
try { [3, 2, 1].sort((a, b) => { throw 'cmp' }) } catch (e) { e }
let words = {}; for (let w of 'the cat the dog the end'.split(' ')) words[w] = (words[w] || 0) + 1
words
Object.keys(words).sort().join()
let q = []; for (let i = 0; i < 100; i++) q.push({ i: i, s: 'v' + i }); q.filter(x => x.i % 10 == 0).map(x => x.s).join(' ')
q.length = 0
let m = [[1, 2], [3, 4]]; m.map(r => r.map(x => x * 2))
m[0].concat(m[1]).reverse()
