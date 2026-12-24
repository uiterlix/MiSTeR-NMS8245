package java.util.function;

public interface Predicate<T> {
    boolean test(T t);
    default Predicate<T> negate() { return t -> !test(t); }
    default Predicate<T> and(Predicate<? super T> p) { return t -> test(t) && p.test(t); }
    default Predicate<T> or(Predicate<? super T> p) { return t -> test(t) || p.test(t); }
}
