###### Class cn.leancloud.utils.ErrorUtils (cn.leancloud.utils.ErrorUtils)
.class public Lcn/leancloud/utils/ErrorUtils;
.super Ljava/lang/Object;
.source "ErrorUtils.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static illegalArgument(Ljava/lang/String;)Lcn/leancloud/LCException;
    .registers 2

    const/16 v0, 0x2458

    .line 55
    invoke-static {v0, p0}, Lcn/leancloud/utils/ErrorUtils;->propagateException(ILjava/lang/String;)Lcn/leancloud/LCException;

    move-result-object p0

    return-object p0
.end method

.method public static invalidObjectIdException()Lcn/leancloud/LCException;
    .registers 2

    const/16 v0, 0x68

    const-string v1, "Invalid object id."

    .line 59
    invoke-static {v0, v1}, Lcn/leancloud/utils/ErrorUtils;->propagateException(ILjava/lang/String;)Lcn/leancloud/LCException;

    move-result-object v0

    return-object v0
.end method

.method public static invalidStateException()Lcn/leancloud/LCException;
    .registers 2

    const/16 v0, 0x2457

    const-string v1, "Invalid State Exception."

    .line 63
    invoke-static {v0, v1}, Lcn/leancloud/utils/ErrorUtils;->propagateException(ILjava/lang/String;)Lcn/leancloud/LCException;

    move-result-object v0

    return-object v0
.end method

.method public static invalidStateException(Ljava/lang/String;)Lcn/leancloud/LCException;
    .registers 2

    const/16 v0, 0x2457

    .line 67
    invoke-static {v0, p0}, Lcn/leancloud/utils/ErrorUtils;->propagateException(ILjava/lang/String;)Lcn/leancloud/LCException;

    move-result-object p0

    return-object p0
.end method

.method public static propagateException(ILjava/lang/String;)Lcn/leancloud/LCException;
    .registers 3

    .line 46
    new-instance v0, Lcn/leancloud/LCException;

    invoke-direct {v0, p0, p1}, Lcn/leancloud/LCException;-><init>(ILjava/lang/String;)V

    return-object v0
.end method

.method public static propagateException(Ljava/lang/String;)Lcn/leancloud/LCException;
    .registers 4

    .line 14
    :try_start_0
    invoke-static {p0}, Lcn/leancloud/json/JSON;->parseObject(Ljava/lang/String;)Lcn/leancloud/json/JSONObject;

    move-result-object v0

    const-string v1, "error"

    .line 15
    invoke-virtual {v0, v1}, Lcn/leancloud/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "code"

    .line 16
    invoke-virtual {v0, v2}, Lcn/leancloud/json/JSONObject;->getIntValue(Ljava/lang/String;)I

    move-result v0

    .line 17
    new-instance v2, Lcn/leancloud/LCException;

    invoke-direct {v2, v0, v1}, Lcn/leancloud/LCException;-><init>(ILjava/lang/String;)V
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_15} :catch_16

    return-object v2

    .line 19
    :catch_16
    new-instance v0, Lcn/leancloud/LCException;

    const/16 v1, 0x3e7

    invoke-direct {v0, v1, p0}, Lcn/leancloud/LCException;-><init>(ILjava/lang/String;)V

    return-object v0
.end method

.method public static propagateException(Ljava/lang/Throwable;)Lcn/leancloud/LCException;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 27
    :cond_4
    instance-of v0, p0, Lretrofit2/HttpException;

    if-eqz v0, :cond_2a

    .line 28
    move-object v0, p0

    check-cast v0, Lretrofit2/HttpException;

    .line 29
    invoke-virtual {v0}, Lretrofit2/HttpException;->response()Lretrofit2/Response;

    move-result-object v1

    if-eqz v1, :cond_2a

    .line 30
    invoke-virtual {v0}, Lretrofit2/HttpException;->response()Lretrofit2/Response;

    move-result-object v0

    if-eqz v0, :cond_2a

    .line 31
    invoke-virtual {v0}, Lretrofit2/Response;->errorBody()Lokhttp3/ResponseBody;

    move-result-object v1

    if-eqz v1, :cond_2a

    .line 33
    :try_start_1d
    invoke-virtual {v0}, Lretrofit2/Response;->errorBody()Lokhttp3/ResponseBody;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v0

    .line 34
    invoke-static {v0}, Lcn/leancloud/utils/ErrorUtils;->propagateException(Ljava/lang/String;)Lcn/leancloud/LCException;

    move-result-object p0
    :try_end_29
    .catch Ljava/io/IOException; {:try_start_1d .. :try_end_29} :catch_2a

    return-object p0

    .line 42
    :catch_2a
    :cond_2a
    new-instance v0, Lcn/leancloud/LCException;

    const/16 v1, 0x3e7

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcn/leancloud/LCException;-><init>(ILjava/lang/String;)V

    return-object v0
.end method

.method public static sessionMissingException()Lcn/leancloud/LCException;
    .registers 2

    const/16 v0, 0xce

    const-string v1, "No valid session token, make sure signUp or login has been called."

    .line 50
    invoke-static {v0, v1}, Lcn/leancloud/utils/ErrorUtils;->propagateException(ILjava/lang/String;)Lcn/leancloud/LCException;

    move-result-object v0

    return-object v0
.end method
