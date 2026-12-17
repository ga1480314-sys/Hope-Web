###### Class cn.leancloud.gson.GSONConverterFactory (cn.leancloud.gson.GSONConverterFactory)
.class public Lcn/leancloud/gson/GSONConverterFactory;
.super Ljava/lang/Object;
.source "GSONConverterFactory.java"

# interfaces
.implements Lcn/leancloud/json/ConverterFactory;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createJSONParser()Lcn/leancloud/json/JSONParser;
    .registers 2

    .line 13
    new-instance v0, Lcn/leancloud/gson/GSONParser;

    invoke-direct {v0}, Lcn/leancloud/gson/GSONParser;-><init>()V

    return-object v0
.end method

.method public generateRetrofitConverterFactory()Lretrofit2/Converter$Factory;
    .registers 2

    .line 9
    invoke-static {}, Lcn/leancloud/gson/GsonWrapper;->getGsonInstance()Lcom/google/gson/Gson;

    move-result-object v0

    invoke-static {v0}, Lretrofit2/converter/gson/GsonConverterFactory;->create(Lcom/google/gson/Gson;)Lretrofit2/converter/gson/GsonConverterFactory;

    move-result-object v0

    return-object v0
.end method
