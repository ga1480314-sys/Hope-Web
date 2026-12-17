package textwarrior.common;

/* JADX INFO: loaded from: classes3.dex */
public class Flag {
    private boolean state = false;

    public final synchronized void set() {
        this.state = true;
    }

    public final synchronized void clear() {
        this.state = false;
    }

    public final synchronized boolean isSet() {
        return this.state;
    }
}
