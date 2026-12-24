/** int, short, byte, char, boolean: arithmetic, comparisons, jumps, arrays. */
public class Numbers {
    static final int[] V = {0, 1, -1, 2, 7, -7, 10, 255, 256, -256, 32767, -32768, 65535, 65536, 1000000, -1000000,
        0x12345678, 0x80000000, 0x7FFFFFFF, 0x80000001, 0xFF00FF00};
    static int si = 5; static byte sb = -5; static char sc = 'x'; static short ss = -300; static boolean sz = true;
    int fi; byte fb; char fc; short fs; boolean fz;

    static int mix(int h, int v) { return h * 31 + v ^ h >>> 17; }

    static void pairs() {
        for (int a : V) {
            int h = 0;
            for (int b : V) {
                h = mix(h, a + b); h = mix(h, a - b); h = mix(h, a * b);
                if (b != 0) { h = mix(h, a / b); h = mix(h, a % b); }
                h = mix(h, a & b); h = mix(h, a | b); h = mix(h, a ^ b);
                h = mix(h, a << b); h = mix(h, a >> b); h = mix(h, a >>> b);
                h = mix(h, (a < b ? 1 : 0) + (a <= b ? 2 : 0) + (a > b ? 4 : 0) + (a >= b ? 8 : 0) + (a == b ? 16 : 0) + (a != b ? 32 : 0));
            }
            h = mix(h, (a < 0 ? 1 : 0) + (a <= 0 ? 2 : 0) + (a > 0 ? 4 : 0) + (a >= 0 ? 8 : 0) + (a == 0 ? 16 : 0) + (a != 0 ? 32 : 0));
            h = mix(h, -a); h = mix(h, ~a); h = mix(h, (byte) a); h = mix(h, (short) a); h = mix(h, (char) a);
            System.out.println(a + " " + h + " " + Integer.toHexString(a) + " " + Integer.toBinaryString(a));
        }
    }

    static String table(int i) {
        switch (i) {
            case -2: return "minus two";
            case -1: return "minus one";
            case 0: return "zero";
            case 2: return "two";
            default: return "other";
        }
    }
    static int look(int i) {
        int r = 0;
        switch (i) {
            case 1000000: r += 1;
            case -5: r += 2; break;
            case 65536: r = 7; break;
            case 0x80000000: r = 8;
        }
        return r;
    }

    static int fib(int n) { return n < 2 ? n : fib(n - 1) + fib(n - 2); }
    static int many(int a, byte b, char c, short d, boolean e, int[] f, int g, int h) { return a + b + c + d + (e ? 1 : 0) + f[0] + g * h; }

    public static void main(String[] args) {
        pairs();
        for (int i = -4; i < 5; i++) System.out.print(table(i) + ",");
        System.out.println();
        int[] w = {1000000, -5, 65536, 0x80000000, 0, 1, 34464};
        for (int i : w) System.out.print(look(i) + " ");
        System.out.println();
        System.out.println(fib(12));
        System.out.println(many(1, (byte) -2, 'A', (short) -1000, true, new int[] {70000}, 300, -400));

        si += 100000; sb += 127; sc++; ss *= 200; sz = !sz;
        System.out.println(si + " " + sb + " " + sc + " " + ss + " " + sz);
        Numbers n = new Numbers();
        System.out.println(n.fi + " " + n.fb + " " + (int) n.fc + " " + n.fs + " " + n.fz);
        n.fi = -123456789; n.fb = (byte) 200; n.fc = (char) -1; n.fs = (short) 40000; n.fz = true;
        System.out.println(n.fi + " " + n.fb + " " + (int) n.fc + " " + n.fs + " " + n.fz);
        n.fi++; n.fb--; --n.fc; n.fs >>= 3; n.fz &= false; n.fi <<= 3;
        System.out.println(n.fi + " " + n.fb + " " + (int) n.fc + " " + n.fs + " " + n.fz);
        int k = n.fb++ + ++n.fs - n.fi--;
        System.out.println(k + " " + n.fb + " " + n.fs + " " + n.fi);

        byte[] b = new byte[5]; short[] s = new short[5]; char[] c = {'a', 'b', 'c'}; int[] a = new int[300]; boolean[] z = new boolean[3];
        b[1] = -1; b[4] = (byte) 128; s[2] = -1; s[4] = (short) 40000; z[2] = true; a[299] = -1; a[255] = 9; a[256] += 5;
        b[1] <<= 2; s[2]++; c[1] += 2; a[3]--; z[0] |= z[2];
        int t = 0;
        for (int i = 0; i < a.length; i++) t += a[i] * i;
        System.out.println(b[0] + " " + b[1] + " " + b[4] + " " + s[2] + " " + s[4] + " " + c[1] + " " + new String(c) + " " + z[0] + z[1] + z[2] + " " + t);
        int i = 0;
        i = i++ + ++i;
        a[i] = i = 4;
        System.out.println(i + " " + a[2] + " " + a[4]);
        int big = 0;
        for (int j = 0; j < 200; j++) { big += 1000; big -= 128; if (j % 3 == 0) continue; if (j > 150) break; big += -200; }
        System.out.println(big);
        int[][] g = new int[3][4]; int[][][] g3 = new int[2][3][2]; int[][] half = new int[2][]; int[][] lit = {{1}, {2, 3}, {}};
        g[2][3] = 5; g3[1][2][1] = 6; half[1] = lit[1];
        t = 0;
        for (int[] r : g) for (int v : r) t += v;
        for (int[][] q : g3) for (int[] r : q) for (int v : r) t += v;
        System.out.println(t + " " + g.length + g[1].length + g3[1].length + g3[1][1].length + " " + (half[0] == null) + half[1][1] + lit[2].length);
        outer:
        for (int x = 0; ; x++) { int y = 0; do { if (x * y == 42) { System.out.println(x + "*" + y); break outer; } } while (++y < 10); }
        boolean p = true, q = false;
        System.out.println((p ^ q) + " " + (p && q) + " " + (p || q) + " " + (p & !q));
        System.out.println(Math.abs(-5) + " " + Math.abs(0x80000000) + " " + Math.max(-3, 2) + " " + Math.min(-3, 2) + " " + Math.floorMod(-7, 3) + " " + Math.floorDiv(-7, 3));
        System.out.println(Integer.MAX_VALUE + 1 + " " + Integer.MIN_VALUE / -1 + " " + Integer.MIN_VALUE % -1);
        System.out.println((char) ('a' + 1) + "" + (int) 'a' + (char) 66);
    }
}
