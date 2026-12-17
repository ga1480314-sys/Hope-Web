package cn.leancloud.callback;

import cn.leancloud.LCException;
import cn.leancloud.internal.ThreadModel;

/* JADX INFO: loaded from: classes.dex */
public abstract class LCCallback<T> {
    private static volatile ThreadModel.MainThreadChecker mainThreadChecker = null;
    private static volatile boolean needCheckMainThread = false;
    private static volatile ThreadModel.ThreadShuttle threadShuttle;

    protected abstract void internalDone0(T t, LCException lCException);

    public static void setMainThreadChecker(ThreadModel.MainThreadChecker mainThreadChecker2, ThreadModel.ThreadShuttle threadShuttle2) {
        if (mainThreadChecker2 == null) {
            needCheckMainThread = false;
            mainThreadChecker = null;
            threadShuttle = null;
        } else {
            needCheckMainThread = true;
            mainThreadChecker = mainThreadChecker2;
            threadShuttle = threadShuttle2;
        }
    }

    public void internalDone(final T t, final LCException lCException) {
        if (needCheckMainThread && !mainThreadChecker.isMainThread()) {
            threadShuttle.launch(new Runnable() { // from class: cn.leancloud.callback.LCCallback.1
                /* JADX WARN: Multi-variable type inference failed */
                @Override // java.lang.Runnable
                public void run() {
                    LCCallback.this.internalDone0(t, lCException);
                }
            });
        } else {
            internalDone0(t, lCException);
        }
    }

    public void internalDone(LCException lCException) {
        internalDone(null, lCException);
    }
}
