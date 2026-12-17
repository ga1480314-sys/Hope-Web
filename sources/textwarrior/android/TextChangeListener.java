package textwarrior.android;

/* JADX INFO: loaded from: classes3.dex */
public interface TextChangeListener {
    void onAdd(CharSequence charSequence, int i, int i2);

    void onDel(CharSequence charSequence, int i, int i2);

    void onNewLine(String str, int i, int i2);
}
