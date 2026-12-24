// A number to guess
function guess() {
  const n = Math.floor(Math.random() * 100) + 1
  let turns = 0
  print('I think of a number from 1 to 100.')
  while (true) {
    const g = Number(input('Your guess? '))
    if (!Number.isInteger(g) || g === 0) {
      print('That is no number.')
      continue
    }
    turns++
    if (g === n) break
    print(g < n ? 'Too low.' : 'Too high.')
  }
  print(`Right, in ${turns} turns!`)
}

guess()
