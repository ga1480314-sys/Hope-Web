###### Class cn.leancloud.cache.QueryResultCache (cn.leancloud.cache.QueryResultCache)
.class public Lcn/leancloud/cache/QueryResultCache;
.super Lcn/leancloud/cache/LocalStorage;
.source "QueryResultCache.java"


# static fields
.field private static INSTANCE:Lcn/leancloud/cache/QueryResultCache;

.field private static final LOGGER:Lcn/leancloud/LCLogger;


# instance fields
.field private executor:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 24
    const-class v0, Lcn/leancloud/cache/QueryResultCache;

    invoke-static {v0}, Lcn/leancloud/utils/LogUtil;->getLogger(Ljava/lang/Class;)Lcn/leancloud/LCLogger;

    move-result-object v0

    sput-object v0, Lcn/leancloud/cache/QueryResultCache;->LOGGER:Lcn/leancloud/LCLogger;

    const/4 v0, 0x0

    .line 25
    sput-object v0, Lcn/leancloud/cache/QueryResultCache;->INSTANCE:Lcn/leancloud/cache/QueryResultCache;

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 36
    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->getQueryResultCacheDir()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcn/leancloud/cache/LocalStorage;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x2

    .line 26
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcn/leancloud/cache/QueryResultCache;->executor:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method static synthetic access$000()Lcn/leancloud/LCLogger;
    .registers 1

    .line 23
    sget-object v0, Lcn/leancloud/cache/QueryResultCache;->LOGGER:Lcn/leancloud/LCLogger;

    return-object v0
.end method

.method public static generateCachedKey(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 66
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 67
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ":"

    .line 68
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 69
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_15
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_40

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map$Entry;

    .line 70
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "="

    .line 71
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 72
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "&"

    .line 73
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_15

    .line 75
    :cond_40
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/leancloud/codec/MDFive;->computeMD5(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static generateKeyForQueryCondition(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 53
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 54
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ":"

    .line 55
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_15
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_3e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map$Entry;

    .line 57
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "="

    .line 58
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 59
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "&"

    .line 60
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_15

    .line 62
    :cond_3e
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/leancloud/codec/MDFive;->computeMD5(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static declared-synchronized getInstance()Lcn/leancloud/cache/QueryResultCache;
    .registers 2

    const-class v0, Lcn/leancloud/cache/QueryResultCache;

    monitor-enter v0

    .line 29
    :try_start_3
    sget-object v1, Lcn/leancloud/cache/QueryResultCache;->INSTANCE:Lcn/leancloud/cache/QueryResultCache;

    if-nez v1, :cond_e

    .line 30
    new-instance v1, Lcn/leancloud/cache/QueryResultCache;

    invoke-direct {v1}, Lcn/leancloud/cache/QueryResultCache;-><init>()V

    sput-object v1, Lcn/leancloud/cache/QueryResultCache;->INSTANCE:Lcn/leancloud/cache/QueryResultCache;

    .line 32
    :cond_e
    sget-object v1, Lcn/leancloud/cache/QueryResultCache;->INSTANCE:Lcn/leancloud/cache/QueryResultCache;
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_12

    monitor-exit v0

    return-object v1

    :catchall_12
    move-exception v1

    monitor-exit v0

    throw v1
.end method


# virtual methods
.method public cacheResult(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 40
    sget-object v0, Lcn/leancloud/cache/QueryResultCache;->LOGGER:Lcn/leancloud/LCLogger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "save cache. key="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", value="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 41
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_39

    if-nez p2, :cond_28

    goto :goto_39

    :cond_28
    :try_start_28
    const-string v0, "UTF-8"

    .line 45
    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p2

    invoke-super {p0, p1, p2}, Lcn/leancloud/cache/LocalStorage;->saveData(Ljava/lang/String;[B)Ljava/lang/String;

    move-result-object p1
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_32} :catch_33

    return-object p1

    :catch_33
    move-exception p1

    .line 47
    sget-object p2, Lcn/leancloud/cache/QueryResultCache;->LOGGER:Lcn/leancloud/LCLogger;

    invoke-virtual {p2, p1}, Lcn/leancloud/LCLogger;->w(Ljava/lang/Throwable;)V

    :cond_39
    :goto_39
    return-object v1
.end method

.method public getCacheRawResult(Ljava/lang/String;Ljava/lang/String;JZ)Lio/reactivex/Observable;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "JZ)",
            "Lio/reactivex/Observable<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 101
    sget-object v0, Lcn/leancloud/cache/QueryResultCache;->LOGGER:Lcn/leancloud/LCLogger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "try to get cache raw result for class:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 102
    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->getDefaultScheduler()Lcn/leancloud/core/AppConfiguration$SchedulerCreator;

    move-result-object p1

    .line 103
    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->isAsynchronized()Z

    move-result v0

    .line 105
    new-instance v7, Lcn/leancloud/cache/QueryResultCache$1;

    move-object v1, v7

    move-object v2, p0

    move-object v3, p2

    move v4, p5

    move-wide v5, p3

    invoke-direct/range {v1 .. v6}, Lcn/leancloud/cache/QueryResultCache$1;-><init>(Lcn/leancloud/cache/QueryResultCache;Ljava/lang/String;ZJ)V

    .line 138
    new-instance p2, Ljava/util/concurrent/FutureTask;

    invoke-direct {p2, v7}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    .line 139
    iget-object p3, p0, Lcn/leancloud/cache/QueryResultCache;->executor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p3, p2}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    .line 140
    invoke-static {p2}, Lio/reactivex/Observable;->fromFuture(Ljava/util/concurrent/Future;)Lio/reactivex/Observable;

    move-result-object p2

    if-eqz v0, :cond_3f

    .line 142
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object p3

    invoke-virtual {p2, p3}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p2

    :cond_3f
    if-eqz p1, :cond_49

    .line 145
    invoke-interface {p1}, Lcn/leancloud/core/AppConfiguration$SchedulerCreator;->create()Lio/reactivex/Scheduler;

    move-result-object p1

    invoke-virtual {p2, p1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p2

    :cond_49
    return-object p2
.end method

.method public getCacheRawResult(Ljava/lang/String;Ljava/util/Map;JZ)Lio/reactivex/Observable;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;JZ)",
            "Lio/reactivex/Observable<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 94
    sget-object v0, Lcn/leancloud/cache/QueryResultCache;->LOGGER:Lcn/leancloud/LCLogger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "try to get cache raw result for class:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 95
    invoke-static {p1, p2}, Lcn/leancloud/cache/QueryResultCache;->generateKeyForQueryCondition(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v4

    move-object v2, p0

    move-object v3, p1

    move-wide v5, p3

    move v7, p5

    .line 96
    invoke-virtual/range {v2 .. v7}, Lcn/leancloud/cache/QueryResultCache;->getCacheRawResult(Ljava/lang/String;Ljava/lang/String;JZ)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public getCacheResult(Ljava/lang/String;Ljava/util/Map;JZ)Lio/reactivex/Observable;
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;JZ)",
            "Lio/reactivex/Observable<",
            "Ljava/util/List<",
            "Lcn/leancloud/LCObject;",
            ">;>;"
        }
    .end annotation

    .line 152
    sget-object v0, Lcn/leancloud/cache/QueryResultCache;->LOGGER:Lcn/leancloud/LCLogger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "try to get cache result for class:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 153
    new-instance v0, Lcn/leancloud/cache/QueryResultCache$2;

    move-object v2, v0

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move v6, p5

    move-wide v7, p3

    invoke-direct/range {v2 .. v8}, Lcn/leancloud/cache/QueryResultCache$2;-><init>(Lcn/leancloud/cache/QueryResultCache;Ljava/lang/String;Ljava/util/Map;ZJ)V

    .line 188
    new-instance p1, Ljava/util/concurrent/FutureTask;

    invoke-direct {p1, v0}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    .line 189
    iget-object p2, p0, Lcn/leancloud/cache/QueryResultCache;->executor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p2, p1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    .line 190
    invoke-static {p1}, Lio/reactivex/Observable;->fromFuture(Ljava/util/concurrent/Future;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public hasCachedResult(Ljava/lang/String;Ljava/util/Map;J)Z
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;J)Z"
        }
    .end annotation

    .line 79
    invoke-static {p1, p2}, Lcn/leancloud/cache/QueryResultCache;->generateKeyForQueryCondition(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    .line 80
    invoke-virtual {p0, p1}, Lcn/leancloud/cache/QueryResultCache;->getCacheFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p2

    const/4 v0, 0x0

    const-string v1, "cache file(key="

    if-eqz p2, :cond_42

    .line 81
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_14

    goto :goto_42

    :cond_14
    const-wide/16 v2, 0x0

    cmp-long v2, p3, v2

    if-lez v2, :cond_40

    .line 85
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {p2}, Ljava/io/File;->lastModified()J

    move-result-wide v4

    sub-long/2addr v2, v4

    cmp-long p2, v2, p3

    if-lez p2, :cond_40

    .line 86
    sget-object p2, Lcn/leancloud/cache/QueryResultCache;->LOGGER:Lcn/leancloud/LCLogger;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, ") is expired."

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    return v0

    :cond_40
    const/4 p1, 0x1

    return p1

    .line 82
    :cond_42
    :goto_42
    sget-object p2, Lcn/leancloud/cache/QueryResultCache;->LOGGER:Lcn/leancloud/LCLogger;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, ") not existed."

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    return v0
.end method

###### Class cn.leancloud.cache.QueryResultCache.AnonymousClass1 (cn.leancloud.cache.QueryResultCache$1)
.class Lcn/leancloud/cache/QueryResultCache$1;
.super Ljava/lang/Object;
.source "QueryResultCache.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/cache/QueryResultCache;->getCacheRawResult(Ljava/lang/String;Ljava/lang/String;JZ)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/cache/QueryResultCache;

.field final synthetic val$cacheKey:Ljava/lang/String;

.field final synthetic val$isFinal:Z

.field final synthetic val$maxAgeInMilliseconds:J


# direct methods
.method constructor <init>(Lcn/leancloud/cache/QueryResultCache;Ljava/lang/String;ZJ)V
    .registers 6

    .line 105
    iput-object p1, p0, Lcn/leancloud/cache/QueryResultCache$1;->this$0:Lcn/leancloud/cache/QueryResultCache;

    iput-object p2, p0, Lcn/leancloud/cache/QueryResultCache$1;->val$cacheKey:Ljava/lang/String;

    iput-boolean p3, p0, Lcn/leancloud/cache/QueryResultCache$1;->val$isFinal:Z

    iput-wide p4, p0, Lcn/leancloud/cache/QueryResultCache$1;->val$maxAgeInMilliseconds:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 105
    invoke-virtual {p0}, Lcn/leancloud/cache/QueryResultCache$1;->call()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/lang/String;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 107
    iget-object v0, p0, Lcn/leancloud/cache/QueryResultCache$1;->this$0:Lcn/leancloud/cache/QueryResultCache;

    iget-object v1, p0, Lcn/leancloud/cache/QueryResultCache$1;->val$cacheKey:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcn/leancloud/cache/QueryResultCache;->getCacheFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    const-string v1, ""

    const-string v2, "cache file(key="

    if-eqz v0, :cond_b1

    .line 108
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_16

    goto/16 :goto_b1

    .line 116
    :cond_16
    iget-wide v3, p0, Lcn/leancloud/cache/QueryResultCache$1;->val$maxAgeInMilliseconds:J

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-lez v3, :cond_56

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v5

    sub-long/2addr v3, v5

    iget-wide v5, p0, Lcn/leancloud/cache/QueryResultCache$1;->val$maxAgeInMilliseconds:J

    cmp-long v3, v3, v5

    if-lez v3, :cond_56

    .line 117
    invoke-static {}, Lcn/leancloud/cache/QueryResultCache;->access$000()Lcn/leancloud/LCLogger;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/leancloud/cache/QueryResultCache$1;->val$cacheKey:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ") is expired."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 118
    iget-boolean v0, p0, Lcn/leancloud/cache/QueryResultCache$1;->val$isFinal:Z

    if-nez v0, :cond_4e

    return-object v1

    .line 119
    :cond_4e
    new-instance v0, Ljava/io/FileNotFoundException;

    const-string v1, "cache file is expired."

    invoke-direct {v0, v1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 124
    :cond_56
    iget-object v3, p0, Lcn/leancloud/cache/QueryResultCache$1;->this$0:Lcn/leancloud/cache/QueryResultCache;

    invoke-virtual {v3, v0}, Lcn/leancloud/cache/QueryResultCache;->readData(Ljava/io/File;)[B

    move-result-object v0

    if-nez v0, :cond_87

    .line 126
    invoke-static {}, Lcn/leancloud/cache/QueryResultCache;->access$000()Lcn/leancloud/LCLogger;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/leancloud/cache/QueryResultCache$1;->val$cacheKey:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ") is empty."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 127
    iget-boolean v0, p0, Lcn/leancloud/cache/QueryResultCache$1;->val$isFinal:Z

    if-nez v0, :cond_7f

    return-object v1

    .line 128
    :cond_7f
    new-instance v0, Ljava/lang/InterruptedException;

    const-string v1, "failed to read cache file."

    invoke-direct {v0, v1}, Ljava/lang/InterruptedException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 133
    :cond_87
    new-instance v1, Ljava/lang/String;

    array-length v3, v0

    const-string v4, "UTF-8"

    const/4 v5, 0x0

    invoke-direct {v1, v0, v5, v3, v4}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    .line 134
    invoke-static {}, Lcn/leancloud/cache/QueryResultCache;->access$000()Lcn/leancloud/LCLogger;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/leancloud/cache/QueryResultCache$1;->val$cacheKey:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "), content: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    return-object v1

    .line 109
    :cond_b1
    :goto_b1
    invoke-static {}, Lcn/leancloud/cache/QueryResultCache;->access$000()Lcn/leancloud/LCLogger;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/leancloud/cache/QueryResultCache$1;->val$cacheKey:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ") not existed."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 110
    iget-boolean v0, p0, Lcn/leancloud/cache/QueryResultCache$1;->val$isFinal:Z

    if-nez v0, :cond_d2

    return-object v1

    .line 111
    :cond_d2
    new-instance v0, Ljava/io/FileNotFoundException;

    const-string v1, "cache is not existed."

    invoke-direct {v0, v1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

###### Class cn.leancloud.cache.QueryResultCache.AnonymousClass2 (cn.leancloud.cache.QueryResultCache$2)
.class Lcn/leancloud/cache/QueryResultCache$2;
.super Ljava/lang/Object;
.source "QueryResultCache.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/cache/QueryResultCache;->getCacheResult(Ljava/lang/String;Ljava/util/Map;JZ)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/util/List<",
        "Lcn/leancloud/LCObject;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/cache/QueryResultCache;

.field final synthetic val$className:Ljava/lang/String;

.field final synthetic val$isFinal:Z

.field final synthetic val$maxAgeInMilliseconds:J

.field final synthetic val$query:Ljava/util/Map;


# direct methods
.method constructor <init>(Lcn/leancloud/cache/QueryResultCache;Ljava/lang/String;Ljava/util/Map;ZJ)V
    .registers 7

    .line 153
    iput-object p1, p0, Lcn/leancloud/cache/QueryResultCache$2;->this$0:Lcn/leancloud/cache/QueryResultCache;

    iput-object p2, p0, Lcn/leancloud/cache/QueryResultCache$2;->val$className:Ljava/lang/String;

    iput-object p3, p0, Lcn/leancloud/cache/QueryResultCache$2;->val$query:Ljava/util/Map;

    iput-boolean p4, p0, Lcn/leancloud/cache/QueryResultCache$2;->val$isFinal:Z

    iput-wide p5, p0, Lcn/leancloud/cache/QueryResultCache$2;->val$maxAgeInMilliseconds:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 153
    invoke-virtual {p0}, Lcn/leancloud/cache/QueryResultCache$2;->call()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcn/leancloud/LCObject;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 155
    iget-object v0, p0, Lcn/leancloud/cache/QueryResultCache$2;->val$className:Ljava/lang/String;

    iget-object v1, p0, Lcn/leancloud/cache/QueryResultCache$2;->val$query:Ljava/util/Map;

    invoke-static {v0, v1}, Lcn/leancloud/cache/QueryResultCache;->generateKeyForQueryCondition(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    .line 156
    iget-object v1, p0, Lcn/leancloud/cache/QueryResultCache$2;->this$0:Lcn/leancloud/cache/QueryResultCache;

    invoke-virtual {v1, v0}, Lcn/leancloud/cache/QueryResultCache;->getCacheFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    const-string v2, "cache file(key="

    if-eqz v1, :cond_c1

    .line 157
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_1a

    goto/16 :goto_c1

    .line 165
    :cond_1a
    iget-wide v3, p0, Lcn/leancloud/cache/QueryResultCache$2;->val$maxAgeInMilliseconds:J

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-lez v3, :cond_5d

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v5

    sub-long/2addr v3, v5

    iget-wide v5, p0, Lcn/leancloud/cache/QueryResultCache$2;->val$maxAgeInMilliseconds:J

    cmp-long v3, v3, v5

    if-lez v3, :cond_5d

    .line 166
    invoke-static {}, Lcn/leancloud/cache/QueryResultCache;->access$000()Lcn/leancloud/LCLogger;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ") is expired."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 167
    iget-boolean v0, p0, Lcn/leancloud/cache/QueryResultCache$2;->val$isFinal:Z

    if-eqz v0, :cond_55

    .line 168
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0

    .line 170
    :cond_55
    new-instance v0, Ljava/io/FileNotFoundException;

    const-string v1, "cache file is expired."

    invoke-direct {v0, v1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 173
    :cond_5d
    iget-object v3, p0, Lcn/leancloud/cache/QueryResultCache$2;->this$0:Lcn/leancloud/cache/QueryResultCache;

    invoke-virtual {v3, v1}, Lcn/leancloud/cache/QueryResultCache;->readData(Ljava/io/File;)[B

    move-result-object v1

    if-nez v1, :cond_91

    .line 175
    invoke-static {}, Lcn/leancloud/cache/QueryResultCache;->access$000()Lcn/leancloud/LCLogger;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ") is empty."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 176
    iget-boolean v0, p0, Lcn/leancloud/cache/QueryResultCache$2;->val$isFinal:Z

    if-eqz v0, :cond_89

    .line 177
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0

    .line 179
    :cond_89
    new-instance v0, Ljava/lang/InterruptedException;

    const-string v1, "failed to read cache file."

    invoke-direct {v0, v1}, Ljava/lang/InterruptedException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 182
    :cond_91
    new-instance v3, Ljava/lang/String;

    array-length v4, v1

    const-string v5, "UTF-8"

    const/4 v6, 0x0

    invoke-direct {v3, v1, v6, v4, v5}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    .line 183
    invoke-static {}, Lcn/leancloud/cache/QueryResultCache;->access$000()Lcn/leancloud/LCLogger;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "), content: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 184
    invoke-static {v3}, Lcn/leancloud/query/LCQueryResult;->fromJSONString(Ljava/lang/String;)Lcn/leancloud/query/LCQueryResult;

    move-result-object v0

    .line 185
    invoke-virtual {v0}, Lcn/leancloud/query/LCQueryResult;->getResults()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 158
    :cond_c1
    :goto_c1
    invoke-static {}, Lcn/leancloud/cache/QueryResultCache;->access$000()Lcn/leancloud/LCLogger;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ") not existed."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 159
    iget-boolean v0, p0, Lcn/leancloud/cache/QueryResultCache$2;->val$isFinal:Z

    if-eqz v0, :cond_e5

    .line 160
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0

    .line 162
    :cond_e5
    new-instance v0, Ljava/io/FileNotFoundException;

    const-string v1, "cache is not existed."

    invoke-direct {v0, v1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
