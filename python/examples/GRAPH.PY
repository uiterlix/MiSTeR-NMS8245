# Two waves, in SCREEN 5
screen(5)
line(0, 106, 255, 106, 14)
line(128, 0, 128, 211, 14)
for x in range(0, 256, 2):
    a = (x - 128) / 20
    plot(x, 106 - int(sin(a) * 60), 10)
    if a: plot(x, 106 - int(sin(a * 3) / a * 40), 7)
locate(8, 8)
print('sin(x) and sin(3x)/x')
while not key(): pass
screen(0)
