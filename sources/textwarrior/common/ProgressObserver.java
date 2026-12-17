package textwarrior.common;

/* JADX INFO: loaded from: classes3.dex */
public interface ProgressObserver {
    void onCancel(int i);

    void onComplete(int i, Object obj);

    void onError(int i, int i2, String str);
}
