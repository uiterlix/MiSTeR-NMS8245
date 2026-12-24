package java.util;

public final class Collections {
    private Collections() { }
    public static <T extends Comparable<? super T>> void sort(List<T> l) { l.sort(null); }
    public static <T> void sort(List<T> l, Comparator<? super T> c) { l.sort(c); }
    public static <T> void swap(List<T> l, int i, int j) { l.set(i, l.set(j, l.get(i))); }
    public static <T> void reverse(List<T> l) { for (int i = 0, j = l.size() - 1; i < j; i++, j--) swap(l, i, j); }
    public static <T> void shuffle(List<T> l, Random r) { for (int i = l.size(); i > 1; i--) swap(l, i - 1, r.nextInt(i)); }
    public static <T extends Object & Comparable<? super T>> T max(Collection<? extends T> c) {
        Iterator<? extends T> i = c.iterator();
        T m = i.next();
        while (i.hasNext()) { T t = i.next(); if (t.compareTo(m) > 0) m = t; }
        return m;
    }
    public static <T extends Object & Comparable<? super T>> T min(Collection<? extends T> c) {
        Iterator<? extends T> i = c.iterator();
        T m = i.next();
        while (i.hasNext()) { T t = i.next(); if (t.compareTo(m) < 0) m = t; }
        return m;
    }
}
