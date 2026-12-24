package java.lang.invoke;

/** Only there because the compiler wants it: link.py makes the classes. */
public class LambdaMetafactory {
    public static CallSite metafactory(MethodHandles.Lookup l, String n, MethodType t, MethodType s, MethodHandle h, MethodType i) { return null; }
    public static CallSite altMetafactory(MethodHandles.Lookup l, String n, MethodType t, Object... a) { return null; }
}
