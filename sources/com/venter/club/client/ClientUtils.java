package com.venter.club.client;

import android.webkit.JavascriptInterface;
import android.webkit.WebView;
import cn.leancloud.LCCloud;
import cn.leancloud.LCObject;
import cn.leancloud.LCQuery;
import com.google.gson.JsonElement;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;
import com.umeng.analytics.pro.bh;
import com.umeng.analytics.pro.d;
import com.umeng.umcrash.UMCrash;
import io.reactivex.Observer;
import io.reactivex.disposables.Disposable;
import java.io.File;
import java.io.FileReader;
import java.io.FileWriter;
import java.io.IOException;
import java.util.Date;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.MapsKt;
import kotlin.io.TextStreamsKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.random.Random;

/* JADX INFO: compiled from: ClientUtils.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000F\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\u0011\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0006\u0018\u00002\u00020\u0001:\u0002\u001d\u001eB\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004J\u0010\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\bH\u0007J\u0011\u0010\n\u001a\b\u0012\u0004\u0012\u00020\b0\u000b¢\u0006\u0002\u0010\fJ\b\u0010\r\u001a\u00020\u000eH\u0007J\u0018\u0010\u000f\u001a\u00020\u00102\u0006\u0010\t\u001a\u00020\b2\u0006\u0010\u0011\u001a\u00020\bH\u0007J\u0018\u0010\u0012\u001a\u00020\u00102\u0006\u0010\t\u001a\u00020\b2\u0006\u0010\u0011\u001a\u00020\bH\u0007J\b\u0010\u0013\u001a\u00020\u0010H\u0007J\u000e\u0010\u0014\u001a\u00020\u00102\u0006\u0010\u0015\u001a\u00020\u0016J\b\u0010\u0017\u001a\u00020\u0010H\u0007J \u0010\u0018\u001a\u00020\u00102\u0006\u0010\t\u001a\u00020\b2\u0006\u0010\u0011\u001a\u00020\b2\u0006\u0010\u0015\u001a\u00020\u0019H\u0002J\u0010\u0010\u001a\u001a\u00020\u00102\u0006\u0010\u001b\u001a\u00020\bH\u0007J\u0018\u0010\u001c\u001a\u00020\u00102\u0006\u0010\t\u001a\u00020\b2\u0006\u0010\u0011\u001a\u00020\bH\u0007R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u001f"}, d2 = {"Lcom/venter/club/client/ClientUtils;", "", "webView", "Landroid/webkit/WebView;", "(Landroid/webkit/WebView;)V", "accountFile", "Ljava/io/File;", "generateVerifiedCodeAndSendEmail", "", "email", "getLocalUserConf", "", "()[Ljava/lang/String;", "getVersion", "", "login", "", "hashPwd", "register", "removeLocalUserConf", "requestTimestamp", "callback", "Lcom/venter/club/client/ClientUtils$TimestampRequestCallback;", "requireUserInf", "requireUserInfRPC", "Lcom/venter/club/client/ClientUtils$RPCCallback;", "resetPwd", "newHashPwd", "saveLoginConf", "RPCCallback", "TimestampRequestCallback", "VenterClubClient_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class ClientUtils {
    private final File accountFile;
    private final WebView webView;

    /* JADX INFO: compiled from: ClientUtils.kt */
    @Metadata(d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\bf\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H&J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0007\u001a\u00020\u0005H&¨\u0006\b"}, d2 = {"Lcom/venter/club/client/ClientUtils$RPCCallback;", "", "onError", "", "jsonError", "", "onSuccess", "jsonResult", "VenterClubClient_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
    public interface RPCCallback {
        void onError(String jsonError);

        void onSuccess(String jsonResult);
    }

    /* JADX INFO: compiled from: ClientUtils.kt */
    @Metadata(d1 = {"\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0003\n\u0002\b\u0002\n\u0002\u0010\t\n\u0000\bf\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H&J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0007\u001a\u00020\bH&¨\u0006\t"}, d2 = {"Lcom/venter/club/client/ClientUtils$TimestampRequestCallback;", "", "onError", "", "throwable", "", "onSuccess", UMCrash.SP_KEY_TIMESTAMP, "", "VenterClubClient_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
    public interface TimestampRequestCallback {
        void onError(Throwable throwable);

        void onSuccess(long timestamp);
    }

    @JavascriptInterface
    public final int getVersion() {
        return 20230821;
    }

    public ClientUtils(WebView webView) {
        Intrinsics.checkNotNullParameter(webView, "webView");
        this.webView = webView;
        this.accountFile = new File(webView.getContext().getFilesDir(), "club_id_inf.json");
    }

    @JavascriptInterface
    public final String generateVerifiedCodeAndSendEmail(final String email) {
        Intrinsics.checkNotNullParameter(email, "email");
        final int iNextInt = Random.INSTANCE.nextInt(11111, 99999);
        String strMd5 = Utils.INSTANCE.md5(String.valueOf(iNextInt));
        final File file = new File(this.webView.getContext().getFilesDir(), "verified_date");
        final Ref.BooleanRef booleanRef = new Ref.BooleanRef();
        booleanRef.element = true;
        try {
            if (System.currentTimeMillis() - Long.parseLong(TextStreamsKt.readText(new FileReader(file))) < 1800000) {
                booleanRef.element = false;
            }
        } catch (Exception unused) {
            file.delete();
        }
        new Thread(new Runnable() { // from class: com.venter.club.client.ClientUtils$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                ClientUtils.generateVerifiedCodeAndSendEmail$lambda$1(booleanRef, email, this, iNextInt, file);
            }
        }).start();
        return strMd5;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void generateVerifiedCodeAndSendEmail$lambda$1(Ref.BooleanRef isSendCode, String email, final ClientUtils this$0, int i, File verifiedDate) {
        Intrinsics.checkNotNullParameter(isSendCode, "$isSendCode");
        Intrinsics.checkNotNullParameter(email, "$email");
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(verifiedDate, "$verifiedDate");
        try {
            if (!isSendCode.element) {
                throw new Exception("TOO_SHORT_TIME_SEND_CODE");
            }
            try {
                LCQuery lCQuery = new LCQuery("ClubUsers");
                lCQuery.whereEqualTo("email", email);
                lCQuery.limit(1);
                lCQuery.findInBackground().subscribe(new ClientUtils$generateVerifiedCodeAndSendEmail$1$1(this$0, i, email, verifiedDate));
            } catch (Exception e) {
                throw new Exception("QueryError: " + e.getMessage());
            }
        } catch (Exception e2) {
            this$0.webView.post(new Runnable() { // from class: com.venter.club.client.ClientUtils$$ExternalSyntheticLambda6
                @Override // java.lang.Runnable
                public final void run() {
                    ClientUtils.generateVerifiedCodeAndSendEmail$lambda$1$lambda$0(this.f$0, e2);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void generateVerifiedCodeAndSendEmail$lambda$1$lambda$0(ClientUtils this$0, Exception e) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(e, "$e");
        this$0.webView.evaluateJavascript("whenVerifiedEmailSent(`" + e.getMessage() + "`)", null);
    }

    @JavascriptInterface
    public final void register(final String email, final String hashPwd) {
        Intrinsics.checkNotNullParameter(email, "email");
        Intrinsics.checkNotNullParameter(hashPwd, "hashPwd");
        new Thread(new Runnable() { // from class: com.venter.club.client.ClientUtils$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                ClientUtils.register$lambda$3(email, this, hashPwd);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void register$lambda$3(String email, final ClientUtils this$0, String hashPwd) {
        Intrinsics.checkNotNullParameter(email, "$email");
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(hashPwd, "$hashPwd");
        try {
            LCQuery lCQuery = new LCQuery("ClubUsers");
            lCQuery.whereEqualTo("email", email);
            lCQuery.limit(1);
            lCQuery.findInBackground().subscribe(new ClientUtils$register$1$1(this$0, email, hashPwd));
        } catch (Exception e) {
            this$0.webView.post(new Runnable() { // from class: com.venter.club.client.ClientUtils$$ExternalSyntheticLambda5
                @Override // java.lang.Runnable
                public final void run() {
                    ClientUtils.register$lambda$3$lambda$2(this.f$0, e);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void register$lambda$3$lambda$2(ClientUtils this$0, Exception e) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(e, "$e");
        this$0.webView.evaluateJavascript("whenVerifiedEmailSent(`QueryError: " + e.getMessage() + "`)", null);
    }

    @JavascriptInterface
    public final void login(final String email, final String hashPwd) {
        Intrinsics.checkNotNullParameter(email, "email");
        Intrinsics.checkNotNullParameter(hashPwd, "hashPwd");
        new Thread(new Runnable() { // from class: com.venter.club.client.ClientUtils$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                ClientUtils.login$lambda$5(email, this, hashPwd);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void login$lambda$5(String email, final ClientUtils this$0, String hashPwd) {
        Intrinsics.checkNotNullParameter(email, "$email");
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(hashPwd, "$hashPwd");
        try {
            LCQuery lCQuery = new LCQuery("ClubUsers");
            lCQuery.whereEqualTo("email", email);
            lCQuery.limit(1);
            lCQuery.findInBackground().subscribe(new ClientUtils$login$1$1(this$0, hashPwd, email));
        } catch (Exception e) {
            this$0.webView.post(new Runnable() { // from class: com.venter.club.client.ClientUtils$$ExternalSyntheticLambda4
                @Override // java.lang.Runnable
                public final void run() {
                    ClientUtils.login$lambda$5$lambda$4(this.f$0, e);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void login$lambda$5$lambda$4(ClientUtils this$0, Exception e) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(e, "$e");
        this$0.webView.evaluateJavascript("whenVerify(`QueryError: " + e.getMessage() + "`)", null);
    }

    @JavascriptInterface
    public final void saveLoginConf(String email, String hashPwd) throws IOException {
        Intrinsics.checkNotNullParameter(email, "email");
        Intrinsics.checkNotNullParameter(hashPwd, "hashPwd");
        this.accountFile.createNewFile();
        JsonObject jsonObject = new JsonObject();
        jsonObject.addProperty("email", email);
        jsonObject.addProperty("pwd", hashPwd);
        FileWriter fileWriter = new FileWriter(this.accountFile);
        fileWriter.write(jsonObject.toString());
        fileWriter.flush();
        fileWriter.close();
    }

    public final String[] getLocalUserConf() throws Exception {
        JsonElement reader = JsonParser.parseReader(new FileReader(this.accountFile));
        Intrinsics.checkNotNull(reader, "null cannot be cast to non-null type com.google.gson.JsonObject");
        JsonObject jsonObject = (JsonObject) reader;
        String asString = jsonObject.get("email").getAsString();
        Intrinsics.checkNotNullExpressionValue(asString, "jsonObject.get(\"email\").asString");
        String asString2 = jsonObject.get("pwd").getAsString();
        Intrinsics.checkNotNullExpressionValue(asString2, "jsonObject.get(\"pwd\").asString");
        return new String[]{asString, asString2};
    }

    public final void requestTimestamp(final TimestampRequestCallback callback) {
        Intrinsics.checkNotNullParameter(callback, "callback");
        LCCloud.callFunctionInBackground("getDate", MapsKt.emptyMap()).subscribe(new Observer<Long>() { // from class: com.venter.club.client.ClientUtils.requestTimestamp.1
            @Override // io.reactivex.Observer
            public void onComplete() {
            }

            @Override // io.reactivex.Observer
            public void onSubscribe(Disposable disposable) {
                Intrinsics.checkNotNullParameter(disposable, "disposable");
            }

            @Override // io.reactivex.Observer
            public /* bridge */ /* synthetic */ void onNext(Long l) {
                onNext(l.longValue());
            }

            public void onNext(long t) {
                callback.onSuccess(t);
            }

            @Override // io.reactivex.Observer
            public void onError(Throwable throwable) {
                Intrinsics.checkNotNullParameter(throwable, "throwable");
                callback.onError(throwable);
            }
        });
    }

    private final void requireUserInfRPC(final String email, final String hashPwd, final RPCCallback callback) {
        try {
            LCQuery lCQuery = new LCQuery("ClubUsers");
            lCQuery.whereEqualTo("email", email);
            lCQuery.limit(1);
            lCQuery.findInBackground().subscribe(new Observer<List<? extends LCObject>>() { // from class: com.venter.club.client.ClientUtils.requireUserInfRPC.1
                @Override // io.reactivex.Observer
                public void onComplete() {
                }

                @Override // io.reactivex.Observer
                public void onSubscribe(Disposable d) {
                    Intrinsics.checkNotNullParameter(d, "d");
                }

                @Override // io.reactivex.Observer
                public void onError(Throwable e) {
                    Intrinsics.checkNotNullParameter(e, "e");
                    callback.onError("{\"error\": \"" + e.getMessage() + "\"}");
                }

                @Override // io.reactivex.Observer
                public void onNext(List<? extends LCObject> t) {
                    Intrinsics.checkNotNullParameter(t, "t");
                    JsonObject jsonObject = new JsonObject();
                    if (!t.isEmpty()) {
                        String str = hashPwd;
                        LCObject lCObject = t.get(0);
                        Intrinsics.checkNotNull(lCObject);
                        Object obj = lCObject.get("pwd_hash");
                        Intrinsics.checkNotNull(obj, "null cannot be cast to non-null type kotlin.String");
                        if (Intrinsics.areEqual(str, (String) obj)) {
                            jsonObject.addProperty("email", email);
                            LCObject lCObject2 = t.get(0);
                            Intrinsics.checkNotNull(lCObject2);
                            Object obj2 = lCObject2.get("pwd_hash");
                            Intrinsics.checkNotNull(obj2, "null cannot be cast to non-null type kotlin.String");
                            jsonObject.addProperty("pwd_hash", (String) obj2);
                            LCObject lCObject3 = t.get(0);
                            Intrinsics.checkNotNull(lCObject3);
                            Object obj3 = lCObject3.get("canRenew");
                            Intrinsics.checkNotNull(obj3, "null cannot be cast to non-null type kotlin.Boolean");
                            jsonObject.addProperty("canRenew", (Boolean) obj3);
                            LCObject lCObject4 = t.get(0);
                            Intrinsics.checkNotNull(lCObject4);
                            Object obj4 = lCObject4.get("expired_time");
                            Intrinsics.checkNotNull(obj4, "null cannot be cast to non-null type java.util.Date");
                            jsonObject.addProperty("expired_time", Long.valueOf(((Date) obj4).getTime()));
                            RPCCallback rPCCallback = callback;
                            String string = jsonObject.toString();
                            Intrinsics.checkNotNullExpressionValue(string, "jsonObject.toString()");
                            rPCCallback.onSuccess(string);
                            return;
                        }
                        jsonObject.addProperty(d.O, "Cannot require user data with wrong password.");
                        RPCCallback rPCCallback2 = callback;
                        String string2 = jsonObject.toString();
                        Intrinsics.checkNotNullExpressionValue(string2, "jsonObject.toString()");
                        rPCCallback2.onError(string2);
                        return;
                    }
                    callback.onError("{\"error\": \"Cannot find target user.\"}");
                }
            });
        } catch (Exception e) {
            callback.onError("{\"error\": \"" + e.getMessage() + "\"}");
        }
    }

    @JavascriptInterface
    public final void requireUserInf() {
        try {
            String[] localUserConf = getLocalUserConf();
            requireUserInfRPC(localUserConf[0], localUserConf[1], new C00701());
        } catch (Exception e) {
            this.webView.post(new Runnable() { // from class: com.venter.club.client.ClientUtils$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    ClientUtils.requireUserInf$lambda$6(this.f$0, e);
                }
            });
        }
    }

    /* JADX INFO: renamed from: com.venter.club.client.ClientUtils$requireUserInf$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: ClientUtils.kt */
    @Metadata(d1 = {"\u0000\u0019\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003*\u0001\u0000\b\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0007\u001a\u00020\u0005H\u0016¨\u0006\b"}, d2 = {"com/venter/club/client/ClientUtils$requireUserInf$1", "Lcom/venter/club/client/ClientUtils$RPCCallback;", "onError", "", "jsonError", "", "onSuccess", "jsonResult", "VenterClubClient_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
    public static final class C00701 implements RPCCallback {
        C00701() {
        }

        @Override // com.venter.club.client.ClientUtils.RPCCallback
        public void onSuccess(final String jsonResult) {
            Intrinsics.checkNotNullParameter(jsonResult, "jsonResult");
            WebView webView = ClientUtils.this.webView;
            final ClientUtils clientUtils = ClientUtils.this;
            webView.post(new Runnable() { // from class: com.venter.club.client.ClientUtils$requireUserInf$1$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    ClientUtils.C00701.onSuccess$lambda$0(clientUtils, jsonResult);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onSuccess$lambda$0(ClientUtils this$0, String jsonResult) {
            Intrinsics.checkNotNullParameter(this$0, "this$0");
            Intrinsics.checkNotNullParameter(jsonResult, "$jsonResult");
            this$0.webView.evaluateJavascript("whenGetUserInf(`" + jsonResult + "`)", null);
        }

        @Override // com.venter.club.client.ClientUtils.RPCCallback
        public void onError(final String jsonError) {
            Intrinsics.checkNotNullParameter(jsonError, "jsonError");
            WebView webView = ClientUtils.this.webView;
            final ClientUtils clientUtils = ClientUtils.this;
            webView.post(new Runnable() { // from class: com.venter.club.client.ClientUtils$requireUserInf$1$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    ClientUtils.C00701.onError$lambda$1(clientUtils, jsonError);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onError$lambda$1(ClientUtils this$0, String jsonError) {
            Intrinsics.checkNotNullParameter(this$0, "this$0");
            Intrinsics.checkNotNullParameter(jsonError, "$jsonError");
            this$0.webView.evaluateJavascript("whenGetUserInf(`" + jsonError + "`)", null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void requireUserInf$lambda$6(ClientUtils this$0, Exception e) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(e, "$e");
        this$0.webView.evaluateJavascript("whenGetUserInf(`{\"error\":\"" + e.getMessage() + "\"}`)", null);
    }

    @JavascriptInterface
    public final void removeLocalUserConf() {
        this.accountFile.delete();
    }

    @JavascriptInterface
    public final void resetPwd(String newHashPwd) throws Exception {
        Intrinsics.checkNotNullParameter(newHashPwd, "newHashPwd");
        String[] localUserConf = getLocalUserConf();
        try {
            LCQuery lCQuery = new LCQuery("ClubUsers");
            lCQuery.whereEqualTo("email", localUserConf[0]);
            lCQuery.limit(1);
            lCQuery.findInBackground().subscribe(new C00721(localUserConf, newHashPwd));
        } catch (Exception e) {
            this.webView.post(new Runnable() { // from class: com.venter.club.client.ClientUtils$$ExternalSyntheticLambda7
                @Override // java.lang.Runnable
                public final void run() {
                    ClientUtils.resetPwd$lambda$7(this.f$0, e);
                }
            });
        }
    }

    /* JADX INFO: renamed from: com.venter.club.client.ClientUtils$resetPwd$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: ClientUtils.kt */
    @Metadata(d1 = {"\u0000)\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0010\u0003\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\b\n\u0018\u00002\u0012\u0012\u000e\u0012\f\u0012\u0006\u0012\u0004\u0018\u00010\u0003\u0018\u00010\u00020\u0001J\b\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00052\u0006\u0010\u0007\u001a\u00020\bH\u0016J\u0018\u0010\t\u001a\u00020\u00052\u000e\u0010\n\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00030\u0002H\u0016J\u0010\u0010\u000b\u001a\u00020\u00052\u0006\u0010\f\u001a\u00020\rH\u0016¨\u0006\u000e"}, d2 = {"com/venter/club/client/ClientUtils$resetPwd$1", "Lio/reactivex/Observer;", "", "Lcn/leancloud/LCObject;", "onComplete", "", "onError", "e", "", "onNext", bh.aL, "onSubscribe", "d", "Lio/reactivex/disposables/Disposable;", "VenterClubClient_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
    public static final class C00721 implements Observer<List<? extends LCObject>> {
        final /* synthetic */ String $newHashPwd;
        final /* synthetic */ String[] $userInf;

        @Override // io.reactivex.Observer
        public void onComplete() {
        }

        @Override // io.reactivex.Observer
        public void onSubscribe(Disposable d) {
            Intrinsics.checkNotNullParameter(d, "d");
        }

        C00721(String[] strArr, String str) {
            this.$userInf = strArr;
            this.$newHashPwd = str;
        }

        @Override // io.reactivex.Observer
        public void onError(final Throwable e) {
            Intrinsics.checkNotNullParameter(e, "e");
            WebView webView = ClientUtils.this.webView;
            final ClientUtils clientUtils = ClientUtils.this;
            webView.post(new Runnable() { // from class: com.venter.club.client.ClientUtils$resetPwd$1$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    ClientUtils.C00721.onError$lambda$0(clientUtils, e);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onError$lambda$0(ClientUtils this$0, Throwable e) {
            Intrinsics.checkNotNullParameter(this$0, "this$0");
            Intrinsics.checkNotNullParameter(e, "$e");
            this$0.webView.evaluateJavascript("whenReset(`QueryError: " + e.getMessage() + "`)", null);
        }

        @Override // io.reactivex.Observer
        public void onNext(List<? extends LCObject> t) {
            Intrinsics.checkNotNullParameter(t, "t");
            if (!(!t.isEmpty())) {
                WebView webView = ClientUtils.this.webView;
                final ClientUtils clientUtils = ClientUtils.this;
                webView.post(new Runnable() { // from class: com.venter.club.client.ClientUtils$resetPwd$1$$ExternalSyntheticLambda1
                    @Override // java.lang.Runnable
                    public final void run() {
                        ClientUtils.C00721.onNext$lambda$2(clientUtils);
                    }
                });
                return;
            }
            String str = this.$userInf[1];
            LCObject lCObject = t.get(0);
            Intrinsics.checkNotNull(lCObject);
            Object obj = lCObject.get("pwd_hash");
            Intrinsics.checkNotNull(obj, "null cannot be cast to non-null type kotlin.String");
            if (!Intrinsics.areEqual(str, (String) obj)) {
                WebView webView2 = ClientUtils.this.webView;
                final ClientUtils clientUtils2 = ClientUtils.this;
                webView2.post(new Runnable() { // from class: com.venter.club.client.ClientUtils$resetPwd$1$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        ClientUtils.C00721.onNext$lambda$1(clientUtils2);
                    }
                });
            } else {
                LCObject lCObject2 = t.get(0);
                Intrinsics.checkNotNull(lCObject2);
                LCObject lCObject3 = lCObject2;
                lCObject3.put("pwd_hash", this.$newHashPwd);
                lCObject3.saveInBackground().subscribe(new ClientUtils$resetPwd$1$onNext$1(ClientUtils.this));
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onNext$lambda$1(ClientUtils this$0) {
            Intrinsics.checkNotNullParameter(this$0, "this$0");
            this$0.webView.evaluateJavascript("whenReset(`Cannot reset password for unverified ID.`)", null);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onNext$lambda$2(ClientUtils this$0) {
            Intrinsics.checkNotNullParameter(this$0, "this$0");
            this$0.webView.evaluateJavascript("whenReset(`Cannot reset password for nonexistent ID.`)", null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void resetPwd$lambda$7(ClientUtils this$0, Exception e) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(e, "$e");
        this$0.webView.evaluateJavascript("whenReset(`QueryError: " + e.getMessage() + "`)", null);
    }
}
