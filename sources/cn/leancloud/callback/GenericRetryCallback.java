package cn.leancloud.callback;

import cn.leancloud.LCException;

/* JADX INFO: loaded from: classes.dex */
abstract class GenericRetryCallback extends GenericObjectCallback {
    GenericObjectCallback callback;

    public GenericRetryCallback(GenericObjectCallback genericObjectCallback) {
        this.callback = genericObjectCallback;
    }

    @Override // cn.leancloud.callback.GenericObjectCallback
    public void onSuccess(String str, LCException lCException) {
        GenericObjectCallback genericObjectCallback = this.callback;
        if (genericObjectCallback != null) {
            genericObjectCallback.onSuccess(str, lCException);
        }
    }

    @Override // cn.leancloud.callback.GenericObjectCallback
    public void onFailure(Throwable th, String str) {
        GenericObjectCallback genericObjectCallback = this.callback;
        if (genericObjectCallback != null) {
            genericObjectCallback.onFailure(th, str);
        }
    }

    @Override // cn.leancloud.callback.GenericObjectCallback
    public boolean isRequestStatisticNeed() {
        return this.callback.isRequestStatisticNeed();
    }
}
