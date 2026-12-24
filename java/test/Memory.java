/** Much garbage, and objects that stay. */
public class Memory {
    static class Node { Node left, right; int key; String name; Node(int k) { key = k; name = "n" + k; } }
    static class Link { Link next; int v; Object[] junk; }
    static Node root; static int seed = 1; static Object[] keep = new Object[20];
    static int rnd(int n) { seed = seed * 1103515245 + 12345; return (seed >>> 16) % n; }
    static void put(int k) { if (root == null) { root = new Node(k); return; } Node n = root; while (true) { if (k == n.key) return; if (k < n.key) { if (n.left == null) { n.left = new Node(k); return; } n = n.left; } else { if (n.right == null) { n.right = new Node(k); return; } n = n.right; } } }
    static int check(Node n, int lo) { if (n == null) return lo; int l = check(n.left, lo); if (n.key <= l || !n.name.equals("n" + n.key)) throw new RuntimeException("broken at " + n.key); return check(n.right, n.key); }
    static int size(Node n) { return n == null ? 0 : 1 + size(n.left) + size(n.right); }
    static Node tree(int d) { Node n = new Node(d); if (d > 0) { n.left = tree(d - 1); n.right = tree(d - 1); } return n; }
    public static void main(String[] args) {
        for (int i = 0; i < 120; i++) put(rnd(1000));
        System.out.println(size(root) + " " + check(root, -1));
        root = null;
        for (int i = 0; i < 6; i++) { Node t = tree(4); System.out.print(size(t) + " "); }
        System.out.println();
        for (int i = 0; i < 400; i++) {
            int k = rnd(20), n = rnd(30);
            Object o;
            switch (i % 4) { case 0: o = new int[n]; break; case 1: o = new byte[n * 3]; break; case 2: o = "s" + n; break; default: o = new Object[] {keep[rnd(20)], "x" + i}; }
            keep[k] = i % 7 == 0 ? null : o;
        }
        int h = 0;
        for (Object o : keep) for (int g = 0; o != null && g < 9; g++) {
            if (o instanceof int[]) { for (int v : (int[]) o) if (v != 0) throw new RuntimeException("not 0"); h = h * 31 + ((int[]) o).length; o = null; }
            else if (o instanceof byte[]) { h = h * 31 + ((byte[]) o).length; o = null; }
            else if (o instanceof String) { h = h * 31 + o.hashCode(); o = null; }
            else { h = h * 31 + ((Object[]) o)[1].hashCode(); o = ((Object[]) o)[0]; }
        }
        System.out.println(h);
        for (int i = 0; i < 20; i++) keep[i] = null;
        Link first = null;                          // a long list: marking may not use the stack for it
        for (int i = 0; i < 250; i++) { Link l = new Link(); l.v = i; l.next = first; first = l; if (i % 10 == 0) l.junk = new Object[] {l, first, new int[2], "t"}; }
        System.gc();
        int s = 0, c = 0;
        for (Link l = first; l != null; l = l.next) { s += l.v; c++; if (l.junk != null) { if (l.junk[0] != l) throw new RuntimeException("junk"); s += ((int[]) l.junk[2]).length; } }
        System.out.println(c + " " + s);
        first = null;
        Object[] wide = new Object[300];            // more than fits in what remembers what to look at
        for (int i = 0; i < 300; i++) wide[i] = new Object[] {new byte[] {(byte) i}};
        System.gc(); byte[] fresh = new byte[200];
        for (int i = 0; i < 200; i++) if (fresh[i] != 0) throw new RuntimeException("not empty");
        s = 0;
        for (int i = 0; i < 300; i++) s += ((byte[]) ((Object[]) wide[i])[0])[0] * i;
        System.out.println(s);
        String x = "";
        for (int i = 0; i < 60; i++) x += (char) ('a' + i % 26);
        System.out.println(x);
    }
}
