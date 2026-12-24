package java.lang;

public final class Integer extends Number implements Comparable<Integer> {
    public static final int MIN_VALUE = 0x80000000, MAX_VALUE = 0x7FFFFFFF;
    private final int value;

    public Integer(int value) { this.value = value; }
    /** Java promises the same object for the numbers -128 to 127. */
    public static Integer valueOf(int i) {
        if (i < -128 || i > 127) return new Integer(i);
        Integer[] a = Small.all;
        Integer n = a[i + 128];
        return n != null ? n : (a[i + 128] = new Integer(i));
    }
    private static class Small { static final Integer[] all = new Integer[256]; }

    public int intValue() { return value; }
    public int hashCode() { return value; }
    public boolean equals(Object o) { return o instanceof Integer && ((Integer) o).value == value; }
    public int compareTo(Integer o) { return compare(value, o.value); }
    public String toString() { return toString(value); }

    public static int compare(int a, int b) { return a < b ? -1 : a == b ? 0 : 1; }
    public static int max(int a, int b) { return a >= b ? a : b; }
    public static int min(int a, int b) { return a <= b ? a : b; }
    public static int sum(int a, int b) { return a + b; }

    public static int bitCount(int i) {
        int n = 0;
        for (; i != 0; i &= i - 1) n++;
        return n;
    }

    public static String toString(int i) {
        byte[] b = new byte[11];
        int at = msx.VM.digits(i, b);
        byte[] v = new byte[11 - at];
        msx.VM.copy(b, at, v, 0, v.length);
        return new String(v, true);
    }

    public static String toHexString(int i) { return bits(i, 4); }
    public static String toBinaryString(int i) { return bits(i, 1); }
    private static String bits(int i, int shift) {
        int n = 1;
        while (n * shift < 32 && i >>> n * shift != 0) n++;
        byte[] v = new byte[n];
        while (n > 0) {
            int d = i & (1 << shift) - 1;
            v[--n] = (byte) (d < 10 ? '0' + d : 'a' - 10 + d);
            i >>>= shift;
        }
        return new String(v, true);
    }

    public static int parseInt(String s) {
        if (s == null) throw new NumberFormatException("Cannot parse null string: null");
        int n = s.length(), i = 0, r = 0;
        boolean neg = false;
        if (n > 0 && (s.charAt(0) == '-' || s.charAt(0) == '+')) { neg = s.charAt(0) == '-'; i = 1; }
        if (i == n) bad(s);
        while (i < n) {                     // below zero: there is one number more there
            int d = s.charAt(i++) - '0';
            if (d < 0 || d > 9 || r < MIN_VALUE / 10) bad(s);
            r *= 10;
            if (r < MIN_VALUE + d) bad(s);
            r -= d;
        }
        if (!neg && r == MIN_VALUE) bad(s);
        return neg ? r : -r;
    }
    private static void bad(String s) {
        throw new NumberFormatException("For input string: \"" + s + "\"");
    }
}
