package java.io;

/** System.out: the screen. */
public class PrintStream {
    private static final byte[] NL = {'\n'};
    private final byte[] one = new byte[1];

    public void print(String s) {
        if (s == null) s = "null";
        byte[] v = s.getBytes();
        msx.VM.write(v, 0, v.length);
    }
    public void print(char c) { print(String.valueOf(c)); }
    public void print(int i) {
        byte[] b = new byte[11];
        int at = msx.VM.digits(i, b);
        msx.VM.write(b, at, 11 - at);
    }
    public void print(boolean b) { print(b ? "true" : "false"); }
    public void print(Object o) { print(String.valueOf(o)); }
    public void print(char[] c) { print(new String(c)); }
    public void write(int b) { one[0] = (byte) b; msx.VM.write(one, 0, 1); }

    public void println() { msx.VM.write(NL, 0, 1); }
    public void println(String s) { print(s); println(); }
    public void println(char c) { print(c); println(); }
    public void println(int i) { print(i); println(); }
    public void println(boolean b) { print(b); println(); }
    public void println(Object o) { print(String.valueOf(o)); println(); }
    public void println(char[] c) { print(c); println(); }
    public void flush() { }
}
