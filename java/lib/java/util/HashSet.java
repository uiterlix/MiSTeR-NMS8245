package java.util;

public class HashSet<E> extends AbstractSet<E> {
    private final HashMap<E, Object> map;
    private static final Object THERE = Boolean.TRUE;

    public HashSet() { map = new HashMap<>(); }
    public HashSet(int room) { map = new HashMap<>(room); }
    public HashSet(Collection<? extends E> c) { map = new HashMap<>(Math.max(c.size() + (c.size() + 2) / 3, 16)); addAll(c); }
    public int size() { return map.size(); }
    public boolean add(E e) { return map.put(e, THERE) == null; }
    public boolean contains(Object o) { return map.containsKey(o); }
    public boolean remove(Object o) { return map.remove(o) != null; }
    public void clear() { map.clear(); }
    public Iterator<E> iterator() { return map.keySet().iterator(); }
}
