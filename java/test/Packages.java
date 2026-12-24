package shop.till;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Random;

/** A program in a package, with nested classes. */
public class Packages {
    interface Priced { int price(); }

    static class Item implements Priced {
        final String name;
        private final int price;
        Item(String name, int price) { this.name = name; this.price = price; }
        public int price() { return price; }
        @Override public String toString() { return name + " " + price; }
    }

    static class A { String who() { return "A"; } }
    enum Kind { SMALL, LARGE; static Kind of(Priced p) { return p.price() < 10 ? SMALL : LARGE; } }

    static int total(List<? extends Priced> all) {
        int sum = 0;
        for (Priced p : all) sum += p.price();
        return sum;
    }

    public static void main(String[] args) {
        List<Item> items = new ArrayList<>();
        items.add(new Item("tea", 4));
        items.add(new Item("bread", 3));
        items.add(new Item("cheese", 12));
        items.sort((a, b) -> b.price() - a.price());
        for (Item i : items) System.out.println(i + " " + Kind.of(i));
        System.out.println(total(items) + new A().who() + args.length);
        Random r = new Random(items.size() - 100000);
        int a = r.nextInt(1000);
        r.setSeed(a);
        System.out.println(a + " " + r.nextInt(1000) + " " + new Random(1).nextInt(50) + " " + new Random(-2147483648).nextInt(50));
        List<Integer> n = new ArrayList<>();
        for (int i = 0; i < 9; i++) n.add(r.nextInt(100));
        System.out.println(Collections.max(n) + " " + Collections.min(n));
        try {
            items.get(3);
        } catch (IndexOutOfBoundsException e) {
            System.out.println("no fourth");
        }
    }
}
