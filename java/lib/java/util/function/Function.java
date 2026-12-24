package java.util.function;

public interface Function<T, R> {
    R apply(T t);
    default <V> Function<T, V> andThen(Function<? super R, ? extends V> g) { return t -> g.apply(apply(t)); }
    default <V> Function<V, R> compose(Function<? super V, ? extends T> g) { return v -> apply(g.apply(v)); }
    static <T> Function<T, T> identity() { return t -> t; }
}
