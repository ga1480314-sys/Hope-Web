###### Class org.eclipse.jgit.internal.storage.dfs.DfsReftableDatabase (org.eclipse.jgit.internal.storage.dfs.DfsReftableDatabase)
.class public Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;
.super Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;
.source "DfsReftableDatabase.java"


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$transport$ReceiveCommand$Result:[I


# instance fields
.field private ctx:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

.field final reftableDatabase:Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;

.field private stack:Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableStack;


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$transport$ReceiveCommand$Result()[I
    .registers 3

    .line 49
    sget-object v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->$SWITCH_TABLE$org$eclipse$jgit$transport$ReceiveCommand$Result:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->values()[Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->LOCK_FAILURE:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->ordinal()I

    move-result v1

    const/16 v2, 0x8

    aput v2, v0, v1
    :try_end_16
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_16} :catch_16

    :catch_16
    :try_start_16
    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->NOT_ATTEMPTED:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_1f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_16 .. :try_end_1f} :catch_1f

    :catch_1f
    :try_start_1f
    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->OK:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->ordinal()I

    move-result v1

    const/16 v2, 0x9

    aput v2, v0, v1
    :try_end_29
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1f .. :try_end_29} :catch_29

    :catch_29
    :try_start_29
    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_CURRENT_BRANCH:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_32
    .catch Ljava/lang/NoSuchFieldError; {:try_start_29 .. :try_end_32} :catch_32

    :catch_32
    :try_start_32
    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_MISSING_OBJECT:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_3b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_32 .. :try_end_3b} :catch_3b

    :catch_3b
    :try_start_3b
    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_NOCREATE:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_44
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3b .. :try_end_44} :catch_44

    :catch_44
    :try_start_44
    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_NODELETE:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_4d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_44 .. :try_end_4d} :catch_4d

    :catch_4d
    :try_start_4d
    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_NONFASTFORWARD:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_56
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4d .. :try_end_56} :catch_56

    :catch_56
    :try_start_56
    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_OTHER_REASON:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x7

    aput v2, v0, v1
    :try_end_5f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_56 .. :try_end_5f} :catch_5f

    :catch_5f
    sput-object v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->$SWITCH_TABLE$org$eclipse$jgit$transport$ReceiveCommand$Result:[I

    return-object v0
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;)V
    .registers 2

    .line 62
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;)V

    .line 63
    new-instance p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase$1;

    invoke-direct {p1, p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase$1;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;)V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->reftableDatabase:Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;

    const/4 p1, 0x0

    .line 75
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->stack:Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableStack;

    return-void
.end method


# virtual methods
.method protected cachePeeledState(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/Ref;)V
    .registers 3

    return-void
.end method

.method clearCache()V
    .registers 4

    .line 219
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->getLock()Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v0

    .line 220
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 222
    :try_start_7
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->ctx:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    const/4 v2, 0x0

    if-eqz v1, :cond_11

    .line 223
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->close()V

    .line 224
    iput-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->ctx:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    .line 226
    :cond_11
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->reftableDatabase:Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->clearCache()V

    .line 227
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->stack:Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableStack;

    if-eqz v1, :cond_1f

    .line 228
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableStack;->close()V

    .line 229
    iput-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->stack:Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableStack;
    :try_end_1f
    .catchall {:try_start_7 .. :try_end_1f} :catchall_23

    .line 232
    :cond_1f
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    :catchall_23
    move-exception v1

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 233
    throw v1
.end method

.method protected compactDuringCommit()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method protected compareAndPut(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/Ref;)Z
    .registers 8
    .param p2    # Lorg/eclipse/jgit/lib/Ref;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 240
    invoke-static {p1, p2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->toCommand(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/transport/ReceiveCommand;

    move-result-object p1

    const/4 p2, 0x0

    .line 241
    :try_start_5
    new-instance v0, Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->getRepository()Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_e
    .catchall {:try_start_5 .. :try_end_e} :catchall_4e

    const/4 v1, 0x0

    .line 242
    :try_start_f
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->setRetainBody(Z)V

    .line 243
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->newBatchUpdate()Lorg/eclipse/jgit/lib/BatchRefUpdate;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->setAllowNonFastForwards(Z)Lorg/eclipse/jgit/lib/BatchRefUpdate;

    move-result-object v2

    invoke-virtual {v2, p1}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->addCommand(Lorg/eclipse/jgit/transport/ReceiveCommand;)Lorg/eclipse/jgit/lib/BatchRefUpdate;

    move-result-object v2

    .line 244
    sget-object v4, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    invoke-virtual {v2, v0, v4}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->execute(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    :try_end_24
    .catchall {:try_start_f .. :try_end_24} :catchall_48

    .line 245
    :try_start_24
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_27
    .catchall {:try_start_24 .. :try_end_27} :catchall_4e

    .line 246
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->$SWITCH_TABLE$org$eclipse$jgit$transport$ReceiveCommand$Result()[I

    move-result-object p2

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getResult()Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->ordinal()I

    move-result v0

    aget p2, p2, v0

    const/4 v0, 0x7

    if-eq p2, v0, :cond_3e

    const/16 p1, 0x9

    if-eq p2, p1, :cond_3d

    return v1

    :cond_3d
    return v3

    .line 250
    :cond_3e
    new-instance p2, Ljava/io/IOException;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2

    :catchall_48
    move-exception p1

    move-object p2, p1

    .line 245
    :try_start_4a
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw p2
    :try_end_4e
    .catchall {:try_start_4a .. :try_end_4e} :catchall_4e

    :catchall_4e
    move-exception p1

    if-eqz p2, :cond_57

    if-eq p2, p1, :cond_56

    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_56
    move-object p1, p2

    :cond_57
    throw p1
.end method

.method protected compareAndRemove(Lorg/eclipse/jgit/lib/Ref;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 260
    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->compareAndPut(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/Ref;)Z

    move-result p1

    return p1
.end method

.method public exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 157
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->reftableDatabase:Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    return-object p1
.end method

.method exists()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 213
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->getRepository()Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;->getObjectDatabase()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    move-result-object v0

    .line 214
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->getReftables()[Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;

    move-result-object v0

    array-length v0, v0

    if-lez v0, :cond_11

    const/4 v0, 0x1

    return v0

    :cond_11
    const/4 v0, 0x0

    return v0
.end method

.method protected getLock()Ljava/util/concurrent/locks/ReentrantLock;
    .registers 2

    .line 112
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->reftableDatabase:Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->getLock()Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v0

    return-object v0
.end method

.method public getRefs(Ljava/lang/String;)Ljava/util/Map;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 163
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->reftableDatabase:Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->getRefsByPrefix(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 164
    new-instance v1, Lorg/eclipse/jgit/util/RefList$Builder;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/util/RefList$Builder;-><init>(I)V

    .line 165
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_13
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_2b

    .line 168
    new-instance v0, Lorg/eclipse/jgit/util/RefMap;

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/RefList$Builder;->toRefList()Lorg/eclipse/jgit/util/RefList;

    move-result-object v1

    invoke-static {}, Lorg/eclipse/jgit/util/RefList;->emptyList()Lorg/eclipse/jgit/util/RefList;

    move-result-object v2

    .line 169
    invoke-static {}, Lorg/eclipse/jgit/util/RefList;->emptyList()Lorg/eclipse/jgit/util/RefList;

    move-result-object v3

    .line 168
    invoke-direct {v0, p1, v1, v2, v3}, Lorg/eclipse/jgit/util/RefMap;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/util/RefList;Lorg/eclipse/jgit/util/RefList;Lorg/eclipse/jgit/util/RefList;)V

    return-object v0

    .line 165
    :cond_2b
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/lib/Ref;

    .line 166
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/util/RefList$Builder;->add(Lorg/eclipse/jgit/lib/Ref;)V

    goto :goto_13
.end method

.method public getRefsByPrefix(Ljava/lang/String;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 176
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->reftableDatabase:Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->getRefsByPrefix(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public getRefsByPrefixWithExclusions(Ljava/lang/String;Ljava/util/Set;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 183
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->reftableDatabase:Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->getRefsByPrefixWithExclusions(Ljava/lang/String;Ljava/util/Set;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public getReftableConfig()Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;
    .registers 3

    .line 103
    new-instance v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->getRepository()Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public getTipsWithSha1(Lorg/eclipse/jgit/lib/ObjectId;)Ljava/util/Set;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ")",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 189
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->getReftableConfig()Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->isIndexObjects()Z

    move-result v0

    if-nez v0, :cond_f

    .line 190
    invoke-super {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;->getTipsWithSha1(Lorg/eclipse/jgit/lib/ObjectId;)Ljava/util/Set;

    move-result-object p1

    return-object p1

    .line 192
    :cond_f
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->reftableDatabase:Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->getTipsWithSha1(Lorg/eclipse/jgit/lib/ObjectId;)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public hasFastTipsWithSha1()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 198
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->reftableDatabase:Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->hasFastTipsWithSha1()Z

    move-result v0

    return v0
.end method

.method public hasVersioning()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public isNameConflicting(Ljava/lang/String;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 151
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->reftableDatabase:Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;

    new-instance v1, Ljava/util/TreeSet;

    invoke-direct {v1}, Ljava/util/TreeSet;-><init>()V

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    invoke-virtual {v0, p1, v1, v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->isNameConflicting(Ljava/lang/String;Ljava/util/TreeSet;Ljava/util/Set;)Z

    move-result p1

    return p1
.end method

.method public newBatchUpdate()Lorg/eclipse/jgit/lib/BatchRefUpdate;
    .registers 3

    .line 93
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->getRepository()Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;->getObjectDatabase()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    move-result-object v0

    .line 94
    new-instance v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableBatchRefUpdate;

    invoke-direct {v1, p0, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableBatchRefUpdate;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;)V

    return-object v1
.end method

.method public peel(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 204
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getLeaf()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    .line 205
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->isPeeled()Z

    move-result v1

    if-nez v1, :cond_1d

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    if-nez v1, :cond_11

    goto :goto_1d

    .line 208
    :cond_11
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->doPeel(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->hasVersioning()Z

    move-result v1

    invoke-static {p1, v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->recreate(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/Ref;Z)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    :cond_1d
    :goto_1d
    return-object p1
.end method

.method public performsAtomicTransactions()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method removed(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method protected scanAllRefs()Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 266
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method protected stack()Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableStack;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 135
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->getLock()Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->isLocked()Z

    move-result v0

    if-eqz v0, :cond_33

    .line 138
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->getRepository()Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;->getObjectDatabase()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    move-result-object v0

    .line 140
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->ctx:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    if-nez v1, :cond_1c

    .line 141
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->newReader()Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    move-result-object v1

    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->ctx:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    .line 143
    :cond_1c
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->stack:Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableStack;

    if-nez v1, :cond_30

    .line 144
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->ctx:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->getReftables()[Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {v1, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableStack;->open(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Ljava/util/List;)Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableStack;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->stack:Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableStack;

    .line 146
    :cond_30
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->stack:Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableStack;

    return-object v0

    .line 136
    :cond_33
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "most hold lock to access stack"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method stored(Lorg/eclipse/jgit/lib/Ref;)V
    .registers 2

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.DfsReftableDatabase.AnonymousClass1 (org.eclipse.jgit.internal.storage.dfs.DfsReftableDatabase$1)
.class Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase$1;
.super Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;
.source "DfsReftableDatabase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;)V
    .registers 2

    .line 63
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase$1;->this$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;

    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;-><init>()V

    return-void
.end method


# virtual methods
.method public openMergedReftable()Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 66
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase$1;->this$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->getLock()Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v0

    .line 67
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 69
    :try_start_9
    new-instance v1, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase$1;->this$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableDatabase;->stack()Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableStack;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableStack;->readers()Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;-><init>(Ljava/util/List;)V
    :try_end_18
    .catchall {:try_start_9 .. :try_end_18} :catchall_1c

    .line 71
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object v1

    :catchall_1c
    move-exception v1

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 72
    throw v1
.end method
