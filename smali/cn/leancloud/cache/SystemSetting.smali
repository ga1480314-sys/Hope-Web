###### Class cn.leancloud.cache.SystemSetting (cn.leancloud.cache.SystemSetting)
.class public interface abstract Lcn/leancloud/cache/SystemSetting;
.super Ljava/lang/Object;
.source "SystemSetting.java"


# virtual methods
.method public abstract getAll(Ljava/lang/String;)Ljava/util/Map;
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
.end method

.method public abstract getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z
.end method

.method public abstract getFloat(Ljava/lang/String;Ljava/lang/String;F)F
.end method

.method public abstract getInteger(Ljava/lang/String;Ljava/lang/String;I)I
.end method

.method public abstract getLong(Ljava/lang/String;Ljava/lang/String;J)J
.end method

.method public abstract getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end method

.method public abstract removeKey(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract removeKeyZone(Ljava/lang/String;)V
.end method

.method public abstract saveBoolean(Ljava/lang/String;Ljava/lang/String;Z)V
.end method

.method public abstract saveFloat(Ljava/lang/String;Ljava/lang/String;F)V
.end method

.method public abstract saveInteger(Ljava/lang/String;Ljava/lang/String;I)V
.end method

.method public abstract saveLong(Ljava/lang/String;Ljava/lang/String;J)V
.end method

.method public abstract saveString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end method
