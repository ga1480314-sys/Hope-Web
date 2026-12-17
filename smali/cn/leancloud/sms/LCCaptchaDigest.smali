###### Class cn.leancloud.sms.LCCaptchaDigest (cn.leancloud.sms.LCCaptchaDigest)
.class public Lcn/leancloud/sms/LCCaptchaDigest;
.super Ljava/lang/Object;
.source "LCCaptchaDigest.java"


# instance fields
.field private captchaToken:Ljava/lang/String;
    .annotation runtime Lcn/leancloud/annotation/JsonField;
        value = "captcha_token"
    .end annotation
.end field

.field private captchaUrl:Ljava/lang/String;
    .annotation runtime Lcn/leancloud/annotation/JsonField;
        value = "captcha_url"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCaptchaToken()Ljava/lang/String;
    .registers 2

    .line 13
    iget-object v0, p0, Lcn/leancloud/sms/LCCaptchaDigest;->captchaToken:Ljava/lang/String;

    return-object v0
.end method

.method public getCaptchaUrl()Ljava/lang/String;
    .registers 2

    .line 21
    iget-object v0, p0, Lcn/leancloud/sms/LCCaptchaDigest;->captchaUrl:Ljava/lang/String;

    return-object v0
.end method

.method public setCaptchaToken(Ljava/lang/String;)V
    .registers 2

    .line 17
    iput-object p1, p0, Lcn/leancloud/sms/LCCaptchaDigest;->captchaToken:Ljava/lang/String;

    return-void
.end method

.method public setCaptchaUrl(Ljava/lang/String;)V
    .registers 2

    .line 25
    iput-object p1, p0, Lcn/leancloud/sms/LCCaptchaDigest;->captchaUrl:Ljava/lang/String;

    return-void
.end method
