package java.lang;

public class Throwable {
    private String message;         // link.py knows its name
    private Throwable cause;

    public Throwable() { }
    public Throwable(String message) { this.message = message; }
    public Throwable(String message, Throwable cause) { this.message = message; this.cause = cause; }
    public Throwable(Throwable cause) { this.cause = cause; if (cause != null) message = cause.toString(); }

    public String getMessage() { return message; }
    public Throwable getCause() { return cause; }
    /** For try with resources; they are not kept. */
    public final void addSuppressed(Throwable t) { }
    public void printStackTrace() { System.out.println(this); }

    public String toString() {
        String s = msx.VM.name(this), m = getMessage();
        return m == null ? s : s + ": " + m;
    }
}
