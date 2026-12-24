public class Hello {
    public static void main(String[] args) {
        System.out.println("Hello from Java");
        int s = 0;
        for (int i = 1; i <= 10; i++) s += i;
        System.out.println(s);
        System.out.println("sum = " + s + ", args " + args.length);
    }
}
