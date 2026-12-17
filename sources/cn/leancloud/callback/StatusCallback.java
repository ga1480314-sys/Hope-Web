package cn.leancloud.callback;

import cn.leancloud.LCException;
import cn.leancloud.LCStatus;

/* JADX INFO: loaded from: classes.dex */
public abstract class StatusCallback extends LCCallback<LCStatus> {
    public abstract void done(LCStatus lCStatus, LCException lCException);

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // cn.leancloud.callback.LCCallback
    public final void internalDone0(LCStatus lCStatus, LCException lCException) {
        done(lCStatus, lCException);
    }
}
