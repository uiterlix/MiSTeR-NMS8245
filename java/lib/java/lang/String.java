package java.lang;

/** Text. Its characters are bytes: those above 255 do not exist here. */
public final class String implements CharSequence, Comparable<String> {
    final byte[] value;             // link.py makes the strings of a program

    /** Shares the array, of which nobody else may change the contents. */
    String(byte[] value, boolean shared) { this.value = value; }
    public String() { this(new byte[0], true); }
    public String(String s) { this(s.value, true); }
    public String(char[] c) { this(c, 0, c.length); }
    public String(char[] c, int offset, int count) {
        if (offset < 0 || count < 0 || offset > c.length - count)
            throw new StringIndexOutOfBoundsException("offset " + offset + ", count " + count + ", length " + c.length);
        byte[] v = new byte[count];
        for (int i = 0; i < count; i++) v[i] = latin(c[offset + i]);
        value = v;
    }

    public String(byte[] b, int offset, int count) { this(new byte[count], true); System.arraycopy(b, offset, value, 0, count); }

    static byte latin(char c) {
        if (c > 255) throw new IllegalArgumentException("character " + (int) c);
        return (byte) c;
    }

    public int length() { return value.length; }
    public boolean isEmpty() { return value.length == 0; }

    public char charAt(int i) {
        if (i < 0 || i >= value.length)
            throw new StringIndexOutOfBoundsException("Index " + i + " out of bounds for length " + value.length);
        return (char) (value[i] & 255);
    }

    public String toString() { return this; }

    public int hashCode() {
        int h = 0;
        for (byte b : value) h = 31 * h + (b & 255);
        return h;
    }

    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof String)) return false;
        byte[] a = value, b = ((String) o).value;
        int n = a.length;
        if (n != b.length) return false;
        for (int i = 0; i < n; i++) if (a[i] != b[i]) return false;
        return true;
    }

    public boolean equalsIgnoreCase(String s) { return s != null && length() == s.length() && toLowerCase().equals(s.toLowerCase()); }

    public int compareTo(String s) {
        byte[] a = value, b = s.value;
        int n = Math.min(a.length, b.length);
        for (int i = 0; i < n; i++) if (a[i] != b[i]) return (a[i] & 255) - (b[i] & 255);
        return a.length - b.length;
    }

    public String substring(int from) { return substring(from, value.length); }

    public String substring(int from, int to) {
        if (from < 0 || to > value.length || from > to)
            throw new StringIndexOutOfBoundsException("Range [" + from + ", " + to + ") out of bounds for length " + value.length);
        if (from == 0 && to == value.length) return this;
        byte[] v = new byte[to - from];
        msx.VM.copy(value, from, v, 0, to - from);
        return new String(v, true);
    }

    public String concat(String s) {
        int n = value.length, m = s.value.length;
        if (m == 0) return this;
        byte[] v = new byte[n + m];
        msx.VM.copy(value, 0, v, 0, n);
        msx.VM.copy(s.value, 0, v, n, m);
        return new String(v, true);
    }

    public int indexOf(int c) { return indexOf(c, 0); }
    public int indexOf(int c, int from) {
        for (int i = from < 0 ? 0 : from; i < value.length; i++) if ((value[i] & 255) == c) return i;
        return -1;
    }
    public int lastIndexOf(int c) {
        int i = value.length - 1;
        while (i >= 0 && (value[i] & 255) != c) i--;
        return i;
    }
    public int indexOf(String s) { return indexOf(s, 0); }
    public int indexOf(String s, int from) {
        int last = value.length - s.value.length;
        if (from < 0) from = 0;
        for (int i = from; i <= last; i++) if (startsWith(s, i)) return i;
        return s.value.length == 0 ? value.length : -1;
    }
    public boolean contains(CharSequence s) { return indexOf(s.toString()) >= 0; }
    public boolean startsWith(String s) { return startsWith(s, 0); }
    public boolean startsWith(String s, int at) {
        byte[] a = value, b = s.value;
        if (at < 0 || at > a.length - b.length) return false;
        for (int i = 0; i < b.length; i++) if (a[at + i] != b[i]) return false;
        return true;
    }
    public boolean endsWith(String s) { return startsWith(s, value.length - s.value.length); }

    public String toUpperCase() {
        byte[] v = new byte[value.length];
        for (int i = 0; i < v.length; i++) v[i] = (byte) Character.toUpperCase((char) (value[i] & 255));
        return new String(v, true);
    }
    public String toLowerCase() {
        byte[] v = new byte[value.length];
        for (int i = 0; i < v.length; i++) v[i] = (byte) Character.toLowerCase((char) (value[i] & 255));
        return new String(v, true);
    }

    public String replace(char a, char b) {
        byte[] v = new byte[value.length];
        for (int i = 0; i < v.length; i++) v[i] = (value[i] & 255) == a ? latin(b) : value[i];
        return new String(v, true);
    }

    public static String join(CharSequence between, Iterable<? extends CharSequence> all) {
        StringBuilder b = new StringBuilder();
        boolean first = true;
        for (CharSequence s : all) {
            if (!first) b.append(between);
            first = false;
            b.append(s);
        }
        return b.toString();
    }
    public static String join(CharSequence between, CharSequence... all) { return join(between, java.util.Arrays.asList(all)); }

    public String trim() {
        int a = 0, b = value.length;
        while (a < b && (value[a] & 255) <= ' ') a++;
        while (a < b && (value[b - 1] & 255) <= ' ') b--;
        return substring(a, b);
    }

    public byte[] getBytes() { return (byte[]) msx.VM.clone(value); }
    public char[] toCharArray() {
        char[] c = new char[value.length];
        for (int i = 0; i < c.length; i++) c[i] = (char) (value[i] & 255);
        return c;
    }

    public static String valueOf(Object o) { return o == null ? "null" : o.toString(); }
    public static String valueOf(boolean b) { return b ? "true" : "false"; }
    public static String valueOf(char c) { return new String(new byte[] {latin(c)}, true); }
    public static String valueOf(int i) { return Integer.toString(i); }
    public static String valueOf(char[] c) { return new String(c); }
}
