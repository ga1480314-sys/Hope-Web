package cn.leancloud.callback;

import cn.leancloud.LCException;
import cn.leancloud.LCObject;

/* JADX INFO: loaded from: classes.dex */
public abstract class SaveCallback<T extends LCObject> extends LCCallback<T> {
    public abstract void done(LCException lCException);

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // cn.leancloud.callback.LCCallback
    public final void internalDone0(T t, LCException lCException) {
        done(lCException);
    }
}
