package cn.leancloud.sign;

import cn.leancloud.core.RequestSignature;

/* JADX INFO: loaded from: classes.dex */
public class SecureRequestSignature implements RequestSignature {
    @Override // cn.leancloud.core.RequestSignature
    public String generateSign() {
        return NativeSignHelper.generateRequestAuth();
    }
}
