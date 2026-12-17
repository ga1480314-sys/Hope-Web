package cn.leancloud.callback;

import cn.leancloud.LCException;
import cn.leancloud.types.LCNull;

/* JADX INFO: loaded from: classes.dex */
public abstract class RequestPasswordResetCallback extends LCCallback<LCNull> {
    public abstract void done(LCException lCException);

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // cn.leancloud.callback.LCCallback
    public final void internalDone0(LCNull lCNull, LCException lCException) {
        done(lCException);
    }
}
