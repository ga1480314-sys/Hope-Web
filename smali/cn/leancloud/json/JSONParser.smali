###### Class cn.leancloud.json.JSONParser (cn.leancloud.json.JSONParser)
.class public interface abstract Lcn/leancloud/json/JSONParser;
.super Ljava/lang/Object;
.source "JSONParser.java"


# virtual methods
.method public abstract parse(Ljava/lang/String;)Ljava/lang/Object;
.end method

.method public abstract parseArray(Ljava/lang/String;)Lcn/leancloud/json/JSONArray;
.end method

.method public abstract parseArray(Ljava/lang/String;Ljava/lang/Class;)Ljava/util/List;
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
.end method

.method public abstract parseObject(Ljava/lang/String;)Lcn/leancloud/json/JSONObject;
.end method

.method public abstract parseObject(Ljava/lang/String;Lcn/leancloud/json/TypeReference;)Ljava/lang/Object;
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
.end method

.method public abstract parseObject(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;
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
.end method

.method public abstract toJSONArray(Ljava/util/List;)Lcn/leancloud/json/JSONArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)",
            "Lcn/leancloud/json/JSONArray;"
        }
    .end annotation
.end method

.method public abstract toJSONObject(Ljava/util/Map;)Lcn/leancloud/json/JSONObject;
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
.end method

.method public abstract toJSONString(Ljava/lang/Object;)Ljava/lang/String;
.end method

.method public abstract toJavaObject(Lcn/leancloud/json/JSONObject;Ljava/lang/Class;)Ljava/lang/Object;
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
.end method
