import java.util.*;

/** HashMap, HashSet. */
public class Maps {
    static void p(Object o) { System.out.println(o); }
    public static void main(String[] args) {
        String[] w = {"the", "quick", "brown", "fox", "jumps", "over", "the", "lazy", "dog", "and", "the", "cat"};
        Map<String, Integer> c = new HashMap<>();
        for (String x : w) c.merge(x, 1, Integer::sum);
        p(c + " " + c.size() + " " + c.get("the") + c.get("nobody") + c.getOrDefault("x", 7) + c.containsKey("fox") + c.containsValue(3));
        c.remove("fox"); c.put(null, 0); c.keySet().remove("dog"); p(c); p(c.values() + " " + c.keySet());
        int sum = 0; for (Map.Entry<String, Integer> x : c.entrySet()) sum += x.getValue() * (x.getKey() == null ? 1 : x.getKey().length()); p(sum);
        Map<Integer, List<String>> by = new HashMap<>(); for (String x : w) by.computeIfAbsent(x.length(), k -> new ArrayList<>()).add(x); by.forEach((k, v) -> System.out.print(k + ":" + v + " ")); p("");
        Map<Integer, Integer> big = new HashMap<>(); for (int i = 0; i < 60; i++) big.put(i * 37 % 1009 * 1000, i); p(big); for (Iterator<Integer> i = big.keySet().iterator(); i.hasNext();) if (i.next() % 3000 != 0) i.remove(); p(big + " " + big.equals(new HashMap<>(big)));
        Set<String> s = new HashSet<>(Arrays.asList(w)); p(s.size() + " " + s + s.add("the") + s.add("new") + s.equals(new HashSet<>(s)));
    }
}
