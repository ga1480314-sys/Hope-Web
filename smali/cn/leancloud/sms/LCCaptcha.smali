###### Class cn.leancloud.sms.LCCaptcha (cn.leancloud.sms.LCCaptcha)
.class public Lcn/leancloud/sms/LCCaptcha;
.super Ljava/lang/Object;
.source "LCCaptcha.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static requestCaptchaInBackground(Lcn/leancloud/sms/LCCaptchaOption;)Lio/reactivex/Observable;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/sms/LCCaptchaOption;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/sms/LCCaptchaDigest;",
            ">;"
        }
    .end annotation

    if-eqz p0, :cond_b

    .line 13
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcn/leancloud/core/StorageClient;->requestCaptcha(Lcn/leancloud/sms/LCCaptchaOption;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0

    .line 11
    :cond_b
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "option is null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static verifyCaptchaCodeInBackground(Ljava/lang/String;Lcn/leancloud/sms/LCCaptchaDigest;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcn/leancloud/sms/LCCaptchaDigest;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/sms/LCCaptchaValidateResult;",
            ">;"
        }
    .end annotation

    .line 18
    invoke-static {p0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1d

    if-eqz p1, :cond_15

    .line 24
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    invoke-virtual {p1}, Lcn/leancloud/sms/LCCaptchaDigest;->getCaptchaToken()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Lcn/leancloud/core/StorageClient;->verifyCaptcha(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0

    .line 22
    :cond_15
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "captcha digest is null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 19
    :cond_1d
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "captcha code is empty"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
