###### Class cn.leancloud.cache.InMemorySetting (cn.leancloud.cache.InMemorySetting)
.class public Lcn/leancloud/cache/InMemorySetting;
.super Ljava/lang/Object;
.source "InMemorySetting.java"

# interfaces
.implements Lcn/leancloud/cache/SystemSetting;


# instance fields
.field private dataMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcn/leancloud/cache/InMemorySetting;->dataMap:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public getAll(Ljava/lang/String;)Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 46
    iget-object p1, p0, Lcn/leancloud/cache/InMemorySetting;->dataMap:Ljava/util/Map;

    return-object p1
.end method

.method public getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z
    .registers 4

    .line 10
    iget-object p1, p0, Lcn/leancloud/cache/InMemorySetting;->dataMap:Ljava/util/Map;

    invoke-interface {p1, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_15

    .line 11
    iget-object p1, p0, Lcn/leancloud/cache/InMemorySetting;->dataMap:Ljava/util/Map;

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    :cond_15
    return p3
.end method

.method public getFloat(Ljava/lang/String;Ljava/lang/String;F)F
    .registers 4

    .line 24
    iget-object p1, p0, Lcn/leancloud/cache/InMemorySetting;->dataMap:Ljava/util/Map;

    invoke-interface {p1, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_15

    .line 25
    iget-object p1, p0, Lcn/leancloud/cache/InMemorySetting;->dataMap:Ljava/util/Map;

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    return p1

    :cond_15
    return p3
.end method

.method public getInteger(Ljava/lang/String;Ljava/lang/String;I)I
    .registers 4

    .line 17
    iget-object p1, p0, Lcn/leancloud/cache/InMemorySetting;->dataMap:Ljava/util/Map;

    invoke-interface {p1, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_15

    .line 18
    iget-object p1, p0, Lcn/leancloud/cache/InMemorySetting;->dataMap:Ljava/util/Map;

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1

    :cond_15
    return p3
.end method

.method public getLong(Ljava/lang/String;Ljava/lang/String;J)J
    .registers 5

    .line 31
    iget-object p1, p0, Lcn/leancloud/cache/InMemorySetting;->dataMap:Ljava/util/Map;

    invoke-interface {p1, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_15

    .line 32
    iget-object p1, p0, Lcn/leancloud/cache/InMemorySetting;->dataMap:Ljava/util/Map;

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    return-wide p1

    :cond_15
    return-wide p3
.end method

.method public getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 38
    iget-object p1, p0, Lcn/leancloud/cache/InMemorySetting;->dataMap:Ljava/util/Map;

    invoke-interface {p1, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_11

    .line 39
    iget-object p1, p0, Lcn/leancloud/cache/InMemorySetting;->dataMap:Ljava/util/Map;

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_11
    return-object p3
.end method

.method public removeKey(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 66
    iget-object p1, p0, Lcn/leancloud/cache/InMemorySetting;->dataMap:Ljava/util/Map;

    invoke-interface {p1, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public removeKeyZone(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public saveBoolean(Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 4

    .line 50
    iget-object p1, p0, Lcn/leancloud/cache/InMemorySetting;->dataMap:Ljava/util/Map;

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p3

    invoke-interface {p1, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public saveFloat(Ljava/lang/String;Ljava/lang/String;F)V
    .registers 4

    .line 56
    iget-object p1, p0, Lcn/leancloud/cache/InMemorySetting;->dataMap:Ljava/util/Map;

    invoke-static {p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p3

    invoke-interface {p1, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public saveInteger(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 4

    .line 53
    iget-object p1, p0, Lcn/leancloud/cache/InMemorySetting;->dataMap:Ljava/util/Map;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-interface {p1, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public saveLong(Ljava/lang/String;Ljava/lang/String;J)V
    .registers 5

    .line 59
    iget-object p1, p0, Lcn/leancloud/cache/InMemorySetting;->dataMap:Ljava/util/Map;

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    invoke-interface {p1, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public saveString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 62
    iget-object p1, p0, Lcn/leancloud/cache/InMemorySetting;->dataMap:Ljava/util/Map;

    invoke-interface {p1, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
