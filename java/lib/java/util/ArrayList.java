package java.util;

public class ArrayList<E> extends AbstractList<E> {
    private Object[] a;
    private int n;

    public ArrayList() { a = new Object[4]; }
    public ArrayList(int room) {
        if (room < 0) throw new IllegalArgumentException("Illegal Capacity: " + room);
        a = new Object[room];
    }
    public ArrayList(Collection<? extends E> c) { this(c.size()); addAll(c); }

    private void check(int i, int end) {
        if (i < 0 || i >= end) throw new IndexOutOfBoundsException("Index " + i + " out of bounds for length " + n);
    }
    public int size() { return n; }
    @SuppressWarnings("unchecked")
    public E get(int i) { check(i, n); return (E) a[i]; }
    public E set(int i, E e) { E old = get(i); a[i] = e; return old; }
    public void add(int i, E e) {
        if (i < 0 || i > n) throw new IndexOutOfBoundsException("Index: " + i + ", Size: " + n);
        if (n == a.length) {
            Object[] b = new Object[n + (n >> 1) + 2];
            msx.VM.copy(a, 0, b, 0, n);
            a = b;
        }
        msx.VM.copy(a, i, a, i + 1, n - i);
        a[i] = e;
        n++;
        changes++;
    }
    public E remove(int i) {
        E old = get(i);
        msx.VM.copy(a, i + 1, a, i, --n - i);
        a[n] = null;
        changes++;
        return old;
    }
    public void clear() {
        while (n > 0) a[--n] = null;
        changes++;
    }
}
