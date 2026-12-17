package cn.leancloud.callback;

import cn.leancloud.LCException;

/* JADX INFO: loaded from: classes.dex */
public abstract class GetDataCallback extends LCCallback<byte[]> {
    public abstract void done(byte[] bArr, LCException lCException);

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // cn.leancloud.callback.LCCallback
    public final void internalDone0(byte[] bArr, LCException lCException) {
        done(bArr, lCException);
    }
}
