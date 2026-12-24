package java.lang;

public final class Character implements Comparable<Character> {
    private final char value;

    public Character(char value) { this.value = value; }
    public static Character valueOf(char c) {
        if (c > 127) return new Character(c);
        Character[] a = Small.all;
        Character n = a[c];
        return n != null ? n : (a[c] = new Character(c));
    }
    private static class Small { static final Character[] all = new Character[128]; }

    public char charValue() { return value; }
    public int hashCode() { return value; }
    public boolean equals(Object o) { return o instanceof Character && ((Character) o).value == value; }
    public int compareTo(Character o) { return value - o.value; }
    public String toString() { return String.valueOf(value); }

    // For the characters of ASCII. The others stay as they are.
    public static boolean isDigit(char c) { return c >= '0' && c <= '9'; }
    public static boolean isLetter(char c) { return c >= 'a' && c <= 'z' || c >= 'A' && c <= 'Z'; }
    public static boolean isLetterOrDigit(char c) { return isLetter(c) || isDigit(c); }
    public static boolean isWhitespace(char c) { return c == ' ' || c >= 9 && c <= 13 || c >= 28 && c <= 31; }
    public static boolean isUpperCase(char c) { return c >= 'A' && c <= 'Z'; }
    public static boolean isLowerCase(char c) { return c >= 'a' && c <= 'z'; }
    public static char toUpperCase(char c) { return isLowerCase(c) ? (char) (c - 32) : c; }
    public static char toLowerCase(char c) { return isUpperCase(c) ? (char) (c + 32) : c; }
}
