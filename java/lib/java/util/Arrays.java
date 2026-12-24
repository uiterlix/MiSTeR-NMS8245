package java.util;

public final class Arrays {
    private Arrays() { }

    @SafeVarargs
    public static <T> List<T> asList(T... a) { return new Fixed<T>(a); }
    private static class Fixed<T> extends AbstractList<T> {
        final T[] a;
        Fixed(T[] a) { if (a == null) throw new NullPointerException(); this.a = a; }
        public int size() { return a.length; }
        public T get(int i) { return a[i]; }
        public T set(int i, T t) { T old = a[i]; a[i] = t; return old; }
    }

    public static void fill(int[] a, int v) { for (int i = 0; i < a.length; i++) a[i] = v; }
    public static void fill(byte[] a, byte v) { for (int i = 0; i < a.length; i++) a[i] = v; }
    public static void fill(char[] a, char v) { for (int i = 0; i < a.length; i++) a[i] = v; }
    public static void fill(boolean[] a, boolean v) { for (int i = 0; i < a.length; i++) a[i] = v; }
    public static void fill(Object[] a, Object v) { for (int i = 0; i < a.length; i++) a[i] = v; }

    public static int[] copyOf(int[] a, int n) { int[] b = new int[n]; msx.VM.copy(a, 0, b, 0, Math.min(n, a.length)); return b; }
    public static int[] copyOfRange(int[] a, int from, int to) {
        if (from > to) throw new IllegalArgumentException(from + " > " + to);
        if (from < 0 || from > a.length) throw new ArrayIndexOutOfBoundsException();
        int[] b = new int[to - from];
        msx.VM.copy(a, from, b, 0, Math.min(to, a.length) - from);
        return b;
    }

    public static boolean equals(int[] a, int[] b) {
        if (a == b) return true;
        if (a == null || b == null || a.length != b.length) return false;
        for (int i = 0; i < a.length; i++) if (a[i] != b[i]) return false;
        return true;
    }
    public static boolean equals(Object[] a, Object[] b) {
        if (a == b) return true;
        if (a == null || b == null || a.length != b.length) return false;
        for (int i = 0; i < a.length; i++) if (!Objects.equals(a[i], b[i])) return false;
        return true;
    }

    public static String toString(int[] a) {
        if (a == null) return "null";
        StringBuilder b = new StringBuilder("[");
        for (int i = 0; i < a.length; i++) { if (i > 0) b.append(", "); b.append(a[i]); }
        return b.append(']').toString();
    }
    public static String toString(Object[] a) { return a == null ? "null" : asList(a).toString(); }

    /** Shell's method: no memory needed, and equal numbers are all the same. */
    public static void sort(int[] a) {
        int h = 1;
        while (h < a.length / 3) h = 3 * h + 1;
        for (; h > 0; h /= 3)
            for (int i = h; i < a.length; i++) {
                int v = a[i], j = i;
                for (; j >= h && a[j - h] > v; j -= h) a[j] = a[j - h];
                a[j] = v;
            }
    }
    public static void sort(Object[] a) { sort(a, null); }
    /** What is equal stays in its order, as Java promises: merges. */
    @SuppressWarnings("unchecked")
    public static <T> void sort(T[] a, Comparator<? super T> c) {
        Comparator<Object> by = c != null ? (Comparator<Object>) c : (x, y) -> ((Comparable<Object>) x).compareTo(y);
        if (a.length > 1) merge(a, new Object[a.length], 0, a.length, by);
    }
    private static void merge(Object[] a, Object[] b, int from, int to, Comparator<Object> c) {
        if (to - from < 7) {
            for (int i = from + 1; i < to; i++) {
                Object v = a[i];
                int j = i;
                for (; j > from && c.compare(a[j - 1], v) > 0; j--) a[j] = a[j - 1];
                a[j] = v;
            }
            return;
        }
        int m = from + to >> 1, i = from, j = m;
        merge(a, b, from, m, c);
        merge(a, b, m, to, c);
        if (c.compare(a[m - 1], a[m]) <= 0) return;
        for (int k = from; k < to; k++) b[k] = j >= to || i < m && c.compare(a[i], a[j]) <= 0 ? a[i++] : a[j++];
        for (int k = from; k < to; k++) a[k] = b[k];
    }
}
