package java.util;

import java.util.function.BiFunction;
import java.util.function.Function;

/** In the same order as Java's own, that keeps lists in an array of a power of two too. */
public class HashMap<K, V> implements Map<K, V> {
    static class Node<K, V> implements Map.Entry<K, V> {
        final int hash;
        final K key;
        V value;
        Node<K, V> next;
        Node(int hash, K key, V value) { this.hash = hash; this.key = key; this.value = value; }
        public K getKey() { return key; }
        public V getValue() { return value; }
        public V setValue(V v) { V old = value; value = v; return old; }
        public String toString() { return key + "=" + value; }
        public int hashCode() { return Objects.hashCode(key) ^ Objects.hashCode(value); }
        public boolean equals(Object o) {
            return o instanceof Map.Entry && Objects.equals(key, ((Map.Entry<?, ?>) o).getKey()) && Objects.equals(value, ((Map.Entry<?, ?>) o).getValue());
        }
    }
    private Node<K, V>[] table;
    private int n, changes;

    public HashMap() { this(16); }
    @SuppressWarnings("unchecked")
    public HashMap(int room) {
        int k = 1;
        while (k < room) k <<= 1;
        table = new Node[k];
    }
    public HashMap(Map<? extends K, ? extends V> m) { this(m.size() + (m.size() + 2) / 3); putAll(m); }

    private static int hash(Object k) {
        int h = k == null ? 0 : k.hashCode();
        return h ^ h >>> 16;
    }
    private Node<K, V> find(Object k) {
        int h = hash(k);
        Node<K, V> e = table[h & table.length - 1];
        while (e != null && !(e.hash == h && Objects.equals(k, e.key))) e = e.next;
        return e;
    }
    private void append(Node<K, V> e) {
        int i = e.hash & table.length - 1;
        e.next = null;
        Node<K, V> p = table[i];
        if (p == null) { table[i] = e; return; }
        while (p.next != null) p = p.next;
        p.next = e;
    }

    public int size() { return n; }
    public V get(Object k) { Node<K, V> e = find(k); return e == null ? null : e.value; }
    public boolean containsKey(Object k) { return find(k) != null; }
    public V put(K k, V v) {
        Node<K, V> e = find(k);
        if (e != null) return e.setValue(v);
        append(new Node<K, V>(hash(k), k, v));
        grown();
        return null;
    }
    /** Java's own puts what these two add in front, after making room. */
    public V merge(K k, V v, BiFunction<? super V, ? super V, ? extends V> f) {
        if (v == null) throw new NullPointerException();
        if (n > limit()) grow();
        Node<K, V> e = find(k);
        if (e == null) { first(k, v); return v; }
        if (e.value != null) v = f.apply(e.value, v);
        if (v == null) remove(k); else e.value = v;
        return v;
    }
    public V computeIfAbsent(K k, Function<? super K, ? extends V> f) {
        if (n > limit()) grow();
        Node<K, V> e = find(k);
        if (e != null && e.value != null) return e.value;
        int seen = changes;
        V v = f.apply(k);
        if (seen != changes) throw new ConcurrentModificationException();
        if (v == null) return null;
        if (e != null) e.value = v; else first(k, v);
        return v;
    }
    private void first(K k, V v) {
        Node<K, V> e = new Node<K, V>(hash(k), k, v);
        int i = e.hash & table.length - 1;
        e.next = table[i];
        table[i] = e;
        n++;
        changes++;
    }
    private int limit() { return (table.length >> 2) * 3 + (table.length < 4 ? table.length >> 1 : 0); }
    private void grown() {
        changes++;
        if (++n > limit()) grow();
    }
    @SuppressWarnings("unchecked")
    private void grow() {
        Node<K, V>[] old = table;
        table = new Node[old.length * 2];
        for (Node<K, V> p : old) while (p != null) { Node<K, V> q = p.next; append(p); p = q; }
    }
    public V remove(Object k) {
        Node<K, V> e = find(k);
        if (e == null) return null;
        int i = e.hash & table.length - 1;
        if (table[i] == e) table[i] = e.next;
        else {
            Node<K, V> p = table[i];
            while (p.next != e) p = p.next;
            p.next = e.next;
        }
        n--;
        changes++;
        return e.value;
    }
    public void clear() {
        for (int i = 0; i < table.length; i++) table[i] = null;
        n = 0;
        changes++;
    }

    private class Each implements Iterator<Object> {
        final int what;                         // 0 keys, 1 values, 2 both
        int i, seen = changes;
        Node<K, V> next, last;
        Each(int what) { this.what = what; step(); }
        void step() { while (next == null && i < table.length) next = table[i++]; }
        public boolean hasNext() { return next != null; }
        public Object next() {
            if (seen != changes) throw new ConcurrentModificationException();
            if (next == null) throw new NoSuchElementException();
            last = next;
            next = last.next;
            step();
            return what == 0 ? last.key : what == 1 ? last.value : last;
        }
        public void remove() {
            if (last == null) throw new IllegalStateException();
            HashMap.this.remove(last.key);
            last = null;
            seen = changes;
        }
    }
    private class View extends AbstractSet<Object> {
        final int what;
        View(int what) { this.what = what; }
        public int size() { return n; }
        public Iterator<Object> iterator() { return new Each(what); }
        public boolean contains(Object o) { return what == 0 ? containsKey(o) : super.contains(o); }
    }
    @SuppressWarnings("unchecked")
    public Set<K> keySet() { return (Set<K>) new View(0); }
    @SuppressWarnings("unchecked")
    public Collection<V> values() { return (Collection<V>) new View(1); }
    @SuppressWarnings("unchecked")
    public Set<Map.Entry<K, V>> entrySet() { return (Set) new View(2); }

    public String toString() {
        StringBuilder b = new StringBuilder("{");
        for (Map.Entry<K, V> e : entrySet()) {
            if (b.length() > 1) b.append(", ");
            b.append(e.getKey()).append('=').append(e.getValue());
        }
        return b.append('}').toString();
    }
    public int hashCode() {
        int h = 0;
        for (Map.Entry<K, V> e : entrySet()) h += e.hashCode();
        return h;
    }
    public boolean equals(Object o) {
        if (!(o instanceof Map) || ((Map<?, ?>) o).size() != n) return false;
        Map<?, ?> m = (Map<?, ?>) o;
        for (Map.Entry<K, V> e : entrySet()) if (!m.containsKey(e.getKey()) || !Objects.equals(e.getValue(), m.get(e.getKey()))) return false;
        return true;
    }
}
