package java.util;

import java.util.function.Function;
import java.util.function.ToIntFunction;

public interface Comparator<T> {
    int compare(T a, T b);
    default Comparator<T> reversed() { return (a, b) -> compare(b, a); }
    default Comparator<T> thenComparing(Comparator<? super T> c) { return (a, b) -> { int r = compare(a, b); return r != 0 ? r : c.compare(a, b); }; }
    static <T, U extends Comparable<? super U>> Comparator<T> comparing(Function<? super T, ? extends U> f) { return (a, b) -> f.apply(a).compareTo(f.apply(b)); }
    static <T> Comparator<T> comparingInt(ToIntFunction<? super T> f) { return (a, b) -> Integer.compare(f.applyAsInt(a), f.applyAsInt(b)); }
    static <T extends Comparable<? super T>> Comparator<T> naturalOrder() { return (a, b) -> a.compareTo(b); }
    static <T extends Comparable<? super T>> Comparator<T> reverseOrder() { return (a, b) -> b.compareTo(a); }
}
