/* A program file: lines go on in ways
   that a line at the prompt can not. */
const list = [5, 3, 9]
  .map(x => x * 2)
  .filter(x => x > 6)

print(list)

function kind(n)
{
  if (n < 0)
    return 'negative'
  else if (n === 0)
    return 'zero'
  else
  {
    return 'positive'
  }
}

print(kind(-1), kind(0),
      kind(1))

let total = 1
  + 2
  + 3
print(total)
const word = total > 5
  ? 'big'
  : 'small'
print(word)

if (total === 6) {
  print('six')
}
else {
  print('not six')
}

try {
  throw new Error('oops')
}
catch (e) {
  print(e.message)
}
finally {
  print('done')
}

let i = 0
do {
  i++
}
while (i < 5)
print(i)

const text = `two
lines { ( [ ${list
  .length}`
print(text)
const o = {
  name: 'x',   // a brace in a comment: {
  f(a) { return a + '}' },
  list: [
    1,
    2.5
  ]
}
print(o.f('{'), o.list)
switch (i) {
  case 4:
    print('four')
    break
  case 5:
    print('five')
}
5 + 5
print('ready');
