###### Class cn.leancloud.gson.ObjectDeserializer (cn.leancloud.gson.ObjectDeserializer)
.class public Lcn/leancloud/gson/ObjectDeserializer;
.super Ljava/lang/Object;
.source "ObjectDeserializer.java"

# interfaces
.implements Lcom/google/gson/JsonDeserializer;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/gson/JsonDeserializer<",
        "Lcn/leancloud/LCObject;",
        ">;"
    }
.end annotation


# static fields
.field public static final KEY_SERVERDATA:Ljava/lang/String; = "serverData"

.field public static final KEY_VERSION:Ljava/lang/String; = "_version"


# instance fields
.field private mapDeserializer:Lcn/leancloud/gson/MapDeserializerDoubleAsIntFix;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    new-instance v0, Lcn/leancloud/gson/MapDeserializerDoubleAsIntFix;

    invoke-direct {v0}, Lcn/leancloud/gson/MapDeserializerDoubleAsIntFix;-><init>()V

    iput-object v0, p0, Lcn/leancloud/gson/ObjectDeserializer;->mapDeserializer:Lcn/leancloud/gson/MapDeserializerDoubleAsIntFix;

    return-void
.end method

.method private generateObject(Ljava/util/Map;Ljava/lang/String;)Lcn/leancloud/LCObject;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcn/leancloud/LCObject;"
        }
    .end annotation

    const-string v0, "_version"

    .line 20
    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "className"

    const-string v2, "serverData"

    if-eqz v0, :cond_1f

    .line 22
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 23
    invoke-interface {p1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_45

    .line 24
    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    goto :goto_45

    .line 28
    :cond_1f
    invoke-interface {p1, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_45

    .line 36
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 37
    invoke-interface {p1, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    invoke-interface {p1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_40

    .line 39
    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    .line 40
    invoke-interface {p1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    invoke-interface {p1, v0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    :cond_40
    const-string v0, "operationQueue"

    .line 43
    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    :cond_45
    :goto_45
    const-class v0, Lcn/leancloud/LCFile;

    invoke-virtual {v0}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_57

    .line 51
    new-instance p2, Lcn/leancloud/LCFile;

    invoke-direct {p2}, Lcn/leancloud/LCFile;-><init>()V

    goto :goto_b7

    .line 52
    :cond_57
    const-class v0, Lcn/leancloud/LCUser;

    invoke-virtual {v0}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_69

    .line 53
    new-instance p2, Lcn/leancloud/LCUser;

    invoke-direct {p2}, Lcn/leancloud/LCUser;-><init>()V

    goto :goto_b7

    .line 54
    :cond_69
    const-class v0, Lcn/leancloud/LCInstallation;

    invoke-virtual {v0}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7b

    .line 55
    new-instance p2, Lcn/leancloud/LCInstallation;

    invoke-direct {p2}, Lcn/leancloud/LCInstallation;-><init>()V

    goto :goto_b7

    .line 56
    :cond_7b
    const-class v0, Lcn/leancloud/LCStatus;

    invoke-virtual {v0}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8d

    .line 57
    new-instance p2, Lcn/leancloud/LCStatus;

    invoke-direct {p2}, Lcn/leancloud/LCStatus;-><init>()V

    goto :goto_b7

    .line 58
    :cond_8d
    const-class v0, Lcn/leancloud/LCRole;

    invoke-virtual {v0}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9f

    .line 59
    new-instance p2, Lcn/leancloud/LCRole;

    invoke-direct {p2}, Lcn/leancloud/LCRole;-><init>()V

    goto :goto_b7

    .line 60
    :cond_9f
    invoke-static {p2}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_b2

    const-string v0, "."

    invoke-virtual {p2, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_b2

    .line 61
    invoke-static {p2}, Lcn/leancloud/Transformer;->objectFromClassName(Ljava/lang/String;)Lcn/leancloud/LCObject;

    move-result-object p2

    goto :goto_b7

    .line 63
    :cond_b2
    new-instance p2, Lcn/leancloud/LCObject;

    invoke-direct {p2}, Lcn/leancloud/LCObject;-><init>()V

    :goto_b7
    const-string v0, "@type"

    .line 65
    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_c4
    :goto_c4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_126

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 67
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 68
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    .line 69
    instance-of v2, v0, Ljava/lang/String;

    if-nez v2, :cond_11e

    instance-of v2, v0, Ljava/lang/Number;

    if-nez v2, :cond_11e

    instance-of v2, v0, Ljava/lang/Boolean;

    if-nez v2, :cond_11e

    instance-of v2, v0, Ljava/lang/Byte;

    if-nez v2, :cond_11e

    instance-of v2, v0, Ljava/lang/Character;

    if-eqz v2, :cond_ef

    goto :goto_11e

    .line 72
    :cond_ef
    instance-of v2, v0, Ljava/util/Map;

    if-nez v2, :cond_112

    instance-of v2, v0, Lcn/leancloud/json/JSONObject;

    if-eqz v2, :cond_f8

    goto :goto_112

    .line 74
    :cond_f8
    instance-of v2, v0, Ljava/util/Collection;

    if-eqz v2, :cond_108

    .line 75
    invoke-virtual {p2}, Lcn/leancloud/LCObject;->getServerData()Ljava/util/concurrent/ConcurrentMap;

    move-result-object v2

    invoke-static {v0}, Lcn/leancloud/ops/Utils;->getObjectFrom(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-interface {v2, v1, v0}, Ljava/util/concurrent/ConcurrentMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_c4

    :cond_108
    if-eqz v0, :cond_c4

    .line 77
    invoke-virtual {p2}, Lcn/leancloud/LCObject;->getServerData()Ljava/util/concurrent/ConcurrentMap;

    move-result-object v2

    invoke-interface {v2, v1, v0}, Ljava/util/concurrent/ConcurrentMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_c4

    .line 73
    :cond_112
    :goto_112
    invoke-virtual {p2}, Lcn/leancloud/LCObject;->getServerData()Ljava/util/concurrent/ConcurrentMap;

    move-result-object v2

    invoke-static {v0}, Lcn/leancloud/ops/Utils;->getObjectFrom(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-interface {v2, v1, v0}, Ljava/util/concurrent/ConcurrentMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_c4

    .line 71
    :cond_11e
    :goto_11e
    invoke-virtual {p2}, Lcn/leancloud/LCObject;->getServerData()Ljava/util/concurrent/ConcurrentMap;

    move-result-object v2

    invoke-interface {v2, v1, v0}, Ljava/util/concurrent/ConcurrentMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_c4

    :cond_126
    return-object p2
.end method


# virtual methods
.method public deserialize(Lcom/google/gson/JsonElement;Ljava/lang/reflect/Type;Lcom/google/gson/JsonDeserializationContext;)Lcn/leancloud/LCObject;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/gson/JsonParseException;
        }
    .end annotation

    if-eqz p1, :cond_1a

    .line 84
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->isJsonObject()Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_1a

    .line 88
    :cond_9
    iget-object v0, p0, Lcn/leancloud/gson/ObjectDeserializer;->mapDeserializer:Lcn/leancloud/gson/MapDeserializerDoubleAsIntFix;

    invoke-virtual {v0, p1, p2, p3}, Lcn/leancloud/gson/MapDeserializerDoubleAsIntFix;->deserialize(Lcom/google/gson/JsonElement;Ljava/lang/reflect/Type;Lcom/google/gson/JsonDeserializationContext;)Ljava/util/Map;

    move-result-object p1

    .line 93
    check-cast p2, Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcn/leancloud/gson/ObjectDeserializer;->generateObject(Ljava/util/Map;Ljava/lang/String;)Lcn/leancloud/LCObject;

    move-result-object p1

    return-object p1

    :cond_1a
    :goto_1a
    const/4 p1, 0x0

    return-object p1
.end method

.method public bridge synthetic deserialize(Lcom/google/gson/JsonElement;Ljava/lang/reflect/Type;Lcom/google/gson/JsonDeserializationContext;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/gson/JsonParseException;
        }
    .end annotation

    .line 13
    invoke-virtual {p0, p1, p2, p3}, Lcn/leancloud/gson/ObjectDeserializer;->deserialize(Lcom/google/gson/JsonElement;Ljava/lang/reflect/Type;Lcom/google/gson/JsonDeserializationContext;)Lcn/leancloud/LCObject;

    move-result-object p1

    return-object p1
.end method
