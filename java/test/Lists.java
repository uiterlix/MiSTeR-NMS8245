import java.util.*;

/** ArrayList, Collections, Random. */
public class Lists {
    static void p(Object o) { System.out.println(o); }
    public static void main(String[] args) {
        List<Integer> l = new ArrayList<>(); Random rnd = new Random(42);
        for (int i = 0; i < 30; i++) l.add(rnd.nextInt(100));
        p(l); p(rnd.nextInt() + " " + rnd.nextInt(16) + " " + rnd.nextBoolean() + " " + new Random(-5).nextInt() + " " + rnd.nextInt(1 << 30) + " " + rnd.nextInt(1500000000));
        List<Integer> o = new ArrayList<>(l); Collections.sort(l); p(l); l.sort(Comparator.reverseOrder()); p(l.get(0) + " " + l.size() + " " + o.equals(l) + " " + o.hashCode());
        l.remove(0); l.remove((Object) l.get(3)); l.add(2, -1); l.set(1, null); l.removeIf(x -> x != null && x % 2 == 0); p(l + " " + l.indexOf(-1) + " " + l.contains(null) + " " + Collections.max(o) + Collections.min(o));
        try { for (Integer x : o) o.add(x); } catch (ConcurrentModificationException x) { p(x + " " + o.size()); }
        try { o.get(99); } catch (IndexOutOfBoundsException x) { p(x.getMessage()); }
        Collections.shuffle(o, new Random(3)); p(o);
        List<String> names = Arrays.asList("b", "a", "c"); Collections.sort(names); Collections.reverse(names); p(names); names.forEach(System.out::print); names.replaceAll(x -> x + x); p(names);
        try { names.add("d"); } catch (UnsupportedOperationException x) { p("fixed"); }
        Collection<Object> self = new ArrayList<>(); self.add(self); p(self);
    }
}
