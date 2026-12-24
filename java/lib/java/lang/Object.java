package java.lang;

public class Object {
    public Object() { }
    public boolean equals(Object o) { return this == o; }
    public int hashCode() { return msx.VM.address(this); }
    public String toString() { return msx.VM.name(this) + "@" + Integer.toHexString(hashCode()); }
}
