import msx.MSX;
import java.util.ArrayDeque;
import java.util.Random;

/** A worm. Arrows or a joystick steer, ESC stops. */
public class Worm {
    static final int W = 32, H = 24, SIZE = 8, TOP = 20;        // squares of eight dots
    static final int BACK = 1, FIELD = 4, SKIN = 3, EYES = 11, FOOD = 8;

    enum Way {
        UP(0, -1), RIGHT(1, 0), DOWN(0, 1), LEFT(-1, 0);
        final int dx, dy;
        Way(int dx, int dy) { this.dx = dx; this.dy = dy; }
        boolean opposite(Way w) { return dx == -w.dx && dy == -w.dy; }
    }

    final boolean[] taken = new boolean[W * H];
    final ArrayDeque<Integer> body = new ArrayDeque<>();
    final Random random = new Random();
    Way way = Way.RIGHT;
    int head = 12 * W + 5, food, score, beep;
    boolean quit;

    static void square(int at, int colour) {
        int x = at % W * SIZE, y = at / W * SIZE + TOP;
        MSX.box(x, y, x + SIZE - 2, y + SIZE - 2, colour);
    }

    void feed() {
        do food = random.nextInt(W * H); while (taken[food]);
        square(food, FOOD);
    }

    void grow(int at) {
        if (!body.isEmpty()) square(head, SKIN);
        body.addLast(at);
        taken[at] = true;
        square(at, EYES);
        head = at;
    }

    void steer() {
        while (true) {
            int k = MSX.key();
            if (k == 0) break;
            if (k == 27) quit = true;
        }
        for (int i = 0; i < 2; i++) {
            int s = MSX.stick(i);
            if (s % 2 == 0) continue;
            Way to = Way.values()[s / 2];
            if (!to.opposite(way)) way = to;
        }
    }

    void showScore() {
        MSX.box(56, 4, 90, 11, BACK);
        MSX.locate(8, 4);
        System.out.print("SCORE " + score);
    }

    /** One step; false when it was the last. */
    boolean step() {
        steer();
        int x = head % W + way.dx, y = head / W + way.dy, at = y * W + x;
        if (quit || x < 0 || y < 0 || x >= W || y >= H) return false;
        if (beep > 0 && --beep == 0) MSX.sound(0, 0, 0);
        if (at == food) {
            score++;
            grow(at);
            MSX.sound(0, 440 + score * 20, 12);
            beep = 2;
            feed();
            showScore();
            return true;
        }
        int tail = body.removeFirst();
        taken[tail] = false;
        square(tail, FIELD);
        if (taken[at]) return false;
        grow(at);
        return true;
    }

    int play() {
        MSX.cls();
        MSX.box(0, TOP, 255, TOP + H * SIZE - 1, FIELD);
        for (int i = 3; i > 0; i--) grow(head + 1);
        feed();
        showScore();
        int next = MSX.ticks();
        while (step()) {
            next += Math.max(7 - score / 5, 2);
            while ((short) (MSX.ticks() - next) < 0) { }
        }
        for (int hz = 400; hz > 60; hz -= 20) {
            MSX.sound(0, hz, 13);
            MSX.sleep(20);
        }
        MSX.sound(0, 0, 0);
        return score;
    }

    static void text(int x, int y, String s) {
        MSX.locate(x, y);
        System.out.print(s);
    }

    public static void main(String[] args) {
        int best = 0;
        MSX.color(15, BACK, BACK);
        MSX.screen(5);
        while (true) {
            MSX.cls();
            text(104, 60, "W O R M");
            text(92, 84, "BEST: " + best);
            text(48, 120, "SPACE: GO     ESC: STOP");
            int k;
            do k = MSX.key(); while (k != ' ' && k != 27 && !MSX.trig(1));
            if (k == 27) break;
            best = Math.max(best, new Worm().play());
        }
        MSX.color(15, 4, 4);
        MSX.screen(0);
    }
}
