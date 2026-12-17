package org.bouncycastle.crypto.engines;

/* JADX INFO: loaded from: classes.dex */
public class AESWrapPadEngine extends RFC5649WrapEngine {
    public AESWrapPadEngine() {
        super(new AESEngine());
    }
}
