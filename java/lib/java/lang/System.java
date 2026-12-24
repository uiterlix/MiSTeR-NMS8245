package java.lang;

public final class System {
    private System() { }
    public static final java.io.PrintStream out = new java.io.PrintStream(), err = out;

    public static void arraycopy(Object from, int at, Object to, int toAt, int count) {
        if (from == null || to == null) throw new NullPointerException();
        int k = msx.VM.kind(from), n = msx.VM.kind(to);
        if (k == 0 || k != n) throw new ArrayStoreException("arraycopy: not arrays of the same type");
        if (at < 0 || toAt < 0 || count < 0 || at > length(from, k) - count || toAt > length(to, k) - count)
            throw new ArrayIndexOutOfBoundsException("arraycopy: " + at + ", " + toAt + ", " + count);
        if (k < 5) msx.VM.copy(from, at, to, toAt, count);
        else {
            Object[] a = (Object[]) from, b = (Object[]) to;    // every element must fit in there
            if (a == b) msx.VM.copy(from, at, to, toAt, count);
            else for (int i = 0; i < count; i++) b[toAt + i] = a[at + i];
        }
    }
    private static int length(Object o, int kind) {
        if (kind == 1) return o instanceof byte[] ? ((byte[]) o).length : ((boolean[]) o).length;
        if (kind == 2) return ((char[]) o).length;
        if (kind == 3) return ((short[]) o).length;
        if (kind == 4) return ((int[]) o).length;
        return ((Object[]) o).length;
    }

    public static int identityHashCode(Object o) { return o == null ? 0 : msx.VM.address(o); }
    public static void gc() { msx.VM.free(); }
    public static void exit(int status) { msx.VM.exit(); }
}
