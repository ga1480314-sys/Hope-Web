###### Class org.eclipse.jgit.internal.storage.file.FileReftableStack (org.eclipse.jgit.internal.storage.file.FileReftableStack)
.class public Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;
.super Ljava/lang/Object;
.source "FileReftableStack.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$CompactionStats;,
        Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;,
        Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$StackEntry;,
        Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Writer;
    }
.end annotation


# static fields
.field private static OVERHEAD:J = 0x5bL


# instance fields
.field private final configSupplier:Ljava/util/function/Supplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Supplier<",
            "Lorg/eclipse/jgit/lib/Config;",
            ">;"
        }
    .end annotation
.end field

.field private lastNextUpdateIndex:J

.field private mergedReftable:Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;

.field private final onChange:Ljava/lang/Runnable;

.field private final random:Ljava/security/SecureRandom;

.field private final reftableDir:Ljava/io/File;

.field private stack:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$StackEntry;",
            ">;"
        }
    .end annotation
.end field

.field private final stackPath:Ljava/io/File;

.field private final stats:Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$CompactionStats;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Ljava/io/File;Ljava/io/File;Ljava/lang/Runnable;Ljava/util/function/Supplier;)V
    .registers 6
    .param p3    # Ljava/lang/Runnable;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/io/File;",
            "Ljava/lang/Runnable;",
            "Ljava/util/function/Supplier<",
            "Lorg/eclipse/jgit/lib/Config;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->random:Ljava/security/SecureRandom;

    .line 117
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->stackPath:Ljava/io/File;

    .line 118
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->reftableDir:Ljava/io/File;

    .line 119
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->stack:Ljava/util/List;

    .line 120
    iput-object p4, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->configSupplier:Ljava/util/function/Supplier;

    .line 121
    iput-object p3, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->onChange:Ljava/lang/Runnable;

    const-wide/16 p1, 0x0

    .line 124
    iput-wide p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->lastNextUpdateIndex:J

    .line 125
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->reload()V

    .line 127
    new-instance p1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$CompactionStats;

    invoke-direct {p1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$CompactionStats;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->stats:Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$CompactionStats;

    return-void
.end method

.method private autoCompact()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 684
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->tableSizes()[J

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->autoCompactCandidate([J)Ljava/util/Optional;

    move-result-object v0

    .line 685
    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v1

    if-eqz v1, :cond_2e

    .line 686
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;

    iget v1, v1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;->start:I

    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;

    iget v0, v0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;->end:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v1, v0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->compactRange(II)Z

    move-result v0

    if-nez v0, :cond_2e

    .line 687
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->stats:Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$CompactionStats;

    iget v1, v0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$CompactionStats;->failed:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$CompactionStats;->failed:I

    :cond_2e
    return-void
.end method

.method private static autoCompactCandidate([J)Ljava/util/Optional;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([J)",
            "Ljava/util/Optional<",
            "Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;",
            ">;"
        }
    .end annotation

    .line 643
    array-length v0, p0

    if-nez v0, :cond_8

    .line 644
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object p0

    return-object p0

    .line 653
    :cond_8
    invoke-static {p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->segmentSizes([J)Ljava/util/List;

    move-result-object v0

    .line 654
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 655
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 656
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2e

    .line 657
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object p0

    return-object p0

    .line 660
    :cond_2e
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    .line 661
    new-instance v1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v1}, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->min(Ljava/util/Comparator;)Ljava/util/Optional;

    move-result-object v0

    .line 663
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;

    .line 664
    :goto_45
    iget v1, v0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;->start:I

    if-gtz v1, :cond_4a

    goto :goto_5c

    .line 665
    :cond_4a
    iget v1, v0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;->start:I

    add-int/lit8 v1, v1, -0x1

    .line 666
    aget-wide v2, p0, v1

    .line 667
    iget-wide v4, v0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;->bytes:J

    invoke-static {v4, v5}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->log(J)I

    move-result v4

    invoke-static {v2, v3}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->log(J)I

    move-result v5

    if-ge v4, v5, :cond_61

    .line 674
    :goto_5c
    invoke-static {v0}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    return-object p0

    .line 670
    :cond_61
    iput v1, v0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;->start:I

    .line 671
    iget-wide v4, v0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;->bytes:J

    add-long/2addr v4, v2

    iput-wide v4, v0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;->bytes:J

    goto :goto_45
.end method

.method private compactLocked(II)Ljava/io/File;
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    int-to-long v0, p1

    int-to-long v2, p2

    .line 415
    invoke-direct {p0, v0, v1, v2, v3}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->filename(JJ)Ljava/lang/String;

    move-result-object v0

    .line 417
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, "_"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 418
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->stackPath:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    const-string v2, ".ref"

    .line 417
    invoke-static {v0, v2, v1}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    .line 419
    :try_start_26
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2b
    .catchall {:try_start_26 .. :try_end_2b} :catchall_b1

    .line 420
    :try_start_2b
    new-instance v3, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;

    invoke-direct {v3, v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;-><init>(Ljava/io/OutputStream;)V

    .line 421
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->reftableConfig()Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->setConfig(Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;

    move-result-object v3

    const/4 v4, 0x1

    if-lez p1, :cond_3d

    move v5, v4

    goto :goto_3e

    :cond_3d
    const/4 v5, 0x0

    .line 422
    :goto_3e
    invoke-virtual {v3, v5}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->setIncludeDeletes(Z)Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;

    move-result-object v3

    .line 424
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    const-wide/16 v6, 0x0

    move v8, p1

    :goto_4a
    if-le v8, p2, :cond_8c

    .line 430
    invoke-virtual {v3, v5}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->addAll(Ljava/util/List;)V

    .line 432
    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->compact()V

    .line 436
    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->stats:Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$CompactionStats;

    iget-wide v8, v5, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$CompactionStats;->bytes:J

    add-long/2addr v8, v6

    iput-wide v8, v5, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$CompactionStats;->bytes:J

    .line 437
    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->stats:Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$CompactionStats;

    iget-wide v6, v5, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$CompactionStats;->tables:J

    sub-int/2addr p1, p2

    add-int/2addr p1, v4

    int-to-long p1, p1

    add-long/2addr v6, p1

    iput-wide v6, v5, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$CompactionStats;->tables:J

    .line 438
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->stats:Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$CompactionStats;

    iget p2, p1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$CompactionStats;->attempted:I

    add-int/2addr p2, v4

    iput p2, p1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$CompactionStats;->attempted:I

    .line 439
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->stats:Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$CompactionStats;

    iget-wide v4, p1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$CompactionStats;->refCount:J

    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->getStats()Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;

    move-result-object p2

    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;->refCount()J

    move-result-wide v6

    add-long/2addr v4, v6

    iput-wide v4, p1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$CompactionStats;->refCount:J

    .line 440
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->stats:Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$CompactionStats;

    iget-wide v4, p1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$CompactionStats;->logCount:J

    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->getStats()Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;

    move-result-object p2

    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;->logCount()J

    move-result-wide v6

    add-long/2addr v4, v6

    iput-wide v4, p1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$CompactionStats;->logCount:J
    :try_end_88
    .catchall {:try_start_2b .. :try_end_88} :catchall_ab

    .line 441
    :try_start_88
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_8b
    .catchall {:try_start_88 .. :try_end_8b} :catchall_b1

    return-object v0

    .line 427
    :cond_8c
    :try_start_8c
    iget-object v9, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->stack:Ljava/util/List;

    invoke-interface {v9, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$StackEntry;

    iget-object v9, v9, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$StackEntry;->reftableReader:Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    invoke-interface {v5, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 428
    iget-object v9, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->stack:Ljava/util/List;

    invoke-interface {v9, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$StackEntry;

    iget-object v9, v9, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$StackEntry;->reftableReader:Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    invoke-virtual {v9}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->size()J

    move-result-wide v9
    :try_end_a7
    .catchall {:try_start_8c .. :try_end_a7} :catchall_ab

    add-long/2addr v6, v9

    add-int/lit8 v8, v8, 0x1

    goto :goto_4a

    :catchall_ab
    move-exception p1

    move-object v1, p1

    .line 441
    :try_start_ad
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    throw v1
    :try_end_b1
    .catchall {:try_start_ad .. :try_end_b1} :catchall_b1

    :catchall_b1
    move-exception p1

    if-eqz v1, :cond_ba

    if-eq v1, p1, :cond_b9

    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_b9
    move-object p1, v1

    :cond_ba
    throw p1
.end method

.method private filename(JJ)Ljava/lang/String;
    .registers 7

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 335
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    aput-object p1, v0, v1

    const/4 p1, 0x1

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    aput-object p2, v0, p1

    .line 336
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->random:Ljava/security/SecureRandom;

    invoke-virtual {p1}, Ljava/security/SecureRandom;->nextInt()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v0, p2

    const-string p1, "%012x-%012x-%08x"

    .line 334
    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method static synthetic lambda$0(Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$StackEntry;)Ljava/lang/String;
    .registers 1

    .line 147
    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$StackEntry;->name:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic lambda$1(Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$StackEntry;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;
    .registers 1

    .line 147
    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$StackEntry;->reftableReader:Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    return-object p0
.end method

.method static synthetic lambda$2(Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;)V
    .registers 2

    .line 187
    :try_start_0
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    :catch_4
    move-exception p0

    .line 190
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0, p0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0
.end method

.method static synthetic lambda$3(Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;)V
    .registers 2

    .line 179
    :try_start_0
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    :catch_4
    move-exception p0

    .line 181
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0, p0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0
.end method

.method static synthetic lambda$4(Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$StackEntry;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;
    .registers 1

    .line 238
    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$StackEntry;->reftableReader:Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    return-object p0
.end method

.method static synthetic lambda$5(Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;)Z
    .registers 2

    .line 654
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;->size()I

    move-result p0

    const/4 v0, 0x1

    if-le p0, v0, :cond_8

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method static synthetic lambda$6(Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;)Ljava/lang/Integer;
    .registers 1

    .line 661
    iget p0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;->log:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method static log(J)I
    .registers 7

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-lez v2, :cond_14

    const/4 v2, 0x0

    :goto_7
    cmp-long v3, p0, v0

    if-gtz v3, :cond_e

    add-int/lit8 v2, v2, -0x1

    return v2

    :cond_e
    add-int/lit8 v2, v2, 0x1

    const-wide/16 v3, 0x2

    .line 563
    div-long/2addr p0, v3

    goto :goto_7

    .line 558
    :cond_14
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "log2 negative"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private nextUpdateIndex()J
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 327
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->stack:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const-wide/16 v1, 0x1

    if-lez v0, :cond_1f

    .line 328
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->stack:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$StackEntry;

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$StackEntry;->reftableReader:Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->maxUpdateIndex()J

    move-result-wide v3

    add-long/2addr v1, v3

    :cond_1f
    return-wide v1
.end method

.method private readTableNames()Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 271
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->stack:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v1, 0x0

    .line 273
    :try_start_e
    new-instance v2, Ljava/io/BufferedReader;

    .line 274
    new-instance v3, Ljava/io/InputStreamReader;

    new-instance v4, Ljava/io/FileInputStream;

    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->stackPath:Ljava/io/File;

    invoke-direct {v4, v5}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v4, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    .line 273
    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_21
    .catchall {:try_start_e .. :try_end_21} :catchall_3a

    .line 276
    :cond_21
    :goto_21
    :try_start_21
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3
    :try_end_25
    .catchall {:try_start_21 .. :try_end_25} :catchall_35

    if-nez v3, :cond_2b

    .line 281
    :try_start_27
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_2a
    .catchall {:try_start_27 .. :try_end_2a} :catchall_3a

    goto :goto_45

    .line 277
    :cond_2b
    :try_start_2b
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_21

    .line 278
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_34
    .catchall {:try_start_2b .. :try_end_34} :catchall_35

    goto :goto_21

    :catchall_35
    move-exception v1

    .line 281
    :try_start_36
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    throw v1
    :try_end_3a
    .catchall {:try_start_36 .. :try_end_3a} :catchall_3a

    :catchall_3a
    move-exception v2

    if-eqz v1, :cond_43

    if-eq v1, v2, :cond_44

    :try_start_3f
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_44

    :cond_43
    move-object v1, v2

    :cond_44
    :goto_44
    throw v1
    :try_end_45
    .catch Ljava/io/FileNotFoundException; {:try_start_3f .. :try_end_45} :catch_45

    :catch_45
    :goto_45
    return-object v0
.end method

.method private reftableConfig()Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;
    .registers 3

    .line 400
    new-instance v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->configSupplier:Ljava/util/function/Supplier;

    invoke-interface {v1}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/lib/Config;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;-><init>(Lorg/eclipse/jgit/lib/Config;)V

    return-object v0
.end method

.method private reloadOnce(Ljava/util/List;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 146
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->stack:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    .line 147
    new-instance v1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$$ExternalSyntheticLambda2;-><init>()V

    new-instance v2, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$$ExternalSyntheticLambda3;

    invoke-direct {v2}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$$ExternalSyntheticLambda3;-><init>()V

    invoke-static {v1, v2}, Ljava/util/stream/Collectors;->toMap(Ljava/util/function/Function;Ljava/util/function/Function;)Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    .line 149
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 150
    new-instance v2, Ljava/util/ArrayList;

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->stack:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 152
    :try_start_2c
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_30
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_50

    .line 174
    iput-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->stack:Ljava/util/List;

    .line 175
    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 177
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$$ExternalSyntheticLambda4;-><init>()V

    invoke-interface {p1, v0}, Ljava/util/Collection;->forEach(Ljava/util/function/Consumer;)V
    :try_end_47
    .catchall {:try_start_2c .. :try_end_47} :catchall_8a

    .line 185
    new-instance p1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$$ExternalSyntheticLambda5;

    invoke-direct {p1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$$ExternalSyntheticLambda5;-><init>()V

    invoke-interface {v1, p1}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    return-void

    .line 152
    :cond_50
    :try_start_50
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 153
    new-instance v4, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$StackEntry;

    const/4 v5, 0x0

    invoke-direct {v4, v5}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$StackEntry;-><init>(Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$StackEntry;)V

    .line 154
    iput-object v3, v4, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$StackEntry;->name:Ljava/lang/String;

    .line 157
    invoke-interface {v0, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6b

    .line 158
    invoke-interface {v0, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    goto :goto_84

    .line 160
    :cond_6b
    new-instance v5, Ljava/io/File;

    iget-object v6, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->reftableDir:Ljava/io/File;

    invoke-direct {v5, v6, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 163
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, v5}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 165
    new-instance v5, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    invoke-static {v3}, Lorg/eclipse/jgit/internal/storage/io/BlockSource;->from(Ljava/io/FileInputStream;)Lorg/eclipse/jgit/internal/storage/io/BlockSource;

    move-result-object v3

    invoke-direct {v5, v3}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;-><init>(Lorg/eclipse/jgit/internal/storage/io/BlockSource;)V

    .line 166
    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v3, v5

    .line 169
    :goto_84
    iput-object v3, v4, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$StackEntry;->reftableReader:Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    .line 170
    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_89
    .catchall {:try_start_50 .. :try_end_89} :catchall_8a

    goto :goto_30

    :catchall_8a
    move-exception p1

    .line 185
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$$ExternalSyntheticLambda5;-><init>()V

    invoke-interface {v1, v0}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 193
    throw p1
.end method

.method static segmentSizes([J)Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([J)",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;",
            ">;"
        }
    .end annotation

    .line 623
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 624
    new-instance v1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;

    invoke-direct {v1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;-><init>()V

    const/4 v2, 0x0

    .line 625
    :goto_b
    array-length v3, p0

    if-lt v2, v3, :cond_12

    .line 638
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0

    .line 626
    :cond_12
    aget-wide v3, p0, v2

    invoke-static {v3, v4}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->log(J)I

    move-result v3

    .line 627
    iget v4, v1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;->log:I

    if-eq v3, v4, :cond_30

    iget-wide v4, v1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;->bytes:J

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-lez v4, :cond_30

    .line 628
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 629
    new-instance v1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;

    invoke-direct {v1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;-><init>()V

    .line 630
    iput v2, v1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;->start:I

    .line 631
    iput v3, v1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;->log:I

    .line 634
    :cond_30
    iput v3, v1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;->log:I

    add-int/lit8 v3, v2, 0x1

    .line 635
    iput v3, v1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;->end:I

    .line 636
    iget-wide v4, v1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;->bytes:J

    aget-wide v6, p0, v2

    add-long/2addr v4, v6

    iput-wide v4, v1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;->bytes:J

    move v2, v3

    goto :goto_b
.end method

.method private tableSizes()[J
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 696
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->stack:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [J

    const/4 v1, 0x0

    .line 697
    :goto_9
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->stack:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lt v1, v2, :cond_12

    return-object v0

    .line 701
    :cond_12
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->stack:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$StackEntry;

    iget-object v2, v2, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$StackEntry;->reftableReader:Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->size()J

    move-result-wide v2

    sget-wide v4, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->OVERHEAD:J

    sub-long/2addr v2, v4

    aput-wide v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_9
.end method


# virtual methods
.method public addReftable(Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Writer;)Z
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, ".ref"

    .line 352
    new-instance v1, Lorg/eclipse/jgit/internal/storage/file/LockFile;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->stackPath:Ljava/io/File;

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/internal/storage/file/LockFile;-><init>(Ljava/io/File;)V

    .line 354
    :try_start_9
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->lockForAppend()Z

    move-result v2
    :try_end_d
    .catchall {:try_start_9 .. :try_end_d} :catchall_e5

    const/4 v3, 0x0

    if-nez v2, :cond_14

    .line 394
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    return v3

    .line 357
    :cond_14
    :try_start_14
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->isUpToDate()Z

    move-result v2
    :try_end_18
    .catchall {:try_start_14 .. :try_end_18} :catchall_e5

    if-nez v2, :cond_1e

    .line 394
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    return v3

    .line 361
    :cond_1e
    :try_start_1e
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->nextUpdateIndex()J

    move-result-wide v4

    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->nextUpdateIndex()J

    move-result-wide v6

    invoke-direct {p0, v4, v5, v6, v7}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->filename(JJ)Ljava/lang/String;

    move-result-object v2

    .line 363
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, "_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 364
    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->stackPath:Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v5

    .line 363
    invoke-static {v4, v0, v5}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v4
    :try_end_47
    .catchall {:try_start_1e .. :try_end_47} :catchall_e5

    const/4 v5, 0x0

    .line 367
    :try_start_48
    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_4d
    .catchall {:try_start_48 .. :try_end_4d} :catchall_db

    .line 368
    :try_start_4d
    new-instance v7, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->reftableConfig()Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;

    move-result-object v8

    invoke-direct {v7, v8, v6}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;-><init>(Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;Ljava/io/OutputStream;)V

    .line 369
    invoke-interface {p1, v7}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Writer;->call(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)V

    .line 370
    invoke-virtual {v7}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->finish()Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    .line 371
    invoke-virtual {v7}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->getStats()Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;

    move-result-object p1
    :try_end_60
    .catchall {:try_start_4d .. :try_end_60} :catchall_d5

    .line 372
    :try_start_60
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V
    :try_end_63
    .catchall {:try_start_60 .. :try_end_63} :catchall_db

    .line 374
    :try_start_63
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;->minUpdateIndex()J

    move-result-wide v5

    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->nextUpdateIndex()J

    move-result-wide v7
    :try_end_6b
    .catchall {:try_start_63 .. :try_end_6b} :catchall_e5

    cmp-long v5, v5, v7

    if-gez v5, :cond_73

    .line 394
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    return v3

    .line 380
    :cond_73
    :try_start_73
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;->refCount()J

    move-result-wide v6

    const-wide/16 v8, 0x0

    cmp-long p1, v6, v8

    if-lez p1, :cond_87

    goto :goto_89

    :cond_87
    const-string v0, ".log"

    :goto_89
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 381
    new-instance v0, Ljava/io/File;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->reftableDir:Ljava/io/File;

    invoke-direct {v0, v2, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v2, 0x1

    new-array v5, v2, [Ljava/nio/file/CopyOption;

    .line 383
    sget-object v6, Ljava/nio/file/StandardCopyOption;->ATOMIC_MOVE:Ljava/nio/file/StandardCopyOption;

    aput-object v6, v5, v3

    invoke-static {v4, v0, v5}, Lorg/eclipse/jgit/util/FileUtils;->rename(Ljava/io/File;Ljava/io/File;[Ljava/nio/file/CopyOption;)V

    .line 384
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v4, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, "\n"

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->write([B)V

    .line 385
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->commit()Z

    move-result p1

    if-nez p1, :cond_cb

    .line 386
    invoke-static {v0}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;)V
    :try_end_c7
    .catchall {:try_start_73 .. :try_end_c7} :catchall_e5

    .line 394
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    return v3

    .line 390
    :cond_cb
    :try_start_cb
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->reload()V

    .line 392
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->autoCompact()V
    :try_end_d1
    .catchall {:try_start_cb .. :try_end_d1} :catchall_e5

    .line 394
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    return v2

    :catchall_d5
    move-exception p1

    move-object v5, p1

    .line 372
    :try_start_d7
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V

    throw v5
    :try_end_db
    .catchall {:try_start_d7 .. :try_end_db} :catchall_db

    :catchall_db
    move-exception p1

    if-eqz v5, :cond_e4

    if-eq v5, p1, :cond_e3

    :try_start_e0
    invoke-virtual {v5, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_e3
    move-object p1, v5

    :cond_e4
    throw p1
    :try_end_e5
    .catchall {:try_start_e0 .. :try_end_e5} :catchall_e5

    :catchall_e5
    move-exception p1

    .line 394
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    .line 395
    throw p1
.end method

.method public close()V
    .registers 3

    .line 316
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->stack:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_d

    return-void

    :cond_d
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$StackEntry;

    .line 318
    :try_start_13
    iget-object v1, v1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$StackEntry;->reftableReader:Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->close()V
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_18} :catch_19

    goto :goto_6

    :catch_19
    move-exception v0

    .line 321
    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v1
.end method

.method compactFully()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 707
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->stack:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->compactRange(II)Z

    move-result v0

    if-nez v0, :cond_17

    .line 708
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->stats:Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$CompactionStats;

    iget v1, v0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$CompactionStats;->failed:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$CompactionStats;->failed:I

    :cond_17
    return-void
.end method

.method compactRange(II)Z
    .registers 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    move/from16 v0, p1

    move/from16 v2, p2

    const/4 v3, 0x1

    if-lt v0, v2, :cond_a

    return v3

    .line 462
    :cond_a
    new-instance v4, Lorg/eclipse/jgit/internal/storage/file/LockFile;

    iget-object v5, v1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->stackPath:Ljava/io/File;

    invoke-direct {v4, v5}, Lorg/eclipse/jgit/internal/storage/file/LockFile;-><init>(Ljava/io/File;)V

    .line 465
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    const/4 v6, 0x0

    .line 468
    :try_start_17
    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->lock()Z

    move-result v7
    :try_end_1b
    .catchall {:try_start_17 .. :try_end_1b} :catchall_20e

    const/4 v8, 0x0

    if-nez v7, :cond_36

    .line 540
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_22
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_2c

    .line 544
    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    return v8

    .line 540
    :cond_2c
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/file/LockFile;

    .line 541
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    goto :goto_22

    .line 471
    :cond_36
    :try_start_36
    invoke-virtual/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->isUpToDate()Z

    move-result v7
    :try_end_3a
    .catchall {:try_start_36 .. :try_end_3a} :catchall_20e

    if-nez v7, :cond_54

    .line 540
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_40
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_4a

    .line 544
    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    return v8

    .line 540
    :cond_4a
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/file/LockFile;

    .line 541
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    goto :goto_40

    .line 475
    :cond_54
    :try_start_54
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    move v9, v0

    :goto_5a
    if-le v9, v2, :cond_1d0

    .line 486
    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V
    :try_end_5f
    .catchall {:try_start_54 .. :try_end_5f} :catchall_20e

    .line 489
    :try_start_5f
    invoke-direct/range {p0 .. p2}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->compactLocked(II)Ljava/io/File;

    move-result-object v4
    :try_end_63
    .catchall {:try_start_5f .. :try_end_63} :catchall_1cd

    .line 491
    :try_start_63
    new-instance v9, Lorg/eclipse/jgit/internal/storage/file/LockFile;

    iget-object v10, v1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->stackPath:Ljava/io/File;

    invoke-direct {v9, v10}, Lorg/eclipse/jgit/internal/storage/file/LockFile;-><init>(Ljava/io/File;)V
    :try_end_6a
    .catchall {:try_start_63 .. :try_end_6a} :catchall_1c6

    .line 492
    :try_start_6a
    invoke-virtual {v9}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->lock()Z

    move-result v10
    :try_end_6e
    .catchall {:try_start_6a .. :try_end_6e} :catchall_1c2

    if-nez v10, :cond_8d

    if-eqz v4, :cond_75

    .line 538
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 540
    :cond_75
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_79
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_83

    .line 544
    invoke-virtual {v9}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    return v8

    .line 540
    :cond_83
    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/file/LockFile;

    .line 541
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    goto :goto_79

    .line 495
    :cond_8d
    :try_start_8d
    invoke-virtual/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->isUpToDate()Z

    move-result v10
    :try_end_91
    .catchall {:try_start_8d .. :try_end_91} :catchall_1c2

    if-nez v10, :cond_b0

    if-eqz v4, :cond_98

    .line 538
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 540
    :cond_98
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_9c
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_a6

    .line 544
    invoke-virtual {v9}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    return v8

    .line 540
    :cond_a6
    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/file/LockFile;

    .line 541
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    goto :goto_9c

    .line 500
    :cond_b0
    :try_start_b0
    iget-object v10, v1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->stack:Ljava/util/List;

    invoke-interface {v10, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$StackEntry;

    iget-object v10, v10, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$StackEntry;->reftableReader:Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    invoke-virtual {v10}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->minUpdateIndex()J

    move-result-wide v10

    .line 501
    iget-object v12, v1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->stack:Ljava/util/List;

    invoke-interface {v12, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$StackEntry;

    iget-object v12, v12, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$StackEntry;->reftableReader:Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    invoke-virtual {v12}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->maxUpdateIndex()J

    move-result-wide v12

    .line 499
    invoke-direct {v1, v10, v11, v12, v13}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->filename(JJ)Ljava/lang/String;

    move-result-object v10

    .line 508
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-static {v10}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v11, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v10, ".ref"

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 509
    new-instance v11, Ljava/io/File;

    iget-object v12, v1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->reftableDir:Ljava/io/File;

    invoke-direct {v11, v12, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-array v12, v3, [Ljava/nio/file/CopyOption;

    .line 511
    sget-object v13, Ljava/nio/file/StandardCopyOption;->ATOMIC_MOVE:Ljava/nio/file/StandardCopyOption;

    aput-object v13, v12, v8

    invoke-static {v4, v11, v12}, Lorg/eclipse/jgit/util/FileUtils;->rename(Ljava/io/File;Ljava/io/File;[Ljava/nio/file/CopyOption;)V
    :try_end_f3
    .catchall {:try_start_b0 .. :try_end_f3} :catchall_1c2

    .line 514
    :try_start_f3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_f8
    .catchall {:try_start_f3 .. :try_end_f8} :catchall_1c0

    move v12, v8

    :goto_f9
    const-string v13, "\n"

    if-lt v12, v0, :cond_19e

    .line 519
    :try_start_fd
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {v10}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v0, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v2, 0x1

    .line 520
    :goto_113
    iget-object v2, v1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->stack:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lt v0, v2, :cond_17c

    .line 524
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-virtual {v9, v0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->write([B)V

    .line 525
    invoke-virtual {v9}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->commit()Z

    move-result v0

    if-nez v0, :cond_149

    .line 526
    invoke-virtual {v11}, Ljava/io/File;->delete()Z
    :try_end_131
    .catchall {:try_start_fd .. :try_end_131} :catchall_1c0

    .line 540
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_135
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_13f

    .line 544
    invoke-virtual {v9}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    return v8

    .line 540
    :cond_13f
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/internal/storage/file/LockFile;

    .line 541
    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    goto :goto_135

    .line 530
    :cond_149
    :try_start_149
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_14d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_16e

    .line 534
    invoke-virtual/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->reload()V
    :try_end_156
    .catchall {:try_start_149 .. :try_end_156} :catchall_1c0

    .line 540
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_15a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_164

    .line 544
    invoke-virtual {v9}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    return v3

    .line 540
    :cond_164
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/internal/storage/file/LockFile;

    .line 541
    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    goto :goto_15a

    .line 530
    :cond_16e
    :try_start_16e
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    .line 531
    invoke-virtual {v2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    invoke-static {v2}, Ljava/nio/file/Files;->delete(Ljava/nio/file/Path;)V

    goto :goto_14d

    .line 521
    :cond_17c
    new-instance v2, Ljava/lang/StringBuilder;

    iget-object v10, v1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->stack:Ljava/util/List;

    invoke-interface {v10, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$StackEntry;

    iget-object v10, v10, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$StackEntry;->name:Ljava/lang/String;

    invoke-static {v10}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v2, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_113

    .line 517
    :cond_19e
    new-instance v14, Ljava/lang/StringBuilder;

    iget-object v15, v1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->stack:Ljava/util/List;

    invoke-interface {v15, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$StackEntry;

    iget-object v15, v15, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$StackEntry;->name:Ljava/lang/String;

    invoke-static {v15}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v15

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_1bc
    .catchall {:try_start_16e .. :try_end_1bc} :catchall_1c0

    add-int/lit8 v12, v12, 0x1

    goto/16 :goto_f9

    :catchall_1c0
    move-exception v0

    goto :goto_1c4

    :catchall_1c2
    move-exception v0

    move-object v6, v4

    :goto_1c4
    move-object v4, v9

    goto :goto_20f

    :catchall_1c6
    move-exception v0

    move-object/from16 v16, v6

    move-object v6, v4

    move-object/from16 v4, v16

    goto :goto_20f

    :catchall_1cd
    move-exception v0

    move-object v4, v6

    goto :goto_20f

    .line 477
    :cond_1d0
    :try_start_1d0
    new-instance v10, Ljava/io/File;

    iget-object v11, v1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->reftableDir:Ljava/io/File;

    iget-object v12, v1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->stack:Ljava/util/List;

    invoke-interface {v12, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$StackEntry;

    iget-object v12, v12, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$StackEntry;->name:Ljava/lang/String;

    invoke-direct {v10, v11, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 478
    new-instance v11, Lorg/eclipse/jgit/internal/storage/file/LockFile;

    invoke-direct {v11, v10}, Lorg/eclipse/jgit/internal/storage/file/LockFile;-><init>(Ljava/io/File;)V

    .line 479
    invoke-virtual {v11}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->lock()Z

    move-result v12
    :try_end_1ea
    .catchall {:try_start_1d0 .. :try_end_1ea} :catchall_20e

    if-nez v12, :cond_204

    .line 540
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_1f0
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_1fa

    .line 544
    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    return v8

    .line 540
    :cond_1fa
    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/file/LockFile;

    .line 541
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    goto :goto_1f0

    .line 482
    :cond_204
    :try_start_204
    invoke-interface {v5, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 483
    invoke-interface {v7, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_20a
    .catchall {:try_start_204 .. :try_end_20a} :catchall_20e

    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_5a

    :catchall_20e
    move-exception v0

    :goto_20f
    if-eqz v6, :cond_214

    .line 538
    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    .line 540
    :cond_214
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_218
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_224

    if-eqz v4, :cond_223

    .line 544
    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    .line 546
    :cond_223
    throw v0

    .line 540
    :cond_224
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/internal/storage/file/LockFile;

    .line 541
    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    goto :goto_218
.end method

.method public getMergedReftable()Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;
    .registers 2

    .line 251
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->mergedReftable:Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;

    return-object v0
.end method

.method getStats()Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$CompactionStats;
    .registers 2

    .line 131
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->stats:Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$CompactionStats;

    return-object v0
.end method

.method isUpToDate()Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 296
    :try_start_0
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->readTableNames()Ljava/util/List;

    move-result-object v0

    .line 297
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->stack:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x0

    if-eq v1, v2, :cond_12

    return v3

    :cond_12
    move v1, v3

    .line 300
    :goto_13
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-lt v1, v2, :cond_1b

    const/4 v0, 0x1

    return v0

    .line 301
    :cond_1b
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->stack:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$StackEntry;

    iget-object v4, v4, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$StackEntry;->name:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_2f
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_2f} :catch_35

    if-nez v2, :cond_32

    return v3

    :cond_32
    add-int/lit8 v1, v1, 0x1

    goto :goto_13

    .line 306
    :catch_35
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->stack:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    return v0
.end method

.method reload()V
    .registers 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    .line 198
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x9c4

    add-long/2addr v2, v4

    const-wide/16 v10, 0x1

    const-wide/16 v12, 0x3e8

    const-wide/16 v14, 0x0

    const/16 v16, 0x0

    move-wide v4, v14

    move/from16 v0, v16

    :goto_14
    const/4 v6, 0x3

    if-lt v0, v6, :cond_20

    .line 210
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    cmp-long v6, v6, v2

    if-ltz v6, :cond_20

    goto :goto_2b

    .line 211
    :cond_20
    invoke-direct/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->readTableNames()Ljava/util/List;

    move-result-object v6

    add-int/lit8 v17, v0, 0x1

    .line 214
    :try_start_26
    invoke-direct {v1, v6}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->reloadOnce(Ljava/util/List;)V
    :try_end_29
    .catch Ljava/io/FileNotFoundException; {:try_start_26 .. :try_end_29} :catch_6d

    const/16 v16, 0x1

    :goto_2b
    if-eqz v16, :cond_65

    .line 237
    new-instance v0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;

    iget-object v2, v1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->stack:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v2

    .line 238
    new-instance v3, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$$ExternalSyntheticLambda6;

    invoke-direct {v3}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$$ExternalSyntheticLambda6;-><init>()V

    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v2

    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-direct {v0, v2}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;-><init>(Ljava/util/List;)V

    .line 237
    iput-object v0, v1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->mergedReftable:Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;

    .line 239
    invoke-direct/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->nextUpdateIndex()J

    move-result-wide v2

    .line 240
    iget-wide v4, v1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->lastNextUpdateIndex:J

    cmp-long v0, v4, v14

    if-lez v0, :cond_62

    cmp-long v0, v4, v2

    if-eqz v0, :cond_62

    .line 241
    iget-object v0, v1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->onChange:Ljava/lang/Runnable;

    if-eqz v0, :cond_62

    .line 242
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 244
    :cond_62
    iput-wide v2, v1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->lastNextUpdateIndex:J

    return-void

    .line 234
    :cond_65
    new-instance v0, Lorg/eclipse/jgit/errors/LockFailedException;

    iget-object v2, v1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->stackPath:Ljava/io/File;

    invoke-direct {v0, v2}, Lorg/eclipse/jgit/errors/LockFailedException;-><init>(Ljava/io/File;)V

    throw v0

    :catch_6d
    move-exception v0

    move-object v7, v0

    .line 218
    invoke-direct/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->readTableNames()Ljava/util/List;

    move-result-object v0

    .line 219
    invoke-virtual {v0, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_94

    move-wide v6, v10

    move-wide v8, v12

    .line 224
    invoke-static/range {v4 .. v9}, Lorg/eclipse/jgit/util/FileUtils;->delay(JJJ)J

    move-result-wide v4

    .line 226
    :try_start_7f
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_82
    .catch Ljava/lang/InterruptedException; {:try_start_7f .. :try_end_82} :catch_85

    move/from16 v0, v17

    goto :goto_14

    :catch_85
    move-exception v0

    move-object v2, v0

    .line 228
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 229
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    .line 220
    :cond_94
    throw v7
.end method

###### Class org.eclipse.jgit.internal.storage.file.FileReftableStack.CompactionStats (org.eclipse.jgit.internal.storage.file.FileReftableStack$CompactionStats)
.class Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$CompactionStats;
.super Ljava/lang/Object;
.source "FileReftableStack.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "CompactionStats"
.end annotation


# instance fields
.field attempted:I

.field bytes:J

.field failed:I

.field logCount:J

.field refCount:J

.field tables:J


# direct methods
.method constructor <init>()V
    .registers 4

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 89
    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$CompactionStats;->tables:J

    .line 90
    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$CompactionStats;->bytes:J

    const/4 v2, 0x0

    .line 91
    iput v2, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$CompactionStats;->attempted:I

    .line 92
    iput v2, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$CompactionStats;->failed:I

    .line 93
    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$CompactionStats;->logCount:J

    .line 94
    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$CompactionStats;->refCount:J

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.file.FileReftableStack.Segment (org.eclipse.jgit.internal.storage.file.FileReftableStack$Segment)
.class Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;
.super Ljava/lang/Object;
.source "FileReftableStack.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Segment"
.end annotation


# instance fields
.field bytes:J

.field end:I

.field log:I

.field start:I


# direct methods
.method constructor <init>()V
    .registers 7

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    move-object v0, p0

    .line 596
    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;-><init>(IIIJ)V

    return-void
.end method

.method constructor <init>(IIIJ)V
    .registers 6

    .line 588
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 589
    iput p3, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;->log:I

    .line 590
    iput p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;->start:I

    .line 591
    iput p2, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;->end:I

    .line 592
    iput-wide p4, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;->bytes:J

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 7

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 609
    :cond_4
    check-cast p1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;

    .line 610
    iget-wide v1, p1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;->bytes:J

    iget-wide v3, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;->bytes:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_22

    iget v1, p1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;->log:I

    iget v2, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;->log:I

    if-ne v1, v2, :cond_22

    iget v1, p1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;->start:I

    iget v2, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;->start:I

    if-ne v1, v2, :cond_22

    .line 611
    iget p1, p1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;->end:I

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;->end:I

    if-ne p1, v1, :cond_22

    const/4 p1, 0x1

    return p1

    :cond_22
    return v0
.end method

.method public hashCode()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method size()I
    .registers 3

    .line 585
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;->end:I

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;->start:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/Object;

    .line 617
    iget v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;->start:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;->end:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;->log:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    .line 618
    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;->bytes:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    const-string v1, "{ [%d,%d) l=%d sz=%d }"

    .line 617
    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.internal.storage.file.FileReftableStack.StackEntry (org.eclipse.jgit.internal.storage.file.FileReftableStack$StackEntry)
.class Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$StackEntry;
.super Ljava/lang/Object;
.source "FileReftableStack.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "StackEntry"
.end annotation


# instance fields
.field name:Ljava/lang/String;

.field reftableReader:Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$StackEntry;)V
    .registers 2

    .line 50
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$StackEntry;-><init>()V

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.file.FileReftableStack.Writer (org.eclipse.jgit.internal.storage.file.FileReftableStack$Writer)
.class public interface abstract Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Writer;
.super Ljava/lang/Object;
.source "FileReftableStack.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Writer"
.end annotation


# virtual methods
.method public abstract call(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

###### Class org.eclipse.jgit.internal.storage.file.FileReftableStack$$ExternalSyntheticLambda0 (org.eclipse.jgit.internal.storage.file.FileReftableStack$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    check-cast p1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->lambda$5(Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;)Z

    move-result p1

    return p1
.end method

###### Class org.eclipse.jgit.internal.storage.file.FileReftableStack$$ExternalSyntheticLambda1 (org.eclipse.jgit.internal.storage.file.FileReftableStack$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$$ExternalSyntheticLambda1;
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

    check-cast p1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->lambda$6(Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Segment;)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.internal.storage.file.FileReftableStack$$ExternalSyntheticLambda2 (org.eclipse.jgit.internal.storage.file.FileReftableStack$$ExternalSyntheticLambda2)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$$ExternalSyntheticLambda2;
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

    check-cast p1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$StackEntry;

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->lambda$0(Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$StackEntry;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.internal.storage.file.FileReftableStack$$ExternalSyntheticLambda3 (org.eclipse.jgit.internal.storage.file.FileReftableStack$$ExternalSyntheticLambda3)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$$ExternalSyntheticLambda3;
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

    check-cast p1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$StackEntry;

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->lambda$1(Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$StackEntry;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.internal.storage.file.FileReftableStack$$ExternalSyntheticLambda4 (org.eclipse.jgit.internal.storage.file.FileReftableStack$$ExternalSyntheticLambda4)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->lambda$3(Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;)V

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.file.FileReftableStack$$ExternalSyntheticLambda5 (org.eclipse.jgit.internal.storage.file.FileReftableStack$$ExternalSyntheticLambda5)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->lambda$2(Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;)V

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.file.FileReftableStack$$ExternalSyntheticLambda6 (org.eclipse.jgit.internal.storage.file.FileReftableStack$$ExternalSyntheticLambda6)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$$ExternalSyntheticLambda6;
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

    check-cast p1, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$StackEntry;

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->lambda$4(Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$StackEntry;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    move-result-object p1

    return-object p1
.end method
