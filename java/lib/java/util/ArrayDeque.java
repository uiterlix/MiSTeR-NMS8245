package java.util;

/** A queue and a stack, in a circle. */
public class ArrayDeque<E> extends AbstractCollection<E> implements Deque<E> {
    private Object[] a = new Object[8];         // a power of two
    private int first, n;

    public ArrayDeque() { }
    public int size() { return n; }
    private void room(Object e) {
        if (e == null) throw new NullPointerException();
        if (n < a.length) return;
        Object[] b = new Object[n * 2];
        for (int i = 0; i < n; i++) b[i] = at(i);
        a = b;
        first = 0;
    }
    private Object at(int i) { return a[first + i & a.length - 1]; }
    public void addLast(E e) { room(e); a[first + n++ & a.length - 1] = e; }
    public void addFirst(E e) { room(e); first = first - 1 & a.length - 1; a[first] = e; n++; }
    public boolean add(E e) { addLast(e); return true; }
    public boolean offer(E e) { addLast(e); return true; }
    @SuppressWarnings("unchecked")
    public E peekFirst() { return n == 0 ? null : (E) at(0); }
    @SuppressWarnings("unchecked")
    public E peekLast() { return n == 0 ? null : (E) at(n - 1); }
    public E pollFirst() {
        E e = peekFirst();
        if (n > 0) { a[first] = null; first = first + 1 & a.length - 1; n--; }
        return e;
    }
    public E pollLast() {
        E e = peekLast();
        if (n > 0) a[first + --n & a.length - 1] = null;
        return e;
    }
    public E poll() { return pollFirst(); }
    public E peek() { return peekFirst(); }
    public void clear() { while (n > 0) pollFirst(); }
    public Iterator<E> iterator() {
        return new Iterator<E>() {
            int i;
            public boolean hasNext() { return i < n; }
            @SuppressWarnings("unchecked")
            public E next() { if (i >= n) throw new NoSuchElementException(); return (E) at(i++); }
            public void remove() {
                for (int k = --i; k < n - 1; k++) a[first + k & a.length - 1] = at(k + 1);
                pollLast();
            }
        };
    }
}
