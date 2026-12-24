package java.util;

public abstract class AbstractCollection<E> implements Collection<E> {
    public boolean add(E e) { throw new UnsupportedOperationException(); }
    public boolean contains(Object o) {
        for (E e : this) if (Objects.equals(o, e)) return true;
        return false;
    }
    public boolean remove(Object o) {
        for (Iterator<E> i = iterator(); i.hasNext();) if (Objects.equals(o, i.next())) { i.remove(); return true; }
        return false;
    }
    public void clear() { for (Iterator<E> i = iterator(); i.hasNext();) { i.next(); i.remove(); } }
    public Object[] toArray() { return toArray(new Object[size()]); }
    /** The array must be large enough: this machine cannot make one of the same kind. */
    @SuppressWarnings("unchecked")
    public <T> T[] toArray(T[] a) {
        int n = size(), i = 0;
        if (a.length < n) throw new IllegalArgumentException("toArray: the array is too small");
        for (E e : this) a[i++] = (T) e;
        if (i < a.length) a[i] = null;
        return a;
    }
    public String toString() {
        StringBuilder b = new StringBuilder("[");
        boolean first = true;
        for (E e : this) {
            if (!first) b.append(", ");
            first = false;
            if (e == this) b.append("(this Collection)"); else b.append(e);
        }
        return b.append(']').toString();
    }
}
