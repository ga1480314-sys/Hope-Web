package cn.leancloud.internal;

/* JADX INFO: loaded from: classes.dex */
public class ThreadModel {

    public interface MainThreadChecker {
        boolean isMainThread();
    }

    public interface ThreadShuttle {
        void launch(Runnable runnable);
    }
}
