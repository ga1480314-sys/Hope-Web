###### Class org.eclipse.jgit.internal.storage.pack.DeltaTask (org.eclipse.jgit.internal.storage.pack.DeltaTask)
.class final Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;
.super Ljava/lang/Object;
.source "DeltaTask.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;,
        Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;,
        Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$WeightedPath;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# static fields
.field static final MAX_METER:J = 0x900000L


# instance fields
.field private final block:Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;

.field private dw:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;

.field private or:Lorg/eclipse/jgit/lib/ObjectReader;

.field final slices:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;)V
    .registers 2

    .line 240
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 241
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->block:Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;

    .line 242
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->slices:Ljava/util/LinkedList;

    return-void
.end method

.method static getAdjustedWeight(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)I
    .registers 2

    .line 195
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->isEdge()Z

    move-result v0

    if-nez v0, :cond_12

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->doNotAttemptDelta()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_12

    .line 198
    :cond_d
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getWeight()I

    move-result p0

    return p0

    :cond_12
    :goto_12
    const/4 p0, 0x0

    return p0
.end method

.method private runWindow(Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 295
    :try_start_1
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->search()V
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_c

    .line 297
    monitor-enter p0

    .line 298
    :try_start_5
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->dw:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;

    .line 297
    monitor-exit p0

    return-void

    :catchall_9
    move-exception p1

    monitor-exit p0
    :try_end_b
    .catchall {:try_start_5 .. :try_end_b} :catchall_9

    throw p1

    :catchall_c
    move-exception p1

    monitor-enter p0

    .line 298
    :try_start_e
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->dw:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;

    .line 297
    monitor-exit p0
    :try_end_11
    .catchall {:try_start_e .. :try_end_11} :catchall_12

    .line 300
    throw p1

    :catchall_12
    move-exception p1

    .line 297
    :try_start_13
    monitor-exit p0
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_12

    throw p1
.end method


# virtual methods
.method add(Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;)V
    .registers 5

    .line 246
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->slices:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2a

    .line 247
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->slices:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->getLast()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;

    .line 248
    iget v1, v0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;->endIndex:I

    iget v2, p1, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;->beginIndex:I

    if-ne v1, v2, :cond_2a

    .line 249
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->slices:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->removeLast()Ljava/lang/Object;

    .line 250
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->slices:Ljava/util/LinkedList;

    new-instance v2, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;

    iget v0, v0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;->beginIndex:I

    iget p1, p1, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;->endIndex:I

    invoke-direct {v2, v0, p1}, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;-><init>(II)V

    invoke-virtual {v1, v2}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-void

    .line 254
    :cond_2a
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->slices:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public call()Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 260
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->block:Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->templateReader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectReader;->newReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->or:Lorg/eclipse/jgit/lib/ObjectReader;

    :goto_a
    const/4 v0, 0x0

    .line 264
    :try_start_b
    monitor-enter p0
    :try_end_c
    .catchall {:try_start_b .. :try_end_c} :catchall_44

    .line 265
    :try_start_c
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->slices:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_30

    .line 266
    monitor-exit p0
    :try_end_15
    .catchall {:try_start_c .. :try_end_15} :catchall_41

    .line 272
    :goto_15
    :try_start_15
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->block:Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;

    invoke-virtual {v1, p0}, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->stealWork(Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;)Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;

    move-result-object v1
    :try_end_1b
    .catchall {:try_start_15 .. :try_end_1b} :catchall_44

    if-nez v1, :cond_2c

    .line 276
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->block:Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;

    iget-object v1, v1, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->pm:Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;->endWorker()V

    .line 277
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->or:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V

    .line 278
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->or:Lorg/eclipse/jgit/lib/ObjectReader;

    return-object v0

    .line 273
    :cond_2c
    :try_start_2c
    invoke-direct {p0, v1}, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->runWindow(Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;)V
    :try_end_2f
    .catchall {:try_start_2c .. :try_end_2f} :catchall_44

    goto :goto_15

    .line 268
    :cond_30
    :try_start_30
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->slices:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;

    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->initWindow(Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;)Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;

    move-result-object v1

    .line 264
    monitor-exit p0
    :try_end_3d
    .catchall {:try_start_30 .. :try_end_3d} :catchall_41

    .line 270
    :try_start_3d
    invoke-direct {p0, v1}, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->runWindow(Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;)V
    :try_end_40
    .catchall {:try_start_3d .. :try_end_40} :catchall_44

    goto :goto_a

    :catchall_41
    move-exception v1

    .line 264
    :try_start_42
    monitor-exit p0
    :try_end_43
    .catchall {:try_start_42 .. :try_end_43} :catchall_41

    :try_start_43
    throw v1
    :try_end_44
    .catchall {:try_start_43 .. :try_end_44} :catchall_44

    :catchall_44
    move-exception v1

    .line 276
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->block:Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;

    iget-object v2, v2, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->pm:Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;->endWorker()V

    .line 277
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->or:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V

    .line 278
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->or:Lorg/eclipse/jgit/lib/ObjectReader;

    .line 279
    throw v1
.end method

.method initWindow(Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;)Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;
    .registers 13

    .line 284
    new-instance v10, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->block:Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;

    iget-object v1, v0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->config:Lorg/eclipse/jgit/storage/pack/PackConfig;

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->block:Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;

    iget-object v2, v0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->dc:Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;

    .line 285
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->or:Lorg/eclipse/jgit/lib/ObjectReader;

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->block:Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;

    iget-object v4, v0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->pm:Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->block:Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;

    iget-wide v5, v0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->bytesPerUnit:J

    .line 286
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->block:Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;

    iget-object v7, v0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->list:[Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    iget v8, p1, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;->beginIndex:I

    iget v9, p1, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;->endIndex:I

    move-object v0, v10

    .line 284
    invoke-direct/range {v0 .. v9}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;-><init>(Lorg/eclipse/jgit/storage/pack/PackConfig;Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/ProgressMonitor;J[Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;II)V

    .line 287
    monitor-enter p0

    .line 288
    :try_start_21
    iput-object v10, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->dw:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;

    .line 287
    monitor-exit p0

    return-object v10

    :catchall_25
    move-exception p1

    monitor-exit p0
    :try_end_27
    .catchall {:try_start_21 .. :try_end_27} :catchall_25

    throw p1
.end method

.method declared-synchronized remaining()Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;
    .registers 2

    monitor-enter p0

    .line 304
    :try_start_1
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->slices:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_13

    .line 305
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->slices:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->getLast()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;
    :try_end_11
    .catchall {:try_start_1 .. :try_end_11} :catchall_1f

    monitor-exit p0

    return-object v0

    .line 307
    :cond_13
    :try_start_13
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->dw:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;

    if-eqz v0, :cond_1c

    .line 308
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->remaining()Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;

    move-result-object v0
    :try_end_1b
    .catchall {:try_start_13 .. :try_end_1b} :catchall_1f

    goto :goto_1d

    :cond_1c
    const/4 v0, 0x0

    :goto_1d
    monitor-exit p0

    return-object v0

    :catchall_1f
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized tryStealWork(Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;)Z
    .registers 4

    monitor-enter p0

    .line 312
    :try_start_1
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->slices:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1f

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->slices:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->getLast()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;

    iget v0, v0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;->beginIndex:I

    iget v1, p1, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;->beginIndex:I

    if-ne v0, v1, :cond_1f

    .line 313
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->slices:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->removeLast()Ljava/lang/Object;
    :try_end_1c
    .catchall {:try_start_1 .. :try_end_1c} :catchall_2b

    .line 314
    monitor-exit p0

    const/4 p1, 0x1

    return p1

    .line 316
    :cond_1f
    :try_start_1f
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->dw:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;

    if-eqz v0, :cond_28

    .line 317
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;->tryStealWork(Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;)Z

    move-result p1
    :try_end_27
    .catchall {:try_start_1f .. :try_end_27} :catchall_2b

    goto :goto_29

    :cond_28
    const/4 p1, 0x0

    :goto_29
    monitor-exit p0

    return p1

    :catchall_2b
    move-exception p1

    monitor-exit p0

    throw p1
.end method

###### Class org.eclipse.jgit.internal.storage.pack.DeltaTask.Block (org.eclipse.jgit.internal.storage.pack.DeltaTask$Block)
.class final Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;
.super Ljava/lang/Object;
.source "DeltaTask.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Block"
.end annotation


# static fields
.field private static final MIN_TOP_PATH:I = 0x3200000


# instance fields
.field final beginIndex:I

.field bytesPerUnit:J

.field final config:Lorg/eclipse/jgit/storage/pack/PackConfig;

.field final dc:Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;

.field final endIndex:I

.field final list:[Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

.field final pm:Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;

.field final tasks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;",
            ">;"
        }
    .end annotation
.end field

.field final templateReader:Lorg/eclipse/jgit/lib/ObjectReader;

.field final threads:I

.field private totalWeight:J


# direct methods
.method constructor <init>(ILorg/eclipse/jgit/storage/pack/PackConfig;Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;[Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;II)V
    .registers 10

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->tasks:Ljava/util/List;

    .line 48
    iput p1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->threads:I

    .line 49
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->config:Lorg/eclipse/jgit/storage/pack/PackConfig;

    .line 50
    iput-object p3, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->templateReader:Lorg/eclipse/jgit/lib/ObjectReader;

    .line 51
    iput-object p4, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->dc:Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;

    .line 52
    iput-object p5, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->pm:Lorg/eclipse/jgit/lib/ThreadSafeProgressMonitor;

    .line 53
    iput-object p6, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->list:[Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    .line 54
    iput p7, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->beginIndex:I

    .line 55
    iput p8, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->endIndex:I

    return-void
.end method

.method private computeTopPaths()Ljava/util/ArrayList;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$WeightedPath;",
            ">;"
        }
    .end annotation

    .line 145
    new-instance v0, Ljava/util/ArrayList;

    .line 146
    iget v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->threads:I

    .line 145
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 147
    iget v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->beginIndex:I

    .line 148
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->list:[Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getPathHash()I

    move-result v2

    .line 149
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->list:[Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    aget-object v3, v3, v1

    invoke-static {v3}, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->getAdjustedWeight(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)I

    move-result v3

    int-to-long v3, v3

    .line 150
    iput-wide v3, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->totalWeight:J

    add-int/lit8 v5, v1, 0x1

    .line 152
    :goto_1e
    iget v6, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->endIndex:I

    if-lt v5, v6, :cond_42

    .line 181
    new-instance v1, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    const-wide/16 v1, 0x1

    .line 184
    iput-wide v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->bytesPerUnit:J

    .line 185
    :goto_2e
    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->totalWeight:J

    iget-wide v3, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->bytesPerUnit:J

    div-long/2addr v1, v3

    const-wide/32 v5, 0x900000

    cmp-long v1, v5, v1

    if-lez v1, :cond_3b

    return-object v0

    :cond_3b
    const/16 v1, 0xa

    shl-long v1, v3, v1

    .line 186
    iput-wide v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->bytesPerUnit:J

    goto :goto_2e

    .line 153
    :cond_42
    iget-object v6, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->list:[Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    aget-object v6, v6, v5

    .line 154
    invoke-virtual {v6}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getPathHash()I

    move-result v7

    if-eq v2, v7, :cond_a6

    const-wide/32 v7, 0x3200000

    cmp-long v2, v7, v3

    if-gez v2, :cond_9e

    .line 156
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    iget v7, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->threads:I

    if-ge v2, v7, :cond_74

    .line 157
    new-instance v2, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;

    invoke-direct {v2, v1, v5}, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;-><init>(II)V

    .line 158
    new-instance v1, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$WeightedPath;

    invoke-direct {v1, v3, v4, v2}, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$WeightedPath;-><init>(JLorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 159
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    iget v2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->threads:I

    if-ne v1, v2, :cond_9e

    .line 160
    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    goto :goto_9e

    :cond_74
    const/4 v2, 0x0

    .line 162
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$WeightedPath;

    iget-wide v7, v7, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$WeightedPath;->weight:J

    cmp-long v7, v7, v3

    if-gez v7, :cond_9e

    .line 163
    new-instance v7, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;

    invoke-direct {v7, v1, v5}, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;-><init>(II)V

    .line 164
    new-instance v1, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$WeightedPath;

    invoke-direct {v1, v3, v4, v7}, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$WeightedPath;-><init>(JLorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;)V

    .line 165
    invoke-virtual {v0, v2, v1}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x1

    .line 166
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$WeightedPath;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$WeightedPath;->compareTo(Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$WeightedPath;)I

    move-result v1

    if-lez v1, :cond_9e

    .line 167
    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 172
    :cond_9e
    :goto_9e
    invoke-virtual {v6}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getPathHash()I

    move-result v1

    const-wide/16 v3, 0x0

    move v2, v1

    move v1, v5

    .line 175
    :cond_a6
    invoke-static {v6}, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->getAdjustedWeight(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)I

    move-result v6

    int-to-long v6, v6

    add-long/2addr v3, v6

    .line 177
    iget-wide v8, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->totalWeight:J

    add-long/2addr v8, v6

    iput-wide v8, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->totalWeight:J

    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_1e
.end method

.method static synthetic lambda$0(Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$WeightedPath;Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$WeightedPath;)I
    .registers 2

    .line 182
    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$WeightedPath;->slice:Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;

    iget p0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;->beginIndex:I

    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$WeightedPath;->slice:Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;

    iget p1, p1, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;->beginIndex:I

    sub-int/2addr p0, p1

    return p0
.end method


# virtual methods
.method cost()I
    .registers 7

    .line 59
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->totalWeight:J

    iget-wide v2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->bytesPerUnit:J

    div-long v4, v0, v2

    long-to-int v4, v4

    .line 60
    rem-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_10

    add-int/lit8 v4, v4, 0x1

    :cond_10
    return v4
.end method

.method partitionTasks()V
    .registers 15

    .line 89
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->computeTopPaths()Ljava/util/ArrayList;

    move-result-object v0

    .line 90
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 92
    iget-wide v2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->totalWeight:J

    iget v4, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->threads:I

    int-to-long v4, v4

    div-long/2addr v2, v4

    const-wide/16 v4, 0x1

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    .line 93
    iget v4, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->beginIndex:I

    const/4 v5, 0x0

    :goto_17
    iget v6, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->endIndex:I

    if-lt v4, v6, :cond_38

    .line 134
    :goto_1b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_22

    return-void

    .line 135
    :cond_22
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$WeightedPath;

    .line 136
    new-instance v2, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;

    invoke-direct {v2, p0}, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;-><init>(Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;)V

    .line 137
    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$WeightedPath;->slice:Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;

    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->add(Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;)V

    .line 138
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->tasks:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1b

    .line 94
    :cond_38
    new-instance v6, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;

    invoke-direct {v6, p0}, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;-><init>(Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;)V

    .line 98
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const-wide/16 v8, 0x0

    if-eqz v7, :cond_53

    .line 99
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$WeightedPath;

    .line 100
    iget-wide v10, v7, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$WeightedPath;->weight:J

    add-long/2addr v8, v10

    .line 101
    iget-object v7, v7, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$WeightedPath;->slice:Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;

    invoke-virtual {v6, v7}, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->add(Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;)V

    :cond_53
    move v7, v5

    move v5, v4

    :goto_55
    cmp-long v10, v8, v2

    if-gez v10, :cond_97

    .line 106
    iget v10, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->endIndex:I

    if-lt v4, v10, :cond_5e

    goto :goto_97

    .line 107
    :cond_5e
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v10

    if-ge v7, v10, :cond_89

    .line 108
    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$WeightedPath;

    iget-object v10, v10, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$WeightedPath;->slice:Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;

    iget v10, v10, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;->beginIndex:I

    if-ne v4, v10, :cond_89

    if-ge v5, v4, :cond_7a

    .line 110
    new-instance v10, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;

    invoke-direct {v10, v5, v4}, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;-><init>(II)V

    invoke-virtual {v6, v10}, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->add(Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;)V

    :cond_7a
    add-int/lit8 v4, v7, 0x1

    .line 112
    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$WeightedPath;

    iget-object v5, v5, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$WeightedPath;->slice:Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;

    iget v5, v5, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;->endIndex:I

    move v7, v4

    move v4, v5

    goto :goto_55

    .line 114
    :cond_89
    iget-object v10, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->list:[Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    add-int/lit8 v11, v4, 0x1

    aget-object v4, v10, v4

    invoke-static {v4}, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->getAdjustedWeight(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)I

    move-result v4

    int-to-long v12, v4

    add-long/2addr v8, v12

    move v4, v11

    goto :goto_55

    :cond_97
    :goto_97
    if-ge v5, v4, :cond_bd

    .line 120
    iget-object v8, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->list:[Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    add-int/lit8 v9, v4, -0x1

    aget-object v8, v8, v9

    invoke-virtual {v8}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getPathHash()I

    move-result v8

    .line 121
    :goto_a3
    iget v9, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->endIndex:I

    if-lt v4, v9, :cond_a8

    goto :goto_b5

    .line 122
    :cond_a8
    iget-object v9, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->list:[Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    aget-object v9, v9, v4

    invoke-virtual {v9}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getPathHash()I

    move-result v9

    if-ne v8, v9, :cond_b5

    add-int/lit8 v4, v4, 0x1

    goto :goto_a3

    .line 128
    :cond_b5
    :goto_b5
    new-instance v8, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;

    invoke-direct {v8, v5, v4}, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;-><init>(II)V

    invoke-virtual {v6, v8}, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->add(Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;)V

    .line 130
    :cond_bd
    iget-object v5, v6, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->slices:Ljava/util/LinkedList;

    invoke-virtual {v5}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_ca

    .line 131
    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->tasks:Ljava/util/List;

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_ca
    move v5, v7

    goto/16 :goto_17
.end method

.method declared-synchronized stealWork(Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;)Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;
    .registers 10

    monitor-enter p0

    .line 71
    :cond_1
    :try_start_1
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->tasks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v3, v1

    move-object v4, v3

    :cond_b
    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_3a

    if-nez v5, :cond_21

    if-nez v3, :cond_15

    .line 80
    monitor-exit p0

    return-object v1

    .line 82
    :cond_15
    :try_start_15
    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->tryStealWork(Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 83
    invoke-virtual {p1, v4}, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->initWindow(Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;)Lorg/eclipse/jgit/internal/storage/pack/DeltaWindow;

    move-result-object p1
    :try_end_1f
    .catchall {:try_start_15 .. :try_end_1f} :catchall_3a

    monitor-exit p0

    return-object p1

    .line 71
    :cond_21
    :try_start_21
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;

    .line 72
    invoke-virtual {v5}, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;->remaining()Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;

    move-result-object v6

    if-eqz v6, :cond_b

    .line 73
    invoke-virtual {v6}, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;->size()I

    move-result v7

    if-ge v2, v7, :cond_b

    .line 76
    invoke-virtual {v6}, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;->size()I

    move-result v2
    :try_end_37
    .catchall {:try_start_21 .. :try_end_37} :catchall_3a

    move-object v3, v5

    move-object v4, v6

    goto :goto_b

    :catchall_3a
    move-exception p1

    monitor-exit p0

    throw p1
.end method

###### Class org.eclipse.jgit.internal.storage.pack.DeltaTask$Block$$ExternalSyntheticLambda0 (org.eclipse.jgit.internal.storage.pack.DeltaTask$Block$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$WeightedPath;

    check-cast p2, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$WeightedPath;

    invoke-static {p1, p2}, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Block;->lambda$0(Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$WeightedPath;Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$WeightedPath;)I

    move-result p1

    return p1
.end method

###### Class org.eclipse.jgit.internal.storage.pack.DeltaTask.Slice (org.eclipse.jgit.internal.storage.pack.DeltaTask$Slice)
.class final Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;
.super Ljava/lang/Object;
.source "DeltaTask.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Slice"
.end annotation


# instance fields
.field final beginIndex:I

.field final endIndex:I


# direct methods
.method constructor <init>(II)V
    .registers 3

    .line 224
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 225
    iput p1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;->beginIndex:I

    .line 226
    iput p2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;->endIndex:I

    return-void
.end method


# virtual methods
.method final size()I
    .registers 3

    .line 230
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;->endIndex:I

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;->beginIndex:I

    sub-int/2addr v0, v1

    return v0
.end method

###### Class org.eclipse.jgit.internal.storage.pack.DeltaTask.WeightedPath (org.eclipse.jgit.internal.storage.pack.DeltaTask$WeightedPath)
.class final Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$WeightedPath;
.super Ljava/lang/Object;
.source "DeltaTask.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/pack/DeltaTask;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "WeightedPath"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$WeightedPath;",
        ">;"
    }
.end annotation


# instance fields
.field final slice:Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;

.field final weight:J


# direct methods
.method constructor <init>(JLorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;)V
    .registers 4

    .line 205
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 206
    iput-wide p1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$WeightedPath;->weight:J

    .line 207
    iput-object p3, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$WeightedPath;->slice:Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;

    return-void
.end method


# virtual methods
.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .registers 2

    .line 1
    check-cast p1, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$WeightedPath;

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$WeightedPath;->compareTo(Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$WeightedPath;)I

    move-result p1

    return p1
.end method

.method public compareTo(Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$WeightedPath;)I
    .registers 6

    .line 212
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$WeightedPath;->weight:J

    iget-wide v2, p1, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$WeightedPath;->weight:J

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->signum(J)I

    move-result v0

    if-eqz v0, :cond_c

    return v0

    .line 216
    :cond_c
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$WeightedPath;->slice:Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;

    iget v0, v0, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;->beginIndex:I

    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$WeightedPath;->slice:Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;

    iget p1, p1, Lorg/eclipse/jgit/internal/storage/pack/DeltaTask$Slice;->beginIndex:I

    sub-int/2addr v0, p1

    return v0
.end method
