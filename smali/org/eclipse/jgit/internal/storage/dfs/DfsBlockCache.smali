###### Class org.eclipse.jgit.internal.storage.dfs.DfsBlockCache (org.eclipse.jgit.internal.storage.dfs.DfsBlockCache)
.class public final Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;
.super Ljava/lang/Object;
.source "DfsBlockCache.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;,
        Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$ReadableChannelSupplier;,
        Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;,
        Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$RefLoader;
    }
.end annotation


# static fields
.field private static volatile cache:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;


# instance fields
.field private final blockSize:I

.field private final blockSizeShift:I

.field private clockHand:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;

.field private final clockLock:Ljava/util/concurrent/locks/ReentrantLock;

.field private final liveBytes:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "[",
            "Ljava/util/concurrent/atomic/AtomicLong;",
            ">;"
        }
    .end annotation
.end field

.field private final loadLocks:[Ljava/util/concurrent/locks/ReentrantLock;

.field private final maxBytes:J

.field private final maxStreamThroughCache:J

.field private final refLockWaitTime:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private final refLocks:[Ljava/util/concurrent/locks/ReentrantLock;

.field private final statEvict:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "[",
            "Ljava/util/concurrent/atomic/AtomicLong;",
            ">;"
        }
    .end annotation
.end field

.field private final statHit:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "[",
            "Ljava/util/concurrent/atomic/AtomicLong;",
            ">;"
        }
    .end annotation
.end field

.field private final statMiss:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "[",
            "Ljava/util/concurrent/atomic/AtomicLong;",
            ">;"
        }
    .end annotation
.end field

.field private final table:Ljava/util/concurrent/atomic/AtomicReferenceArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReferenceArray<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;",
            ">;"
        }
    .end annotation
.end field

.field private final tableSize:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 64
    new-instance v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;

    invoke-direct {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;-><init>()V

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->reconfigure(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;)V

    return-void
.end method

.method private constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;)V
    .registers 11

    .line 165
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 166
    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->tableSize(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;)I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->tableSize:I

    const/4 v1, 0x1

    if-lt v0, v1, :cond_b4

    .line 171
    new-instance v2, Ljava/util/concurrent/atomic/AtomicReferenceArray;

    invoke-direct {v2, v0}, Ljava/util/concurrent/atomic/AtomicReferenceArray;-><init>(I)V

    iput-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->table:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    .line 172
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;->getConcurrencyLevel()I

    move-result v0

    new-array v0, v0, [Ljava/util/concurrent/locks/ReentrantLock;

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->loadLocks:[Ljava/util/concurrent/locks/ReentrantLock;

    const/4 v0, 0x0

    move v2, v0

    .line 173
    :goto_1d
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->loadLocks:[Ljava/util/concurrent/locks/ReentrantLock;

    array-length v4, v3

    if-lt v2, v4, :cond_a9

    .line 176
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;->getConcurrencyLevel()I

    move-result v2

    new-array v2, v2, [Ljava/util/concurrent/locks/ReentrantLock;

    iput-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->refLocks:[Ljava/util/concurrent/locks/ReentrantLock;

    .line 177
    :goto_2a
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->refLocks:[Ljava/util/concurrent/locks/ReentrantLock;

    array-length v3, v2

    if-lt v0, v3, :cond_9f

    .line 181
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;->getBlockLimit()J

    move-result-wide v2

    iput-wide v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->maxBytes:J

    long-to-double v2, v2

    .line 182
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;->getStreamRatio()D

    move-result-wide v4

    mul-double/2addr v2, v4

    double-to-long v2, v2

    iput-wide v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->maxStreamThroughCache:J

    .line 183
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;->getBlockSize()I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->blockSize:I

    .line 184
    invoke-static {v0}, Ljava/lang/Integer;->numberOfTrailingZeros(I)I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->blockSizeShift:I

    .line 186
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0, v1}, Ljava/util/concurrent/locks/ReentrantLock;-><init>(Z)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->clockLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 188
    new-instance v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;

    .line 189
    new-instance v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;

    const-string v2, ""

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;->of(Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;Ljava/lang/String;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    move-result-object v3

    const-wide/16 v4, -0x1

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    move-object v2, v0

    .line 190
    invoke-direct/range {v2 .. v8}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;JJLjava/lang/Object;)V

    .line 188
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->clockHand:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;

    .line 191
    iput-object v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;->next:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;

    .line 193
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->newCounters()[Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->statHit:Ljava/util/concurrent/atomic/AtomicReference;

    .line 194
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->newCounters()[Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->statMiss:Ljava/util/concurrent/atomic/AtomicReference;

    .line 195
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->newCounters()[Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->statEvict:Ljava/util/concurrent/atomic/AtomicReference;

    .line 196
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->newCounters()[Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->liveBytes:Ljava/util/concurrent/atomic/AtomicReference;

    .line 198
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;->getRefLockWaitTimeConsumer()Ljava/util/function/Consumer;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->refLockWaitTime:Ljava/util/function/Consumer;

    return-void

    .line 178
    :cond_9f
    new-instance v3, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v3, v1}, Ljava/util/concurrent/locks/ReentrantLock;-><init>(Z)V

    aput-object v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_2a

    .line 174
    :cond_a9
    new-instance v4, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v4, v1}, Ljava/util/concurrent/locks/ReentrantLock;-><init>(Z)V

    aput-object v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_1d

    .line 168
    :cond_b4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->tSizeMustBeGreaterOrEqual1:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private addToClock(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;J)V
    .registers 6

    .line 467
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->clockLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    if-eqz v0, :cond_17

    .line 470
    :try_start_b
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->liveBytes:Ljava/util/concurrent/atomic/AtomicReference;

    iget-object v1, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;->key:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    invoke-static {v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->getStat(Ljava/util/concurrent/atomic/AtomicReference;Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;)Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    neg-long p2, p2

    invoke-virtual {v0, p2, p3}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    .line 472
    :cond_17
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->clockHand:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;

    .line 473
    iget-object p3, p2, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;->next:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;

    iput-object p3, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;->next:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;

    .line 474
    iput-object p1, p2, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;->next:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;

    .line 475
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->clockHand:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;
    :try_end_21
    .catchall {:try_start_b .. :try_end_21} :catchall_27

    .line 477
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->clockLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    :catchall_27
    move-exception p1

    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->clockLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 478
    throw p1
.end method

.method private static clean(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;
    .registers 3

    :goto_0
    if-eqz p0, :cond_c

    .line 667
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;->ref:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;->next:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;

    if-eqz v0, :cond_9

    goto :goto_c

    .line 668
    :cond_9
    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;->next:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;

    goto :goto_0

    :cond_c
    :goto_c
    if-nez p0, :cond_10

    const/4 p0, 0x0

    return-object p0

    .line 672
    :cond_10
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;->next:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->clean(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;

    move-result-object v0

    .line 673
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;->next:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;

    if-ne v0, v1, :cond_1b

    goto :goto_23

    :cond_1b
    new-instance v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;

    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;->ref:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;

    invoke-direct {v1, v0, p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;)V

    move-object p0, v1

    :goto_23
    return-object p0
.end method

.method private creditSpace(JLorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;)V
    .registers 5

    .line 457
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->clockLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 459
    :try_start_5
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->liveBytes:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {v0, p3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->getStat(Ljava/util/concurrent/atomic/AtomicReference;Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;)Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object p3

    neg-long p1, p1

    invoke-virtual {p3, p1, p2}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J
    :try_end_f
    .catchall {:try_start_5 .. :try_end_f} :catchall_15

    .line 461
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->clockLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    :catchall_15
    move-exception p1

    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->clockLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 462
    throw p1
.end method

.method public static getInstance()Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;
    .registers 1

    .line 89
    sget-object v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->cache:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

    return-object v0
.end method

.method private static getStat(Ljava/util/concurrent/atomic/AtomicReference;Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;)Ljava/util/concurrent/atomic/AtomicLong;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "[",
            "Ljava/util/concurrent/atomic/AtomicLong;",
            ">;",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;",
            ")",
            "Ljava/util/concurrent/atomic/AtomicLong;"
        }
    .end annotation

    .line 639
    iget p1, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;->packExtPos:I

    .line 641
    :cond_2
    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/util/concurrent/atomic/AtomicLong;

    .line 642
    array-length v1, v0

    if-ge p1, v1, :cond_e

    .line 643
    aget-object p0, v0, p1

    return-object p0

    :cond_e
    add-int/lit8 v1, p1, 0x1

    .line 646
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->values()[Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    move-result-object v2

    array-length v2, v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    new-array v2, v1, [Ljava/util/concurrent/atomic/AtomicLong;

    .line 647
    array-length v3, v0

    const/4 v4, 0x0

    invoke-static {v0, v4, v2, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 648
    array-length v3, v0

    :goto_21
    if-lt v3, v1, :cond_2c

    .line 651
    invoke-static {p0, v0, v2}, Landroidx/lifecycle/LifecycleKt$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 652
    aget-object p0, v2, p1

    return-object p0

    .line 649
    :cond_2c
    new-instance v4, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v4}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    aput-object v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_21
.end method

.method private static getStatVals(Ljava/util/concurrent/atomic/AtomicReference;)[J
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "[",
            "Ljava/util/concurrent/atomic/AtomicLong;",
            ">;)[J"
        }
    .end annotation

    .line 658
    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/util/concurrent/atomic/AtomicLong;

    .line 659
    array-length v0, p0

    new-array v0, v0, [J

    const/4 v1, 0x0

    .line 660
    :goto_a
    array-length v2, p0

    if-lt v1, v2, :cond_e

    return-object v0

    .line 661
    :cond_e
    aget-object v2, p0, v1

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    aput-wide v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_a
.end method

.method private hash(IJ)I
    .registers 5

    .line 315
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->blockSizeShift:I

    ushr-long/2addr p2, v0

    long-to-int p2, p2

    add-int/2addr p1, p2

    return p1
.end method

.method private lockFor(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J)Ljava/util/concurrent/locks/ReentrantLock;
    .registers 5

    .line 622
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->loadLocks:[Ljava/util/concurrent/locks/ReentrantLock;

    iget p1, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;->hash:I

    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->hash(IJ)I

    move-result p1

    ushr-int/lit8 p1, p1, 0x1

    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->loadLocks:[Ljava/util/concurrent/locks/ReentrantLock;

    array-length p2, p2

    rem-int/2addr p1, p2

    aget-object p1, v0, p1

    return-object p1
.end method

.method private lockForRef(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;)Ljava/util/concurrent/locks/ReentrantLock;
    .registers 4

    .line 626
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->refLocks:[Ljava/util/concurrent/locks/ReentrantLock;

    iget p1, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;->hash:I

    ushr-int/lit8 p1, p1, 0x1

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->refLocks:[Ljava/util/concurrent/locks/ReentrantLock;

    array-length v1, v1

    rem-int/2addr p1, v1

    aget-object p1, v0, p1

    return-object p1
.end method

.method private static newCounters()[Ljava/util/concurrent/atomic/AtomicLong;
    .registers 4

    .line 630
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->values()[Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    move-result-object v0

    array-length v0, v0

    new-array v1, v0, [Ljava/util/concurrent/atomic/AtomicLong;

    const/4 v2, 0x0

    :goto_8
    if-lt v2, v0, :cond_b

    return-object v1

    .line 632
    :cond_b
    new-instance v3, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v3}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_8
.end method

.method public static reconfigure(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;)V
    .registers 2

    .line 80
    new-instance v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;)V

    sput-object v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->cache:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

    return-void
.end method

.method private reserveSpace(JLorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;)V
    .registers 13

    .line 420
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->clockLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 422
    :try_start_5
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->getCurrentSize()[J

    move-result-object v0

    invoke-static {v0}, Ljava/util/stream/LongStream;->of([J)Ljava/util/stream/LongStream;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/LongStream;->sum()J

    move-result-wide v0

    add-long/2addr v0, p1

    .line 423
    iget-wide v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->maxBytes:J

    cmp-long v2, v2, v0

    if-gez v2, :cond_5a

    .line 424
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->clockHand:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;

    .line 425
    iget-object v3, v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;->next:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;

    .line 427
    :cond_1c
    iget-boolean v4, v3, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;->hot:Z

    if-eqz v4, :cond_29

    const/4 v2, 0x0

    .line 430
    iput-boolean v2, v3, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;->hot:Z

    .line 432
    iget-object v2, v3, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;->next:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;

    move-object v8, v3

    move-object v3, v2

    move-object v2, v8

    goto :goto_52

    :cond_29
    if-ne v2, v3, :cond_2c

    goto :goto_58

    .line 440
    :cond_2c
    iget-object v4, v3, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;->next:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;

    .line 441
    iput-object v4, v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;->next:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;

    const/4 v5, 0x0

    .line 442
    iput-object v5, v3, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;->next:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;

    .line 443
    iput-object v5, v3, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;->value:Ljava/lang/Object;

    .line 444
    iget-wide v5, v3, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;->size:J

    sub-long/2addr v0, v5

    .line 445
    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->liveBytes:Ljava/util/concurrent/atomic/AtomicReference;

    iget-object v6, v3, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;->key:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    invoke-static {v5, v6}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->getStat(Ljava/util/concurrent/atomic/AtomicReference;Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;)Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v5

    iget-wide v6, v3, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;->size:J

    neg-long v6, v6

    invoke-virtual {v5, v6, v7}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    .line 446
    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->statEvict:Ljava/util/concurrent/atomic/AtomicReference;

    iget-object v3, v3, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;->key:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    invoke-static {v5, v3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->getStat(Ljava/util/concurrent/atomic/AtomicReference;Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;)Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-object v3, v4

    .line 447
    :goto_52
    iget-wide v4, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->maxBytes:J

    cmp-long v4, v4, v0

    if-ltz v4, :cond_1c

    .line 448
    :goto_58
    iput-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->clockHand:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;

    .line 450
    :cond_5a
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->liveBytes:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {v0, p3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->getStat(Ljava/util/concurrent/atomic/AtomicReference;Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;)Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object p3

    invoke-virtual {p3, p1, p2}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J
    :try_end_63
    .catchall {:try_start_5 .. :try_end_63} :catchall_69

    .line 452
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->clockLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    :catchall_69
    move-exception p1

    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->clockLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 453
    throw p1
.end method

.method private scan(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;",
            "J)TT;"
        }
    .end annotation

    .line 602
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->scanRef(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;

    move-result-object p1

    if-eqz p1, :cond_b

    .line 603
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;->get()Ljava/lang/Object;

    move-result-object p1

    goto :goto_c

    :cond_b
    const/4 p1, 0x0

    :goto_c
    return-object p1
.end method

.method private scanRef(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;",
            "J)",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref<",
            "TT;>;"
        }
    .end annotation

    :goto_0
    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    .line 609
    :cond_4
    iget-object v1, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;->ref:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;

    .line 610
    iget-wide v2, v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;->position:J

    cmp-long v2, v2, p3

    if-nez v2, :cond_1c

    iget-object v2, v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;->key:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    invoke-virtual {v2, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1c

    .line 611
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;->get()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_1b

    move-object v0, v1

    :cond_1b
    return-object v0

    .line 608
    :cond_1c
    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;->next:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;

    goto :goto_0
.end method

.method private slot(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J)I
    .registers 4

    .line 618
    iget p1, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;->hash:I

    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->hash(IJ)I

    move-result p1

    ushr-int/lit8 p1, p1, 0x1

    iget p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->tableSize:I

    rem-int/2addr p1, p2

    return p1
.end method

.method private static tableSize(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;)I
    .registers 8

    .line 323
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;->getBlockSize()I

    move-result v0

    .line 324
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;->getBlockLimit()J

    move-result-wide v1

    if-lez v0, :cond_2b

    int-to-long v3, v0

    cmp-long p0, v1, v3

    if-ltz p0, :cond_1f

    const-wide/16 v5, 0x5

    .line 331
    div-long/2addr v1, v3

    mul-long/2addr v1, v5

    const-wide/16 v3, 0x2

    div-long/2addr v1, v3

    const-wide/32 v3, 0x7fffffff

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int p0, v0

    return p0

    .line 329
    :cond_1f
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->windowSizeMustBeLesserThanLimit:Ljava/lang/String;

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 326
    :cond_2b
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->invalidWindowSize:Ljava/lang/String;

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method contains(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J)Z
    .registers 6

    .line 587
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->table:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->slot(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;

    invoke-direct {p0, v0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->scan(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_14

    const/4 p1, 0x1

    return p1

    :cond_14
    const/4 p1, 0x0

    return p1
.end method

.method get(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J)Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;",
            "J)TT;"
        }
    .end annotation

    .line 592
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->table:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->slot(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;

    invoke-direct {p0, v0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->scan(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J)Ljava/lang/Object;

    move-result-object p2

    if-nez p2, :cond_1c

    .line 594
    iget-object p3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->statMiss:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {p3, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->getStat(Ljava/util/concurrent/atomic/AtomicReference;Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;)Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    goto :goto_25

    .line 596
    :cond_1c
    iget-object p3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->statHit:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {p3, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->getStat(Ljava/util/concurrent/atomic/AtomicReference;Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;)Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    :goto_25
    return-object p2
.end method

.method getBlockSize()I
    .registers 2

    .line 319
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->blockSize:I

    return v0
.end method

.method public getCurrentSize()[J
    .registers 2

    .line 211
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->liveBytes:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->getStatVals(Ljava/util/concurrent/atomic/AtomicReference;)[J

    move-result-object v0

    return-object v0
.end method

.method public getEvictions()[J
    .registers 2

    .line 294
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->statEvict:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->getStatVals(Ljava/util/concurrent/atomic/AtomicReference;)[J

    move-result-object v0

    return-object v0
.end method

.method public getFillPercentage()J
    .registers 5

    .line 220
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->getCurrentSize()[J

    move-result-object v0

    invoke-static {v0}, Ljava/util/stream/LongStream;->of([J)Ljava/util/stream/LongStream;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/LongStream;->sum()J

    move-result-wide v0

    const-wide/16 v2, 0x64

    mul-long/2addr v0, v2

    iget-wide v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->maxBytes:J

    div-long/2addr v0, v2

    return-wide v0
.end method

.method public getHitCount()[J
    .registers 2

    .line 230
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->statHit:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->getStatVals(Ljava/util/concurrent/atomic/AtomicReference;)[J

    move-result-object v0

    return-object v0
.end method

.method public getHitRatio()[J
    .registers 15

    .line 268
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->statHit:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/util/concurrent/atomic/AtomicLong;

    .line 269
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->statMiss:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/util/concurrent/atomic/AtomicLong;

    .line 270
    array-length v2, v0

    array-length v3, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    new-array v3, v2, [J

    const/4 v4, 0x0

    :goto_19
    if-lt v4, v2, :cond_1c

    return-object v3

    .line 272
    :cond_1c
    array-length v5, v0

    const-wide/16 v6, 0x0

    if-lt v4, v5, :cond_24

    .line 273
    aput-wide v6, v3, v4

    goto :goto_43

    .line 274
    :cond_24
    array-length v5, v1

    const-wide/16 v8, 0x64

    if-lt v4, v5, :cond_2c

    .line 275
    aput-wide v8, v3, v4

    goto :goto_43

    .line 277
    :cond_2c
    aget-object v5, v0, v4

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v10

    .line 278
    aget-object v5, v1, v4

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v12

    add-long/2addr v12, v10

    cmp-long v5, v12, v6

    if-nez v5, :cond_3e

    goto :goto_41

    :cond_3e
    mul-long/2addr v10, v8

    .line 280
    div-long v6, v10, v12

    :goto_41
    aput-wide v6, v3, v4

    :goto_43
    add-int/lit8 v4, v4, 0x1

    goto :goto_19
.end method

.method public getMissCount()[J
    .registers 2

    .line 241
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->statMiss:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->getStatVals(Ljava/util/concurrent/atomic/AtomicReference;)[J

    move-result-object v0

    return-object v0
.end method

.method getOrLoad(Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;JLorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$ReadableChannelSupplier;)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;
    .registers 24
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-wide/from16 v2, p2

    move-object/from16 v4, p4

    .line 352
    invoke-virtual/range {p1 .. p3}, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;->alignToBlock(J)J

    move-result-wide v5

    .line 354
    iget-object v8, v0, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;->key:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    .line 355
    invoke-direct {v1, v8, v5, v6}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->slot(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J)I

    move-result v7

    .line 356
    iget-object v9, v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->table:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    invoke-virtual {v9, v7}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;

    .line 357
    invoke-direct {v1, v9, v8, v5, v6}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->scan(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;

    const-wide/16 v11, 0x1

    if-eqz v10, :cond_3b

    .line 358
    invoke-virtual {v10, v8, v2, v3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->contains(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J)Z

    move-result v13

    if-eqz v13, :cond_3b

    .line 359
    iget-object v0, v4, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    iget-wide v2, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->blockCacheHit:J

    add-long/2addr v2, v11

    iput-wide v2, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->blockCacheHit:J

    .line 360
    iget-object v0, v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->statHit:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {v0, v8}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->getStat(Ljava/util/concurrent/atomic/AtomicReference;Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;)Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    return-object v10

    .line 364
    :cond_3b
    iget v10, v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->blockSize:I

    int-to-long v13, v10

    invoke-direct {v1, v13, v14, v8}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->reserveSpace(JLorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;)V

    .line 365
    invoke-direct {v1, v8, v5, v6}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->lockFor(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J)Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v14

    .line 366
    invoke-virtual {v14}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 368
    :try_start_48
    iget-object v10, v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->table:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    invoke-virtual {v10, v7}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;

    if-eq v10, v9, :cond_74

    .line 370
    invoke-direct {v1, v10, v8, v5, v6}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->scan(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;

    if-eqz v9, :cond_74

    .line 372
    iget-object v0, v4, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    iget-wide v2, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->blockCacheHit:J

    add-long/2addr v2, v11

    iput-wide v2, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->blockCacheHit:J

    .line 373
    iget-object v0, v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->statHit:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {v0, v8}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->getStat(Ljava/util/concurrent/atomic/AtomicReference;Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;)Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 374
    iget v0, v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->blockSize:I

    int-to-long v2, v0

    invoke-direct {v1, v2, v3, v8}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->creditSpace(JLorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;)V
    :try_end_70
    .catchall {:try_start_48 .. :try_end_70} :catchall_ee

    .line 407
    invoke-virtual {v14}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object v9

    .line 379
    :cond_74
    :try_start_74
    iget-object v9, v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->statMiss:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {v9, v8}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->getStat(Ljava/util/concurrent/atomic/AtomicReference;Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;)Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v9

    invoke-virtual {v9}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_7d
    .catchall {:try_start_74 .. :try_end_7d} :catchall_ee

    .line 382
    :try_start_7d
    invoke-interface/range {p5 .. p5}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$ReadableChannelSupplier;->get()Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;

    move-result-object v9

    invoke-virtual {v0, v5, v6, v4, v9}, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;->readOneBlock(JLorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;

    move-result-object v15
    :try_end_85
    .catchall {:try_start_7d .. :try_end_85} :catchall_e6

    .line 389
    :try_start_85
    iget-wide v11, v15, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->start:J

    cmp-long v9, v5, v11

    if-eqz v9, :cond_9a

    .line 391
    iget-wide v5, v15, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->start:J

    .line 392
    invoke-direct {v1, v8, v5, v6}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->slot(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J)I

    move-result v7

    .line 393
    iget-object v9, v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->table:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    invoke-virtual {v9, v7}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object v9

    move-object v10, v9

    check-cast v10, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;

    :cond_9a
    move-wide/from16 v16, v5

    move v5, v7

    move-object v6, v10

    move-wide/from16 v9, v16

    .line 396
    new-instance v13, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;

    invoke-virtual {v15}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->size()I

    move-result v7

    int-to-long v11, v7

    move-object v7, v13

    move-object v4, v13

    move-object v13, v15

    invoke-direct/range {v7 .. v13}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;JJLjava/lang/Object;)V

    const/4 v7, 0x1

    .line 397
    iput-boolean v7, v4, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;->hot:Z

    .line 399
    :goto_b0
    new-instance v7, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;

    invoke-static {v6}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->clean(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;

    move-result-object v8

    invoke-direct {v7, v8, v4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;)V

    .line 400
    iget-object v8, v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->table:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    invoke-static {v8, v5, v6, v7}, Lkotlinx/coroutines/debug/internal/ConcurrentWeakMap$Core$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReferenceArray;ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_dd

    .line 405
    iget v5, v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->blockSize:I

    invoke-virtual {v15}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->size()I

    move-result v6

    sub-int/2addr v5, v6

    int-to-long v5, v5

    invoke-direct {v1, v4, v5, v6}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->addToClock(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;J)V
    :try_end_cc
    .catchall {:try_start_85 .. :try_end_cc} :catchall_ee

    .line 407
    invoke-virtual {v14}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 412
    iget-object v4, v0, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;->key:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    invoke-virtual {v15, v4, v2, v3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->contains(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J)Z

    move-result v4

    if-eqz v4, :cond_d8

    return-object v15

    .line 415
    :cond_d8
    invoke-virtual/range {p0 .. p5}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->getOrLoad(Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;JLorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$ReadableChannelSupplier;)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;

    move-result-object v0

    return-object v0

    .line 403
    :cond_dd
    :try_start_dd
    iget-object v6, v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->table:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    invoke-virtual {v6, v5}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;

    goto :goto_b0

    :catchall_e6
    move-exception v0

    .line 386
    iget v2, v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->blockSize:I

    int-to-long v2, v2

    invoke-direct {v1, v2, v3, v8}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->creditSpace(JLorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;)V

    .line 388
    throw v0
    :try_end_ee
    .catchall {:try_start_dd .. :try_end_ee} :catchall_ee

    :catchall_ee
    move-exception v0

    .line 407
    invoke-virtual {v14}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 408
    throw v0
.end method

.method getOrLoadRef(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;JLorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$RefLoader;)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;",
            "J",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$RefLoader<",
            "TT;>;)",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref<",
            "TT;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 501
    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->slot(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J)I

    move-result v0

    .line 502
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->table:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;

    .line 503
    invoke-direct {p0, v1, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->scanRef(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;

    move-result-object v2

    if-eqz v2, :cond_1c

    .line 505
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->statHit:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {p2, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->getStat(Ljava/util/concurrent/atomic/AtomicReference;Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;)Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    return-object v2

    .line 509
    :cond_1c
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->lockForRef(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;)Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v2

    .line 510
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 511
    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 513
    :try_start_27
    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->table:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    invoke-virtual {v5, v0}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;

    if-eq v5, v1, :cond_44

    .line 515
    invoke-direct {p0, v5, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->scanRef(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;

    move-result-object p2

    if-eqz p2, :cond_44

    .line 517
    iget-object p3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->statHit:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {p3, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->getStat(Ljava/util/concurrent/atomic/AtomicReference;Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;)Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_40
    .catchall {:try_start_27 .. :try_end_40} :catchall_8d

    .line 540
    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object p2

    .line 522
    :cond_44
    :try_start_44
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->refLockWaitTime:Ljava/util/function/Consumer;

    if-eqz p2, :cond_54

    .line 524
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sub-long/2addr v6, v3

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    .line 523
    invoke-interface {p2, p3}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 526
    :cond_54
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->statMiss:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {p2, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->getStat(Ljava/util/concurrent/atomic/AtomicReference;Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;)Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 527
    invoke-interface {p4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$RefLoader;->load()Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;

    move-result-object p2

    const/4 p3, 0x1

    .line 528
    iput-boolean p3, p2, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;->hot:Z

    .line 530
    iget-wide p3, p2, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;->size:J

    invoke-direct {p0, p3, p4, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->reserveSpace(JLorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;)V

    .line 532
    :goto_69
    new-instance p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;

    invoke-static {v5}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->clean(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;

    move-result-object p3

    invoke-direct {p1, p3, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;)V

    .line 533
    iget-object p3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->table:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    invoke-static {p3, v0, v5, p1}, Lkotlinx/coroutines/debug/internal/ConcurrentWeakMap$Core$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReferenceArray;ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_83

    const-wide/16 p3, 0x0

    .line 538
    invoke-direct {p0, p2, p3, p4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->addToClock(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;J)V
    :try_end_7f
    .catchall {:try_start_44 .. :try_end_7f} :catchall_8d

    .line 540
    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object p2

    .line 536
    :cond_83
    :try_start_83
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->table:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    move-object v5, p1

    check-cast v5, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;
    :try_end_8c
    .catchall {:try_start_83 .. :try_end_8c} :catchall_8d

    goto :goto_69

    :catchall_8d
    move-exception p1

    .line 540
    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 541
    throw p1
.end method

.method public getTotalRequestCount()[J
    .registers 10

    .line 250
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->statHit:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/util/concurrent/atomic/AtomicLong;

    .line 251
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->statMiss:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/util/concurrent/atomic/AtomicLong;

    .line 252
    array-length v2, v0

    array-length v3, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    new-array v2, v2, [J

    const/4 v3, 0x0

    move v4, v3

    .line 253
    :goto_1a
    array-length v5, v0

    if-lt v4, v5, :cond_2f

    .line 256
    :goto_1d
    array-length v0, v1

    if-lt v3, v0, :cond_21

    return-object v2

    .line 257
    :cond_21
    aget-wide v4, v2, v3

    aget-object v0, v1, v3

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v6

    add-long/2addr v4, v6

    aput-wide v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1d

    .line 254
    :cond_2f
    aget-wide v5, v2, v4

    aget-object v7, v0, v4

    invoke-virtual {v7}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v7

    add-long/2addr v5, v7

    aput-wide v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_1a
.end method

.method public hasBlock0(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;)Z
    .registers 6

    .line 309
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->table:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    const-wide/16 v1, 0x0

    invoke-direct {p0, p1, v1, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->slot(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J)I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;

    .line 310
    invoke-direct {p0, v0, p1, v1, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->scan(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;

    if-eqz v0, :cond_1e

    .line 311
    invoke-virtual {v0, p1, v1, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->contains(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J)Z

    move-result p1

    if-eqz p1, :cond_1e

    const/4 p1, 0x1

    return p1

    :cond_1e
    const/4 p1, 0x0

    return p1
.end method

.method put(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;JJLjava/lang/Object;)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;
    .registers 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;",
            "JJTT;)",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref<",
            "TT;>;"
        }
    .end annotation

    move-object v1, p0

    move-object v0, p1

    move-wide v4, p2

    move-wide/from16 v6, p4

    .line 550
    invoke-direct/range {p0 .. p3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->slot(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J)I

    move-result v9

    .line 551
    iget-object v2, v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->table:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    invoke-virtual {v2, v9}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;

    .line 552
    invoke-direct {p0, v2, p1, v4, v5}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->scanRef(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;

    move-result-object v3

    if-eqz v3, :cond_18

    return-object v3

    .line 557
    :cond_18
    invoke-direct {p0, v6, v7, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->reserveSpace(JLorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;)V

    .line 558
    invoke-direct/range {p0 .. p3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->lockFor(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J)Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v10

    .line 559
    invoke-virtual {v10}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 561
    :try_start_22
    iget-object v3, v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->table:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    invoke-virtual {v3, v9}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    move-object v11, v3

    check-cast v11, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;

    if-eq v11, v2, :cond_3a

    .line 563
    invoke-direct {p0, v11, p1, v4, v5}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->scanRef(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;

    move-result-object v2

    if-eqz v2, :cond_3a

    .line 565
    invoke-direct {p0, v6, v7, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->creditSpace(JLorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;)V
    :try_end_36
    .catchall {:try_start_22 .. :try_end_36} :catchall_6d

    .line 581
    invoke-virtual {v10}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object v2

    .line 570
    :cond_3a
    :try_start_3a
    new-instance v12, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;

    move-object v2, v12

    move-object v3, p1

    move-wide v4, p2

    move-wide/from16 v6, p4

    move-object/from16 v8, p6

    invoke-direct/range {v2 .. v8}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;JJLjava/lang/Object;)V

    const/4 v0, 0x1

    .line 571
    iput-boolean v0, v12, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;->hot:Z

    .line 573
    :goto_49
    new-instance v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;

    invoke-static {v11}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->clean(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;

    move-result-object v2

    invoke-direct {v0, v2, v12}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;)V

    .line 574
    iget-object v2, v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->table:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    invoke-static {v2, v9, v11, v0}, Lkotlinx/coroutines/debug/internal/ConcurrentWeakMap$Core$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReferenceArray;ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_63

    const-wide/16 v2, 0x0

    .line 579
    invoke-direct {p0, v12, v2, v3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->addToClock(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;J)V
    :try_end_5f
    .catchall {:try_start_3a .. :try_end_5f} :catchall_6d

    .line 581
    invoke-virtual {v10}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object v12

    .line 577
    :cond_63
    :try_start_63
    iget-object v0, v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->table:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    invoke-virtual {v0, v9}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;
    :try_end_6c
    .catchall {:try_start_63 .. :try_end_6c} :catchall_6d

    goto :goto_49

    :catchall_6d
    move-exception v0

    .line 581
    invoke-virtual {v10}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 582
    throw v0
.end method

.method put(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;)V
    .registers 9

    .line 482
    iget-object v1, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->stream:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    iget-wide v2, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->start:J

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->size()I

    move-result v0

    int-to-long v4, v0

    move-object v0, p0

    move-object v6, p1

    invoke-virtual/range {v0 .. v6}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->put(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;JJLjava/lang/Object;)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;

    return-void
.end method

.method putRef(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;JLjava/lang/Object;)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;",
            "JTT;)",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref<",
            "TT;>;"
        }
    .end annotation

    const-wide/16 v2, 0x0

    move-object v0, p0

    move-object v1, p1

    move-wide v4, p2

    move-object v6, p4

    .line 546
    invoke-virtual/range {v0 .. v6}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->put(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;JJLjava/lang/Object;)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;

    move-result-object p1

    return-object p1
.end method

.method shouldCopyThroughCache(J)Z
    .registers 5

    .line 202
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->maxStreamThroughCache:J

    cmp-long p1, p1, v0

    if-gtz p1, :cond_8

    const/4 p1, 0x1

    return p1

    :cond_8
    const/4 p1, 0x0

    return p1
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.DfsBlockCache.HashEntry (org.eclipse.jgit.internal.storage.dfs.DfsBlockCache$HashEntry)
.class final Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;
.super Ljava/lang/Object;
.source "DfsBlockCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "HashEntry"
.end annotation


# instance fields
.field final next:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;

.field final ref:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;)V
    .registers 3

    .line 683
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 684
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;->next:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;

    .line 685
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$HashEntry;->ref:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.DfsBlockCache.ReadableChannelSupplier (org.eclipse.jgit.internal.storage.dfs.DfsBlockCache$ReadableChannelSupplier)
.class interface abstract Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$ReadableChannelSupplier;
.super Ljava/lang/Object;
.source "DfsBlockCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "ReadableChannelSupplier"
.end annotation

.annotation runtime Ljava/lang/FunctionalInterface;
.end annotation


# virtual methods
.method public abstract get()Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.DfsBlockCache.Ref (org.eclipse.jgit.internal.storage.dfs.DfsBlockCache$Ref)
.class final Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;
.super Ljava/lang/Object;
.source "DfsBlockCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Ref"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field volatile hot:Z

.field final key:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

.field next:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;

.field final position:J

.field final size:J

.field volatile value:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;JJLjava/lang/Object;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;",
            "JJTT;)V"
        }
    .end annotation

    .line 697
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 698
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;->key:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    .line 699
    iput-wide p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;->position:J

    .line 700
    iput-wide p4, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;->size:J

    .line 701
    iput-object p6, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;->value:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method get()Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 705
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;->value:Ljava/lang/Object;

    if-eqz v0, :cond_7

    const/4 v1, 0x1

    .line 707
    iput-boolean v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;->hot:Z

    :cond_7
    return-object v0
.end method

.method has()Z
    .registers 2

    .line 713
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;->value:Ljava/lang/Object;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.DfsBlockCache.RefLoader (org.eclipse.jgit.internal.storage.dfs.DfsBlockCache$RefLoader)
.class interface abstract Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$RefLoader;
.super Ljava/lang/Object;
.source "DfsBlockCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "RefLoader"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation

.annotation runtime Ljava/lang/FunctionalInterface;
.end annotation


# virtual methods
.method public abstract load()Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref<",
            "TT;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
