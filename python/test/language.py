1
1+2*3
-7//2, -7%3, 7//-2, 7%-3, 2**10, -2**2, (-2)**2, 2**3**2
1<2<3, 1<3<2, 3>2>1>0, 1==1!=2
not 1, not 0, not 1==2
1 and 2, 0 and 2, 1 or 2, 0 or 2, 0 or 0 and 1, not 0 or 1
5&3, 5|3, 5^3, ~5, 1<<4, 256>>3, -9>>1
0x1f, 0xFF, 0x0
True, False, None
None
True+True
1 if 2 else 3
1 if 0 else 2 if 0 else 3
'abc', "it's", 'say "hi"', 'both \' and "', 'a\nb\t\\'
'abc'+'def'*2
x = 5
x
x += 2; x -= 1; x *= 10; x //= 7; x %= 5; x **= 3; x <<= 2; x >>= 1; x |= 1; x &= 7; x ^= 2
x
a = b = c = 4
a, b, c
a, b = b, 9
a, b
(a, b), c = (1, 2), 3
a, b, c
[a, b] = 'xy'
a + b
a, = [7]
a
a, b = 1
a, b = 1, 2, 3
()
(1,)
(1, 2)
1, 2
[1, 2, [3, 'x']]
{}
{1: 2, 'a': [3], (1, 2): None}
if x: print('yes')
else: print('no')
if x == 99:
    print('a')
elif x == 5:
    print('b')
else:
    print('c')
if 0:
    pass
elif 1: print('d')
i = 0
while i < 5:
    i += 1
    if i == 2: continue
    if i == 4: break
    print(i)
else:
    print('never')
while i < 7:
    i += 1
else:
    print('else', i)
for i in range(3): print(i, end=' ')
for i in range(10, 0, -3): print(i, end=' ')
for i in range(5):
    for j in range(5):
        if j == 2: break
        if i == j: continue
        print(i, j)
    else:
        print('no')
    if i == 3: break
else:
    print('no')
for c in 'abc': print(c)
for a, b in [(1, 2), (3, 4)]: print(a + b)
for i, (a, b) in enumerate([(1, 2), (3, 4)]): print(i, a, b)
for x in []: print(x)
else: print('empty')
def f(a, b=2, c=3):
    return a, b, c
f(1), f(1, 5), f(1, c=9), f(c=1, a=2), f(1, 2, 4)
f()
f(1, 2, 3, 4)
f(1, a=2)
f(1, z=2)
def fact(n):
    if n < 2: return 1
    return n * fact(n - 1)
fact(7), fact(20), fact(30)
def fib(n): return n if n < 2 else fib(n-1) + fib(n-2)
[fib(i) for i in range(12)]
def g():
    pass
g()
print(g())
def counter():
    n = 0
    def inc(by=1):
        nonlocal n
        n += by
        return n
    return inc
k = counter()
k(), k(), k(10)
m = counter()
m(), k()
def adders(): return [lambda x, i=i: x + i for i in range(3)]
[h(10) for h in adders()]
def late(): return [lambda: i for i in range(3)]
[h() for h in late()]
glob = 1
def setit():
    global glob, newone
    glob = 5
    newone = 6
setit()
glob, newone
def noset():
    glob = 77
    return glob
noset(), glob
def unb():
    print(zz)
    zz = 1
unb()
def unb2():
    if 0: q = 1
    return q
unb2()
nothere
def nothere2(): return nothere3
nothere2()
(lambda: 5)(), (lambda x: x * 2)(4), (lambda x, y=3: x * y)(2)
add = lambda a, b: a + b
add('a', 'b'), add(2, 3)
[x * x for x in range(6) if x % 2]
[(x, y) for x in range(3) for y in range(x)]
[[y for y in range(x)] for x in range(4)]
{x: x * x for x in range(4)}
{a: b for a, b in [(1, 2), (3, 4)] if a > 1}
sum(x for x in range(10))
sum([x for x in range(10)])
max(len(w) for w in ['a', 'bcd', 'ef'])
', '.join(str(i) for i in range(5))
x = 'outer'
[x for x in range(3)]
x
def comp(n):
    k = 3
    return [i * k + n for i in range(n) if i != k - 2]
comp(4)
def comp2(a): return {i: [i + j + a for j in a2] for i in range(2) for a2 in [[1, 2]]}
comp2(5)
def nest():
    r = []
    for i in range(3):
        for j in [k for k in range(i)]:
            r.append((i, j))
    return r
nest()
name = 'World'; n = 42; neg = -5
f'Hello {name}!'
f'{n}{name}', f'', f'plain', f'{{}}', f'{{{n}}}'
f'{n:5}|{n:<5}|{n:>5}|{n:^6}|{n:05}|{neg:05}|{n:x}'
f'{name:10}|{name:>10}|{name:^9}|{name:3}|'
f'{n + 1} {[1, "a"]} {max(3, 4)} { {1: 2}[1] }'
f"{'x' if n else 'y'}"
f'{name}' + 'x' f''
try:
    1 // 0
except ZeroDivisionError:
    print('zero')
try:
    [1][5]
except (KeyError, IndexError) as e:
    print('index')
try:
    int('x')
except KeyError:
    print('no')
except:
    print('any')
else:
    print('no')
finally:
    print('finally')
try:
    print('fine')
except:
    print('no')
else:
    print('else')
finally:
    print('finally')
def fin(x):
    try:
        if x == 1: return 'ret'
        if x == 2: raise ValueError('v')
        if x == 3: 1 // 0
        print('end')
    except ValueError as e:
        print('caught', e)
        return 'exc'
    finally:
        print('fin', x)
    return 'last'
fin(0), fin(1), fin(2)
fin(3)
def loopfin():
    for i in range(4):
        try:
            if i == 1: continue
            if i == 3: break
            print(i)
        finally:
            print('f', i)
    return 'done'
loopfin()
def nestfin():
    try:
        try:
            return 1
        finally:
            print('a')
    finally:
        print('b')
nestfin()
def override():
    try:
        return 1
    finally:
        return 2
override()
def reraise():
    try:
        raise KeyError('k')
    except KeyError as e:
        print(type(e) == KeyError, e)
        raise
try:
    reraise()
except LookupError as e:
    print('again', repr(e))
e
raise ValueError
raise ValueError('oops')
raise ValueError('a')
raise 5
assert 1
assert 1 == 2
assert 0, 'text'
try:
    assert 0, 'text'
except AssertionError as err: print(err)
def deep(n): return deep(n + 1)
try: deep(0)
except RecursionError: print('deep')
s = 'a' 'b'
if 1:
    if 0:
        print('x')
    else:
        # comment
        print('y')   # more

    print('z')
def comments():
# not indented
    x = 1

    y = 2
    return x + y
comments()
z = [1,
  2,
  3]
z
z[1:
  ]
t = (1 +
  2)
t
x = 3; print(x); x
if 1: x = 4; print(x); x
del x
x
del nope
abs
len = 5
len
del len
len('abc')
1 2
(1
  +
x = = 2
5 = x
f(1) = 2
def (x): pass
for in x: pass
break
continue
return 1
'abc
1 +
x = [1, 2
  ]
x
'\q'
$
print(1); 1 // 0; print(2)
print(1, end=''); 1 // 0
print()
print(1, 'a', [1, 'a'], None, True, sep='-')
print('a', 'b', sep='', end='!\n')
print(1, foo=2)
y = input()
#< hello
y
int(input('n? ')) + 1
#< 41
x = y = [1]; x is y, x is not y, [1] is [1], None is None, 1 is not None
x += [2]; y
x = 1, 2; x += 3,; x
def rec():
    def inner(n): return 0 if n == 0 else 1 + inner(n - 1)
    return inner(10)
rec()
def dflt(a=[]):
    a.append(1); return a
dflt(), dflt()
def many(a, b, c, d, e, f, g, h): return a + b * c - d + e * f - g + h
many(1, 2, 3, 4, 5, 6, 7, 8), many(h=1, g=2, f=3, e=4, d=5, c=6, b=7, a=8)
def one(): return 1,
one()
def aug():
    d = {1: [1, 2]}
    d[1][0] += 5; d[1] += [3]; d[2] = 0; d[2] -= 1
    return d
aug()
def swp(a):
    a[0], a[1] = a[1], a[0]
    i = 0
    i, a[i] = 1, 9
    return a
swp([1, 2, 3])
def delit():
    a = [1, 2, 3]; b = 5; d = {1: 2}
    del a[0], b, d[1]
    print(a, d)
    return b
delit()
def tryfor(xs):
    out = []
    for x in xs:
        try:
            out.append(10 // x)
        except ZeroDivisionError:
            out.append('z'); continue
        except TypeError as e:
            out.append('t')
        else:
            out.append('ok')
    return out
tryfor([1, 0, 'a', 5])
def cond(a): return 'neg' if a < 0 else 'zero' if a == 0 else 'pos'
cond(-1), cond(0), cond(1)
1 if 1 else 1 // 0, 0 and 1 // 0, 1 or 1 // 0
[1, 2, 3][0 if 0 else 1], (1, 2)[1], 'abc'[1], {1: 5}[1]
x = [[0] * 3 for i in range(2)]; x[1][2] = 5; x
(1 < 2) < 3, 1 < (2 < 3)
1 in [1, 2], 5 not in [1, 2], 'b' in 'abc', 1 in {1: 2}, 3 in range(5)
