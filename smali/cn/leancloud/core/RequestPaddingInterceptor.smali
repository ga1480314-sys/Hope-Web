###### Class cn.leancloud.core.RequestPaddingInterceptor (cn.leancloud.core.RequestPaddingInterceptor)
.class public Lcn/leancloud/core/RequestPaddingInterceptor;
.super Ljava/lang/Object;
.source "RequestPaddingInterceptor.java"

# interfaces
.implements Lokhttp3/Interceptor;


# static fields
.field private static final DEFAULT_CONTENT_TYPE:Ljava/lang/String; = "application/json"

.field private static final HEADER_KEY_ACCEPT:Ljava/lang/String; = "Accept"

.field private static final HEADER_KEY_CONTENT_TYPE:Ljava/lang/String; = "Content-Type"

.field public static final HEADER_KEY_LC_APPID:Ljava/lang/String; = "X-LC-Id"

.field public static final HEADER_KEY_LC_APPKEY:Ljava/lang/String; = "X-LC-Key"

.field public static final HEADER_KEY_LC_HOOKKEY:Ljava/lang/String; = "X-LC-Hook-Key"

.field private static final HEADER_KEY_LC_PROD_MODE:Ljava/lang/String; = "X-LC-Prod"

.field public static final HEADER_KEY_LC_SIGN:Ljava/lang/String; = "X-LC-Sign"

.field private static final HEADER_KEY_USER_AGENT:Ljava/lang/String; = "User-Agent"

.field private static requestSignature:Lcn/leancloud/core/RequestSignature;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 23
    new-instance v0, Lcn/leancloud/core/GeneralRequestSignature;

    invoke-direct {v0}, Lcn/leancloud/core/GeneralRequestSignature;-><init>()V

    sput-object v0, Lcn/leancloud/core/RequestPaddingInterceptor;->requestSignature:Lcn/leancloud/core/RequestSignature;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static changeRequestSignature(Lcn/leancloud/core/RequestSignature;)V
    .registers 1

    .line 26
    sput-object p0, Lcn/leancloud/core/RequestPaddingInterceptor;->requestSignature:Lcn/leancloud/core/RequestSignature;

    return-void
.end method


# virtual methods
.method public intercept(Lokhttp3/Interceptor$Chain;)Lokhttp3/Response;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 30
    invoke-interface {p1}, Lokhttp3/Interceptor$Chain;->request()Lokhttp3/Request;

    move-result-object v0

    .line 31
    invoke-virtual {v0}, Lokhttp3/Request;->newBuilder()Lokhttp3/Request$Builder;

    move-result-object v0

    .line 32
    invoke-static {}, Lcn/leancloud/LCCloud;->isProductionMode()Z

    move-result v1

    if-eqz v1, :cond_11

    const-string v1, "1"

    goto :goto_13

    :cond_11
    const-string v1, "0"

    :goto_13
    const-string v2, "X-LC-Prod"

    invoke-virtual {v0, v2, v1}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    const-string v1, "X-LC-Id"

    .line 33
    invoke-static {}, Lcn/leancloud/core/LeanCloud;->getApplicationId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    sget-object v1, Lcn/leancloud/core/RequestPaddingInterceptor;->requestSignature:Lcn/leancloud/core/RequestSignature;

    .line 34
    invoke-interface {v1}, Lcn/leancloud/core/RequestSignature;->generateSign()Ljava/lang/String;

    move-result-object v1

    const-string v2, "X-LC-Sign"

    invoke-virtual {v0, v2, v1}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    const-string v1, "Accept"

    const-string v2, "application/json"

    .line 35
    invoke-virtual {v0, v1, v2}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    const-string v1, "Content-Type"

    .line 36
    invoke-virtual {v0, v1, v2}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    const-string v1, "User-Agent"

    .line 37
    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->getUserAgent()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 39
    invoke-static {}, Lcn/leancloud/core/LeanCloud;->getHookKey()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5b

    const-string v1, "X-LC-Hook-Key"

    .line 40
    invoke-static {}, Lcn/leancloud/core/LeanCloud;->getHookKey()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 43
    :cond_5b
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    .line 44
    invoke-interface {p1, v0}, Lokhttp3/Interceptor$Chain;->proceed(Lokhttp3/Request;)Lokhttp3/Response;

    move-result-object p1

    return-object p1
.end method
