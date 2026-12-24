package java.lang;

public final class Math {
    private Math() { }
    public static int abs(int a) { return a < 0 ? -a : a; }
    public static int max(int a, int b) { return a >= b ? a : b; }
    public static int min(int a, int b) { return a <= b ? a : b; }
    public static int floorDiv(int a, int b) {
        int q = a / b;
        return (a ^ b) < 0 && q * b != a ? q - 1 : q;
    }
    public static int floorMod(int a, int b) { return a - floorDiv(a, b) * b; }
}
