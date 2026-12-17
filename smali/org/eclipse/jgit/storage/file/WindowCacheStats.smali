###### Class org.eclipse.jgit.storage.file.WindowCacheStats (org.eclipse.jgit.storage.file.WindowCacheStats)
.class public interface abstract Lorg/eclipse/jgit/storage/file/WindowCacheStats;
.super Ljava/lang/Object;
.source "WindowCacheStats.java"


# annotations
.annotation runtime Ljavax/management/MXBean;
.end annotation


# direct methods
.method public static getOpenBytes()J
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 40
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->getInstance()Lorg/eclipse/jgit/internal/storage/file/WindowCache;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->getStats()Lorg/eclipse/jgit/storage/file/WindowCacheStats;

    move-result-object v0

    invoke-interface {v0}, Lorg/eclipse/jgit/storage/file/WindowCacheStats;->getOpenByteCount()J

    move-result-wide v0

    return-wide v0
.end method

.method public static getOpenFiles()I
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 31
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->getInstance()Lorg/eclipse/jgit/internal/storage/file/WindowCache;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->getStats()Lorg/eclipse/jgit/storage/file/WindowCacheStats;

    move-result-object v0

    invoke-interface {v0}, Lorg/eclipse/jgit/storage/file/WindowCacheStats;->getOpenFileCount()J

    move-result-wide v0

    long-to-int v0, v0

    return v0
.end method

.method public static getStats()Lorg/eclipse/jgit/storage/file/WindowCacheStats;
    .registers 1

    .line 48
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->getInstance()Lorg/eclipse/jgit/internal/storage/file/WindowCache;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->getStats()Lorg/eclipse/jgit/storage/file/WindowCacheStats;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public getAverageLoadTime()D
    .registers 5

    .line 170
    invoke-interface {p0}, Lorg/eclipse/jgit/storage/file/WindowCacheStats;->getLoadSuccessCount()J

    move-result-wide v0

    invoke-interface {p0}, Lorg/eclipse/jgit/storage/file/WindowCacheStats;->getLoadFailureCount()J

    move-result-wide v2

    add-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_12

    const-wide/16 v0, 0x0

    goto :goto_1a

    .line 172
    :cond_12
    invoke-interface {p0}, Lorg/eclipse/jgit/storage/file/WindowCacheStats;->getTotalLoadTime()J

    move-result-wide v2

    long-to-double v2, v2

    long-to-double v0, v0

    div-double v0, v2, v0

    :goto_1a
    return-wide v0
.end method

.method public abstract getEvictionCount()J
.end method

.method public getEvictionRatio()D
    .registers 7

    .line 147
    invoke-interface {p0}, Lorg/eclipse/jgit/storage/file/WindowCacheStats;->getEvictionCount()J

    move-result-wide v0

    .line 148
    invoke-interface {p0}, Lorg/eclipse/jgit/storage/file/WindowCacheStats;->getRequestCount()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-nez v4, :cond_11

    const-wide/16 v0, 0x0

    goto :goto_14

    :cond_11
    long-to-double v0, v0

    long-to-double v2, v2

    div-double/2addr v0, v2

    :goto_14
    return-wide v0
.end method

.method public abstract getHitCount()J
.end method

.method public getHitRatio()D
    .registers 5

    .line 66
    invoke-interface {p0}, Lorg/eclipse/jgit/storage/file/WindowCacheStats;->getRequestCount()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_d

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    goto :goto_15

    .line 68
    :cond_d
    invoke-interface {p0}, Lorg/eclipse/jgit/storage/file/WindowCacheStats;->getHitCount()J

    move-result-wide v2

    long-to-double v2, v2

    long-to-double v0, v0

    div-double v0, v2, v0

    :goto_15
    return-wide v0
.end method

.method public getLoadCount()J
    .registers 5

    .line 129
    invoke-interface {p0}, Lorg/eclipse/jgit/storage/file/WindowCacheStats;->getLoadSuccessCount()J

    move-result-wide v0

    invoke-interface {p0}, Lorg/eclipse/jgit/storage/file/WindowCacheStats;->getLoadFailureCount()J

    move-result-wide v2

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public abstract getLoadFailureCount()J
.end method

.method public getLoadFailureRatio()D
    .registers 7

    .line 115
    invoke-interface {p0}, Lorg/eclipse/jgit/storage/file/WindowCacheStats;->getLoadFailureCount()J

    move-result-wide v0

    .line 116
    invoke-interface {p0}, Lorg/eclipse/jgit/storage/file/WindowCacheStats;->getLoadSuccessCount()J

    move-result-wide v2

    add-long/2addr v2, v0

    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-nez v4, :cond_12

    const-wide/16 v0, 0x0

    goto :goto_15

    :cond_12
    long-to-double v0, v0

    long-to-double v2, v2

    div-double/2addr v0, v2

    :goto_15
    return-wide v0
.end method

.method public abstract getLoadSuccessCount()J
.end method

.method public abstract getMissCount()J
.end method

.method public getMissRatio()D
    .registers 5

    .line 88
    invoke-interface {p0}, Lorg/eclipse/jgit/storage/file/WindowCacheStats;->getRequestCount()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_d

    const-wide/16 v0, 0x0

    goto :goto_15

    .line 90
    :cond_d
    invoke-interface {p0}, Lorg/eclipse/jgit/storage/file/WindowCacheStats;->getMissCount()J

    move-result-wide v2

    long-to-double v2, v2

    long-to-double v0, v0

    div-double v0, v2, v0

    :goto_15
    return-wide v0
.end method

.method public abstract getOpenByteCount()J
.end method

.method public abstract getOpenByteCountPerRepository()Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getOpenFileCount()J
.end method

.method public getRequestCount()J
    .registers 5

    .line 160
    invoke-interface {p0}, Lorg/eclipse/jgit/storage/file/WindowCacheStats;->getHitCount()J

    move-result-wide v0

    invoke-interface {p0}, Lorg/eclipse/jgit/storage/file/WindowCacheStats;->getMissCount()J

    move-result-wide v2

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public abstract getTotalLoadTime()J
.end method

.method public abstract resetCounters()V
.end method
