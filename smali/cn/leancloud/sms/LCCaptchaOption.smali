###### Class cn.leancloud.sms.LCCaptchaOption (cn.leancloud.sms.LCCaptchaOption)
.class public Lcn/leancloud/sms/LCCaptchaOption;
.super Ljava/lang/Object;
.source "LCCaptchaOption.java"


# instance fields
.field private height:I

.field private width:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 7
    iput v0, p0, Lcn/leancloud/sms/LCCaptchaOption;->width:I

    .line 8
    iput v0, p0, Lcn/leancloud/sms/LCCaptchaOption;->height:I

    return-void
.end method


# virtual methods
.method public getHeight()I
    .registers 2

    .line 19
    iget v0, p0, Lcn/leancloud/sms/LCCaptchaOption;->height:I

    return v0
.end method

.method public getRequestParam()Ljava/util/Map;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 27
    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 28
    iget v1, p0, Lcn/leancloud/sms/LCCaptchaOption;->height:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "height"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 29
    iget v1, p0, Lcn/leancloud/sms/LCCaptchaOption;->width:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "width"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public getWidth()I
    .registers 2

    .line 11
    iget v0, p0, Lcn/leancloud/sms/LCCaptchaOption;->width:I

    return v0
.end method

.method public setHeight(I)V
    .registers 2

    .line 23
    iput p1, p0, Lcn/leancloud/sms/LCCaptchaOption;->height:I

    return-void
.end method

.method public setWidth(I)V
    .registers 2

    .line 15
    iput p1, p0, Lcn/leancloud/sms/LCCaptchaOption;->width:I

    return-void
.end method
