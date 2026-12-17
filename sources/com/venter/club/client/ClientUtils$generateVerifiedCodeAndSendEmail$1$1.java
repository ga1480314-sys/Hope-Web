package com.venter.club.client;

import android.webkit.WebView;
import cn.leancloud.LCObject;
import com.umeng.analytics.pro.bh;
import io.reactivex.Observer;
import io.reactivex.disposables.Disposable;
import java.io.File;
import java.io.FileWriter;
import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: ClientUtils.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000)\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0010\u0003\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\b\n\u0018\u00002\u0012\u0012\u000e\u0012\f\u0012\u0006\u0012\u0004\u0018\u00010\u0003\u0018\u00010\u00020\u0001J\b\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00052\u0006\u0010\u0007\u001a\u00020\bH\u0016J\u0018\u0010\t\u001a\u00020\u00052\u000e\u0010\n\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00030\u0002H\u0016J\u0010\u0010\u000b\u001a\u00020\u00052\u0006\u0010\f\u001a\u00020\rH\u0016¨\u0006\u000e"}, d2 = {"com/venter/club/client/ClientUtils$generateVerifiedCodeAndSendEmail$1$1", "Lio/reactivex/Observer;", "", "Lcn/leancloud/LCObject;", "onComplete", "", "onError", "e", "", "onNext", bh.aL, "onSubscribe", "d", "Lio/reactivex/disposables/Disposable;", "VenterClubClient_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class ClientUtils$generateVerifiedCodeAndSendEmail$1$1 implements Observer<List<? extends LCObject>> {
    final /* synthetic */ int $code;
    final /* synthetic */ String $email;
    final /* synthetic */ File $verifiedDate;
    final /* synthetic */ ClientUtils this$0;

    @Override // io.reactivex.Observer
    public void onComplete() {
    }

    @Override // io.reactivex.Observer
    public void onSubscribe(Disposable d) {
        Intrinsics.checkNotNullParameter(d, "d");
    }

    ClientUtils$generateVerifiedCodeAndSendEmail$1$1(ClientUtils clientUtils, int i, String str, File file) {
        this.this$0 = clientUtils;
        this.$code = i;
        this.$email = str;
        this.$verifiedDate = file;
    }

    @Override // io.reactivex.Observer
    public void onError(final Throwable e) {
        Intrinsics.checkNotNullParameter(e, "e");
        WebView webView = this.this$0.webView;
        final ClientUtils clientUtils = this.this$0;
        webView.post(new Runnable() { // from class: com.venter.club.client.ClientUtils$generateVerifiedCodeAndSendEmail$1$1$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                ClientUtils$generateVerifiedCodeAndSendEmail$1$1.onError$lambda$0(clientUtils, e);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onError$lambda$0(ClientUtils this$0, Throwable e) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(e, "$e");
        this$0.webView.evaluateJavascript("whenVerifiedEmailSent(`QueryError: " + e.getMessage() + "`)", null);
    }

    @Override // io.reactivex.Observer
    public void onNext(List<? extends LCObject> t) {
        Intrinsics.checkNotNullParameter(t, "t");
        if (!t.isEmpty()) {
            WebView webView = this.this$0.webView;
            final ClientUtils clientUtils = this.this$0;
            webView.post(new Runnable() { // from class: com.venter.club.client.ClientUtils$generateVerifiedCodeAndSendEmail$1$1$$ExternalSyntheticLambda3
                @Override // java.lang.Runnable
                public final void run() {
                    ClientUtils$generateVerifiedCodeAndSendEmail$1$1.onNext$lambda$1(clientUtils);
                }
            });
        } else {
            final ClientUtils clientUtils2 = this.this$0;
            final int i = this.$code;
            final String str = this.$email;
            final File file = this.$verifiedDate;
            new Thread(new Runnable() { // from class: com.venter.club.client.ClientUtils$generateVerifiedCodeAndSendEmail$1$1$$ExternalSyntheticLambda4
                @Override // java.lang.Runnable
                public final void run() {
                    ClientUtils$generateVerifiedCodeAndSendEmail$1$1.onNext$lambda$5(clientUtils2, i, str, file);
                }
            }).start();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onNext$lambda$1(ClientUtils this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.webView.evaluateJavascript("whenVerifiedEmailSent(`EMAIL_ACCOUNT_EXISTS`)", null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onNext$lambda$5(final ClientUtils this$0, int i, String email, File verifiedDate) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(email, "$email");
        Intrinsics.checkNotNullParameter(verifiedDate, "$verifiedDate");
        try {
            String htmlText = Utils.INSTANCE.getHtmlText(Utils.INSTANCE.getVenterClubUrl() + "verified-code-email.html", 6000);
            if (htmlText == null) {
                this$0.webView.post(new Runnable() { // from class: com.venter.club.client.ClientUtils$generateVerifiedCodeAndSendEmail$1$1$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        ClientUtils$generateVerifiedCodeAndSendEmail$1$1.onNext$lambda$5$lambda$2(this$0);
                    }
                });
                return;
            }
            Utils.INSTANCE.sendMail("Club ID Verification", StringsKt.replace$default(htmlText, "$CODE$", String.valueOf(i), false, 4, (Object) null), email);
            verifiedDate.createNewFile();
            FileWriter fileWriter = new FileWriter(verifiedDate);
            fileWriter.write(String.valueOf(System.currentTimeMillis()));
            fileWriter.flush();
            fileWriter.close();
            this$0.webView.post(new Runnable() { // from class: com.venter.club.client.ClientUtils$generateVerifiedCodeAndSendEmail$1$1$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    ClientUtils$generateVerifiedCodeAndSendEmail$1$1.onNext$lambda$5$lambda$3(this$0);
                }
            });
        } catch (Exception e) {
            this$0.webView.post(new Runnable() { // from class: com.venter.club.client.ClientUtils$generateVerifiedCodeAndSendEmail$1$1$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    ClientUtils$generateVerifiedCodeAndSendEmail$1$1.onNext$lambda$5$lambda$4(this$0, e);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onNext$lambda$5$lambda$2(ClientUtils this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.webView.evaluateJavascript("whenVerifiedEmailSent(`Can not get verified email content from server.`)", null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onNext$lambda$5$lambda$3(ClientUtils this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.webView.evaluateJavascript("whenVerifiedEmailSent(``)", null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onNext$lambda$5$lambda$4(ClientUtils this$0, Exception e) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(e, "$e");
        this$0.webView.evaluateJavascript("whenVerifiedEmailSent(`" + e.getMessage() + "`)", null);
    }
}
