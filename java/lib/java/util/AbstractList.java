package java.util;

public abstract class AbstractList<E> extends AbstractCollection<E> implements List<E> {
    /** Counts the changes that an iterator cannot live with. */
    int changes;

    public boolean add(E e) { add(size(), e); return true; }
    public void add(int i, E e) { throw new UnsupportedOperationException(); }
    public E remove(int i) { throw new UnsupportedOperationException(); }
    public E set(int i, E e) { throw new UnsupportedOperationException(); }
    public int indexOf(Object o) {
        int n = size();
        for (int i = 0; i < n; i++) if (Objects.equals(o, get(i))) return i;
        return -1;
    }
    public boolean contains(Object o) { return indexOf(o) >= 0; }
    public boolean remove(Object o) {
        int i = indexOf(o);
        if (i >= 0) remove(i);
        return i >= 0;
    }
    public Iterator<E> iterator() { return new Each<E>(this); }

    private static class Each<E> implements Iterator<E> {
        final AbstractList<E> list;
        int next, last = -1, changes;
        Each(AbstractList<E> list) { this.list = list; changes = list.changes; }
        public boolean hasNext() { return next != list.size(); }
        public E next() {
            if (changes != list.changes) throw new ConcurrentModificationException();
            if (next >= list.size()) throw new NoSuchElementException();
            last = next++;
            return list.get(last);
        }
        public void remove() {
            if (last < 0) throw new IllegalStateException();
            if (changes != list.changes) throw new ConcurrentModificationException();
            list.remove(last);
            next = last;
            last = -1;
            changes = list.changes;
        }
    }

    public boolean equals(Object o) {
        if (!(o instanceof List)) return false;
        List<?> l = (List<?>) o;
        int n = size();
        if (l.size() != n) return false;
        for (int i = 0; i < n; i++) if (!Objects.equals(get(i), l.get(i))) return false;
        return true;
    }
    public int hashCode() {
        int h = 1, n = size();
        for (int i = 0; i < n; i++) h = 31 * h + Objects.hashCode(get(i));
        return h;
    }
}
