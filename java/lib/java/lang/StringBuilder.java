package java.lang;

public final class StringBuilder implements CharSequence {
    private byte[] value;
    private int count;

    public StringBuilder() { value = new byte[16]; }
    public StringBuilder(int size) { value = new byte[size]; }
    public StringBuilder(String s) { this(s.length() + 16); append(s); }

    private void room(int more) {
        int n = count + more;
        if (n > value.length) {
            byte[] v = new byte[Math.max(n, value.length * 2 + 2)];
            msx.VM.copy(value, 0, v, 0, count);
            value = v;
        }
    }

    public StringBuilder append(String s) {
        if (s == null) s = "null";
        byte[] v = s.value;
        int n = v.length;
        room(n);
        msx.VM.copy(v, 0, value, count, n);
        count += n;
        return this;
    }

    public StringBuilder append(char c) {
        byte b = String.latin(c);
        room(1);
        value[count++] = b;
        return this;
    }

    public StringBuilder append(int i) { return append(Integer.toString(i)); }
    public StringBuilder append(boolean b) { return append(b ? "true" : "false"); }
    public StringBuilder append(Object o) { return append(String.valueOf(o)); }
    public StringBuilder append(CharSequence s) { return append(String.valueOf(s)); }
    public StringBuilder append(char[] c) { return append(new String(c)); }

    private void check(int i) {
        if (i < 0 || i >= count) throw new StringIndexOutOfBoundsException("Index " + i + " out of bounds for length " + count);
    }

    public int length() { return count; }
    public char charAt(int i) { check(i); return (char) (value[i] & 255); }
    public void setCharAt(int i, char c) { check(i); value[i] = String.latin(c); }
    public void setLength(int n) {
        if (n < 0) throw new StringIndexOutOfBoundsException("String index out of range: " + n);
        room(n - count);
        while (count < n) value[count++] = 0;
        count = n;
    }

    public StringBuilder insert(int at, String s) {
        if (at < 0 || at > count) throw new StringIndexOutOfBoundsException("offset " + at + ", length " + count);
        if (s == null) s = "null";
        int n = s.value.length;
        room(n);
        msx.VM.copy(value, at, value, at + n, count - at);
        msx.VM.copy(s.value, 0, value, at, n);
        count += n;
        return this;
    }
    public StringBuilder insert(int at, char c) { return insert(at, String.valueOf(c)); }
    public StringBuilder insert(int at, int i) { return insert(at, String.valueOf(i)); }

    public StringBuilder deleteCharAt(int i) {
        check(i);
        msx.VM.copy(value, i + 1, value, i, count - i - 1);
        count--;
        return this;
    }

    public StringBuilder reverse() {
        for (int i = 0, j = count - 1; i < j; i++, j--) {
            byte b = value[i];
            value[i] = value[j];
            value[j] = b;
        }
        return this;
    }

    public String toString() {
        byte[] v = new byte[count];
        msx.VM.copy(value, 0, v, 0, count);
        return new String(v, true);
    }
}
