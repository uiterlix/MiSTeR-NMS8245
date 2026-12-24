package msx;

/** What an MSX2 has and other computers do not. */
public final class MSX {
    private MSX() { }

    /** A key that has been pressed, 0 if there is none. Arrows: 28 right, 29 left, 30 up, 31 down. */
    public static native int key();
    /** Waits for a key. */
    public static native int waitKey();
    /** Cursor keys (0) or joystick 1 or 2: 0 nothing, 1 up, 2 up and right, 3 right, and so on to 8. */
    public static native int stick(int n);
    /** The space bar (0) or a button of joystick 1 (1, 3) or 2 (2, 4). */
    public static native boolean trig(int n);
    /** What is typed until RETURN. */
    public static String readLine() {
        byte[] b = new byte[255];
        return new String(b, 0, input(b));
    }
    private static native int input(byte[] b);

    /** SCREEN of BASIC: 0 is text, 80 wide; 5 to 8 are pictures, also for text. */
    public static void screen(int mode) {
        if (mode < 0 || mode > 8) throw new IllegalArgumentException("screen " + mode);
        mode(mode);
    }
    private static native void mode(int mode);
    /** Of text, behind it, and around it. */
    public static native void color(int text, int back, int border);
    /** Clears the screen. */
    public static void cls() { System.out.write(12); }
    /** To column x and line y of the screen, from 0; to a dot of a picture. */
    public static void locate(int x, int y) {
        if (x < 0 || y < 0 || x > 511 || y > 255) throw new IllegalArgumentException("locate " + x + ", " + y);
        cursor(x, y);
    }
    private static native void cursor(int x, int y);
    /** Shows the cursor while there is no input, or not. */
    public static void showCursor(boolean on) { System.out.print(on ? "\u001by5" : "\u001bx5"); }

    /** In SCREEN 5 to 8. What is outside to the right goes on at the left. */
    public static native void plot(int x, int y, int colour);
    public static native void line(int x1, int y1, int x2, int y2, int colour);
    /** A box from corner to corner, filled. */
    public static native void box(int x1, int y1, int x2, int y2, int colour);

    /** Channel 0, 1 or 2 plays so many Hz until something else is asked, volume 0 to 15. */
    public static void sound(int channel, int hz, int volume) {
        if (channel < 0 || channel > 2) throw new IllegalArgumentException("sound " + channel);
        tone(channel, hz, volume);
    }
    private static native void tone(int channel, int hz, int volume);

    /** Goes up 50 times a second, and starts at 0 again after 65535. */
    public static native int ticks();
    /** Does nothing for so many thousandths of a second, in steps of 20. */
    public static void sleep(int ms) { pause((ms + 10) / 20); }
    private static native void pause(int ticks);
    /** Seconds since midnight, by the clock. */
    public static int time() {
        out(0xB4, 13);
        out(0xB5, in(0xB5) & 12);
        while (true) {
            int s = clock(0);
            int t = (clock(4) * 60 + clock(2)) * 60 + s;
            if (s == clock(0)) return t;
        }
    }
    private static int clock(int n) {
        out(0xB4, n + 1);
        int tens = in(0xB5) & 7;
        out(0xB4, n);
        return tens * 10 + (in(0xB5) & 15);
    }

    /** A byte of the memory; page 0 to 2 are the program's own. */
    public static native int peek(int address);
    public static native void poke(int address, int value);
    /** A byte of the first 64 KB of video memory. */
    public static native int vpeek(int address);
    public static native void vpoke(int address, int value);
    /** The processor's ports. */
    public static native int in(int port);
    public static native void out(int port, int value);
}
