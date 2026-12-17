###### Class org.eclipse.jgit.lib.RepositoryCache (org.eclipse.jgit.lib.RepositoryCache)
.class public Lorg/eclipse/jgit/lib/RepositoryCache;
.super Ljava/lang/Object;
.source "RepositoryCache.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;,
        Lorg/eclipse/jgit/lib/RepositoryCache$Key;,
        Lorg/eclipse/jgit/lib/RepositoryCache$Lock;
    }
.end annotation


# static fields
.field private static final LOG:Lorg/slf4j/Logger;

.field private static final cache:Lorg/eclipse/jgit/lib/RepositoryCache;


# instance fields
.field private final cacheMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lorg/eclipse/jgit/lib/RepositoryCache$Key;",
            "Lorg/eclipse/jgit/lib/Repository;",
            ">;"
        }
    .end annotation
.end field

.field private cleanupTask:Ljava/util/concurrent/ScheduledFuture;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ScheduledFuture<",
            "*>;"
        }
    .end annotation
.end field

.field private volatile expireAfter:J

.field private final openLocks:[Lorg/eclipse/jgit/lib/RepositoryCache$Lock;

.field private final schedulerLock:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 38
    const-class v0, Lorg/eclipse/jgit/lib/RepositoryCache;

    invoke-static {v0}, Lorg/slf4j/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/slf4j/Logger;

    move-result-object v0

    .line 37
    sput-object v0, Lorg/eclipse/jgit/lib/RepositoryCache;->LOG:Lorg/slf4j/Logger;

    .line 40
    new-instance v0, Lorg/eclipse/jgit/lib/RepositoryCache;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/RepositoryCache;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/lib/RepositoryCache;->cache:Lorg/eclipse/jgit/lib/RepositoryCache;

    return-void
.end method

.method private constructor <init>()V
    .registers 5

    .line 207
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 205
    new-instance v0, Lorg/eclipse/jgit/lib/RepositoryCache$Lock;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/lib/RepositoryCache$Lock;-><init>(Lorg/eclipse/jgit/lib/RepositoryCache$Lock;)V

    iput-object v0, p0, Lorg/eclipse/jgit/lib/RepositoryCache;->schedulerLock:Ljava/lang/Object;

    .line 208
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/lib/RepositoryCache;->cacheMap:Ljava/util/Map;

    const/4 v0, 0x4

    new-array v0, v0, [Lorg/eclipse/jgit/lib/RepositoryCache$Lock;

    .line 209
    iput-object v0, p0, Lorg/eclipse/jgit/lib/RepositoryCache;->openLocks:[Lorg/eclipse/jgit/lib/RepositoryCache$Lock;

    const/4 v0, 0x0

    .line 210
    :goto_18
    iget-object v2, p0, Lorg/eclipse/jgit/lib/RepositoryCache;->openLocks:[Lorg/eclipse/jgit/lib/RepositoryCache$Lock;

    array-length v3, v2

    if-lt v0, v3, :cond_26

    .line 213
    new-instance v0, Lorg/eclipse/jgit/lib/RepositoryCacheConfig;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/RepositoryCacheConfig;-><init>()V

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/lib/RepositoryCache;->configureEviction(Lorg/eclipse/jgit/lib/RepositoryCacheConfig;)V

    return-void

    .line 211
    :cond_26
    new-instance v3, Lorg/eclipse/jgit/lib/RepositoryCache$Lock;

    invoke-direct {v3, v1}, Lorg/eclipse/jgit/lib/RepositoryCache$Lock;-><init>(Lorg/eclipse/jgit/lib/RepositoryCache$Lock;)V

    aput-object v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_18
.end method

.method public static clear()V
    .registers 1

    .line 186
    sget-object v0, Lorg/eclipse/jgit/lib/RepositoryCache;->cache:Lorg/eclipse/jgit/lib/RepositoryCache;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/RepositoryCache;->clearAll()V

    return-void
.end method

.method private clearAll()V
    .registers 3

    .line 294
    iget-object v0, p0, Lorg/eclipse/jgit/lib/RepositoryCache;->cacheMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_11

    return-void

    :cond_11
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/lib/RepositoryCache$Key;

    .line 295
    invoke-direct {p0, v1}, Lorg/eclipse/jgit/lib/RepositoryCache;->unregisterAndCloseRepository(Lorg/eclipse/jgit/lib/RepositoryCache$Key;)V

    goto :goto_a
.end method

.method private clearAllExpired()V
    .registers 4

    .line 286
    iget-object v0, p0, Lorg/eclipse/jgit/lib/RepositoryCache;->cacheMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_11

    return-void

    :cond_11
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/lib/Repository;

    .line 287
    invoke-direct {p0, v1}, Lorg/eclipse/jgit/lib/RepositoryCache;->isExpired(Lorg/eclipse/jgit/lib/Repository;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 288
    invoke-static {v1}, Lorg/eclipse/jgit/lib/RepositoryCache;->close(Lorg/eclipse/jgit/lib/Repository;)V

    goto :goto_a
.end method

.method static clearExpired()V
    .registers 1

    .line 190
    sget-object v0, Lorg/eclipse/jgit/lib/RepositoryCache;->cache:Lorg/eclipse/jgit/lib/RepositoryCache;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/RepositoryCache;->clearAllExpired()V

    return-void
.end method

.method public static close(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 123
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_17

    .line 124
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object p0

    invoke-static {v0, p0}, Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;->exact(Ljava/io/File;Lorg/eclipse/jgit/util/FS;)Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;

    move-result-object p0

    .line 125
    sget-object v0, Lorg/eclipse/jgit/lib/RepositoryCache;->cache:Lorg/eclipse/jgit/lib/RepositoryCache;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/lib/RepositoryCache;->unregisterAndCloseRepository(Lorg/eclipse/jgit/lib/RepositoryCache$Key;)V

    :cond_17
    return-void
.end method

.method private configureEviction(Lorg/eclipse/jgit/lib/RepositoryCacheConfig;)V
    .registers 11

    .line 218
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/RepositoryCacheConfig;->getExpireAfter()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/eclipse/jgit/lib/RepositoryCache;->expireAfter:J

    .line 219
    invoke-static {}, Lorg/eclipse/jgit/lib/internal/WorkQueue;->getExecutor()Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    move-result-object v2

    .line 220
    iget-object v0, p0, Lorg/eclipse/jgit/lib/RepositoryCache;->schedulerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 221
    :try_start_d
    iget-object v1, p0, Lorg/eclipse/jgit/lib/RepositoryCache;->cleanupTask:Ljava/util/concurrent/ScheduledFuture;

    if-eqz v1, :cond_15

    const/4 v3, 0x0

    .line 222
    invoke-interface {v1, v3}, Ljava/util/concurrent/ScheduledFuture;->cancel(Z)Z

    .line 224
    :cond_15
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/RepositoryCacheConfig;->getCleanupDelay()J

    move-result-wide v6

    const-wide/16 v3, 0x0

    cmp-long p1, v6, v3

    if-nez p1, :cond_21

    .line 226
    monitor-exit v0

    return-void

    .line 228
    :cond_21
    new-instance v3, Lorg/eclipse/jgit/lib/RepositoryCache$$ExternalSyntheticLambda0;

    invoke-direct {v3}, Lorg/eclipse/jgit/lib/RepositoryCache$$ExternalSyntheticLambda0;-><init>()V

    .line 234
    sget-object v8, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    move-wide v4, v6

    .line 228
    invoke-virtual/range {v2 .. v8}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/lib/RepositoryCache;->cleanupTask:Ljava/util/concurrent/ScheduledFuture;

    .line 220
    monitor-exit v0

    return-void

    :catchall_31
    move-exception p1

    monitor-exit v0
    :try_end_33
    .catchall {:try_start_d .. :try_end_33} :catchall_31

    throw p1
.end method

.method private getKeys()Ljava/util/Collection;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/RepositoryCache$Key;",
            ">;"
        }
    .end annotation

    .line 282
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lorg/eclipse/jgit/lib/RepositoryCache;->cacheMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public static getRegisteredKeys()Ljava/util/Collection;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/RepositoryCache$Key;",
            ">;"
        }
    .end annotation

    .line 170
    sget-object v0, Lorg/eclipse/jgit/lib/RepositoryCache;->cache:Lorg/eclipse/jgit/lib/RepositoryCache;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/RepositoryCache;->getKeys()Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method static isCached(Lorg/eclipse/jgit/lib/Repository;)Z
    .registers 5

    .line 174
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 178
    :cond_8
    new-instance v2, Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v3

    invoke-direct {v2, v0, v3}, Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;-><init>(Ljava/io/File;Lorg/eclipse/jgit/util/FS;)V

    .line 179
    sget-object v0, Lorg/eclipse/jgit/lib/RepositoryCache;->cache:Lorg/eclipse/jgit/lib/RepositoryCache;

    iget-object v0, v0, Lorg/eclipse/jgit/lib/RepositoryCache;->cacheMap:Ljava/util/Map;

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p0, :cond_1d

    const/4 p0, 0x1

    return p0

    :cond_1d
    return v1
.end method

.method private isExpired(Lorg/eclipse/jgit/lib/Repository;)Z
    .registers 6

    if-eqz p1, :cond_1d

    .line 268
    iget-object v0, p1, Lorg/eclipse/jgit/lib/Repository;->useCnt:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    if-gtz v0, :cond_1d

    .line 269
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object p1, p1, Lorg/eclipse/jgit/lib/Repository;->closedAt:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    sub-long/2addr v0, v2

    iget-wide v2, p0, Lorg/eclipse/jgit/lib/RepositoryCache;->expireAfter:J

    cmp-long p1, v0, v2

    if-lez p1, :cond_1d

    const/4 p1, 0x1

    return p1

    :cond_1d
    const/4 p1, 0x0

    return p1
.end method

.method static synthetic lambda$0()V
    .registers 3

    .line 230
    :try_start_0
    sget-object v0, Lorg/eclipse/jgit/lib/RepositoryCache;->cache:Lorg/eclipse/jgit/lib/RepositoryCache;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/RepositoryCache;->clearAllExpired()V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    goto :goto_10

    :catchall_6
    move-exception v0

    .line 232
    sget-object v1, Lorg/eclipse/jgit/lib/RepositoryCache;->LOG:Lorg/slf4j/Logger;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_10
    return-void
.end method

.method private lockFor(Lorg/eclipse/jgit/lib/RepositoryCache$Key;)Lorg/eclipse/jgit/lib/RepositoryCache$Lock;
    .registers 4

    .line 300
    iget-object v0, p0, Lorg/eclipse/jgit/lib/RepositoryCache;->openLocks:[Lorg/eclipse/jgit/lib/RepositoryCache$Lock;

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result p1

    ushr-int/lit8 p1, p1, 0x1

    iget-object v1, p0, Lorg/eclipse/jgit/lib/RepositoryCache;->openLocks:[Lorg/eclipse/jgit/lib/RepositoryCache$Lock;

    array-length v1, v1

    rem-int/2addr p1, v1

    aget-object p1, v0, p1

    return-object p1
.end method

.method public static open(Lorg/eclipse/jgit/lib/RepositoryCache$Key;)Lorg/eclipse/jgit/lib/Repository;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/RepositoryNotFoundException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 61
    invoke-static {p0, v0}, Lorg/eclipse/jgit/lib/RepositoryCache;->open(Lorg/eclipse/jgit/lib/RepositoryCache$Key;Z)Lorg/eclipse/jgit/lib/Repository;

    move-result-object p0

    return-object p0
.end method

.method public static open(Lorg/eclipse/jgit/lib/RepositoryCache$Key;Z)Lorg/eclipse/jgit/lib/Repository;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 88
    sget-object v0, Lorg/eclipse/jgit/lib/RepositoryCache;->cache:Lorg/eclipse/jgit/lib/RepositoryCache;

    invoke-direct {v0, p0, p1}, Lorg/eclipse/jgit/lib/RepositoryCache;->openRepository(Lorg/eclipse/jgit/lib/RepositoryCache$Key;Z)Lorg/eclipse/jgit/lib/Repository;

    move-result-object p0

    return-object p0
.end method

.method private openRepository(Lorg/eclipse/jgit/lib/RepositoryCache$Key;Z)Lorg/eclipse/jgit/lib/Repository;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 240
    iget-object v0, p0, Lorg/eclipse/jgit/lib/RepositoryCache;->cacheMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/Repository;

    if-nez v0, :cond_2c

    .line 242
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/lib/RepositoryCache;->lockFor(Lorg/eclipse/jgit/lib/RepositoryCache$Key;)Lorg/eclipse/jgit/lib/RepositoryCache$Lock;

    move-result-object v1

    monitor-enter v1

    .line 243
    :try_start_f
    iget-object v0, p0, Lorg/eclipse/jgit/lib/RepositoryCache;->cacheMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/Repository;

    if-nez v0, :cond_24

    .line 245
    invoke-interface {p1, p2}, Lorg/eclipse/jgit/lib/RepositoryCache$Key;->open(Z)Lorg/eclipse/jgit/lib/Repository;

    move-result-object p2

    .line 246
    iget-object v0, p0, Lorg/eclipse/jgit/lib/RepositoryCache;->cacheMap:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p2

    goto :goto_27

    .line 248
    :cond_24
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->incrementOpen()V

    .line 242
    :goto_27
    monitor-exit v1

    goto :goto_2f

    :catchall_29
    move-exception p1

    monitor-exit v1
    :try_end_2b
    .catchall {:try_start_f .. :try_end_2b} :catchall_29

    throw p1

    .line 252
    :cond_2c
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->incrementOpen()V

    :goto_2f
    return-object v0
.end method

.method static reconfigure(Lorg/eclipse/jgit/lib/RepositoryCacheConfig;)V
    .registers 2

    .line 194
    sget-object v0, Lorg/eclipse/jgit/lib/RepositoryCache;->cache:Lorg/eclipse/jgit/lib/RepositoryCache;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/lib/RepositoryCache;->configureEviction(Lorg/eclipse/jgit/lib/RepositoryCacheConfig;)V

    return-void
.end method

.method public static register(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 3

    .line 107
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_17

    .line 108
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;->exact(Ljava/io/File;Lorg/eclipse/jgit/util/FS;)Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;

    move-result-object v0

    .line 109
    sget-object v1, Lorg/eclipse/jgit/lib/RepositoryCache;->cache:Lorg/eclipse/jgit/lib/RepositoryCache;

    invoke-direct {v1, v0, p0}, Lorg/eclipse/jgit/lib/RepositoryCache;->registerRepository(Lorg/eclipse/jgit/lib/RepositoryCache$Key;Lorg/eclipse/jgit/lib/Repository;)V

    :cond_17
    return-void
.end method

.method private registerRepository(Lorg/eclipse/jgit/lib/RepositoryCache$Key;Lorg/eclipse/jgit/lib/Repository;)V
    .registers 4

    .line 258
    iget-object v0, p0, Lorg/eclipse/jgit/lib/RepositoryCache;->cacheMap:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/lib/Repository;

    if-eqz p1, :cond_d

    .line 260
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->close()V

    :cond_d
    return-void
.end method

.method public static unregister(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 142
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_15

    .line 143
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object p0

    invoke-static {v0, p0}, Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;->exact(Ljava/io/File;Lorg/eclipse/jgit/util/FS;)Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;

    move-result-object p0

    invoke-static {p0}, Lorg/eclipse/jgit/lib/RepositoryCache;->unregister(Lorg/eclipse/jgit/lib/RepositoryCache$Key;)V

    :cond_15
    return-void
.end method

.method public static unregister(Lorg/eclipse/jgit/lib/RepositoryCache$Key;)V
    .registers 2

    .line 160
    sget-object v0, Lorg/eclipse/jgit/lib/RepositoryCache;->cache:Lorg/eclipse/jgit/lib/RepositoryCache;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/lib/RepositoryCache;->unregisterRepository(Lorg/eclipse/jgit/lib/RepositoryCache$Key;)Lorg/eclipse/jgit/lib/Repository;

    return-void
.end method

.method private unregisterAndCloseRepository(Lorg/eclipse/jgit/lib/RepositoryCache$Key;)V
    .registers 3

    .line 273
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/lib/RepositoryCache;->lockFor(Lorg/eclipse/jgit/lib/RepositoryCache$Key;)Lorg/eclipse/jgit/lib/RepositoryCache$Lock;

    move-result-object v0

    monitor-enter v0

    .line 274
    :try_start_5
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/lib/RepositoryCache;->unregisterRepository(Lorg/eclipse/jgit/lib/RepositoryCache$Key;)Lorg/eclipse/jgit/lib/Repository;

    move-result-object p1

    if-eqz p1, :cond_e

    .line 276
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->doClose()V

    .line 273
    :cond_e
    monitor-exit v0

    return-void

    :catchall_10
    move-exception p1

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_5 .. :try_end_12} :catchall_10

    throw p1
.end method

.method private unregisterRepository(Lorg/eclipse/jgit/lib/RepositoryCache$Key;)Lorg/eclipse/jgit/lib/Repository;
    .registers 3

    .line 264
    iget-object v0, p0, Lorg/eclipse/jgit/lib/RepositoryCache;->cacheMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/lib/Repository;

    return-object p1
.end method

###### Class org.eclipse.jgit.lib.RepositoryCache.FileKey (org.eclipse.jgit.lib.RepositoryCache$FileKey)
.class public Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;
.super Ljava/lang/Object;
.source "RepositoryCache.java"

# interfaces
.implements Lorg/eclipse/jgit/lib/RepositoryCache$Key;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/RepositoryCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FileKey"
.end annotation


# instance fields
.field private final fs:Lorg/eclipse/jgit/util/FS;

.field private final path:Ljava/io/File;


# direct methods
.method protected constructor <init>(Ljava/io/File;Lorg/eclipse/jgit/util/FS;)V
    .registers 3

    .line 391
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 392
    invoke-static {p1}, Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;->canonical(Ljava/io/File;)Ljava/io/File;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;->path:Ljava/io/File;

    .line 393
    iput-object p2, p0, Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;->fs:Lorg/eclipse/jgit/util/FS;

    return-void
.end method

.method private static canonical(Ljava/io/File;)Ljava/io/File;
    .registers 1

    .line 398
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object p0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_4} :catch_5

    return-object p0

    .line 400
    :catch_5
    invoke-virtual {p0}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method public static exact(Ljava/io/File;Lorg/eclipse/jgit/util/FS;)Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;
    .registers 3

    .line 354
    new-instance v0, Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;

    invoke-direct {v0, p0, p1}, Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;-><init>(Ljava/io/File;Lorg/eclipse/jgit/util/FS;)V

    return-object v0
.end method

.method public static isGitRepository(Ljava/io/File;Lorg/eclipse/jgit/util/FS;)Z
    .registers 3

    const-string v0, "objects"

    .line 447
    invoke-virtual {p1, p0, v0}, Lorg/eclipse/jgit/util/FS;->resolve(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_33

    const-string v0, "refs"

    .line 448
    invoke-virtual {p1, p0, v0}, Lorg/eclipse/jgit/util/FS;->resolve(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_33

    const-string v0, "reftable"

    .line 449
    invoke-virtual {p1, p0, v0}, Lorg/eclipse/jgit/util/FS;->resolve(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_31

    .line 450
    new-instance p1, Ljava/io/File;

    const-string v0, "HEAD"

    invoke-direct {p1, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p1}, Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;->isValidHead(Ljava/io/File;)Z

    move-result p0

    if-eqz p0, :cond_33

    :cond_31
    const/4 p0, 0x1

    return p0

    :cond_33
    const/4 p0, 0x0

    return p0
.end method

.method private static isValidHead(Ljava/io/File;)Z
    .registers 2

    .line 454
    invoke-static {p0}, Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;->readFirstLine(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_16

    const-string v0, "ref: refs/"

    .line 456
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_14

    invoke-static {p0}, Lorg/eclipse/jgit/lib/ObjectId;->isId(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_16

    :cond_14
    const/4 p0, 0x1

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method public static lenient(Ljava/io/File;Lorg/eclipse/jgit/util/FS;)Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;
    .registers 4

    .line 377
    invoke-static {p0, p1}, Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;->resolve(Ljava/io/File;Lorg/eclipse/jgit/util/FS;)Ljava/io/File;

    move-result-object v0

    .line 378
    new-instance v1, Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;

    if-eqz v0, :cond_9

    move-object p0, v0

    :cond_9
    invoke-direct {v1, p0, p1}, Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;-><init>(Ljava/io/File;Lorg/eclipse/jgit/util/FS;)V

    return-object v1
.end method

.method private static readFirstLine(Ljava/io/File;)Ljava/lang/String;
    .registers 5

    const/16 v0, 0x1000

    const/4 v1, 0x0

    .line 461
    :try_start_3
    invoke-static {p0, v0}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/File;I)[B

    move-result-object p0

    .line 462
    array-length v0, p0

    if-nez v0, :cond_b

    return-object v1

    :cond_b
    add-int/lit8 v2, v0, -0x1

    .line 465
    aget-byte v2, p0, v2

    const/16 v3, 0xa

    if-ne v2, v3, :cond_15

    add-int/lit8 v0, v0, -0x1

    :cond_15
    const/4 v2, 0x0

    .line 467
    invoke-static {p0, v2, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->decode([BII)Ljava/lang/String;

    move-result-object p0
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_1a} :catch_1b

    return-object p0

    :catch_1b
    return-object v1
.end method

.method public static resolve(Ljava/io/File;Lorg/eclipse/jgit/util/FS;)Ljava/io/File;
    .registers 7

    .line 493
    invoke-static {p0, p1}, Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;->isGitRepository(Ljava/io/File;Lorg/eclipse/jgit/util/FS;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-object p0

    .line 495
    :cond_7
    new-instance v0, Ljava/io/File;

    const-string v1, ".git"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0, p1}, Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;->isGitRepository(Ljava/io/File;Lorg/eclipse/jgit/util/FS;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 496
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p1

    .line 498
    :cond_1a
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    .line 499
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    .line 500
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2, p1}, Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;->isGitRepository(Ljava/io/File;Lorg/eclipse/jgit/util/FS;)Z

    move-result p1

    if-eqz p1, :cond_55

    .line 501
    new-instance p1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p1

    :cond_55
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 3

    .line 423
    instance-of v0, p1, Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;

    if-eqz v0, :cond_12

    iget-object v0, p0, Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;->path:Ljava/io/File;

    check-cast p1, Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;

    iget-object p1, p1, Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;->path:Ljava/io/File;

    invoke-virtual {v0, p1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_12

    const/4 p1, 0x1

    return p1

    :cond_12
    const/4 p1, 0x0

    return p1
.end method

.method public final getFile()Ljava/io/File;
    .registers 2

    .line 406
    iget-object v0, p0, Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;->path:Ljava/io/File;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    .line 418
    iget-object v0, p0, Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;->path:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->hashCode()I

    move-result v0

    return v0
.end method

.method public open(Z)Lorg/eclipse/jgit/lib/Repository;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_15

    .line 411
    iget-object p1, p0, Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;->path:Ljava/io/File;

    iget-object v0, p0, Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;->fs:Lorg/eclipse/jgit/util/FS;

    invoke-static {p1, v0}, Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;->isGitRepository(Ljava/io/File;Lorg/eclipse/jgit/util/FS;)Z

    move-result p1

    if-eqz p1, :cond_d

    goto :goto_15

    .line 412
    :cond_d
    new-instance p1, Lorg/eclipse/jgit/errors/RepositoryNotFoundException;

    iget-object v0, p0, Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;->path:Ljava/io/File;

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/errors/RepositoryNotFoundException;-><init>(Ljava/io/File;)V

    throw p1

    .line 413
    :cond_15
    :goto_15
    new-instance p1, Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    iget-object v0, p0, Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;->path:Ljava/io/File;

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;-><init>(Ljava/io/File;)V

    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 428
    iget-object v0, p0, Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;->path:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.lib.RepositoryCache.Key (org.eclipse.jgit.lib.RepositoryCache$Key)
.class public interface abstract Lorg/eclipse/jgit/lib/RepositoryCache$Key;
.super Ljava/lang/Object;
.source "RepositoryCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/RepositoryCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Key"
.end annotation


# virtual methods
.method public abstract open(Z)Lorg/eclipse/jgit/lib/Repository;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/RepositoryNotFoundException;
        }
    .end annotation
.end method

###### Class org.eclipse.jgit.lib.RepositoryCache.Lock (org.eclipse.jgit.lib.RepositoryCache$Lock)
.class Lorg/eclipse/jgit/lib/RepositoryCache$Lock;
.super Ljava/lang/Object;
.source "RepositoryCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/RepositoryCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Lock"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 303
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/lib/RepositoryCache$Lock;)V
    .registers 2

    .line 303
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/RepositoryCache$Lock;-><init>()V

    return-void
.end method

###### Class org.eclipse.jgit.lib.RepositoryCache$$ExternalSyntheticLambda0 (org.eclipse.jgit.lib.RepositoryCache$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/lib/RepositoryCache$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 1

    invoke-static {}, Lorg/eclipse/jgit/lib/RepositoryCache;->lambda$0()V

    return-void
.end method
