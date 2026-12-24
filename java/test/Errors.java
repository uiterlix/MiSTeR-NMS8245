/** Exceptions: those of the machine, those of a program, finally. */
public class Errors {
    static class Mine extends Exception { final int code; Mine(int c) { super("mine " + c); code = c; } }
    static class Sub extends Mine { Sub() { super(99); } }
    static class Res implements AutoCloseable { String n; Res(String n) { this.n = n; System.out.println("open " + n); } public void close() throws Mine { System.out.println("close " + n); if (n.equals("bad")) throw new Mine(5); } }
    static class Bad { static int v = Integer.parseInt("7"); }
    static int depth;
    static int f(int k, Object o) throws Mine {
        int[] a = {1, 2}; Object[] s = new String[1]; String n = null; int[] na = null; Errors e = null; Object[] oa = null;
        switch (k) {
            case 0: return 1 / (a[0] - 1);
            case 1: return 1 % (a[0] - 1);
            case 2: return a[2];
            case 3: a[-1] = 0; break;
            case 4: return n.length();
            case 5: return na[0];
            case 6: na[0] = 1; break;
            case 7: return na.length;
            case 8: s[0] = 5; break;
            case 9: a = new int[a[0] - 3]; break;
            case 10: return ((String) o).length();
            case 11: return e.x;
            case 12: e.x = 1; break;
            case 13: throw new Mine(k);
            case 14: throw new Sub();
            case 15: throw null;
            case 16: "abc".charAt(3); break;
            case 17: "abc".substring(2, 1); break;
            case 18: oa[0] = "x"; break;
            case 19: return ((int[]) o).length;
            case 20: throw new RuntimeException("outer", new Mine(1));
            case 21: return new int[2][a[0] - 2].length;
            case 22: a[70000] = 1; break;
            case 23: new StringBuilder("ab").charAt(2); break;
            case 24: throw new RuntimeException(new Mine(2));
            case 25: synchronized (n) { return 3; }
        }
        return -1;
    }
    int x;
    static int fin(int k) {
        int r = 0;
        try { r = 1; if (k == 0) return r; if (k == 1) throw new IllegalStateException("k1"); r = 2; if (k == 2) return 10 / (k - 2); }
        catch (IllegalStateException e) { r += 10; return r; }
        finally { r += 100; System.out.print("fin" + r + " "); if (k == 3) return -3; }
        return r;
    }
    static int down(int n) { depth++; return down(n + 1) + 1; }
    static int deep(int n) throws Mine { if (n == 0) throw new Mine(n); int[] keep = {n}; return deep(n - 1) + keep[0]; }

    public static void main(String[] args) throws Exception {
        for (int k = 0; k < 26; k++)
            try { System.out.println(k + " " + f(k, k < 15 ? (Object) 3 : "s")); }
            catch (Mine e) { System.out.println(k + " Mine " + e.code + " " + e); }
            catch (ClassCastException e) { System.out.println(k + " cast"); }
            catch (NullPointerException | ArithmeticException e) { System.out.println(k + " " + e + " " + e.getMessage()); }
            catch (RuntimeException e) { System.out.println(k + " " + e + " cause " + e.getCause()); }
        for (int k = 0; k < 5; k++)
            try { System.out.println(fin(k)); } catch (ArithmeticException e) { System.out.println("out " + e.getMessage()); }
        try (Res a = new Res("a"); Res b = new Res("b")) { System.out.println(a.n + b.n); throw new Mine(1); } catch (Mine e) { System.out.println(e.code); }
        try (Res a = new Res("bad")) { System.out.println("body"); } catch (Mine e) { System.out.println(e.code); }
        try { deep(20); } catch (Mine e) { System.out.println("deep " + e.code); }
        for (int i = 0; i < 3; i++) try { down(0); } catch (StackOverflowError e) { System.out.println("overflow " + (depth > 20) + " " + e); depth = 0; }
        int n = 0;
        for (int i = 0; i < 3; i++) {
            Object[] all = null;
            try { while (true) { Object[] q = new Object[100000000 / 50000]; q[0] = all; all = q; n++; if (n > 100000) throw new OutOfMemoryError("Java heap space"); } }
            catch (OutOfMemoryError e) { all = null; System.out.println("memory " + (n > 0) + " " + e); }
        }
        try { int[] a = new int[i()]; System.out.println("?" + a.length); } catch (OutOfMemoryError e) { System.out.println("too large"); }
        System.out.println(Bad.v);
        try { try { throw new Mine(1); } finally { System.out.println("inner"); } } catch (Exception e) { System.out.println("outer " + e.getMessage()); }
        System.out.println("last");
        throw new Mine(42);
    }
    static int i() { return 2147483647; }
}
