# Snake, in SCREEN 5: the cursor keys or joystick 1 steer
STEPS = {1: (0, -1), 3: (1, 0), 5: (0, 1), 7: (-1, 0)}

def block(p, c):
    x, y = p[0] * 8, p[1] * 8
    box(x, y, x + 6, y + 6, c)

def food(snake):
    while True:
        p = randint(1, 30), randint(2, 24)
        if p not in snake: return p

def game():
    color(15, 1, 1)
    screen(5)
    box(0, 8, 255, 207, 5)
    box(8, 16, 247, 199, 1)
    snake = [(8, 12), (7, 12), (6, 12)]
    for p in snake: block(p, 3)
    dx, dy, score = 1, 0, 0
    apple = food(snake)
    block(apple, 8)
    while True:
        t = ticks()
        while ticks() - t < 5:
            s = STEPS.get(stick(0) or stick(1))
            if s and (s[0] != -dx or s[1] != -dy): dx, dy = s
        head = snake[0][0] + dx, snake[0][1] + dy
        if head in snake or not (1 <= head[0] <= 30 and 2 <= head[1] <= 24): break
        snake.insert(0, head)
        block(head, 3)
        if head == apple:
            score += 1
            sound(0, 880)
            apple = food(snake)
            block(apple, 8)
        else:
            sound(0, 0)
            block(snake.pop(), 1)
    sound(0, 110)
    sleep(400)
    sound(0, 0)
    screen(0)
    print('Score:', score)

while True:
    game()
    if input('Again? ').lower() != 'y': break
