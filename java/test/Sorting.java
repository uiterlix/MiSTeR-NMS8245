import java.util.*;

/** Arrays, Comparator, ArrayDeque. */
public class Sorting {
    static void p(Object o) { System.out.println(o); }
    public static void main(String[] args) {
        String[] w = {"the", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog", "and", "the", "cat"};
        Arrays.sort(w, Comparator.comparing(String::length).thenComparing(Comparator.naturalOrder())); p(Arrays.toString(w)); p(String.join("-", w) + String.join("+", "a", "b"));
        Object[] many = new Object[40]; for (int i = 0; i < 40; i++) many[i] = i * 17 % 41 * 100 + i; Arrays.sort(many, (a, b) -> (Integer) a / 1000 - (Integer) b / 1000); p(Arrays.toString(many));
        int[] n = new int[60]; for (int i = 0; i < 60; i++) n[i] = i * 7919 % 1009 - 500; Arrays.sort(n); p(Arrays.toString(n) + Arrays.toString(Arrays.copyOfRange(n, 57, 62)) + Arrays.equals(n, n.clone()));
        Deque<Integer> d = new ArrayDeque<>(); for (int i = 0; i < 20; i++) { d.addLast(i); d.push(-i); if (i % 3 == 0) { d.pollFirst(); d.pollLast(); } } p(d + " " + d.size() + " " + d.peekFirst() + d.pop() + d.removeLast() + d.contains(5));
        try { new ArrayDeque<String>().pop(); } catch (NoSuchElementException x) { p("empty"); }
    }
}
