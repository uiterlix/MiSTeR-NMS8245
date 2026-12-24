package java.lang;

public final class Short extends Number implements Comparable<Short> {
    public static final short MIN_VALUE = -32768, MAX_VALUE = 32767;
    private final short value;

    public Short(short value) { this.value = value; }
    public static Short valueOf(short s) { return new Short(s); }
    public short shortValue() { return value; }
    public int intValue() { return value; }
    public int hashCode() { return value; }
    public boolean equals(Object o) { return o instanceof Short && ((Short) o).value == value; }
    public int compareTo(Short o) { return value - o.value; }
    public String toString() { return Integer.toString(value); }
}
