package java.lang;

public abstract class Enum<E extends Enum<E>> implements Comparable<E> {
    private final String name;
    private final int ordinal;

    protected Enum(String name, int ordinal) { this.name = name; this.ordinal = ordinal; }
    public final String name() { return name; }
    public final int ordinal() { return ordinal; }
    public String toString() { return name; }
    public final int compareTo(E o) { return ordinal - ((Enum<?>) o).ordinal; }

    /** javac wants it; link.py calls named instead. */
    public static <T extends Enum<T>> T valueOf(Class<T> c, String name) { return null; }

    /** link.py uses it for valueOf(String) of an enum. */
    static Enum named(Enum[] all, String name) {
        if (name == null) throw new NullPointerException("Name is null");
        for (Enum e : all) if (e.name.equals(name)) return e;
        throw new IllegalArgumentException("No enum constant " + (all.length > 0 ? msx.VM.name(all[0]) + "." : "") + name);
    }
}
