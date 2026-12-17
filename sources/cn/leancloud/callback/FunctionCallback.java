package cn.leancloud.callback;

import cn.leancloud.LCException;

/* JADX INFO: loaded from: classes.dex */
public abstract class FunctionCallback<T> extends LCCallback<T> {
    public abstract void done(T t, LCException lCException);

    @Override // cn.leancloud.callback.LCCallback
    protected final void internalDone0(T t, LCException lCException) {
        done(t, lCException);
    }
}
