###### Class cn.leancloud.json.JSONObject (cn.leancloud.json.JSONObject)
.class public abstract Lcn/leancloud/json/JSONObject;
.super Ljava/lang/Object;
.source "JSONObject.java"

# interfaces
.implements Ljava/util/Map;
.implements Ljava/lang/Cloneable;
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/leancloud/json/JSONObject$Builder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Map<",
        "Ljava/lang/String;",
        "Ljava/lang/Object;",
        ">;",
        "Ljava/lang/Cloneable;",
        "Ljava/io/Serializable;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract fluentClear()Lcn/leancloud/json/JSONObject;
.end method

.method public abstract fluentPut(Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/json/JSONObject;
.end method

.method public abstract fluentPutAll(Ljava/util/Map;)Lcn/leancloud/json/JSONObject;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "+",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Lcn/leancloud/json/JSONObject;"
        }
    .end annotation
.end method

.method public abstract getBigDecimal(Ljava/lang/String;)Ljava/math/BigDecimal;
.end method

.method public abstract getBigInteger(Ljava/lang/String;)Ljava/math/BigInteger;
.end method

.method public abstract getBoolean(Ljava/lang/String;)Ljava/lang/Boolean;
.end method

.method public abstract getBooleanValue(Ljava/lang/String;)Z
.end method

.method public abstract getByte(Ljava/lang/String;)Ljava/lang/Byte;
.end method

.method public abstract getByteValue(Ljava/lang/String;)B
.end method

.method public abstract getBytes(Ljava/lang/String;)[B
.end method

.method public abstract getDate(Ljava/lang/String;)Ljava/util/Date;
.end method

.method public abstract getDouble(Ljava/lang/String;)Ljava/lang/Double;
.end method

.method public abstract getDoubleValue(Ljava/lang/String;)D
.end method

.method public abstract getFloat(Ljava/lang/String;)Ljava/lang/Float;
.end method

.method public abstract getFloatValue(Ljava/lang/String;)F
.end method

.method public abstract getInnerMap()Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getIntValue(Ljava/lang/String;)I
.end method

.method public abstract getInteger(Ljava/lang/String;)Ljava/lang/Integer;
.end method

.method public abstract getJSONArray(Ljava/lang/String;)Lcn/leancloud/json/JSONArray;
.end method

.method public abstract getJSONObject(Ljava/lang/String;)Lcn/leancloud/json/JSONObject;
.end method

.method public abstract getLong(Ljava/lang/String;)Ljava/lang/Long;
.end method

.method public abstract getLongValue(Ljava/lang/String;)J
.end method

.method public abstract getObject(Ljava/lang/String;Lcn/leancloud/json/TypeReference;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Lcn/leancloud/json/TypeReference;",
            ")TT;"
        }
    .end annotation
.end method

.method public abstract getObject(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;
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

.method public abstract getObject(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/reflect/Type;",
            ")TT;"
        }
    .end annotation
.end method

.method public abstract getShort(Ljava/lang/String;)Ljava/lang/Short;
.end method

.method public abstract getShortValue(Ljava/lang/String;)S
.end method

.method public abstract getSqlDate(Ljava/lang/String;)Ljava/sql/Date;
.end method

.method public abstract getString(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public abstract getTimestamp(Ljava/lang/String;)Ljava/sql/Timestamp;
.end method

.method public abstract putAll(Ljava/util/Map;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "+",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract toJSONString()Ljava/lang/String;
.end method

.method public abstract toJavaObject(Ljava/lang/Class;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 69
    invoke-virtual {p0}, Lcn/leancloud/json/JSONObject;->toJSONString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class cn.leancloud.json.JSONObject.Builder (cn.leancloud.json.JSONObject$Builder)
.class public Lcn/leancloud/json/JSONObject$Builder;
.super Ljava/lang/Object;
.source "JSONObject.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/leancloud/json/JSONObject;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static create(Ljava/util/Map;)Lcn/leancloud/json/JSONObject;
    .registers 2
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

    .line 15
    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->getJsonParser()Lcn/leancloud/json/JSONParser;

    move-result-object v0

    invoke-interface {v0, p0}, Lcn/leancloud/json/JSONParser;->toJSONObject(Ljava/util/Map;)Lcn/leancloud/json/JSONObject;

    move-result-object p0

    return-object p0
.end method
