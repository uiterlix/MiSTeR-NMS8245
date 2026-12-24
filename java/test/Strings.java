/** String, StringBuilder, Integer, Character, System.out. */
public class Strings {
    static void p(Object o) { System.out.println(o); }
    static int kind(String s) { switch (s) { case "one": return 1; case "two": return 2; case "Aa": return 3; case "BB": return 4; default: return 0; } }
    public static void main(String[] args) {
        String s = "Hello, World";
        p(s.length() + " " + s.charAt(4) + s.indexOf('o') + s.indexOf('o', 5) + s.lastIndexOf('o') + s.indexOf("World") + s.indexOf("x") + s.indexOf("") + s.indexOf("o", 5));
        p(s.substring(7) + "|" + s.substring(0, 5) + "|" + s.substring(12) + "|" + s.substring(3, 3) + "|");
        p(s.toUpperCase() + s.toLowerCase() + s.replace('l', 'L') + "  a b ".trim() + "   ".trim() + "|");
        p(s.startsWith("Hell") + " " + s.startsWith("World", 7) + " " + s.endsWith("ld") + " " + s.endsWith("lD") + " " + s.contains(", ") + " " + s.isEmpty() + "".isEmpty());
        p("abc".compareTo("abd") + " " + "abc".compareTo("ab") + " " + "".compareTo("a") + " " + "b".compareTo("a") + " " + "x".equals("x") + "x".equals(null) + "Xy".equalsIgnoreCase("xY"));
        String t = "Hel"; t += "lo, World";
        p((s == t) + " " + s.equals(t) + " " + (s.hashCode() == t.hashCode()) + " " + s.hashCode() + " " + "".hashCode() + " " + (s == "Hello, World"));
        p(kind("one") + "" + kind("two") + kind("Aa") + kind("BB") + kind("C#") + kind("three"));
        p("a".concat("b").concat("") + String.valueOf(5) + String.valueOf('c') + String.valueOf(true) + String.valueOf((Object) null) + new String(new char[] {'x', 'y', 'z'}, 1, 2));
        StringBuilder b = new StringBuilder();
        for (int i = 0; i < 40; i++) b.append(i).append(i % 2 == 0 ? ',' : ';');
        p(b); p(b.length() + " " + b.charAt(10));
        b.setLength(12); b.insert(0, "<<").insert(5, 'X').insert(b.length(), -77).append((String) null).append((Object) null).append(false).deleteCharAt(1).setCharAt(2, '#');
        p(b.toString() + b.reverse());
        p(new StringBuilder("abc").append(new char[] {'d', 'e'}).toString().length() + "" + new StringBuilder("").reverse());
        char[] c = "sorting".toCharArray();
        for (int i = 1; i < c.length; i++) for (int j = i; j > 0 && c[j - 1] > c[j]; j--) { char x = c[j]; c[j] = c[j - 1]; c[j - 1] = x; }
        System.out.println(c); System.out.print(c); System.out.println();
        System.out.print('c'); System.out.print(-12); System.out.print(true); System.out.print((String) null); System.out.print((Object) "o"); System.out.println('!'); System.out.println(0x80000000); System.out.println(false); System.out.println((Object) null);
        int[] n = {0, 9, 10, -1, -10, 99, 100, 2147483647, -2147483648, 1000000000, -1000000001, 65536, 255, 256, 2560, 25600, 12345678};
        for (int i : n) { String d = Integer.toString(i); p(d + " " + d.length() + " " + (Integer.parseInt(d) == i) + " " + Integer.toHexString(i)); }
        p(Integer.parseInt("+12") + Integer.parseInt("-0") + Integer.parseInt("0007"));
        String[] bad = {"", "-", "12a", "2147483648", "-2147483649", "99999999999", " 1", "4294967296"};
        for (String x : bad) try { p(Integer.parseInt(x)); } catch (NumberFormatException e) { p(e.getMessage().startsWith("For input string") + " " + x); }
        p(Character.isDigit('5') + "" + Character.isLetter('5') + Character.isLetter('g') + Character.toUpperCase('g') + Character.toLowerCase('G') + Character.isWhitespace(' ') + (char) (Character.toUpperCase('1') + 1));
        p(Integer.valueOf(7).equals(7) + " " + Integer.valueOf(7).equals("7") + " " + Integer.compare(3, 4) + Integer.compare(0x80000000, 1) + " " + Integer.valueOf(-9).hashCode() + " " + Boolean.TRUE.hashCode());
        CharSequence q = s; p(q.length() + "" + q.charAt(1) + q);
        int[] v = {1, 2, 3, 4, 5, 6}; System.arraycopy(v, 0, v, 2, 4); p("" + v[0] + v[1] + v[2] + v[3] + v[4] + v[5]);
        System.arraycopy(v, 2, v, 0, 4); p("" + v[0] + v[1] + v[2] + v[3] + v[4] + v[5]);
        Object[] oa = {"a", "b", 3}; String[] sa = new String[3]; System.arraycopy(oa, 0, sa, 1, 2); p(sa[0] + sa[1] + sa[2]);
        try { System.arraycopy(oa, 0, sa, 0, 3); } catch (ArrayStoreException e) { p("store " + sa[0] + sa[1] + sa[2]); }
        try { System.arraycopy(v, 0, v, 3, 4); } catch (IndexOutOfBoundsException e) { p("range"); }
        try { System.arraycopy(v, 0, sa, 0, 1); } catch (ArrayStoreException e) { p("kind"); }
        try { System.arraycopy(null, 0, sa, 0, 1); } catch (NullPointerException e) { p("null"); }
    }
}
