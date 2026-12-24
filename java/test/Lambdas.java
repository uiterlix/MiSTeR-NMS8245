import java.util.*;
import java.util.function.*;

/** Lambdas, method references, enums, collections, Random. */
public class Lambdas {
    enum Colour { RED, GREEN { int n() { return 5; } }, BLUE; int n() { return ordinal(); } static Colour first() { return values()[0]; } }
    enum Op implements IntBinaryOperator { ADD("+") { public int applyAsInt(int a, int b) { return a + b; } }, MUL("*") { public int applyAsInt(int a, int b) { return a * b; } }; final String s; Op(String s) { this.s = s; } }
    interface Maker { Lambdas make(int n); }
    interface Three<A, B, C, R> { R go(A a, B b, C c); }
    int n; Lambdas(int n) { this.n = n; }
    int plus(int k) { return n + k; }
    Supplier<Integer> later() { return () -> n * 2; }
    IntUnaryOperator mine() { return this::plus; }
    static int twice(int x) { return 2 * x; }
    static String two(Object a, Integer b) { return a + "/" + b; }
    static int apply(IntUnaryOperator f, int v) { return f.applyAsInt(v); }
    static IntUnaryOperator adder(int k) { return x -> x + k; }
    static void p(Object o) { System.out.println(o); }
    static String sw(Colour c) { switch (c) { case RED: return "r"; case BLUE: return "b"; default: return "?"; } }

    public static void main(String[] args) {
        p(apply(x -> x * x, 12) + " " + apply(Lambdas::twice, 4) + " " + apply(adder(10), 5) + " " + apply(new Lambdas(7).mine(), 1) + " " + new Lambdas(8).later().get());
        Maker m = Lambdas::new; p(m.make(6).n);
        BiFunction<Object, Integer, String> f = Lambdas::two; p(f.apply('c', 3));
        Function<String, Integer> len = String::length; Function<String, String> up = String::toUpperCase; p(len.apply("four") + up.andThen(s -> s + "!").apply("hey") + Function.<Integer>identity().apply(9));
        Comparator<Integer> ci = Integer::compare; p(ci.compare(3, 4) + " " + ci.reversed().compare(3, 4));
        IntFunction<int[]> mk = int[]::new; p(mk.apply(4).length); Supplier<List<String>> sl = ArrayList::new; p(sl.get());
        Three<Integer, Character, Boolean, String> t = (a, b, c) -> "" + (a + 1) + b + !c; p(t.go(1, 'x', true));
        int[] box = {0}; Runnable r = () -> box[0]++; r.run(); r.run(); p(box[0]);
        Predicate<String> e = String::isEmpty; p(e.test("") + " " + e.negate().test("") + " " + e.or(s -> s.length() > 3).test("long"));
        Function<Integer, Function<Integer, Integer>> cur = a -> b -> a - b; p(cur.apply(10).apply(3));

        for (Colour c : Colour.values()) System.out.print(c + " " + c.ordinal() + c.n() + sw(c) + " ");
        p(Colour.valueOf("BLUE") == Colour.BLUE); p(Colour.first().compareTo(Colour.BLUE) + Colour.GREEN.name());
        try { Colour.valueOf("PINK"); } catch (IllegalArgumentException x) { p("no pink"); }
        for (Op o : Op.values()) p(6 + o.s + 7 + "=" + o.applyAsInt(6, 7));

    }
}
