def guess():
    n = randint(1, 100)
    turns = 0
    print('I think of a number from 1 to 100.')
    while True:
        try:
            g = int(input('Your guess? '))
        except ValueError:
            print('That is no number.')
            continue
        turns += 1
        if g == n: break
        print('Too low.' if g < n else 'Too high.')
    print(f'Right, in {turns} turns!')

guess()
