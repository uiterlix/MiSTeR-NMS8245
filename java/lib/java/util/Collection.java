package java.util;

import java.util.function.Predicate;

public interface Collection<E> extends Iterable<E> {
    int size();
    boolean add(E e);
    boolean contains(Object o);
    boolean remove(Object o);
    void clear();
    Object[] toArray();
    <T> T[] toArray(T[] a);
    default boolean isEmpty() { return size() == 0; }
    default boolean addAll(Collection<? extends E> c) {
        boolean b = false;
        for (E e : c) b |= add(e);
        return b;
    }
    default boolean containsAll(Collection<?> c) {
        for (Object o : c) if (!contains(o)) return false;
        return true;
    }
    default boolean removeIf(Predicate<? super E> p) {
        boolean b = false;
        for (Iterator<E> i = iterator(); i.hasNext();) if (p.test(i.next())) { i.remove(); b = true; }
        return b;
    }
}
