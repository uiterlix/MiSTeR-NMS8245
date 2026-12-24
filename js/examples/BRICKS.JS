// Bricks, in SCREEN 5: the cursor keys or joystick 1 move the bat
const COLORS = [8, 9, 11, 3, 5]
const WIDE = 16, HIGH = 8, TOP = 24, BAT = 32, FLOOR = 200

function wall() {
  const bricks = []
  for (let r = 0; r < COLORS.length; r++) {
    const row = []
    for (let c = 0; c < 16; c++) {
      row.push(true)
      box(c * WIDE, TOP + r * HIGH, c * WIDE + WIDE - 2, TOP + r * HIGH + HIGH - 2, COLORS[r])
    }
    bricks.push(row)
  }
  return bricks
}

// Is there a brick at this place? Then it goes.
function hit(bricks, x, y) {
  const r = (y - TOP) >> 3, c = x >> 4
  if (y < TOP || r >= COLORS.length || !bricks[r][c]) return false
  bricks[r][c] = false
  box(c * WIDE, TOP + r * HIGH, c * WIDE + WIDE - 2, TOP + r * HIGH + HIGH - 2, 1)
  return true
}

function game() {
  color(15, 1, 1)
  screen(5)
  const bricks = wall()
  let bat = 112, x = 72, y = 120, dx = 3, dy = 4, left = 80
  box(bat, FLOOR, bat + BAT - 1, FLOOR + 3, 15)
  while (left > 0 && y < FLOOR + 4) {
    const t = ticks()
    const s = stick(0) || stick(1)
    if (s === 3 && bat < 256 - BAT) {
      box(bat, FLOOR, bat + 7, FLOOR + 3, 1)
      bat += 8
      box(bat + BAT - 8, FLOOR, bat + BAT - 1, FLOOR + 3, 15)
    } else if (s === 7 && bat > 0) {
      box(bat + BAT - 8, FLOOR, bat + BAT - 1, FLOOR + 3, 1)
      bat -= 8
      box(bat, FLOOR, bat + 7, FLOOR + 3, 15)
    }
    box(x, y, x + 3, y + 3, 1)
    x += dx
    y += dy
    if (x < 0 || x > 252) { dx = -dx; x += 2 * dx }
    if (y < 4) { dy = -dy; y += 2 * dy }
    if (hit(bricks, x + 1, y + 1)) {
      left--
      dy = -dy
      sound(0, 600)
    } else if (dy > 0 && y > FLOOR - 5 && x > bat - 4 && x < bat + BAT) {
      dy = -dy
      y = FLOOR - 5
      dx = ((x + 2 - bat) >> 2) - 4 || 1
      sound(0, 300)
    } else sound(0, 0)
    box(x, y, x + 3, y + 3, 15)
    while (ticks() - t < 2);
  }
  sound(0, left ? 110 : 1200)
  sleep(400)
  sound(0, 0)
  screen(0)
  print('Bricks:', 80 - left)
}

do {
  game()
} while (input('Again? ').toLowerCase() === 'y')
