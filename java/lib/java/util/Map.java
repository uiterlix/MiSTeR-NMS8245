package java.util;

import java.util.function.BiConsumer;
import java.util.function.BiFunction;
import java.util.function.Function;

public interface Map<K, V> {
    interface Entry<K, V> { K getKey(); V getValue(); V setValue(V v); }
    int size();
    V get(Object k);
    V put(K k, V v);
    V remove(Object k);
    boolean containsKey(Object k);
    void clear();
    Set<K> keySet();
    Collection<V> values();
    Set<Entry<K, V>> entrySet();
    default boolean isEmpty() { return size() == 0; }
    default boolean containsValue(Object v) { return values().contains(v); }
    default V getOrDefault(Object k, V v) { V w = get(k); return w != null || containsKey(k) ? w : v; }
    default V putIfAbsent(K k, V v) { V w = get(k); return w == null ? put(k, v) : w; }
    default void putAll(Map<? extends K, ? extends V> m) { for (Entry<? extends K, ? extends V> e : m.entrySet()) put(e.getKey(), e.getValue()); }
    default void forEach(BiConsumer<? super K, ? super V> f) { for (Entry<K, V> e : entrySet()) f.accept(e.getKey(), e.getValue()); }
    default V computeIfAbsent(K k, Function<? super K, ? extends V> f) {
        V v = get(k);
        if (v == null && (v = f.apply(k)) != null) put(k, v);
        return v;
    }
    default V merge(K k, V v, BiFunction<? super V, ? super V, ? extends V> f) {
        V old = get(k), w = old == null ? v : f.apply(old, v);
        if (w == null) remove(k); else put(k, w);
        return w;
    }
}
