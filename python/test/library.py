a = [3, 1, 2]
a.append(5); a
a.extend([7, 8]); a
a.extend('xy'); a
a.pop(), a.pop(0), a.pop(-2), a
a.insert(1, 'i'); a.insert(0, 'z'); a.insert(100, 'e'); a.insert(-1, 'm'); a
a.index(2), a.count(2), a.count(9)
a.index(99)
a.remove('i'); a
a.remove('i')
a.reverse(); a
b = a.copy(); b.clear(); a, b
[].pop()
a.nope()
a = [1, 2, 3, 4, 5, 6]
a[0], a[-1], a[2:4], a[:2], a[4:], a[:], a[::2], a[::-1], a[-3:-1], a[5:1:-2], a[10:], a[-10:2], a[3:1]
a[6]
a[-7]
a['x']
a[1] = 'b'; a[-1] = 'l'; a
a[9] = 1
del a[0], a[-1]; a
del a[7]
a + [1], a * 2, 0 * a, [1] * 3
[1, 2] + (3,)
[1, 2] == [1, 2], [1, 2] < [1, 3], [1] < [1, 0], [2] > [1, 5], (1, 2) == [1, 2], (1, 'a') < (1, 'b')
[1] < ['a']
(1, 2)[0], (1, 2, 3)[1:], (1,) + (2,), (1, 2) * 2, (3, 4).index(4), (3, 3).count(3)
t = (1, 2); t[0] = 5
'abc'[0], 'abc'[-1], 'hello'[1:3], 'hello'[::-1], 'hello'[::2], 'abc'[5:]
'abc'[3]
'abc'[0] = 'x'
'a' < 'b', 'a' < 'B', 'abc' < 'abd', 'ab' < 'abc', '' < 'a', 'a' == 'a', 'a' != 'b'
'a' < 1
'a' == 1, 1 == True, 0 == False, None == 0, [] == (), {} == {}, {1: 2} == {1: 2}, {1: 2} == {1: 3}, {1: 2, 3: 4} == {3: 4, 1: 2}
'a' + 1
1 + 'a'
'ab' * 3, 3 * 'ab', 'ab' * 0, 'ab' * -1
'Hello World'.upper(), 'Hello World'.lower()
'  hi  '.strip(), '  hi  '.lstrip(), '  hi  '.rstrip(), '\n x\t'.strip(), ''.strip(), '   '.strip()
'a,b,,c'.split(','), 'a b  c '.split(), ''.split(), ''.split(','), 'a--b--c'.split('--'), '   '.split()
'a'.split('')
'-'.join(['a', 'b', 'c']), ''.join([]), ', '.join(('x',)), '.'.join('abc')
','.join([1])
'hello'.find('l'), 'hello'.find('z'), 'hello'.find(''), 'hello'.find('lo'), 'hello'.count('l'), 'aaaa'.count('aa')
'hello'.replace('l', 'L'), 'hello'.replace('l', ''), 'aaa'.replace('aa', 'b'), 'x'.replace('y', 'z')
'hello'.startswith('he'), 'hello'.startswith('hex'), 'hello'.endswith('lo'), 'hello'.endswith('x'), 'a'.startswith('')
'123'.isdigit(), '12a'.isdigit(), ''.isdigit(), 'abc'.isalpha(), 'ab1'.isalpha(), ''.isalpha()
d = {'a': 1, 'b': 2}
d['a'], d.get('a'), d.get('z'), d.get('z', 5)
d['z']
d[1, 2]
d['c'] = 3; d['a'] = 9; d
'a' in d, 'z' in d, 'z' not in d, len(d)
list(d.keys()), list(d.values()), list(d.items())
for k in d: print(k, d[k])
for k, v in d.items(): print(k, v)
d.pop('a'), d
d.pop('a')
d.pop('a', 7)
del d['b']; d
del d['b']
{[1]: 2}
{1: 'a', True: 'b', 1: 'c'}
{'x': 1, 'x': 2}
dict([(1, 2), ('a', 'b')]), dict(), dict([[1, 2]])
e = {i: str(i) for i in range(60)}
len(e), e[0], e[59], sum(e.keys())
for i in range(0, 60, 2): del e[i]
len(e), e[31], 30 in e, list(e.keys())[:4]
len([]), len([1]), len('abc'), len({}), len({1: 2}), len(()), len(range(5)), len(range(5, 0)), len(range(0, 10, 3)), len(range(10, 0, -3)), len(range(1,2,-1))
len(5)
range(5), range(1, 5), range(1, 10, 2), list(range(5)), list(range(5, 0, -2)), tuple(range(3))
range(1, 2, 0)
range('a')
range(30000, 32767, 1000), list(range(32700, 32767, 50)), list(range(-32700, -32768, -50))
list('abc'), list((1, 2)), list({1: 2}), list(), tuple([1, 2]), tuple(), tuple('ab'), list([1])
list(5)
str(5), str('a'), str([1, 'a']), str(None), str(), str(True), str({'a': (1,)}), str(-12), str(12345678901234567890)
repr('a'), repr(5), repr('it\'s'), repr('\x01\n\x7f'), repr([1])
int('42'), int('-7'), int(' 12 '), int(True), int(5), int('123456789012345'), int('+3'), int('007'), int()
int('4x')
int('')
int('-')
int([1])
int(None)
bool(0), bool(1), bool(''), bool('a'), bool([]), bool([0]), bool({}), bool(None), bool(), bool(()), bool(range(0)), bool(10**20)
abs(-5), abs(5), abs(-32768), abs(-10**20), abs(True)
min(3, 1, 2), max(3, 1, 2), min([5, 4]), max('abc'), min('b', 'a'), max((1, 2), (1, 3)), min([7])
min([])
max(5)
min(1, 'a')
sum([1, 2, 3]), sum([]), sum([1], 10), sum(range(101)), sum((1, 2))
sum(['a'])
any([0, 1]), any([]), any([0]), all([1, 0]), all([]), all([1, 'a'])
sorted([3, 1, 2]), sorted('hello'), sorted([3, 1, 2], reverse=True), sorted(['bb', 'a', 'ccc'], key=len), sorted(['bb', 'a', 'ccc'], key=lambda s: -len(s)), sorted({2: 1, 1: 2}), sorted([]), sorted([1])
sorted([(2, 'a'), (1, 'b'), (2, 'A'), (1, 'a')]), sorted([(2, 'a'), (1, 'b'), (2, 'c'), (1, 'a')], key=lambda p: p[0]), sorted([(2, 'a'), (1, 'b'), (2, 'c'), (1, 'a')], key=lambda p: p[0], reverse=True)
sorted([1, 'a'])
a = [5, 2, 9]; a.sort(); a
a.sort(reverse=True); a
a.sort(key=lambda x: x % 5); a
sorted([(i * 7919) % 101 for i in range(80)])
sorted(['w' + str((i * 31) % 17) for i in range(20)])
list(reversed([1, 2, 3])), list(reversed('abc')), list(reversed(range(4)))
list(enumerate('ab')), list(enumerate('ab', 5)), list(zip([1, 2, 3], 'ab')), list(zip([], [1]))
list(map(str, [1, 2])), list(map(lambda x: x + 1, range(3))), list(filter(lambda x: x > 1, [1, 2, 3])), list(map(len, ['a', 'bb']))
ord('A'), chr(65), ord(chr(200)), chr(0), hex(255), hex(0), hex(-16), hex(4096)
ord(5)
chr(-1)
type(5) == int, type('a') == str, type([]) == list, type({}) == dict, type(()) == tuple, type(True) == bool, type(5) == str, type(range(3)) == range, type(10**10) == int
type(5), type(''), int, str, list, ValueError
isinstance(5, int), isinstance(True, int), isinstance(5, bool), isinstance('a', (int, str)), isinstance(None, int), isinstance([], (int, str)), isinstance(KeyError('a'), LookupError), isinstance(KeyError(), Exception), isinstance(ValueError(), KeyError)
ValueError('a'), str(ValueError('a')), str(ValueError()), repr(KeyError('a')), str(KeyError('a')), ValueError()
2**100, -2**100, 2**100 // 3**20, 2**100 % 10**9, -2**100 // 7, -2**100 % 7, 2**100 % -7
32767 + 1, -32768 - 1, 200 * 200, -32768 * -1, 32767 * 32767, -(-32768), -32768 // -1, 65535 - 65535 + 1
10**20 - 10**20, 10**20 + 1 - 10**20, 10**20 == 10**20, 10**20 < 10**21, -10**20 < 10**20, 10**20 > 5, 10**20 != 10**20 + 1
1 << 20, 1 << 100, (1 << 100) >> 98, -5 >> 10, 5 << 0, 1 << 15, -1 << 15, 12345678 >> 3, 2**40 >> 40
1 << -1
f'{10**12}', f'{10**12:>15}', '%s' if 0 else str(10**30), len(str(2**500))
int('99999999999999999999') + 1, 99999999999999999999, 40000, -40000, 32768, -32768, 32767
[10**10][0] in [10**10], {10**10: 1}[10**10], hash if 0 else 1
f = 1
for i in range(1, 41): f *= i
f
f // 10**30, f % 10**9, f // f, f // (f + 1), -f // (f - 1)
a, b = 0, 1
for i in range(150): a, b = b, a + b
a
def gcd(a, b):
    while b: a, b = b, a % b
    return a
gcd(f, 2**60 * 3**9), gcd(1071, 462)
1 // 0
1 % 0
10**20 // 0
-'a'
~'a'
[] - 1
None + 1
5()
'a'()
5 .x()
[1, 2, 3].index('a')
[[], {}, (), '', None]
'a' in ['b', 'a'], 'ell' in 'hello', '' in 'a', 'x' in 'hello', (1, 2) in [(1, 2)], 5 in (1, 2)
1 in 5
5 in 'a'
f'{5:3}|{"a":3}|{True}|{None}|{[1]}|{-1:4}|{255:X}|{65:c}' if 0 else 1
f'{5:q}'
f'{"a":05}' if 0 else 1
exit if 0 else 1
sum(int(c) for c in str(2**100))
words = 'the cat the dog the end'.split()
count = {}
for w in words: count[w] = count.get(w, 0) + 1
count, sorted(count.items(), key=lambda p: (-p[1], p[0]))
primes = [n for n in range(2, 60) if all([n % d for d in range(2, n)])]; primes
m = [[1, 2], [3, 4]]; [[r[i] for r in m] for i in range(2)], [x for r in m for x in r]
print('%', '\\', "\"", '\'', 'a\x41')
