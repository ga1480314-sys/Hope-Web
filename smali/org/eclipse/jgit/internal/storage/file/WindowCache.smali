###### Class org.eclipse.jgit.internal.storage.file.WindowCache (org.eclipse.jgit.internal.storage.file.WindowCache)
.class public Lorg/eclipse/jgit/internal/storage/file/WindowCache;
.super Ljava/lang/Object;
.source "WindowCache.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/file/WindowCache$CleanupQueue;,
        Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;,
        Lorg/eclipse/jgit/internal/storage/file/WindowCache$Lock;,
        Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;,
        Lorg/eclipse/jgit/internal/storage/file/WindowCache$SoftCleanupQueue;,
        Lorg/eclipse/jgit/internal/storage/file/WindowCache$SoftRef;,
        Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorder;,
        Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;,
        Lorg/eclipse/jgit/internal/storage/file/WindowCache$StrongCleanupQueue;,
        Lorg/eclipse/jgit/internal/storage/file/WindowCache$StrongRef;
    }
.end annotation


# static fields
.field private static volatile cache:Lorg/eclipse/jgit/internal/storage/file/WindowCache;

.field private static final rng:Ljava/util/Random;

.field private static volatile streamFileThreshold:I


# instance fields
.field private final clock:Ljava/util/concurrent/atomic/AtomicLong;

.field private final evictBatch:I

.field private final evictLock:Ljava/util/concurrent/locks/ReentrantLock;

.field private final locks:[Lorg/eclipse/jgit/internal/storage/file/WindowCache$Lock;

.field private final maxBytes:J

.field private final maxFiles:I

.field private final mbean:Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;

.field private final mmap:Z

.field private final publishMBean:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final queue:Lorg/eclipse/jgit/internal/storage/file/WindowCache$CleanupQueue;

.field private final statsRecorder:Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorder;

.field private final table:Ljava/util/concurrent/atomic/AtomicReferenceArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReferenceArray<",
            "Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;",
            ">;"
        }
    .end annotation
.end field

.field private final tableSize:I

.field private useStrongRefs:Z

.field private final windowSize:I

.field private final windowSizeShift:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 336
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->rng:Ljava/util/Random;

    .line 343
    new-instance v0, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;

    invoke-direct {v0}, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;-><init>()V

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->reconfigure(Lorg/eclipse/jgit/storage/file/WindowCacheConfig;)V

    return-void
.end method

.method private constructor <init>(Lorg/eclipse/jgit/storage/file/WindowCacheConfig;)V
    .registers 9

    .line 440
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 436
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->publishMBean:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 441
    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->tableSize(Lorg/eclipse/jgit/storage/file/WindowCacheConfig;)I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->tableSize:I

    .line 442
    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->lockCount(Lorg/eclipse/jgit/storage/file/WindowCacheConfig;)I

    move-result v1

    const/4 v2, 0x1

    if-lt v0, v2, :cond_d3

    if-lt v1, v2, :cond_c7

    .line 448
    new-instance v3, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v4, 0x1

    invoke-direct {v3, v4, v5}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    iput-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->clock:Ljava/util/concurrent/atomic/AtomicLong;

    .line 449
    new-instance v3, Ljava/util/concurrent/atomic/AtomicReferenceArray;

    invoke-direct {v3, v0}, Ljava/util/concurrent/atomic/AtomicReferenceArray;-><init>(I)V

    iput-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->table:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    .line 450
    new-array v0, v1, [Lorg/eclipse/jgit/internal/storage/file/WindowCache$Lock;

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->locks:[Lorg/eclipse/jgit/internal/storage/file/WindowCache$Lock;

    const/4 v0, 0x0

    .line 451
    :goto_2e
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->locks:[Lorg/eclipse/jgit/internal/storage/file/WindowCache$Lock;

    array-length v3, v1

    if-lt v0, v3, :cond_bb

    .line 453
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->evictLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 455
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->tableSize:I

    int-to-double v3, v0

    const-wide v5, 0x3fb999999999999aL    # 0.1

    mul-double/2addr v3, v5

    double-to-int v1, v3

    const/16 v3, 0x40

    if-ge v3, v1, :cond_4a

    :goto_48
    move v1, v3

    goto :goto_4e

    :cond_4a
    const/4 v3, 0x4

    if-ge v1, v3, :cond_4e

    goto :goto_48

    :cond_4e
    :goto_4e
    if-ge v0, v1, :cond_51

    goto :goto_52

    :cond_51
    move v0, v1

    .line 462
    :goto_52
    iput v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->evictBatch:I

    .line 464
    invoke-virtual {p1}, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->getPackedGitOpenFiles()I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->maxFiles:I

    .line 465
    invoke-virtual {p1}, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->getPackedGitLimit()J

    move-result-wide v3

    iput-wide v3, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->maxBytes:J

    .line 466
    invoke-virtual {p1}, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->isPackedGitMMAP()Z

    move-result v1

    iput-boolean v1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->mmap:Z

    .line 467
    invoke-virtual {p1}, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->getPackedGitWindowSize()I

    move-result v1

    invoke-static {v1}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->bits(I)I

    move-result v1

    iput v1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->windowSizeShift:I

    shl-int v1, v2, v1

    .line 468
    iput v1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->windowSize:I

    .line 469
    invoke-virtual {p1}, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->isPackedGitUseStrongRefs()Z

    move-result v5

    iput-boolean v5, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->useStrongRefs:Z

    if-eqz v5, :cond_82

    .line 470
    new-instance v5, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StrongCleanupQueue;

    invoke-direct {v5, p0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StrongCleanupQueue;-><init>(Lorg/eclipse/jgit/internal/storage/file/WindowCache;)V

    goto :goto_87

    .line 471
    :cond_82
    new-instance v5, Lorg/eclipse/jgit/internal/storage/file/WindowCache$SoftCleanupQueue;

    invoke-direct {v5, p0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$SoftCleanupQueue;-><init>(Lorg/eclipse/jgit/internal/storage/file/WindowCache;)V

    .line 470
    :goto_87
    iput-object v5, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->queue:Lorg/eclipse/jgit/internal/storage/file/WindowCache$CleanupQueue;

    .line 473
    new-instance v5, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;

    invoke-direct {v5}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;-><init>()V

    iput-object v5, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->mbean:Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;

    .line 474
    iput-object v5, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->statsRecorder:Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorder;

    .line 475
    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->publishMBean:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->getExposeStatsViaJmx()Z

    move-result p1

    invoke-virtual {v5, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    if-lt v0, v2, :cond_af

    int-to-long v0, v1

    cmp-long p1, v3, v0

    if-ltz p1, :cond_a3

    return-void

    .line 480
    :cond_a3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->windowSizeMustBeLesserThanLimit:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 478
    :cond_af
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->openFilesMustBeAtLeast1:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 452
    :cond_bb
    new-instance v3, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Lock;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Lock;-><init>(Lorg/eclipse/jgit/internal/storage/file/WindowCache$Lock;)V

    aput-object v3, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_2e

    .line 446
    :cond_c7
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->lockCountMustBeGreaterOrEqual1:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 444
    :cond_d3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->tSizeMustBeGreaterOrEqual1:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic access$0(Lorg/eclipse/jgit/internal/storage/file/WindowCache;Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;)V
    .registers 2

    .line 535
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->clear(Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;)V

    return-void
.end method

.method static synthetic access$1(Lorg/eclipse/jgit/internal/storage/file/WindowCache;Lorg/eclipse/jgit/internal/storage/file/Pack;J)I
    .registers 4

    .line 735
    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->slot(Lorg/eclipse/jgit/internal/storage/file/Pack;J)I

    move-result p0

    return p0
.end method

.method static synthetic access$2(Lorg/eclipse/jgit/internal/storage/file/WindowCache;)Ljava/util/concurrent/atomic/AtomicReferenceArray;
    .registers 1

    .line 411
    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->table:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    return-object p0
.end method

.method static synthetic access$3(Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;)Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;
    .registers 1

    .line 743
    invoke-static {p0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->clean(Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;)Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;

    move-result-object p0

    return-object p0
.end method

.method private static final bits(I)I
    .registers 3

    const/16 v0, 0x1000

    if-lt p0, v0, :cond_1c

    .line 331
    invoke-static {p0}, Ljava/lang/Integer;->bitCount(I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_10

    .line 333
    invoke-static {p0}, Ljava/lang/Integer;->numberOfTrailingZeros(I)I

    move-result p0

    return p0

    .line 332
    :cond_10
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->windowSizeMustBePowerOf2:Ljava/lang/String;

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 330
    :cond_1c
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->invalidWindowSize:Ljava/lang/String;

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static clean(Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;)Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;
    .registers 3

    :goto_0
    if-eqz p0, :cond_f

    .line 744
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;->dead:Z

    if-nez v0, :cond_7

    goto :goto_f

    .line 745
    :cond_7
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;->ref:Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;

    invoke-interface {v0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;->kill()Z

    .line 746
    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;->next:Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;

    goto :goto_0

    :cond_f
    :goto_f
    if-nez p0, :cond_13

    const/4 p0, 0x0

    return-object p0

    .line 750
    :cond_13
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;->next:Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->clean(Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;)Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;

    move-result-object v0

    .line 751
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;->next:Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;

    if-ne v0, v1, :cond_1e

    goto :goto_26

    :cond_1e
    new-instance v1, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;

    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;->ref:Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;

    invoke-direct {v1, v0, p0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;-><init>(Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;)V

    move-object p0, v1

    :goto_26
    return-object p0
.end method

.method private clear(Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef<",
            "Lorg/eclipse/jgit/internal/storage/file/ByteWindow;",
            ">;)V"
        }
    .end annotation

    .line 536
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->statsRecorder:Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorder;

    invoke-interface {p1}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;->getPack()Lorg/eclipse/jgit/internal/storage/file/Pack;

    move-result-object v1

    invoke-interface {p1}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;->getSize()I

    move-result v2

    neg-int v2, v2

    invoke-interface {v0, v1, v2}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorder;->recordOpenBytes(Lorg/eclipse/jgit/internal/storage/file/Pack;I)V

    .line 537
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->statsRecorder:Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorder;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorder;->recordEvictions(I)V

    .line 538
    invoke-interface {p1}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;->getPack()Lorg/eclipse/jgit/internal/storage/file/Pack;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->close(Lorg/eclipse/jgit/internal/storage/file/Pack;)V

    return-void
.end method

.method private close(Lorg/eclipse/jgit/internal/storage/file/Pack;)V
    .registers 3

    .line 542
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/Pack;->endWindowCache()Z

    move-result p1

    if-eqz p1, :cond_c

    .line 543
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->statsRecorder:Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorder;

    const/4 v0, -0x1

    invoke-interface {p1, v0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorder;->recordOpenFiles(I)V

    :cond_c
    return-void
.end method

.method private createRef(Lorg/eclipse/jgit/internal/storage/file/Pack;JLorg/eclipse/jgit/internal/storage/file/ByteWindow;)Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;
    .registers 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/internal/storage/file/Pack;",
            "J",
            "Lorg/eclipse/jgit/internal/storage/file/ByteWindow;",
            ")",
            "Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef<",
            "Lorg/eclipse/jgit/internal/storage/file/ByteWindow;",
            ">;"
        }
    .end annotation

    move-object v0, p0

    .line 528
    iget-boolean v1, v0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->useStrongRefs:Z

    if-eqz v1, :cond_13

    .line 529
    new-instance v1, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StrongRef;

    iget-object v7, v0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->queue:Lorg/eclipse/jgit/internal/storage/file/WindowCache$CleanupQueue;

    move-object v2, v1

    move-object v3, p1

    move-wide/from16 v4, p2

    move-object/from16 v6, p4

    invoke-direct/range {v2 .. v7}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StrongRef;-><init>(Lorg/eclipse/jgit/internal/storage/file/Pack;JLorg/eclipse/jgit/internal/storage/file/ByteWindow;Lorg/eclipse/jgit/internal/storage/file/WindowCache$CleanupQueue;)V

    goto :goto_23

    .line 530
    :cond_13
    new-instance v1, Lorg/eclipse/jgit/internal/storage/file/WindowCache$SoftRef;

    iget-object v2, v0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->queue:Lorg/eclipse/jgit/internal/storage/file/WindowCache$CleanupQueue;

    move-object v13, v2

    check-cast v13, Lorg/eclipse/jgit/internal/storage/file/WindowCache$SoftCleanupQueue;

    move-object v8, v1

    move-object v9, p1

    move-wide/from16 v10, p2

    move-object/from16 v12, p4

    invoke-direct/range {v8 .. v13}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$SoftRef;-><init>(Lorg/eclipse/jgit/internal/storage/file/Pack;JLorg/eclipse/jgit/internal/storage/file/ByteWindow;Lorg/eclipse/jgit/internal/storage/file/WindowCache$SoftCleanupQueue;)V

    .line 531
    :goto_23
    iget-object v2, v0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->statsRecorder:Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorder;

    invoke-interface {v1}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;->getPack()Lorg/eclipse/jgit/internal/storage/file/Pack;

    move-result-object v3

    invoke-interface {v1}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;->getSize()I

    move-result v4

    invoke-interface {v2, v3, v4}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorder;->recordOpenBytes(Lorg/eclipse/jgit/internal/storage/file/Pack;I)V

    return-object v1
.end method

.method private evict()V
    .registers 11

    .line 655
    :cond_0
    :goto_0
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->isFull()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 656
    :cond_7
    sget-object v0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->rng:Ljava/util/Random;

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->tableSize:I

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    .line 659
    iget v1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->evictBatch:I

    add-int/lit8 v1, v1, -0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    move v4, v2

    :goto_16
    if-gez v1, :cond_32

    if-eqz v3, :cond_0

    .line 673
    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;->kill()V

    .line 674
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->gc()V

    .line 675
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->table:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    invoke-virtual {v0, v4}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;

    .line 676
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->table:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->clean(Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;)Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;

    move-result-object v2

    invoke-static {v1, v4, v0, v2}, Lkotlinx/coroutines/debug/internal/ConcurrentWeakMap$Core$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReferenceArray;ILjava/lang/Object;Ljava/lang/Object;)Z

    goto :goto_0

    .line 660
    :cond_32
    iget v5, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->tableSize:I

    if-gt v5, v0, :cond_37

    move v0, v2

    .line 662
    :cond_37
    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->table:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    invoke-virtual {v5, v0}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;

    :goto_3f
    if-nez v5, :cond_46

    add-int/lit8 v1, v1, -0x1

    add-int/lit8 v0, v0, 0x1

    goto :goto_16

    .line 663
    :cond_46
    iget-boolean v6, v5, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;->dead:Z

    if-eqz v6, :cond_4b

    goto :goto_5f

    :cond_4b
    if-eqz v3, :cond_5d

    .line 665
    iget-object v6, v5, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;->ref:Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;

    invoke-interface {v6}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;->getLastAccess()J

    move-result-wide v6

    iget-object v8, v3, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;->ref:Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;

    .line 666
    invoke-interface {v8}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;->getLastAccess()J

    move-result-wide v8

    cmp-long v6, v6, v8

    if-gez v6, :cond_5f

    :cond_5d
    move v4, v0

    move-object v3, v5

    .line 662
    :cond_5f
    :goto_5f
    iget-object v5, v5, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;->next:Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;

    goto :goto_3f
.end method

.method private gc()V
    .registers 2

    .line 732
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->queue:Lorg/eclipse/jgit/internal/storage/file/WindowCache$CleanupQueue;

    invoke-interface {v0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$CleanupQueue;->gc()V

    return-void
.end method

.method static final get(Lorg/eclipse/jgit/internal/storage/file/Pack;J)Lorg/eclipse/jgit/internal/storage/file/ByteWindow;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 384
    sget-object v0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->cache:Lorg/eclipse/jgit/internal/storage/file/WindowCache;

    .line 385
    invoke-direct {v0, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->toStart(J)J

    move-result-wide p1

    invoke-direct {v0, p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->getOrLoad(Lorg/eclipse/jgit/internal/storage/file/Pack;J)Lorg/eclipse/jgit/internal/storage/file/ByteWindow;

    move-result-object p0

    .line 386
    sget-object p1, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->cache:Lorg/eclipse/jgit/internal/storage/file/WindowCache;

    invoke-direct {p1}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->publishMBeanIfNeeded()Lorg/eclipse/jgit/internal/storage/file/WindowCache;

    move-result-object p1

    if-eq v0, p1, :cond_15

    .line 392
    invoke-direct {v0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->removeAll()V

    :cond_15
    return-object p0
.end method

.method public static getInstance()Lorg/eclipse/jgit/internal/storage/file/WindowCache;
    .registers 1

    .line 379
    sget-object v0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->cache:Lorg/eclipse/jgit/internal/storage/file/WindowCache;

    invoke-direct {v0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->publishMBeanIfNeeded()Lorg/eclipse/jgit/internal/storage/file/WindowCache;

    move-result-object v0

    return-object v0
.end method

.method private getOrLoad(Lorg/eclipse/jgit/internal/storage/file/Pack;J)Lorg/eclipse/jgit/internal/storage/file/ByteWindow;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 584
    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->slot(Lorg/eclipse/jgit/internal/storage/file/Pack;J)I

    move-result v0

    .line 585
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->table:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;

    .line 586
    invoke-direct {p0, v1, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->scan(Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;Lorg/eclipse/jgit/internal/storage/file/Pack;J)Lorg/eclipse/jgit/internal/storage/file/ByteWindow;

    move-result-object v2

    const/4 v3, 0x1

    if-eqz v2, :cond_19

    .line 588
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->statsRecorder:Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorder;

    invoke-interface {p1, v3}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorder;->recordHits(I)V

    return-object v2

    .line 592
    :cond_19
    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->lock(Lorg/eclipse/jgit/internal/storage/file/Pack;J)Lorg/eclipse/jgit/internal/storage/file/WindowCache$Lock;

    move-result-object v2

    monitor-enter v2

    .line 593
    :try_start_1e
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->table:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    invoke-virtual {v4, v0}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;

    if-eq v4, v1, :cond_35

    .line 595
    invoke-direct {p0, v4, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->scan(Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;Lorg/eclipse/jgit/internal/storage/file/Pack;J)Lorg/eclipse/jgit/internal/storage/file/ByteWindow;

    move-result-object v1

    if-eqz v1, :cond_35

    .line 597
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->statsRecorder:Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorder;

    invoke-interface {p1, v3}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorder;->recordHits(I)V

    .line 598
    monitor-exit v2

    return-object v1

    .line 602
    :cond_35
    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->load(Lorg/eclipse/jgit/internal/storage/file/Pack;J)Lorg/eclipse/jgit/internal/storage/file/ByteWindow;

    move-result-object v1

    .line 603
    invoke-direct {p0, p1, p2, p3, v1}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->createRef(Lorg/eclipse/jgit/internal/storage/file/Pack;JLorg/eclipse/jgit/internal/storage/file/ByteWindow;)Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;

    move-result-object p1

    .line 604
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->hit(Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;)V

    .line 606
    :goto_40
    new-instance p2, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;

    invoke-static {v4}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->clean(Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;)Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;

    move-result-object p3

    invoke-direct {p2, p3, p1}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;-><init>(Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;)V

    .line 607
    iget-object p3, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->table:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    invoke-static {p3, v0, v4, p2}, Lkotlinx/coroutines/debug/internal/ConcurrentWeakMap$Core$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReferenceArray;ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_6e

    .line 592
    monitor-exit v2
    :try_end_52
    .catchall {:try_start_1e .. :try_end_52} :catchall_78

    .line 613
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->evictLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->tryLock()Z

    move-result p1

    if-eqz p1, :cond_6d

    .line 615
    :try_start_5a
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->gc()V

    .line 616
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->evict()V
    :try_end_60
    .catchall {:try_start_5a .. :try_end_60} :catchall_66

    .line 618
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->evictLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    goto :goto_6d

    :catchall_66
    move-exception p1

    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->evictLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 619
    throw p1

    :cond_6d
    :goto_6d
    return-object v1

    .line 609
    :cond_6e
    :try_start_6e
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->table:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    invoke-virtual {p2, v0}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object p2

    move-object v4, p2

    check-cast v4, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;

    goto :goto_40

    :catchall_78
    move-exception p1

    .line 592
    monitor-exit v2
    :try_end_7a
    .catchall {:try_start_6e .. :try_end_7a} :catchall_78

    throw p1
.end method

.method static getStreamFileThreshold()I
    .registers 1

    .line 372
    sget v0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->streamFileThreshold:I

    return v0
.end method

.method private hash(IJ)I
    .registers 5

    .line 505
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->windowSizeShift:I

    ushr-long/2addr p2, v0

    long-to-int p2, p2

    add-int/2addr p1, p2

    return p1
.end method

.method private hit(Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;)V
    .registers 7

    .line 649
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->clock:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    .line 650
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->clock:Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v3, 0x1

    add-long/2addr v3, v0

    invoke-virtual {v2, v0, v1, v3, v4}, Ljava/util/concurrent/atomic/AtomicLong;->compareAndSet(JJ)Z

    .line 651
    invoke-interface {p1, v0, v1}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;->setLastAccess(J)V

    return-void
.end method

.method private isFull()Z
    .registers 5

    .line 548
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->maxFiles:I

    int-to-long v0, v0

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->mbean:Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;->getOpenFileCount()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-ltz v0, :cond_1b

    .line 549
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->maxBytes:J

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->mbean:Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;->getOpenByteCount()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-ltz v0, :cond_1b

    const/4 v0, 0x0

    return v0

    :cond_1b
    const/4 v0, 0x1

    return v0
.end method

.method private load(Lorg/eclipse/jgit/internal/storage/file/Pack;J)Lorg/eclipse/jgit/internal/storage/file/ByteWindow;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 509
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    .line 510
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/Pack;->beginWindowCache()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_10

    .line 511
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->statsRecorder:Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorder;

    invoke-interface {v2, v3}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorder;->recordOpenFiles(I)V

    .line 513
    :cond_10
    :try_start_10
    iget-boolean v2, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->mmap:Z

    if-eqz v2, :cond_20

    .line 514
    iget v2, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->windowSize:I

    invoke-virtual {p1, p2, p3, v2}, Lorg/eclipse/jgit/internal/storage/file/Pack;->mmap(JI)Lorg/eclipse/jgit/internal/storage/file/ByteWindow;

    move-result-object p1
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_1a} :catch_3c
    .catch Ljava/lang/RuntimeException; {:try_start_10 .. :try_end_1a} :catch_3a
    .catch Ljava/lang/Error; {:try_start_10 .. :try_end_1a} :catch_38
    .catchall {:try_start_10 .. :try_end_1a} :catchall_36

    .line 523
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->statsRecorder:Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorder;

    invoke-interface {p2, v3}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorder;->recordMisses(I)V

    return-object p1

    .line 515
    :cond_20
    :try_start_20
    iget v2, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->windowSize:I

    invoke-virtual {p1, p2, p3, v2}, Lorg/eclipse/jgit/internal/storage/file/Pack;->read(JI)Lorg/eclipse/jgit/internal/storage/file/ByteArrayWindow;

    move-result-object p2

    .line 516
    iget-object p3, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->statsRecorder:Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorder;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    sub-long/2addr v4, v0

    invoke-interface {p3, v4, v5}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorder;->recordLoadSuccess(J)V
    :try_end_30
    .catch Ljava/io/IOException; {:try_start_20 .. :try_end_30} :catch_3c
    .catch Ljava/lang/RuntimeException; {:try_start_20 .. :try_end_30} :catch_3a
    .catch Ljava/lang/Error; {:try_start_20 .. :try_end_30} :catch_38
    .catchall {:try_start_20 .. :try_end_30} :catchall_36

    .line 523
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->statsRecorder:Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorder;

    invoke-interface {p1, v3}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorder;->recordMisses(I)V

    return-object p2

    :catchall_36
    move-exception p1

    goto :goto_4b

    :catch_38
    move-exception p2

    goto :goto_3d

    :catch_3a
    move-exception p2

    goto :goto_3d

    :catch_3c
    move-exception p2

    .line 519
    :goto_3d
    :try_start_3d
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->close(Lorg/eclipse/jgit/internal/storage/file/Pack;)V

    .line 520
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->statsRecorder:Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorder;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    sub-long/2addr v4, v0

    invoke-interface {p1, v4, v5}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorder;->recordLoadFailure(J)V

    .line 521
    throw p2
    :try_end_4b
    .catchall {:try_start_3d .. :try_end_4b} :catchall_36

    .line 523
    :goto_4b
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->statsRecorder:Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorder;

    invoke-interface {p2, v3}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorder;->recordMisses(I)V

    .line 524
    throw p1
.end method

.method private lock(Lorg/eclipse/jgit/internal/storage/file/Pack;J)Lorg/eclipse/jgit/internal/storage/file/WindowCache$Lock;
    .registers 5

    .line 740
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->locks:[Lorg/eclipse/jgit/internal/storage/file/WindowCache$Lock;

    iget p1, p1, Lorg/eclipse/jgit/internal/storage/file/Pack;->hash:I

    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->hash(IJ)I

    move-result p1

    ushr-int/lit8 p1, p1, 0x1

    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->locks:[Lorg/eclipse/jgit/internal/storage/file/WindowCache$Lock;

    array-length p2, p2

    rem-int/2addr p1, p2

    aget-object p1, v0, p1

    return-object p1
.end method

.method private static lockCount(Lorg/eclipse/jgit/storage/file/WindowCacheConfig;)I
    .registers 2

    .line 567
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->getPackedGitOpenFiles()I

    move-result p0

    const/16 v0, 0x20

    invoke-static {p0, v0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private publishMBeanIfNeeded()Lorg/eclipse/jgit/internal/storage/file/WindowCache;
    .registers 3

    .line 484
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->publishMBean:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 485
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->mbean:Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;

    const-string v1, "block_cache"

    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/Monitoring;->registerMBean(Ljava/lang/Object;Ljava/lang/String;)Ljavax/management/ObjectInstance;

    :cond_10
    return-object p0
.end method

.method static final purge(Lorg/eclipse/jgit/internal/storage/file/Pack;)V
    .registers 2

    .line 398
    sget-object v0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->cache:Lorg/eclipse/jgit/internal/storage/file/WindowCache;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->removeAll(Lorg/eclipse/jgit/internal/storage/file/Pack;)V

    return-void
.end method

.method public static reconfigure(Lorg/eclipse/jgit/storage/file/WindowCacheConfig;)V
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 362
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;-><init>(Lorg/eclipse/jgit/storage/file/WindowCacheConfig;)V

    .line 363
    sget-object v1, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->cache:Lorg/eclipse/jgit/internal/storage/file/WindowCache;

    if-eqz v1, :cond_c

    .line 365
    invoke-direct {v1}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->removeAll()V

    .line 366
    :cond_c
    sput-object v0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->cache:Lorg/eclipse/jgit/internal/storage/file/WindowCache;

    .line 367
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->getStreamFileThreshold()I

    move-result v0

    sput v0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->streamFileThreshold:I

    .line 368
    invoke-static {p0}, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;->reconfigure(Lorg/eclipse/jgit/storage/file/WindowCacheConfig;)V

    return-void
.end method

.method private removeAll()V
    .registers 5

    const/4 v0, 0x0

    .line 692
    :goto_1
    iget v1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->tableSize:I

    if-lt v0, v1, :cond_9

    .line 700
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->gc()V

    return-void

    .line 695
    :cond_9
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->table:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;

    move-object v2, v1

    :goto_12
    if-nez v2, :cond_20

    .line 698
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->table:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    const/4 v3, 0x0

    invoke-static {v2, v0, v1, v3}, Lkotlinx/coroutines/debug/internal/ConcurrentWeakMap$Core$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReferenceArray;ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 697
    :cond_20
    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;->kill()V

    .line 696
    iget-object v2, v2, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;->next:Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;

    goto :goto_12
.end method

.method private removeAll(Lorg/eclipse/jgit/internal/storage/file/Pack;)V
    .registers 9

    const/4 v0, 0x0

    move v1, v0

    .line 715
    :goto_2
    iget v2, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->tableSize:I

    if-lt v1, v2, :cond_a

    .line 728
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->gc()V

    return-void

    .line 716
    :cond_a
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->table:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    invoke-virtual {v2, v1}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;

    move v4, v0

    move-object v3, v2

    :goto_14
    if-nez v3, :cond_24

    if-eqz v4, :cond_21

    .line 726
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->table:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    invoke-static {v2}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->clean(Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;)Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;

    move-result-object v4

    invoke-static {v3, v1, v2, v4}, Lkotlinx/coroutines/debug/internal/ConcurrentWeakMap$Core$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReferenceArray;ILjava/lang/Object;Ljava/lang/Object;)Z

    :cond_21
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 719
    :cond_24
    iget-object v5, v3, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;->ref:Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;

    invoke-interface {v5}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;->getPack()Lorg/eclipse/jgit/internal/storage/file/Pack;

    move-result-object v5

    const/4 v6, 0x1

    if-ne v5, p1, :cond_32

    .line 720
    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;->kill()V

    :goto_30
    move v4, v6

    goto :goto_37

    .line 722
    :cond_32
    iget-boolean v5, v3, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;->dead:Z

    if-eqz v5, :cond_37

    goto :goto_30

    .line 718
    :cond_37
    :goto_37
    iget-object v3, v3, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;->next:Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;

    goto :goto_14
.end method

.method private scan(Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;Lorg/eclipse/jgit/internal/storage/file/Pack;J)Lorg/eclipse/jgit/internal/storage/file/ByteWindow;
    .registers 8

    :goto_0
    if-nez p1, :cond_3

    goto :goto_22

    .line 627
    :cond_3
    iget-object v0, p1, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;->ref:Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;

    .line 628
    invoke-interface {v0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;->getPack()Lorg/eclipse/jgit/internal/storage/file/Pack;

    move-result-object v1

    if-ne v1, p2, :cond_24

    invoke-interface {v0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;->getPosition()J

    move-result-wide v1

    cmp-long v1, v1, p3

    if-nez v1, :cond_24

    .line 629
    invoke-interface {v0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/eclipse/jgit/internal/storage/file/ByteWindow;

    if-eqz p2, :cond_1f

    .line 631
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->hit(Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;)V

    return-object p2

    .line 634
    :cond_1f
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;->kill()V

    :goto_22
    const/4 p1, 0x0

    return-object p1

    .line 626
    :cond_24
    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;->next:Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;

    goto :goto_0
.end method

.method private slot(Lorg/eclipse/jgit/internal/storage/file/Pack;J)I
    .registers 4

    .line 736
    iget p1, p1, Lorg/eclipse/jgit/internal/storage/file/Pack;->hash:I

    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->hash(IJ)I

    move-result p1

    ushr-int/lit8 p1, p1, 0x1

    iget p2, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->tableSize:I

    rem-int/2addr p1, p2

    return p1
.end method

.method private static tableSize(Lorg/eclipse/jgit/storage/file/WindowCacheConfig;)I
    .registers 8

    .line 557
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->getPackedGitWindowSize()I

    move-result v0

    .line 558
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->getPackedGitLimit()J

    move-result-wide v1

    if-lez v0, :cond_2b

    int-to-long v3, v0

    cmp-long p0, v1, v3

    if-ltz p0, :cond_1f

    const-wide/16 v5, 0x5

    .line 563
    div-long/2addr v1, v3

    mul-long/2addr v1, v5

    const-wide/16 v3, 0x2

    div-long/2addr v1, v3

    const-wide/32 v3, 0x77359400

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int p0, v0

    return p0

    .line 562
    :cond_1f
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->windowSizeMustBeLesserThanLimit:Ljava/lang/String;

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 560
    :cond_2b
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->invalidWindowSize:Ljava/lang/String;

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private toStart(J)J
    .registers 4

    .line 553
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->windowSizeShift:I

    ushr-long/2addr p1, v0

    shl-long/2addr p1, v0

    return-wide p1
.end method


# virtual methods
.method public getStats()Lorg/eclipse/jgit/storage/file/WindowCacheStats;
    .registers 2

    .line 494
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->statsRecorder:Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorder;

    invoke-interface {v0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorder;->getStats()Lorg/eclipse/jgit/storage/file/WindowCacheStats;

    move-result-object v0

    return-object v0
.end method

.method public resetStats()V
    .registers 2

    .line 501
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->mbean:Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;->resetCounters()V

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.file.WindowCache.CleanupQueue (org.eclipse.jgit.internal.storage.file.WindowCache$CleanupQueue)
.class interface abstract Lorg/eclipse/jgit/internal/storage/file/WindowCache$CleanupQueue;
.super Ljava/lang/Object;
.source "WindowCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/WindowCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x60a
    name = "CleanupQueue"
.end annotation


# virtual methods
.method public abstract enqueue(Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef<",
            "Lorg/eclipse/jgit/internal/storage/file/ByteWindow;",
            ">;)Z"
        }
    .end annotation
.end method

.method public abstract gc()V
.end method

###### Class org.eclipse.jgit.internal.storage.file.WindowCache.Entry (org.eclipse.jgit.internal.storage.file.WindowCache$Entry)
.class Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;
.super Ljava/lang/Object;
.source "WindowCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/WindowCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Entry"
.end annotation


# instance fields
.field volatile dead:Z

.field final next:Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;

.field final ref:Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef<",
            "Lorg/eclipse/jgit/internal/storage/file/ByteWindow;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;",
            "Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef<",
            "Lorg/eclipse/jgit/internal/storage/file/ByteWindow;",
            ">;)V"
        }
    .end annotation

    .line 770
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 771
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;->next:Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;

    .line 772
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;->ref:Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;

    return-void
.end method


# virtual methods
.method final kill()V
    .registers 2

    const/4 v0, 0x1

    .line 776
    iput-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;->dead:Z

    .line 777
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;->ref:Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;

    invoke-interface {v0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;->kill()Z

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.file.WindowCache.Lock (org.eclipse.jgit.internal.storage.file.WindowCache$Lock)
.class final Lorg/eclipse/jgit/internal/storage/file/WindowCache$Lock;
.super Ljava/lang/Object;
.source "WindowCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/WindowCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Lock"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 1045
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/internal/storage/file/WindowCache$Lock;)V
    .registers 2

    .line 1045
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Lock;-><init>()V

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.file.WindowCache.PageRef (org.eclipse.jgit.internal.storage.file.WindowCache$PageRef)
.class interface abstract Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;
.super Ljava/lang/Object;
.source "WindowCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/WindowCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x60a
    name = "PageRef"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# virtual methods
.method public abstract get()Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation
.end method

.method public abstract getLastAccess()J
.end method

.method public abstract getPack()Lorg/eclipse/jgit/internal/storage/file/Pack;
.end method

.method public abstract getPosition()J
.end method

.method public abstract getSize()I
.end method

.method public abstract isStrongRef()Z
.end method

.method public abstract kill()Z
.end method

.method public abstract setLastAccess(J)V
.end method

###### Class org.eclipse.jgit.internal.storage.file.WindowCache.SoftCleanupQueue (org.eclipse.jgit.internal.storage.file.WindowCache$SoftCleanupQueue)
.class Lorg/eclipse/jgit/internal/storage/file/WindowCache$SoftCleanupQueue;
.super Ljava/lang/ref/ReferenceQueue;
.source "WindowCache.java"

# interfaces
.implements Lorg/eclipse/jgit/internal/storage/file/WindowCache$CleanupQueue;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/WindowCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SoftCleanupQueue"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/ref/ReferenceQueue<",
        "Lorg/eclipse/jgit/internal/storage/file/ByteWindow;",
        ">;",
        "Lorg/eclipse/jgit/internal/storage/file/WindowCache$CleanupQueue;"
    }
.end annotation


# instance fields
.field private final wc:Lorg/eclipse/jgit/internal/storage/file/WindowCache;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/WindowCache;)V
    .registers 2

    .line 979
    invoke-direct {p0}, Ljava/lang/ref/ReferenceQueue;-><init>()V

    .line 980
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$SoftCleanupQueue;->wc:Lorg/eclipse/jgit/internal/storage/file/WindowCache;

    return-void
.end method


# virtual methods
.method public enqueue(Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;)Z
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef<",
            "Lorg/eclipse/jgit/internal/storage/file/ByteWindow;",
            ">;)Z"
        }
    .end annotation

    const/4 p1, 0x0

    return p1
.end method

.method public gc()V
    .registers 6

    .line 993
    :goto_0
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$SoftCleanupQueue;->poll()Ljava/lang/ref/Reference;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$SoftRef;

    if-nez v0, :cond_9

    return-void

    .line 994
    :cond_9
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$SoftCleanupQueue;->wc:Lorg/eclipse/jgit/internal/storage/file/WindowCache;

    invoke-static {v1, v0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->access$0(Lorg/eclipse/jgit/internal/storage/file/WindowCache;Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;)V

    .line 996
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$SoftCleanupQueue;->wc:Lorg/eclipse/jgit/internal/storage/file/WindowCache;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$SoftRef;->getPack()Lorg/eclipse/jgit/internal/storage/file/Pack;

    move-result-object v2

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$SoftRef;->getPosition()J

    move-result-wide v3

    invoke-static {v1, v2, v3, v4}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->access$1(Lorg/eclipse/jgit/internal/storage/file/WindowCache;Lorg/eclipse/jgit/internal/storage/file/Pack;J)I

    move-result v1

    .line 997
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$SoftCleanupQueue;->wc:Lorg/eclipse/jgit/internal/storage/file/WindowCache;

    invoke-static {v2}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->access$2(Lorg/eclipse/jgit/internal/storage/file/WindowCache;)Ljava/util/concurrent/atomic/AtomicReferenceArray;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;

    move-object v3, v2

    :goto_29
    if-nez v3, :cond_2c

    goto :goto_0

    .line 999
    :cond_2c
    iget-object v4, v3, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;->ref:Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;

    if-ne v4, v0, :cond_41

    const/4 v0, 0x1

    .line 1000
    iput-boolean v0, v3, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;->dead:Z

    .line 1001
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$SoftCleanupQueue;->wc:Lorg/eclipse/jgit/internal/storage/file/WindowCache;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->access$2(Lorg/eclipse/jgit/internal/storage/file/WindowCache;)Ljava/util/concurrent/atomic/AtomicReferenceArray;

    move-result-object v0

    invoke-static {v2}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->access$3(Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;)Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;

    move-result-object v3

    invoke-static {v0, v1, v2, v3}, Lkotlinx/coroutines/debug/internal/ConcurrentWeakMap$Core$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReferenceArray;ILjava/lang/Object;Ljava/lang/Object;)Z

    goto :goto_0

    .line 998
    :cond_41
    iget-object v3, v3, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;->next:Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;

    goto :goto_29
.end method

###### Class org.eclipse.jgit.internal.storage.file.WindowCache.SoftRef (org.eclipse.jgit.internal.storage.file.WindowCache$SoftRef)
.class Lorg/eclipse/jgit/internal/storage/file/WindowCache$SoftRef;
.super Ljava/lang/ref/SoftReference;
.source "WindowCache.java"

# interfaces
.implements Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/WindowCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SoftRef"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/ref/SoftReference<",
        "Lorg/eclipse/jgit/internal/storage/file/ByteWindow;",
        ">;",
        "Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef<",
        "Lorg/eclipse/jgit/internal/storage/file/ByteWindow;",
        ">;"
    }
.end annotation


# instance fields
.field private lastAccess:J

.field private final pack:Lorg/eclipse/jgit/internal/storage/file/Pack;

.field private final position:J

.field private final size:I


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/internal/storage/file/Pack;JLorg/eclipse/jgit/internal/storage/file/ByteWindow;Lorg/eclipse/jgit/internal/storage/file/WindowCache$SoftCleanupQueue;)V
    .registers 6

    .line 860
    invoke-direct {p0, p4, p5}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;Ljava/lang/ref/ReferenceQueue;)V

    .line 861
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$SoftRef;->pack:Lorg/eclipse/jgit/internal/storage/file/Pack;

    .line 862
    iput-wide p2, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$SoftRef;->position:J

    .line 863
    invoke-virtual {p4}, Lorg/eclipse/jgit/internal/storage/file/ByteWindow;->size()I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$SoftRef;->size:I

    return-void
.end method


# virtual methods
.method public getLastAccess()J
    .registers 3

    .line 883
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$SoftRef;->lastAccess:J

    return-wide v0
.end method

.method public getPack()Lorg/eclipse/jgit/internal/storage/file/Pack;
    .registers 2

    .line 868
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$SoftRef;->pack:Lorg/eclipse/jgit/internal/storage/file/Pack;

    return-object v0
.end method

.method public getPosition()J
    .registers 3

    .line 873
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$SoftRef;->position:J

    return-wide v0
.end method

.method public getSize()I
    .registers 2

    .line 878
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$SoftRef;->size:I

    return v0
.end method

.method public isStrongRef()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public kill()Z
    .registers 2

    .line 893
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$SoftRef;->enqueue()Z

    move-result v0

    return v0
.end method

.method public setLastAccess(J)V
    .registers 3

    .line 888
    iput-wide p1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$SoftRef;->lastAccess:J

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.file.WindowCache.StatsRecorder (org.eclipse.jgit.internal.storage.file.WindowCache$StatsRecorder)
.class interface abstract Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorder;
.super Ljava/lang/Object;
.source "WindowCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/WindowCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "StatsRecorder"
.end annotation


# virtual methods
.method public abstract getStats()Lorg/eclipse/jgit/storage/file/WindowCacheStats;
.end method

.method public abstract recordEvictions(I)V
.end method

.method public abstract recordHits(I)V
.end method

.method public abstract recordLoadFailure(J)V
.end method

.method public abstract recordLoadSuccess(J)V
.end method

.method public abstract recordMisses(I)V
.end method

.method public abstract recordOpenBytes(Lorg/eclipse/jgit/internal/storage/file/Pack;I)V
.end method

.method public abstract recordOpenFiles(I)V
.end method

###### Class org.eclipse.jgit.internal.storage.file.WindowCache.StatsRecorderImpl (org.eclipse.jgit.internal.storage.file.WindowCache$StatsRecorderImpl)
.class Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;
.super Ljava/lang/Object;
.source "WindowCache.java"

# interfaces
.implements Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorder;
.implements Lorg/eclipse/jgit/storage/file/WindowCacheStats;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/WindowCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "StatsRecorderImpl"
.end annotation


# instance fields
.field private final evictionCount:Ljava/util/concurrent/atomic/LongAdder;

.field private final hitCount:Ljava/util/concurrent/atomic/LongAdder;

.field private final loadFailureCount:Ljava/util/concurrent/atomic/LongAdder;

.field private final loadSuccessCount:Ljava/util/concurrent/atomic/LongAdder;

.field private final missCount:Ljava/util/concurrent/atomic/LongAdder;

.field private final openByteCount:Ljava/util/concurrent/atomic/LongAdder;

.field private final openByteCountPerRepository:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/concurrent/atomic/LongAdder;",
            ">;"
        }
    .end annotation
.end field

.field private final openFileCount:Ljava/util/concurrent/atomic/LongAdder;

.field private final totalLoadTime:Ljava/util/concurrent/atomic/LongAdder;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 200
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 201
    new-instance v0, Ljava/util/concurrent/atomic/LongAdder;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/LongAdder;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;->hitCount:Ljava/util/concurrent/atomic/LongAdder;

    .line 202
    new-instance v0, Ljava/util/concurrent/atomic/LongAdder;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/LongAdder;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;->missCount:Ljava/util/concurrent/atomic/LongAdder;

    .line 203
    new-instance v0, Ljava/util/concurrent/atomic/LongAdder;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/LongAdder;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;->loadSuccessCount:Ljava/util/concurrent/atomic/LongAdder;

    .line 204
    new-instance v0, Ljava/util/concurrent/atomic/LongAdder;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/LongAdder;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;->loadFailureCount:Ljava/util/concurrent/atomic/LongAdder;

    .line 205
    new-instance v0, Ljava/util/concurrent/atomic/LongAdder;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/LongAdder;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;->totalLoadTime:Ljava/util/concurrent/atomic/LongAdder;

    .line 206
    new-instance v0, Ljava/util/concurrent/atomic/LongAdder;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/LongAdder;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;->evictionCount:Ljava/util/concurrent/atomic/LongAdder;

    .line 207
    new-instance v0, Ljava/util/concurrent/atomic/LongAdder;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/LongAdder;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;->openFileCount:Ljava/util/concurrent/atomic/LongAdder;

    .line 208
    new-instance v0, Ljava/util/concurrent/atomic/LongAdder;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/LongAdder;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;->openByteCount:Ljava/util/concurrent/atomic/LongAdder;

    .line 209
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;->openByteCountPerRepository:Ljava/util/Map;

    return-void
.end method

.method static synthetic lambda$0(Ljava/lang/String;)Ljava/util/concurrent/atomic/LongAdder;
    .registers 1

    .line 249
    new-instance p0, Ljava/util/concurrent/atomic/LongAdder;

    invoke-direct {p0}, Ljava/util/concurrent/atomic/LongAdder;-><init>()V

    return-object p0
.end method

.method static synthetic lambda$1(Ljava/lang/String;Ljava/util/concurrent/atomic/LongAdder;)Ljava/util/concurrent/atomic/LongAdder;
    .registers 6

    .line 253
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/LongAdder;->longValue()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-nez p0, :cond_b

    const/4 p1, 0x0

    :cond_b
    return-object p1
.end method

.method static synthetic lambda$3(Ljava/util/Map$Entry;)Ljava/lang/Long;
    .registers 3

    .line 323
    invoke-interface {p0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/concurrent/atomic/LongAdder;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/LongAdder;->sum()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$4(Ljava/lang/Long;Ljava/lang/Long;)Ljava/lang/Long;
    .registers 2

    return-object p1
.end method

.method private static repositoryId(Lorg/eclipse/jgit/internal/storage/file/Pack;)Ljava/lang/String;
    .registers 1

    .line 259
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/Pack;->getPackFile()Lorg/eclipse/jgit/internal/storage/file/PackFile;

    move-result-object p0

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getParentFile()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    .line 260
    invoke-virtual {p0}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getEvictionCount()J
    .registers 3

    .line 290
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;->evictionCount:Ljava/util/concurrent/atomic/LongAdder;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/LongAdder;->sum()J

    move-result-wide v0

    return-wide v0
.end method

.method public getHitCount()J
    .registers 3

    .line 270
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;->hitCount:Ljava/util/concurrent/atomic/LongAdder;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/LongAdder;->sum()J

    move-result-wide v0

    return-wide v0
.end method

.method public getLoadFailureCount()J
    .registers 3

    .line 285
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;->loadFailureCount:Ljava/util/concurrent/atomic/LongAdder;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/LongAdder;->sum()J

    move-result-wide v0

    return-wide v0
.end method

.method public getLoadSuccessCount()J
    .registers 3

    .line 280
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;->loadSuccessCount:Ljava/util/concurrent/atomic/LongAdder;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/LongAdder;->sum()J

    move-result-wide v0

    return-wide v0
.end method

.method public getMissCount()J
    .registers 3

    .line 275
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;->missCount:Ljava/util/concurrent/atomic/LongAdder;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/LongAdder;->sum()J

    move-result-wide v0

    return-wide v0
.end method

.method public getOpenByteCount()J
    .registers 3

    .line 305
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;->openByteCount:Ljava/util/concurrent/atomic/LongAdder;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/LongAdder;->sum()J

    move-result-wide v0

    return-wide v0
.end method

.method public getOpenByteCountPerRepository()Ljava/util/Map;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 321
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;->openByteCountPerRepository:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    .line 322
    new-instance v1, Lorg/apache/commons/lang3/ClassUtils$$ExternalSyntheticLambda7;

    invoke-direct {v1}, Lorg/apache/commons/lang3/ClassUtils$$ExternalSyntheticLambda7;-><init>()V

    .line 323
    new-instance v2, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl$$ExternalSyntheticLambda0;-><init>()V

    .line 324
    new-instance v3, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl$$ExternalSyntheticLambda1;

    invoke-direct {v3}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl$$ExternalSyntheticLambda1;-><init>()V

    .line 322
    invoke-static {v1, v2, v3}, Ljava/util/stream/Collectors;->toMap(Ljava/util/function/Function;Ljava/util/function/Function;Ljava/util/function/BinaryOperator;)Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    .line 320
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public getOpenFileCount()J
    .registers 3

    .line 300
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;->openFileCount:Ljava/util/concurrent/atomic/LongAdder;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/LongAdder;->sum()J

    move-result-wide v0

    return-wide v0
.end method

.method public getStats()Lorg/eclipse/jgit/storage/file/WindowCacheStats;
    .registers 1

    return-object p0
.end method

.method public getTotalLoadTime()J
    .registers 3

    .line 295
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;->totalLoadTime:Ljava/util/concurrent/atomic/LongAdder;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/LongAdder;->sum()J

    move-result-wide v0

    return-wide v0
.end method

.method public recordEvictions(I)V
    .registers 5

    .line 236
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;->evictionCount:Ljava/util/concurrent/atomic/LongAdder;

    int-to-long v1, p1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/LongAdder;->add(J)V

    return-void
.end method

.method public recordHits(I)V
    .registers 5

    .line 214
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;->hitCount:Ljava/util/concurrent/atomic/LongAdder;

    int-to-long v1, p1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/LongAdder;->add(J)V

    return-void
.end method

.method public recordLoadFailure(J)V
    .registers 4

    .line 230
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;->loadFailureCount:Ljava/util/concurrent/atomic/LongAdder;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/LongAdder;->increment()V

    .line 231
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;->totalLoadTime:Ljava/util/concurrent/atomic/LongAdder;

    invoke-virtual {v0, p1, p2}, Ljava/util/concurrent/atomic/LongAdder;->add(J)V

    return-void
.end method

.method public recordLoadSuccess(J)V
    .registers 4

    .line 224
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;->loadSuccessCount:Ljava/util/concurrent/atomic/LongAdder;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/LongAdder;->increment()V

    .line 225
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;->totalLoadTime:Ljava/util/concurrent/atomic/LongAdder;

    invoke-virtual {v0, p1, p2}, Ljava/util/concurrent/atomic/LongAdder;->add(J)V

    return-void
.end method

.method public recordMisses(I)V
    .registers 5

    .line 219
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;->missCount:Ljava/util/concurrent/atomic/LongAdder;

    int-to-long v1, p1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/LongAdder;->add(J)V

    return-void
.end method

.method public recordOpenBytes(Lorg/eclipse/jgit/internal/storage/file/Pack;I)V
    .registers 7

    .line 246
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;->openByteCount:Ljava/util/concurrent/atomic/LongAdder;

    int-to-long v1, p2

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/LongAdder;->add(J)V

    .line 247
    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;->repositoryId(Lorg/eclipse/jgit/internal/storage/file/Pack;)Ljava/lang/String;

    move-result-object p1

    .line 248
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;->openByteCountPerRepository:Ljava/util/Map;

    .line 249
    new-instance v3, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl$$ExternalSyntheticLambda2;

    invoke-direct {v3}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl$$ExternalSyntheticLambda2;-><init>()V

    invoke-interface {v0, p1, v3}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/atomic/LongAdder;

    .line 250
    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/LongAdder;->add(J)V

    if-gez p2, :cond_26

    .line 252
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;->openByteCountPerRepository:Ljava/util/Map;

    .line 253
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl$$ExternalSyntheticLambda3;-><init>()V

    .line 252
    invoke-interface {p2, p1, v0}, Ljava/util/Map;->computeIfPresent(Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;

    :cond_26
    return-void
.end method

.method public recordOpenFiles(I)V
    .registers 5

    .line 241
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;->openFileCount:Ljava/util/concurrent/atomic/LongAdder;

    int-to-long v1, p1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/LongAdder;->add(J)V

    return-void
.end method

.method public resetCounters()V
    .registers 2

    .line 310
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;->hitCount:Ljava/util/concurrent/atomic/LongAdder;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/LongAdder;->reset()V

    .line 311
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;->missCount:Ljava/util/concurrent/atomic/LongAdder;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/LongAdder;->reset()V

    .line 312
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;->loadSuccessCount:Ljava/util/concurrent/atomic/LongAdder;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/LongAdder;->reset()V

    .line 313
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;->loadFailureCount:Ljava/util/concurrent/atomic/LongAdder;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/LongAdder;->reset()V

    .line 314
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;->totalLoadTime:Ljava/util/concurrent/atomic/LongAdder;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/LongAdder;->reset()V

    .line 315
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;->evictionCount:Ljava/util/concurrent/atomic/LongAdder;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/LongAdder;->reset()V

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.file.WindowCache$StatsRecorderImpl$$ExternalSyntheticLambda0 (org.eclipse.jgit.internal.storage.file.WindowCache$StatsRecorderImpl$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Ljava/util/Map$Entry;

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;->lambda$3(Ljava/util/Map$Entry;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.internal.storage.file.WindowCache$StatsRecorderImpl$$ExternalSyntheticLambda1 (org.eclipse.jgit.internal.storage.file.WindowCache$StatsRecorderImpl$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BinaryOperator;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Ljava/lang/Long;

    check-cast p2, Ljava/lang/Long;

    invoke-static {p1, p2}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;->lambda$4(Ljava/lang/Long;Ljava/lang/Long;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.internal.storage.file.WindowCache$StatsRecorderImpl$$ExternalSyntheticLambda2 (org.eclipse.jgit.internal.storage.file.WindowCache$StatsRecorderImpl$$ExternalSyntheticLambda2)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;->lambda$0(Ljava/lang/String;)Ljava/util/concurrent/atomic/LongAdder;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.internal.storage.file.WindowCache$StatsRecorderImpl$$ExternalSyntheticLambda3 (org.eclipse.jgit.internal.storage.file.WindowCache$StatsRecorderImpl$$ExternalSyntheticLambda3)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiFunction;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Ljava/lang/String;

    check-cast p2, Ljava/util/concurrent/atomic/LongAdder;

    invoke-static {p1, p2}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StatsRecorderImpl;->lambda$1(Ljava/lang/String;Ljava/util/concurrent/atomic/LongAdder;)Ljava/util/concurrent/atomic/LongAdder;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.internal.storage.file.WindowCache.StrongCleanupQueue (org.eclipse.jgit.internal.storage.file.WindowCache$StrongCleanupQueue)
.class Lorg/eclipse/jgit/internal/storage/file/WindowCache$StrongCleanupQueue;
.super Ljava/lang/Object;
.source "WindowCache.java"

# interfaces
.implements Lorg/eclipse/jgit/internal/storage/file/WindowCache$CleanupQueue;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/WindowCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "StrongCleanupQueue"
.end annotation


# instance fields
.field private final queue:Ljava/util/concurrent/ConcurrentLinkedQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentLinkedQueue<",
            "Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef<",
            "Lorg/eclipse/jgit/internal/storage/file/ByteWindow;",
            ">;>;"
        }
    .end annotation
.end field

.field private final wc:Lorg/eclipse/jgit/internal/storage/file/WindowCache;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/WindowCache;)V
    .registers 3

    .line 1014
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1012
    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StrongCleanupQueue;->queue:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 1015
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StrongCleanupQueue;->wc:Lorg/eclipse/jgit/internal/storage/file/WindowCache;

    return-void
.end method


# virtual methods
.method public enqueue(Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef<",
            "Lorg/eclipse/jgit/internal/storage/file/ByteWindow;",
            ">;)Z"
        }
    .end annotation

    .line 1020
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StrongCleanupQueue;->queue:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 p1, 0x0

    return p1

    .line 1023
    :cond_a
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StrongCleanupQueue;->queue:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public gc()V
    .registers 6

    .line 1029
    :goto_0
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StrongCleanupQueue;->queue:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;

    if-nez v0, :cond_b

    return-void

    .line 1030
    :cond_b
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StrongCleanupQueue;->wc:Lorg/eclipse/jgit/internal/storage/file/WindowCache;

    invoke-static {v1, v0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->access$0(Lorg/eclipse/jgit/internal/storage/file/WindowCache;Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;)V

    .line 1032
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StrongCleanupQueue;->wc:Lorg/eclipse/jgit/internal/storage/file/WindowCache;

    invoke-interface {v0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;->getPack()Lorg/eclipse/jgit/internal/storage/file/Pack;

    move-result-object v2

    invoke-interface {v0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;->getPosition()J

    move-result-wide v3

    invoke-static {v1, v2, v3, v4}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->access$1(Lorg/eclipse/jgit/internal/storage/file/WindowCache;Lorg/eclipse/jgit/internal/storage/file/Pack;J)I

    move-result v1

    .line 1033
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StrongCleanupQueue;->wc:Lorg/eclipse/jgit/internal/storage/file/WindowCache;

    invoke-static {v2}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->access$2(Lorg/eclipse/jgit/internal/storage/file/WindowCache;)Ljava/util/concurrent/atomic/AtomicReferenceArray;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;

    move-object v3, v2

    :goto_2b
    if-nez v3, :cond_2e

    goto :goto_0

    .line 1035
    :cond_2e
    iget-object v4, v3, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;->ref:Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;

    if-ne v4, v0, :cond_43

    const/4 v0, 0x1

    .line 1036
    iput-boolean v0, v3, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;->dead:Z

    .line 1037
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StrongCleanupQueue;->wc:Lorg/eclipse/jgit/internal/storage/file/WindowCache;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->access$2(Lorg/eclipse/jgit/internal/storage/file/WindowCache;)Ljava/util/concurrent/atomic/AtomicReferenceArray;

    move-result-object v0

    invoke-static {v2}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->access$3(Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;)Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;

    move-result-object v3

    invoke-static {v0, v1, v2, v3}, Lkotlinx/coroutines/debug/internal/ConcurrentWeakMap$Core$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReferenceArray;ILjava/lang/Object;Ljava/lang/Object;)Z

    goto :goto_0

    .line 1034
    :cond_43
    iget-object v3, v3, Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;->next:Lorg/eclipse/jgit/internal/storage/file/WindowCache$Entry;

    goto :goto_2b
.end method

###### Class org.eclipse.jgit.internal.storage.file.WindowCache.StrongRef (org.eclipse.jgit.internal.storage.file.WindowCache$StrongRef)
.class Lorg/eclipse/jgit/internal/storage/file/WindowCache$StrongRef;
.super Ljava/lang/Object;
.source "WindowCache.java"

# interfaces
.implements Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/WindowCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "StrongRef"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef<",
        "Lorg/eclipse/jgit/internal/storage/file/ByteWindow;",
        ">;"
    }
.end annotation


# instance fields
.field private lastAccess:J

.field private final pack:Lorg/eclipse/jgit/internal/storage/file/Pack;

.field private final position:J

.field private queue:Lorg/eclipse/jgit/internal/storage/file/WindowCache$CleanupQueue;

.field private referent:Lorg/eclipse/jgit/internal/storage/file/ByteWindow;

.field private final size:I


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/internal/storage/file/Pack;JLorg/eclipse/jgit/internal/storage/file/ByteWindow;Lorg/eclipse/jgit/internal/storage/file/WindowCache$CleanupQueue;)V
    .registers 6

    .line 916
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 918
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StrongRef;->pack:Lorg/eclipse/jgit/internal/storage/file/Pack;

    .line 919
    iput-wide p2, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StrongRef;->position:J

    .line 920
    iput-object p4, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StrongRef;->referent:Lorg/eclipse/jgit/internal/storage/file/ByteWindow;

    .line 921
    invoke-virtual {p4}, Lorg/eclipse/jgit/internal/storage/file/ByteWindow;->size()I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StrongRef;->size:I

    .line 922
    iput-object p5, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StrongRef;->queue:Lorg/eclipse/jgit/internal/storage/file/WindowCache$CleanupQueue;

    return-void
.end method


# virtual methods
.method public bridge synthetic get()Ljava/lang/Object;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StrongRef;->get()Lorg/eclipse/jgit/internal/storage/file/ByteWindow;

    move-result-object v0

    return-object v0
.end method

.method public get()Lorg/eclipse/jgit/internal/storage/file/ByteWindow;
    .registers 2

    .line 952
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StrongRef;->referent:Lorg/eclipse/jgit/internal/storage/file/ByteWindow;

    return-object v0
.end method

.method public getLastAccess()J
    .registers 3

    .line 942
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StrongRef;->lastAccess:J

    return-wide v0
.end method

.method public getPack()Lorg/eclipse/jgit/internal/storage/file/Pack;
    .registers 2

    .line 927
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StrongRef;->pack:Lorg/eclipse/jgit/internal/storage/file/Pack;

    return-object v0
.end method

.method public getPosition()J
    .registers 3

    .line 932
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StrongRef;->position:J

    return-wide v0
.end method

.method public getSize()I
    .registers 2

    .line 937
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StrongRef;->size:I

    return v0
.end method

.method public isStrongRef()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public kill()Z
    .registers 2

    .line 957
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StrongRef;->referent:Lorg/eclipse/jgit/internal/storage/file/ByteWindow;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return v0

    :cond_6
    const/4 v0, 0x0

    .line 960
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StrongRef;->referent:Lorg/eclipse/jgit/internal/storage/file/ByteWindow;

    .line 961
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StrongRef;->queue:Lorg/eclipse/jgit/internal/storage/file/WindowCache$CleanupQueue;

    invoke-interface {v0, p0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache$CleanupQueue;->enqueue(Lorg/eclipse/jgit/internal/storage/file/WindowCache$PageRef;)Z

    move-result v0

    return v0
.end method

.method public setLastAccess(J)V
    .registers 3

    .line 947
    iput-wide p1, p0, Lorg/eclipse/jgit/internal/storage/file/WindowCache$StrongRef;->lastAccess:J

    return-void
.end method
