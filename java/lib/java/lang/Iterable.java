package java.lang;

import java.util.function.Consumer;

public interface Iterable<T> {
    java.util.Iterator<T> iterator();
    default void forEach(Consumer<? super T> c) { for (T t : this) c.accept(t); }
}
