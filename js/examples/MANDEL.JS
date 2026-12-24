// The Mandelbrot set, in SCREEN 5, coarse first: each round has dots half as wide
const COLORS = [4, 5, 7, 13, 9, 11, 10, 3]

function depth(x, y) {
  let a = 0, b = 0
  for (let i = 0; i < 16; i++) {
    const p = a * a, q = b * b
    if (p + q > 4) return i
    b = 2 * a * b + y
    a = p - q + x
  }
  return 16
}

function round(size, first) {
  for (let y = 0; y < 212; y += size)
    for (let x = 0; x < 256; x += size) {
      if (!first && x % (2 * size) === 0 && y % (2 * size) === 0) continue
      const n = depth(x / 85 - 2.2, (y - 106) / 85)
      box(x, y, Math.min(x + size - 1, 255), Math.min(y + size - 1, 211), n === 16 ? 1 : COLORS[n % 8])
      if (key()) return true
    }
  return false
}

color(15, 1, 1)
screen(5)
let stop = round(16, true)
for (let size = 8; size > 0 && !stop; size >>= 1) stop = round(size, false)
while (!stop && !key());
screen(0)
