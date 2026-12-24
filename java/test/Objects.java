/** Classes, inheritance, interfaces, inner classes, initialisation. */
public class Objects {
    interface Shape { int area(); default String show() { return name() + " " + area(); } String name(); }
    interface Named { String name(); int N = Objects.log("Named.N", 3); }
    static abstract class Base implements Shape {
        static int count;
        final int id;
        Base() { id = ++count; init(); }
        void init() { System.out.println("Base.init " + id); }
        public String name() { return "base" + id; }
        public String toString() { return "<" + show() + ">"; }
    }
    static class Square extends Base {
        int side = 1;
        Square(int s) { side = s; }
        void init() { System.out.println("Square.init " + side); super.init(); }
        public int area() { return side * side; }
    }
    static class Cube extends Square implements Named {
        Cube(int s) { super(s); }
        public int area() { return 6 * super.area(); }
        public String name() { return "cube"; }
        public boolean equals(Object o) { return o instanceof Cube && ((Cube) o).side == side; }
        public int hashCode() { return side; }
    }
    static class Lazy { static { System.out.println("Lazy starts"); } static int v = 4; static final int CONST = 9; static void f() { System.out.println("Lazy.f"); } }
    static class Lazier extends Lazy { static { System.out.println("Lazier starts " + v); } int x = v; }
    static class Never { static { System.out.println("never"); } static final String S = "constant"; }
    class Inner { int k = total + 1; void add() { total += k; } }
    int total = 10;

    static class A { String f(Object o) { return "A.object"; } String f(String s) { return "A.string"; } private String p() { return "A.p"; } String q() { return p(); } static String s() { return "A.s"; } }
    static class B extends A { String f(Object o) { return "B.object"; } String p() { return "B.p"; } static String s() { return "B.s"; } }
    static class Gen<T extends Comparable<T>> { T best; void see(T t) { if (best == null || t.compareTo(best) > 0) best = t; } }
    static class Name implements Comparable<Name> { String s; Name(String s) { this.s = s; } public int compareTo(Name o) { return s.compareTo(o.s); } }

    static int log(String s, int v) { System.out.println("log " + s); return v; }
    static int calls;
    static Objects self() { calls++; return new Objects(); }
    static String sum(String s, int... v) { int t = 0; for (int i : v) t += i; return s + t + "/" + v.length; }

    public static void main(String[] args) {
        Shape[] a = {new Square(3), new Cube(2), new Square(4)};
        for (Shape s : a) System.out.println(s.show() + " " + s);
        System.out.println(Base.count);
        Object o = a[1];
        System.out.println((o instanceof Named) + " " + (o instanceof Cube) + " " + (a[0] instanceof Named) + " " + (o instanceof Shape) + " " + (null instanceof Object));
        System.out.println(((Named) o).name() + " " + a[1].equals(new Cube(2)) + " " + a[1].equals(a[0]) + " " + a[0].equals(a[0]) + " " + o.hashCode());
        System.out.println(Lazy.CONST + Never.S);
        System.out.println("before");
        Lazier[] none = new Lazier[2];
        System.out.println(none.length);
        System.out.println(new Lazier().x);
        Lazy.f(); Lazy.v++;
        System.out.println(Lazier.v + " " + new Lazier().x);
        System.out.println(Named.N);
        Objects q = new Objects();
        Inner i = q.new Inner(); i.add(); q.new Inner().add(); i.add();
        System.out.println(q.total);
        final int local = args.length + 7;
        Runnable r = new Runnable() { int n = local; public void run() { n++; System.out.println("run " + n + " " + local); } };
        r.run(); r.run();
        A x = new B();
        System.out.println(x.f("s") + " " + x.f((Object) "s") + " " + x.q() + " " + ((B) x).p() + " " + A.s() + B.s());
        Gen<Name> g = new Gen<>();
        g.see(new Name("pear")); g.see(new Name("plum")); g.see(new Name("apple"));
        System.out.println(g.best.s);
        Gen<Integer> h = new Gen<>();
        h.see(5); h.see(70000); h.see(-3);
        int best = h.best;
        System.out.println(best + 1);
        System.out.println(self().total++ + " " + calls + " " + (self().total += 5) + " " + calls);
        System.out.println(sum("a") + sum("b", 1) + sum("c", 1, 2, 3));
        Object[] arr = new String[] {"x"}; Object io = new int[2], so = new int[2][2];
        System.out.println((arr instanceof String[]) + " " + (io instanceof int[]) + " " + (io instanceof Object[]) + " " + (so instanceof Object[]) + " " + (so instanceof int[][]) + " " + ((Object) arr instanceof Comparable[]) + " " + (so instanceof Integer[]));
        Integer p1 = 100, p2 = 100, p3 = 1000, p4 = 1000;
        System.out.println((p1 == p2) + " " + (p3 == p4) + " " + p3.equals(p4) + " " + (p3 <= p4) + " " + (p1 + p3));
        Character ch = 'q'; Boolean bo = ch == 'q'; Byte by = (byte) -3; Short sh = (short) 500;
        System.out.println("" + ch + bo + by + sh);
        int[] c1 = {1, 2, 3}, c2 = c1.clone(); c2[0] = 9;
        System.out.println(c1[0] + " " + c2[0] + c2[2] + " " + c1.equals(c2));
        String[] w = {"a", null}; System.out.println(w[0] + w[1] + w.clone()[0] + 'c' + 1 + true + null);
    }
}
