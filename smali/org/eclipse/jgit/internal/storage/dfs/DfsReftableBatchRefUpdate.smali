###### Class org.eclipse.jgit.internal.storage.dfs.DfsReftableBatchRefUpdate (org.eclipse.jgit.internal.storage.dfs.DfsReftableBatchRefUpdate)
.class public Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableBatchRefUpdate;
.super Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;
.source "DfsReftableBatchRefUpdate.java"


# static fields
.field private static final AVG_BYTES:I = 0x24


# instance fields
.field private final odb:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

.field private final refdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;)V
    .registers 6

    .line 55
    iget-object v0, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->reftableDatabase:Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->getLock()Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v1

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->getRepository()Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;

    move-result-object v2

    invoke-direct {p0, p1, v0, v1, v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;-><init>(Lorg/eclipse/jgit/lib/RefDatabase;Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;Ljava/util/concurrent/locks/Lock;Lorg/eclipse/jgit/lib/Repository;)V

    .line 56
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableBatchRefUpdate;->refdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;

    .line 57
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableBatchRefUpdate;->odb:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    return-void
.end method

.method private canCompactTopOfStack(Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;)Z
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 96
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableBatchRefUpdate;->refdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->getLock()Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 98
    :try_start_9
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableBatchRefUpdate;->refdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->stack()Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableStack;

    move-result-object v0

    .line 99
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableStack;->readers()Ljava/util/List;

    move-result-object v1

    .line 100
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2
    :try_end_17
    .catchall {:try_start_9 .. :try_end_17} :catchall_5e

    const/4 v3, 0x0

    if-eqz v2, :cond_24

    .line 116
    :cond_1a
    :goto_1a
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableBatchRefUpdate;->refdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->getLock()Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return v3

    .line 104
    :cond_24
    :try_start_24
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v4, 0x1

    sub-int/2addr v2, v4

    .line 105
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableStack;->files()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;

    .line 106
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;->getPackDescription()Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    move-result-object v0

    .line 107
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getPackSource()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    move-result-object v5

    sget-object v6, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->INSERT:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    if-ne v5, v6, :cond_1a

    .line 108
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableBatchRefUpdate;->packOnlyContainsReftable(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;)Z

    move-result v0

    if-nez v0, :cond_47

    goto :goto_1a

    .line 112
    :cond_47
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    .line 113
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->getRefBlockSize()I

    move-result p1

    .line 114
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->size()J

    move-result-wide v0
    :try_end_55
    .catchall {:try_start_24 .. :try_end_55} :catchall_5e

    mul-int/lit8 p1, p1, 0x3

    int-to-long v5, p1

    cmp-long p1, v0, v5

    if-gtz p1, :cond_1a

    move v3, v4

    goto :goto_1a

    :catchall_5e
    move-exception p1

    .line 116
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableBatchRefUpdate;->refdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->getLock()Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 117
    throw p1
.end method

.method private compactTopOfStack(Ljava/io/OutputStream;Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;[B)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 122
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableBatchRefUpdate;->refdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->getLock()Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 124
    :try_start_9
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableBatchRefUpdate;->refdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->stack()Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableStack;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableStack;->readers()Ljava/util/List;

    move-result-object v0

    .line 126
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    .line 128
    new-instance v1, Ljava/util/ArrayList;

    const/4 v3, 0x2

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 129
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 130
    new-instance v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    invoke-static {p3}, Lorg/eclipse/jgit/internal/storage/io/BlockSource;->from([B)Lorg/eclipse/jgit/internal/storage/io/BlockSource;

    move-result-object p3

    invoke-direct {v0, p3}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;-><init>(Lorg/eclipse/jgit/internal/storage/io/BlockSource;)V

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 132
    new-instance p3, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;

    invoke-direct {p3, p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;-><init>(Ljava/io/OutputStream;)V

    .line 133
    invoke-virtual {p3, p2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->setConfig(Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;

    .line 134
    invoke-virtual {p3, v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->setIncludeDeletes(Z)Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;

    .line 135
    invoke-virtual {p3, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->addAll(Ljava/util/List;)V

    .line 136
    invoke-virtual {p3}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->compact()V

    .line 137
    invoke-virtual {p3}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->getStats()Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;

    move-result-object p1
    :try_end_49
    .catchall {:try_start_9 .. :try_end_49} :catchall_53

    .line 139
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableBatchRefUpdate;->refdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;

    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->getLock()Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object p1

    :catchall_53
    move-exception p1

    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableBatchRefUpdate;->refdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;

    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->getLock()Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 140
    throw p1
.end method

.method private packOnlyContainsReftable(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;)Z
    .registers 8

    .line 156
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->values()[Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_7
    if-lt v3, v1, :cond_b

    const/4 p1, 0x1

    return p1

    :cond_b
    aget-object v4, v0, v3

    .line 157
    sget-object v5, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->REFTABLE:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    if-eq v4, v5, :cond_18

    invoke-virtual {p1, v4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->hasFileExt(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Z

    move-result v4

    if-eqz v4, :cond_18

    return v2

    :cond_18
    add-int/lit8 v3, v3, 0x1

    goto :goto_7
.end method

.method private toPruneTopOfStack()Ljava/util/Set;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 144
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableBatchRefUpdate;->refdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->getLock()Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 146
    :try_start_9
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableBatchRefUpdate;->refdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->stack()Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableStack;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableStack;->files()Ljava/util/List;

    move-result-object v0

    .line 148
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;

    .line 149
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;->getPackDescription()Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0
    :try_end_27
    .catchall {:try_start_9 .. :try_end_27} :catchall_31

    .line 151
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableBatchRefUpdate;->refdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->getLock()Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object v0

    :catchall_31
    move-exception v0

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableBatchRefUpdate;->refdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->getLock()Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 152
    throw v0
.end method


# virtual methods
.method protected applyUpdates(Ljava/util/List;Ljava/util/List;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 63
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    .line 64
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableBatchRefUpdate;->odb:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    sget-object v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->INSERT:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->newPack(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    move-result-object v1

    const/4 v2, 0x0

    .line 65
    :try_start_d
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableBatchRefUpdate;->odb:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    sget-object v4, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->REFTABLE:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v3, v1, v4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->writeFile(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;

    move-result-object v3
    :try_end_15
    .catchall {:try_start_d .. :try_end_15} :catchall_8e

    .line 67
    :try_start_15
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableBatchRefUpdate;->refdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;

    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->getReftableConfig()Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;

    move-result-object v4

    invoke-static {v4, v3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->configureReftable(Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;

    move-result-object v4

    .line 70
    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableBatchRefUpdate;->refdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;

    invoke-virtual {v5}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->compactDuringCommit()Z

    move-result v5

    if-eqz v5, :cond_56

    .line 71
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v5

    mul-int/lit8 v5, v5, 0x24

    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->getRefBlockSize()I

    move-result v6

    if-gt v5, v6, :cond_56

    .line 72
    invoke-direct {p0, v4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableBatchRefUpdate;->canCompactTopOfStack(Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;)Z

    move-result v5

    if-eqz v5, :cond_56

    .line 73
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 74
    new-instance v5, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-direct {v5, v4, v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;-><init>(Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;Ljava/io/OutputStream;)V

    .line 75
    invoke-virtual {p0, v5, p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableBatchRefUpdate;->write(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;Ljava/util/List;Ljava/util/List;)V

    .line 76
    invoke-virtual {v5}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->finish()Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    .line 77
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    invoke-direct {p0, v3, v4, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableBatchRefUpdate;->compactTopOfStack(Ljava/io/OutputStream;Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;[B)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;

    move-result-object p1

    .line 78
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableBatchRefUpdate;->toPruneTopOfStack()Ljava/util/Set;

    move-result-object v0

    goto :goto_65

    .line 80
    :cond_56
    new-instance v5, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-direct {v5, v4, v3}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;-><init>(Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;Ljava/io/OutputStream;)V

    .line 81
    invoke-virtual {p0, v5, p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableBatchRefUpdate;->write(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;Ljava/util/List;Ljava/util/List;)V

    .line 82
    invoke-virtual {v5}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->finish()Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    .line 83
    invoke-virtual {v5}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->getStats()Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;

    move-result-object p1

    .line 85
    :goto_65
    sget-object p2, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->REFTABLE:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->addFileExt(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)V

    .line 86
    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->setReftableStats(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;)V
    :try_end_6d
    .catchall {:try_start_15 .. :try_end_6d} :catchall_86

    if-eqz v3, :cond_72

    .line 87
    :try_start_6f
    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;->close()V
    :try_end_72
    .catchall {:try_start_6f .. :try_end_72} :catchall_8e

    .line 89
    :cond_72
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableBatchRefUpdate;->odb:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    invoke-static {v1}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p2

    invoke-virtual {p1, p2, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->commitPack(Ljava/util/Collection;Ljava/util/Collection;)V

    .line 90
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableBatchRefUpdate;->odb:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    invoke-virtual {p1, v1, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->addReftable(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;Ljava/util/Set;)V

    .line 91
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableBatchRefUpdate;->refdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->clearCache()V

    return-void

    :catchall_86
    move-exception p1

    move-object v2, p1

    if-eqz v3, :cond_8d

    .line 87
    :try_start_8a
    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;->close()V

    :cond_8d
    throw v2
    :try_end_8e
    .catchall {:try_start_8a .. :try_end_8e} :catchall_8e

    :catchall_8e
    move-exception p1

    if-eqz v2, :cond_97

    if-eq v2, p1, :cond_96

    invoke-virtual {v2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_96
    move-object p1, v2

    :cond_97
    throw p1
.end method
