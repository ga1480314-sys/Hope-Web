package com.venter.club.client;

import android.webkit.WebView;
import cn.leancloud.LCObject;
import com.umeng.umcrash.UMCrash;
import java.util.Date;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ClientUtils.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000\u001f\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0003\n\u0002\b\u0002\n\u0002\u0010\t\n\u0000*\u0001\u0000\b\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0007\u001a\u00020\bH\u0016¨\u0006\t"}, d2 = {"com/venter/club/client/ClientUtils$register$1$1$onNext$2", "Lcom/venter/club/client/ClientUtils$TimestampRequestCallback;", "onError", "", "throwable", "", "onSuccess", UMCrash.SP_KEY_TIMESTAMP, "", "VenterClubClient_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class ClientUtils$register$1$1$onNext$2 implements ClientUtils.TimestampRequestCallback {
    final /* synthetic */ String $email;
    final /* synthetic */ String $hashPwd;
    final /* synthetic */ ClientUtils this$0;

    ClientUtils$register$1$1$onNext$2(String str, String str2, ClientUtils clientUtils) {
        this.$email = str;
        this.$hashPwd = str2;
        this.this$0 = clientUtils;
    }

    @Override // com.venter.club.client.ClientUtils.TimestampRequestCallback
    public void onSuccess(long timestamp) {
        Date date = new Date(timestamp + ((long) 604800000));
        LCObject lCObject = new LCObject("ClubUsers");
        lCObject.put("email", this.$email);
        lCObject.put("expired_time", date);
        lCObject.put("pwd_hash", this.$hashPwd);
        lCObject.put("canRenew", false);
        lCObject.saveInBackground().subscribe(new ClientUtils$register$1$1$onNext$2$onSuccess$1(this.this$0, this.$email, this.$hashPwd));
    }

    @Override // com.venter.club.client.ClientUtils.TimestampRequestCallback
    public void onError(Throwable throwable) {
        Intrinsics.checkNotNullParameter(throwable, "throwable");
        WebView webView = this.this$0.webView;
        final ClientUtils clientUtils = this.this$0;
        webView.post(new Runnable() { // from class: com.venter.club.client.ClientUtils$register$1$1$onNext$2$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                ClientUtils$register$1$1$onNext$2.onError$lambda$0(clientUtils);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onError$lambda$0(ClientUtils this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.webView.evaluateJavascript("whenRegister(`ERROR_REQUEST_TIMESTAMP`)", null);
    }
}
