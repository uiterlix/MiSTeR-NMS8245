package java.util;

/** The same numbers as Java's own for the same seed, from 48 bits in three parts. */
public class Random {
    private int high, mid, low;                 // 16 bits each

    public Random() { this(msx.MSX.time() * 31 + (msx.MSX.ticks() << 16)); }
    /** (An int: there is no long.) */
    public Random(int seed) { setSeed(seed); }
    public void setSeed(int seed) {
        low = (seed ^ 0xE66D) & 0xFFFF;
        mid = (seed >>> 16) ^ 0xDEEC;
        high = (seed < 0 ? 0xFFFF : 0) ^ 5;
    }
    protected int next(int bits) {              // * 0x5DEECE66D + 11
        int l = low * 0xE66D, k = l >>> 16;
        l = (l & 0xFFFF) + 11;
        int a = low * 0xDEEC, b = mid * 0xE66D;
        int s = k + (l >>> 16) + (a & 0xFFFF) + (b & 0xFFFF);
        high = (s >>> 16) + (a >>> 16) + (b >>> 16) + low * 5 + mid * 0xDEEC + high * 0xE66D & 0xFFFF;
        mid = s & 0xFFFF;
        low = l & 0xFFFF;
        return (high << 16 | mid) >>> 32 - bits;
    }
    public int nextInt() { return high32(); }
    private int high32() { next(31); return high << 16 | mid; }
    public int nextInt(int n) {
        if (n <= 0) throw new IllegalArgumentException("bound must be positive");
        int r = next(31), m = n - 1;
        if ((n & m) == 0) return m == 0 ? 0 : r >>> 31 - Integer.bitCount(m);
        for (int u = r; u - (r = u % n) + m < 0; u = next(31)) { }
        return r;
    }
    public int nextInt(int from, int to) { return from + nextInt(to - from); }
    public boolean nextBoolean() { return next(1) != 0; }
}
