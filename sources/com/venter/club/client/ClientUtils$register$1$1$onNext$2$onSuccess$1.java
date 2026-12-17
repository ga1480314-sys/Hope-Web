package com.venter.club.client;

import android.webkit.WebView;
import cn.leancloud.LCObject;
import com.umeng.analytics.pro.bh;
import io.reactivex.Observer;
import io.reactivex.disposables.Disposable;
import java.io.IOException;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ClientUtils.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0010\u0003\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\b\n\u0018\u00002\b\u0012\u0004\u0012\u00020\u00020\u0001J\b\u0010\u0003\u001a\u00020\u0004H\u0016J\u0010\u0010\u0005\u001a\u00020\u00042\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J\u0010\u0010\b\u001a\u00020\u00042\u0006\u0010\t\u001a\u00020\u0002H\u0016J\u0010\u0010\n\u001a\u00020\u00042\u0006\u0010\u000b\u001a\u00020\fH\u0016¨\u0006\r"}, d2 = {"com/venter/club/client/ClientUtils$register$1$1$onNext$2$onSuccess$1", "Lio/reactivex/Observer;", "Lcn/leancloud/LCObject;", "onComplete", "", "onError", "e", "", "onNext", bh.aL, "onSubscribe", "d", "Lio/reactivex/disposables/Disposable;", "VenterClubClient_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class ClientUtils$register$1$1$onNext$2$onSuccess$1 implements Observer<LCObject> {
    final /* synthetic */ String $email;
    final /* synthetic */ String $hashPwd;
    final /* synthetic */ ClientUtils this$0;

    @Override // io.reactivex.Observer
    public void onComplete() {
    }

    @Override // io.reactivex.Observer
    public void onSubscribe(Disposable d) {
        Intrinsics.checkNotNullParameter(d, "d");
    }

    ClientUtils$register$1$1$onNext$2$onSuccess$1(ClientUtils clientUtils, String str, String str2) {
        this.this$0 = clientUtils;
        this.$email = str;
        this.$hashPwd = str2;
    }

    @Override // io.reactivex.Observer
    public void onError(final Throwable e) {
        Intrinsics.checkNotNullParameter(e, "e");
        WebView webView = this.this$0.webView;
        final ClientUtils clientUtils = this.this$0;
        webView.post(new Runnable() { // from class: com.venter.club.client.ClientUtils$register$1$1$onNext$2$onSuccess$1$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                ClientUtils$register$1$1$onNext$2$onSuccess$1.onError$lambda$0(clientUtils, e);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onError$lambda$0(ClientUtils this$0, Throwable e) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(e, "$e");
        this$0.webView.evaluateJavascript("whenRegister(`SaveError: " + e.getMessage() + "`)", null);
    }

    @Override // io.reactivex.Observer
    public void onNext(LCObject t) throws IOException {
        Intrinsics.checkNotNullParameter(t, "t");
        this.this$0.saveLoginConf(this.$email, this.$hashPwd);
        WebView webView = this.this$0.webView;
        final ClientUtils clientUtils = this.this$0;
        webView.post(new Runnable() { // from class: com.venter.club.client.ClientUtils$register$1$1$onNext$2$onSuccess$1$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                ClientUtils$register$1$1$onNext$2$onSuccess$1.onNext$lambda$1(clientUtils);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onNext$lambda$1(ClientUtils this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.webView.evaluateJavascript("whenRegister(``)", null);
    }
}
