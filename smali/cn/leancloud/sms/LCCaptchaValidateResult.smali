###### Class cn.leancloud.sms.LCCaptchaValidateResult (cn.leancloud.sms.LCCaptchaValidateResult)
.class public Lcn/leancloud/sms/LCCaptchaValidateResult;
.super Ljava/lang/Object;
.source "LCCaptchaValidateResult.java"


# instance fields
.field private validateToken:Ljava/lang/String;
    .annotation runtime Lcn/leancloud/annotation/JsonField;
        value = "validate_token"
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
.method public getToken()Ljava/lang/String;
    .registers 2

    .line 18
    invoke-virtual {p0}, Lcn/leancloud/sms/LCCaptchaValidateResult;->getValidateToken()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getValidateToken()Ljava/lang/String;
    .registers 2

    .line 10
    iget-object v0, p0, Lcn/leancloud/sms/LCCaptchaValidateResult;->validateToken:Ljava/lang/String;

    return-object v0
.end method

.method public setToken(Ljava/lang/String;)V
    .registers 2

    .line 22
    invoke-virtual {p0, p1}, Lcn/leancloud/sms/LCCaptchaValidateResult;->setValidateToken(Ljava/lang/String;)V

    return-void
.end method

.method public setValidateToken(Ljava/lang/String;)V
    .registers 2

    .line 14
    iput-object p1, p0, Lcn/leancloud/sms/LCCaptchaValidateResult;->validateToken:Ljava/lang/String;

    return-void
.end method
