###### Class cn.leancloud.gson.GSONParser (cn.leancloud.gson.GSONParser)
.class public Lcn/leancloud/gson/GSONParser;
.super Ljava/lang/Object;
.source "GSONParser.java"

# interfaces
.implements Lcn/leancloud/json/JSONParser;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public parse(Ljava/lang/String;)Ljava/lang/Object;
    .registers 2

    .line 42
    invoke-static {p1}, Lcn/leancloud/gson/GsonWrapper;->parseObject(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public parseArray(Ljava/lang/String;)Lcn/leancloud/json/JSONArray;
    .registers 3

    .line 28
    const-class v0, Lcom/google/gson/JsonArray;

    invoke-static {p1, v0}, Lcn/leancloud/gson/GsonWrapper;->parseObject(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/gson/JsonArray;

    .line 29
    new-instance v0, Lcn/leancloud/gson/GsonArray;

    invoke-direct {v0, p1}, Lcn/leancloud/gson/GsonArray;-><init>(Lcom/google/gson/JsonArray;)V

    return-object v0
.end method

.method public parseArray(Ljava/lang/String;Ljava/lang/Class;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .line 33
    const-class v0, Lcom/google/gson/JsonArray;

    invoke-static {p1, v0}, Lcn/leancloud/gson/GsonWrapper;->parseObject(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/gson/JsonArray;

    .line 34
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {p1}, Lcom/google/gson/JsonArray;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v1, 0x0

    .line 35
    :goto_12
    invoke-virtual {p1}, Lcom/google/gson/JsonArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_26

    .line 36
    invoke-virtual {p1, v1}, Lcom/google/gson/JsonArray;->get(I)Lcom/google/gson/JsonElement;

    move-result-object v2

    invoke-static {v2, p2}, Lcn/leancloud/gson/GsonWrapper;->toJavaObject(Lcom/google/gson/JsonElement;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_12

    :cond_26
    return-object v0
.end method

.method public parseObject(Ljava/lang/String;)Lcn/leancloud/json/JSONObject;
    .registers 3

    .line 23
    const-class v0, Ljava/util/Map;

    invoke-static {p1, v0}, Lcn/leancloud/gson/GsonWrapper;->parseObject(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    .line 24
    new-instance v0, Lcn/leancloud/gson/GsonObject;

    invoke-direct {v0, p1}, Lcn/leancloud/gson/GsonObject;-><init>(Ljava/util/Map;)V

    return-object v0
.end method

.method public parseObject(Ljava/lang/String;Lcn/leancloud/json/TypeReference;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Lcn/leancloud/json/TypeReference<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 19
    invoke-virtual {p2}, Lcn/leancloud/json/TypeReference;->getType()Ljava/lang/reflect/Type;

    move-result-object p2

    invoke-static {p1, p2}, Lcn/leancloud/gson/GsonWrapper;->parseObject(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public parseObject(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 15
    invoke-static {p1, p2}, Lcn/leancloud/gson/GsonWrapper;->parseObject(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public toJSONArray(Ljava/util/List;)Lcn/leancloud/json/JSONArray;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)",
            "Lcn/leancloud/json/JSONArray;"
        }
    .end annotation

    if-nez p1, :cond_8

    .line 54
    new-instance p1, Lcn/leancloud/gson/GsonArray;

    invoke-direct {p1}, Lcn/leancloud/gson/GsonArray;-><init>()V

    return-object p1

    .line 56
    :cond_8
    new-instance v0, Lcn/leancloud/gson/GsonArray;

    invoke-direct {v0, p1}, Lcn/leancloud/gson/GsonArray;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method public toJSONObject(Ljava/util/Map;)Lcn/leancloud/json/JSONObject;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Lcn/leancloud/json/JSONObject;"
        }
    .end annotation

    if-nez p1, :cond_8

    .line 47
    new-instance p1, Lcn/leancloud/gson/GsonObject;

    invoke-direct {p1}, Lcn/leancloud/gson/GsonObject;-><init>()V

    return-object p1

    .line 49
    :cond_8
    new-instance v0, Lcn/leancloud/gson/GsonObject;

    invoke-direct {v0, p1}, Lcn/leancloud/gson/GsonObject;-><init>(Ljava/util/Map;)V

    return-object v0
.end method

.method public toJSONString(Ljava/lang/Object;)Ljava/lang/String;
    .registers 3

    .line 63
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_7

    .line 64
    check-cast p1, Ljava/lang/String;

    return-object p1

    .line 66
    :cond_7
    invoke-static {}, Lcn/leancloud/gson/GsonWrapper;->getGsonInstance()Lcom/google/gson/Gson;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public toJavaObject(Lcn/leancloud/json/JSONObject;Ljava/lang/Class;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcn/leancloud/json/JSONObject;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 59
    check-cast p1, Lcn/leancloud/gson/GsonObject;

    invoke-virtual {p1}, Lcn/leancloud/gson/GsonObject;->getRawObject()Lcom/google/gson/JsonObject;

    move-result-object p1

    invoke-static {p1, p2}, Lcn/leancloud/gson/GsonWrapper;->toJavaObject(Lcom/google/gson/JsonElement;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
