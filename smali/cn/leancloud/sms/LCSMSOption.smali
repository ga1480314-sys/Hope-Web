###### Class cn.leancloud.sms.LCSMSOption (cn.leancloud.sms.LCSMSOption)
.class public Lcn/leancloud/sms/LCSMSOption;
.super Ljava/lang/Object;
.source "LCSMSOption.java"


# instance fields
.field private applicationName:Ljava/lang/String;

.field private captchaValidateToken:Ljava/lang/String;

.field private envMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private operation:Ljava/lang/String;

.field private signatureName:Ljava/lang/String;

.field private templateName:Ljava/lang/String;

.field private ttl:I

.field private type:Lcn/leancloud/sms/LCSMS$TYPE;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    sget-object v0, Lcn/leancloud/sms/LCSMS$TYPE;->TEXT_SMS:Lcn/leancloud/sms/LCSMS$TYPE;

    iput-object v0, p0, Lcn/leancloud/sms/LCSMSOption;->type:Lcn/leancloud/sms/LCSMS$TYPE;

    const/4 v0, 0x0

    .line 16
    iput v0, p0, Lcn/leancloud/sms/LCSMSOption;->ttl:I

    return-void
.end method

.method private static fillMap(Ljava/lang/String;ILjava/util/Map;)Ljava/util/Map;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    if-lez p1, :cond_9

    .line 76
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p2, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_9
    return-object p2
.end method

.method private static fillMap(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Ljava/util/Map;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 68
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 69
    invoke-interface {p2, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_9
    return-object p2
.end method


# virtual methods
.method public getOptionMap()Ljava/util/Map;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 51
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "name"

    .line 52
    iget-object v2, p0, Lcn/leancloud/sms/LCSMSOption;->applicationName:Ljava/lang/String;

    invoke-static {v1, v2, v0}, Lcn/leancloud/sms/LCSMSOption;->fillMap(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Ljava/util/Map;

    const-string v1, "op"

    .line 53
    iget-object v2, p0, Lcn/leancloud/sms/LCSMSOption;->operation:Ljava/lang/String;

    invoke-static {v1, v2, v0}, Lcn/leancloud/sms/LCSMSOption;->fillMap(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Ljava/util/Map;

    const-string/jumbo v1, "template"

    .line 54
    iget-object v2, p0, Lcn/leancloud/sms/LCSMSOption;->templateName:Ljava/lang/String;

    invoke-static {v1, v2, v0}, Lcn/leancloud/sms/LCSMSOption;->fillMap(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Ljava/util/Map;

    const-string v1, "sign"

    .line 55
    iget-object v2, p0, Lcn/leancloud/sms/LCSMSOption;->signatureName:Ljava/lang/String;

    invoke-static {v1, v2, v0}, Lcn/leancloud/sms/LCSMSOption;->fillMap(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Ljava/util/Map;

    const-string/jumbo v1, "ttl"

    .line 56
    iget v2, p0, Lcn/leancloud/sms/LCSMSOption;->ttl:I

    invoke-static {v1, v2, v0}, Lcn/leancloud/sms/LCSMSOption;->fillMap(Ljava/lang/String;ILjava/util/Map;)Ljava/util/Map;

    const-string/jumbo v1, "validate_token"

    .line 57
    iget-object v2, p0, Lcn/leancloud/sms/LCSMSOption;->captchaValidateToken:Ljava/lang/String;

    invoke-static {v1, v2, v0}, Lcn/leancloud/sms/LCSMSOption;->fillMap(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Ljava/util/Map;

    .line 58
    iget-object v1, p0, Lcn/leancloud/sms/LCSMSOption;->type:Lcn/leancloud/sms/LCSMS$TYPE;

    if-eqz v1, :cond_40

    const-string/jumbo v2, "smsType"

    .line 59
    invoke-virtual {v1}, Lcn/leancloud/sms/LCSMS$TYPE;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1, v0}, Lcn/leancloud/sms/LCSMSOption;->fillMap(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Ljava/util/Map;

    .line 61
    :cond_40
    iget-object v1, p0, Lcn/leancloud/sms/LCSMSOption;->envMap:Ljava/util/Map;

    if-eqz v1, :cond_4f

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4f

    .line 62
    iget-object v1, p0, Lcn/leancloud/sms/LCSMSOption;->envMap:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    :cond_4f
    return-object v0
.end method

.method public setApplicationName(Ljava/lang/String;)V
    .registers 2

    .line 19
    iput-object p1, p0, Lcn/leancloud/sms/LCSMSOption;->applicationName:Ljava/lang/String;

    return-void
.end method

.method public setCaptchaValidateToken(Ljava/lang/String;)V
    .registers 2

    .line 43
    iput-object p1, p0, Lcn/leancloud/sms/LCSMSOption;->captchaValidateToken:Ljava/lang/String;

    return-void
.end method

.method public setEnvMap(Ljava/util/Map;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 39
    iput-object p1, p0, Lcn/leancloud/sms/LCSMSOption;->envMap:Ljava/util/Map;

    return-void
.end method

.method public setOperation(Ljava/lang/String;)V
    .registers 2

    .line 23
    iput-object p1, p0, Lcn/leancloud/sms/LCSMSOption;->operation:Ljava/lang/String;

    return-void
.end method

.method public setSignatureName(Ljava/lang/String;)V
    .registers 2

    .line 35
    iput-object p1, p0, Lcn/leancloud/sms/LCSMSOption;->signatureName:Ljava/lang/String;

    return-void
.end method

.method public setTemplateName(Ljava/lang/String;)V
    .registers 2

    .line 31
    iput-object p1, p0, Lcn/leancloud/sms/LCSMSOption;->templateName:Ljava/lang/String;

    return-void
.end method

.method public setTtl(I)V
    .registers 2

    .line 47
    iput p1, p0, Lcn/leancloud/sms/LCSMSOption;->ttl:I

    return-void
.end method

.method public setType(Lcn/leancloud/sms/LCSMS$TYPE;)V
    .registers 2

    .line 27
    iput-object p1, p0, Lcn/leancloud/sms/LCSMSOption;->type:Lcn/leancloud/sms/LCSMS$TYPE;

    return-void
.end method
