package msx;

/** What the machine (vm.asm) and the library need of each other. */
public final class VM {
    private VM() { }

    public static native void write(byte[] b, int offset, int count);
    public static native void copy(Object from, int at, Object to, int to_at, int count);
    /** 0 for an object that is no array, 1 byte or boolean, 2 char, 3 short, 4 int, 5 references. */
    public static native int kind(Object o);
    public static native String name(Object o);
    public static native int address(Object o);
    public static native int free();
    public static native void exit();
    public static native Object clone(Object array);
    public static native int digits(int n, byte[] b);

    // The machine calls these when something goes wrong.
    static void npe() { throw new NullPointerException(); }
    static void zero() { throw new ArithmeticException("/ by zero"); }
    static void index(int i, int length) { throw new ArrayIndexOutOfBoundsException("Index " + i + " out of bounds for length " + length); }
    static void neg(int n) { throw new NegativeArraySizeException(String.valueOf(n)); }
    static void cast(Object o) { throw new ClassCastException(name(o)); }
    static void store(Object o) { throw new ArrayStoreException(name(o)); }

    static void uncaught(Throwable t) {
        System.out.println("Exception in thread \"main\" " + t);
    }
}
