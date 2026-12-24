package java.util;

public interface Queue<E> extends Collection<E> {
    boolean offer(E e);
    E poll();
    E peek();
    default E remove() { if (isEmpty()) throw new NoSuchElementException(); return poll(); }
    default E element() { if (isEmpty()) throw new NoSuchElementException(); return peek(); }
}
