###### Class org.eclipse.jgit.internal.storage.dfs.DfsPackCompactor (org.eclipse.jgit.internal.storage.dfs.DfsPackCompactor)
.class public Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;
.super Ljava/lang/Object;
.source "DfsPackCompactor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor$ObjectIdWithOffset;
    }
.end annotation


# instance fields
.field private added:Lorg/eclipse/jgit/revwalk/RevFlag;

.field private autoAddSize:I

.field private final exclude:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ObjectIdSet;",
            ">;"
        }
    .end annotation
.end field

.field private isBase:Lorg/eclipse/jgit/revwalk/RevFlag;

.field private newStats:Lorg/eclipse/jgit/storage/pack/PackStatistics;

.field private outDesc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

.field private reftableConfig:Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;

.field private final repo:Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;

.field private rw:Lorg/eclipse/jgit/revwalk/RevWalk;

.field private final srcPacks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;",
            ">;"
        }
    .end annotation
.end field

.field private final srcReftables:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;)V
    .registers 3

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 88
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->repo:Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;

    const/high16 p1, 0x500000

    .line 89
    iput p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->autoAddSize:I

    .line 90
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->srcPacks:Ljava/util/List;

    .line 91
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->srcReftables:Ljava/util/List;

    .line 92
    new-instance p1, Ljava/util/ArrayList;

    const/4 v0, 0x4

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->exclude:Ljava/util/List;

    return-void
.end method

.method private addObjectsToPack(Lorg/eclipse/jgit/internal/storage/pack/PackWriter;Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    .registers 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    .line 379
    iget-object v2, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->srcPacks:Ljava/util/List;

    .line 381
    new-instance v3, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor$$ExternalSyntheticLambda1;

    invoke-direct {v3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor$$ExternalSyntheticLambda1;-><init>()V

    .line 382
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->objectLookupComparator()Ljava/util/Comparator;

    move-result-object v4

    .line 380
    invoke-static {v3, v4}, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;Ljava/util/Comparator;)Ljava/util/Comparator;

    move-result-object v3

    .line 378
    invoke-static {v2, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 384
    new-instance v2, Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-direct {v2, v8}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;)V

    iput-object v2, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->rw:Lorg/eclipse/jgit/revwalk/RevWalk;

    const-string v3, "ADDED"

    .line 385
    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->newFlag(Ljava/lang/String;)Lorg/eclipse/jgit/revwalk/RevFlag;

    move-result-object v2

    iput-object v2, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->added:Lorg/eclipse/jgit/revwalk/RevFlag;

    .line 386
    iget-object v2, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->rw:Lorg/eclipse/jgit/revwalk/RevWalk;

    const-string v3, "IS_BASE"

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->newFlag(Ljava/lang/String;)Lorg/eclipse/jgit/revwalk/RevFlag;

    move-result-object v2

    iput-object v2, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->isBase:Lorg/eclipse/jgit/revwalk/RevFlag;

    .line 387
    new-instance v10, Lorg/eclipse/jgit/util/BlockList;

    invoke-direct {v10}, Lorg/eclipse/jgit/util/BlockList;-><init>()V

    .line 389
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->countingObjects:Ljava/lang/String;

    const/4 v3, 0x0

    invoke-interface {v9, v2, v3}, Lorg/eclipse/jgit/lib/ProgressMonitor;->beginTask(Ljava/lang/String;I)V

    .line 390
    iget-object v2, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->srcPacks:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_48
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v12, 0x1

    if-nez v2, :cond_77

    .line 418
    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_53
    :goto_53
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_5d

    .line 425
    invoke-interface/range {p3 .. p3}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    return-void

    .line 418
    :cond_5d
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/revwalk/RevObject;

    .line 419
    iget-object v4, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->added:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/revwalk/RevObject;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v4

    if-nez v4, :cond_53

    .line 420
    invoke-interface {v9, v12}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    .line 421
    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->addObject(Lorg/eclipse/jgit/revwalk/RevObject;)V

    .line 422
    iget-object v4, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->added:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/revwalk/RevObject;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    goto :goto_53

    .line 390
    :cond_77
    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v13, v2

    check-cast v13, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    .line 391
    invoke-direct {v0, v13, v8}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->toInclude(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)Ljava/util/List;

    move-result-object v2

    .line 392
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_89

    goto :goto_48

    .line 395
    :cond_89
    invoke-virtual {v13, v8}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->getReverseIdx(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;

    move-result-object v14

    .line 396
    new-instance v15, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectRepresentation;

    invoke-direct {v15, v13}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectRepresentation;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;)V

    .line 397
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_96
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_9d

    goto :goto_48

    :cond_9d
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor$ObjectIdWithOffset;

    .line 398
    iget-wide v3, v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor$ObjectIdWithOffset;->offset:J

    invoke-virtual {v13, v8, v3, v4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->getObjectType(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;J)I

    move-result v7

    .line 399
    iget-object v3, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->rw:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v3, v2, v7}, Lorg/eclipse/jgit/revwalk/RevWalk;->lookupAny(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v3

    .line 400
    iget-object v4, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->added:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/revwalk/RevObject;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v4

    if-eqz v4, :cond_b8

    goto :goto_96

    .line 403
    :cond_b8
    invoke-interface {v9, v12}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    .line 404
    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->addObject(Lorg/eclipse/jgit/revwalk/RevObject;)V

    .line 405
    iget-object v4, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->added:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/revwalk/RevObject;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    .line 407
    iget-wide v4, v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor$ObjectIdWithOffset;->offset:J

    move-object v2, v13

    move-object v3, v15

    move-object/from16 v6, p2

    move v12, v7

    move-object v7, v14

    invoke-virtual/range {v2 .. v7}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->representation(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectRepresentation;JLorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;)V

    .line 408
    invoke-virtual {v15}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectRepresentation;->getFormat()I

    move-result v2

    if-eqz v2, :cond_d5

    goto :goto_f7

    .line 411
    :cond_d5
    iget-object v2, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->rw:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v15}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectRepresentation;->getDeltaBase()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    invoke-virtual {v2, v3, v12}, Lorg/eclipse/jgit/revwalk/RevWalk;->lookupAny(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v2

    .line 412
    iget-object v3, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->added:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/revwalk/RevObject;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v3

    if-nez v3, :cond_f7

    iget-object v3, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->isBase:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/revwalk/RevObject;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v3

    if-nez v3, :cond_f7

    .line 413
    invoke-interface {v10, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 414
    iget-object v3, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->isBase:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/revwalk/RevObject;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    :cond_f7
    :goto_f7
    const/4 v12, 0x1

    goto :goto_96
.end method

.method private compactPacks(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;
        }
    .end annotation

    .line 231
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->repo:Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;->getObjectDatabase()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    move-result-object v0

    .line 232
    new-instance v1, Lorg/eclipse/jgit/storage/pack/PackConfig;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->repo:Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/storage/pack/PackConfig;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    const/4 v2, 0x2

    .line 233
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/storage/pack/PackConfig;->setIndexVersion(I)V

    const/4 v2, 0x0

    .line 234
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/storage/pack/PackConfig;->setDeltaCompress(Z)V

    const/4 v3, 0x1

    .line 235
    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/storage/pack/PackConfig;->setReuseDeltas(Z)V

    .line 236
    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/storage/pack/PackConfig;->setReuseObjects(Z)V

    const/4 v4, 0x0

    .line 238
    :try_start_1d
    new-instance v5, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;

    invoke-direct {v5, v1, p1}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;-><init>(Lorg/eclipse/jgit/storage/pack/PackConfig;Lorg/eclipse/jgit/lib/ObjectReader;)V
    :try_end_22
    .catchall {:try_start_1d .. :try_end_22} :catchall_66

    .line 239
    :try_start_22
    invoke-virtual {v5, v3}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->setDeltaBaseAsOffset(Z)V

    .line 240
    invoke-virtual {v5, v2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->setReuseDeltaCommits(Z)V

    .line 242
    invoke-direct {p0, v5, p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->addObjectsToPack(Lorg/eclipse/jgit/internal/storage/pack/PackWriter;Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 243
    invoke-virtual {v5}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->getObjectCount()J

    move-result-wide v1
    :try_end_2f
    .catchall {:try_start_22 .. :try_end_2f} :catchall_60

    const-wide/16 v6, 0x0

    cmp-long p1, v1, v6

    if-nez p1, :cond_39

    .line 263
    :try_start_35
    invoke-virtual {v5}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->close()V
    :try_end_38
    .catchall {:try_start_35 .. :try_end_38} :catchall_66

    return-void

    .line 248
    :cond_39
    :try_start_39
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->initOutDesc(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;)V
    :try_end_3c
    .catchall {:try_start_39 .. :try_end_3c} :catchall_60

    .line 250
    :try_start_3c
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->outDesc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    invoke-static {v0, p1, v5, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->writePack(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;Lorg/eclipse/jgit/internal/storage/pack/PackWriter;Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 251
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->outDesc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    invoke-static {v0, p1, v5}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->writeIndex(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;Lorg/eclipse/jgit/internal/storage/pack/PackWriter;)V

    .line 253
    invoke-virtual {v5}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->getStatistics()Lorg/eclipse/jgit/storage/pack/PackStatistics;

    move-result-object p1

    .line 255
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->outDesc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->setPackStats(Lorg/eclipse/jgit/storage/pack/PackStatistics;)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    .line 256
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->newStats:Lorg/eclipse/jgit/storage/pack/PackStatistics;
    :try_end_51
    .catchall {:try_start_3c .. :try_end_51} :catchall_55

    .line 263
    :try_start_51
    invoke-virtual {v5}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->close()V
    :try_end_54
    .catchall {:try_start_51 .. :try_end_54} :catchall_66

    return-void

    :catchall_55
    move-exception p1

    .line 260
    :try_start_56
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->outDesc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    invoke-static {p2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->rollbackPack(Ljava/util/Collection;)V

    .line 262
    throw p1
    :try_end_60
    .catchall {:try_start_56 .. :try_end_60} :catchall_60

    :catchall_60
    move-exception p1

    move-object v4, p1

    .line 263
    :try_start_62
    invoke-virtual {v5}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->close()V

    throw v4
    :try_end_66
    .catchall {:try_start_62 .. :try_end_66} :catchall_66

    :catchall_66
    move-exception p1

    if-eqz v4, :cond_6f

    if-eq v4, p1, :cond_6e

    invoke-virtual {v4, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6e
    move-object p1, v4

    :cond_6f
    throw p1
.end method

.method private compactReftables(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 278
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->repo:Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;->getObjectDatabase()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    move-result-object v0

    .line 279
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->srcReftables:Ljava/util/List;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->reftableComparator()Ljava/util/Comparator;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 281
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->initOutDesc(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;)V

    const/4 v1, 0x0

    .line 282
    :try_start_13
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->srcReftables:Ljava/util/List;

    invoke-static {p1, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableStack;->open(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Ljava/util/List;)Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableStack;

    move-result-object p1
    :try_end_19
    .catchall {:try_start_13 .. :try_end_19} :catchall_6f

    .line 283
    :try_start_19
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->outDesc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    sget-object v3, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->REFTABLE:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v0, v2, v3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->writeFile(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;

    move-result-object v0
    :try_end_21
    .catchall {:try_start_19 .. :try_end_21} :catchall_5f

    .line 284
    :try_start_21
    new-instance v2, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;

    invoke-direct {v2, v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;-><init>(Ljava/io/OutputStream;)V

    .line 285
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableStack;->readers()Ljava/util/List;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->addAll(Ljava/util/List;)V

    const/4 v3, 0x1

    .line 286
    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->setIncludeDeletes(Z)Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;

    .line 287
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->reftableConfig:Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;

    invoke-static {v3, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->configureReftable(Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->setConfig(Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;

    .line 288
    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->compact()V

    .line 289
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->outDesc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    sget-object v4, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->REFTABLE:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->addFileExt(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)V

    .line 290
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->outDesc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->getStats()Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;

    move-result-object v2

    invoke-virtual {v3, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->setReftableStats(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;)V
    :try_end_4d
    .catchall {:try_start_21 .. :try_end_4d} :catchall_58

    if-eqz v0, :cond_52

    .line 291
    :try_start_4f
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;->close()V
    :try_end_52
    .catchall {:try_start_4f .. :try_end_52} :catchall_5f

    :cond_52
    if-eqz p1, :cond_57

    :try_start_54
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableStack;->close()V
    :try_end_57
    .catchall {:try_start_54 .. :try_end_57} :catchall_6f

    :cond_57
    return-void

    :catchall_58
    move-exception v1

    if-eqz v0, :cond_5e

    :try_start_5b
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;->close()V

    :cond_5e
    throw v1
    :try_end_5f
    .catchall {:try_start_5b .. :try_end_5f} :catchall_5f

    :catchall_5f
    move-exception v0

    if-nez v1, :cond_64

    move-object v1, v0

    goto :goto_69

    :cond_64
    if-eq v1, v0, :cond_69

    :try_start_66
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_69
    :goto_69
    if-eqz p1, :cond_6e

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableStack;->close()V

    :cond_6e
    throw v1
    :try_end_6f
    .catchall {:try_start_66 .. :try_end_6f} :catchall_6f

    :catchall_6f
    move-exception p1

    if-eqz v1, :cond_78

    if-eq v1, p1, :cond_77

    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_77
    move-object p1, v1

    :cond_78
    throw p1
.end method

.method static configureReftable(Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;
    .registers 3

    .line 473
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;->blockSize()I

    move-result p1

    if-lez p1, :cond_13

    .line 475
    new-instance v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;-><init>(Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;)V

    .line 476
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->setRefBlockSize(I)V

    const/4 p0, 0x1

    .line 477
    invoke-virtual {v0, p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;->setAlignBlocks(Z)V

    move-object p0, v0

    :cond_13
    return-object p0
.end method

.method private estimatePackSize()J
    .registers 8

    .line 271
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->srcPacks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-wide/16 v1, 0x20

    move-wide v3, v1

    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_10

    return-wide v3

    :cond_10
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    .line 272
    invoke-virtual {v5}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->getPackDescription()Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    move-result-object v5

    sget-object v6, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v5, v6}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getFileSize(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)J

    move-result-wide v5

    sub-long/2addr v5, v1

    add-long/2addr v3, v5

    goto :goto_9
.end method

.method private initOutDesc(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 295
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->outDesc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    if-nez v0, :cond_10

    .line 296
    sget-object v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->COMPACT:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->estimatePackSize()J

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->newPack(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;J)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->outDesc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    :cond_10
    return-void
.end method

.method static synthetic lambda$1(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor$ObjectIdWithOffset;Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor$ObjectIdWithOffset;)I
    .registers 4

    .line 444
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor$ObjectIdWithOffset;->offset:J

    iget-wide p0, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor$ObjectIdWithOffset;->offset:J

    sub-long/2addr v0, p0

    invoke-static {v0, v1}, Ljava/lang/Long;->signum(J)I

    move-result p0

    return p0
.end method

.method private toInclude(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;",
            ")",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor$ObjectIdWithOffset;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 430
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->getPackIndex(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object p1

    .line 431
    new-instance p2, Lorg/eclipse/jgit/util/BlockList;

    .line 432
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->getObjectCount()J

    move-result-wide v0

    long-to-int v0, v0

    .line 431
    invoke-direct {p2, v0}, Lorg/eclipse/jgit/util/BlockList;-><init>(I)V

    .line 433
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_12
    :goto_12
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_21

    .line 443
    new-instance p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor$$ExternalSyntheticLambda0;

    invoke-direct {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p2, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object p2

    .line 433
    :cond_21
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;

    .line 434
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    .line 435
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->rw:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v2, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->lookupOrNull(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v2

    if-eqz v2, :cond_44

    .line 436
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->added:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/revwalk/RevObject;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v3

    if-nez v3, :cond_12

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->isBase:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/revwalk/RevObject;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v2

    if-eqz v2, :cond_44

    goto :goto_12

    .line 438
    :cond_44
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->exclude:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_4a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_5d

    .line 441
    new-instance v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor$ObjectIdWithOffset;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;->getOffset()J

    move-result-wide v3

    invoke-direct {v2, v1, v3, v4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor$ObjectIdWithOffset;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;J)V

    invoke-interface {p2, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_12

    .line 438
    :cond_5d
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/lib/ObjectIdSet;

    .line 439
    invoke-interface {v3, v1}, Lorg/eclipse/jgit/lib/ObjectIdSet;->contains(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v3

    if-eqz v3, :cond_4a

    goto :goto_12
.end method

.method private toPrune()Ljava/util/Collection;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;",
            ">;"
        }
    .end annotation

    .line 341
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 342
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->srcPacks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_80

    .line 346
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 347
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->srcReftables:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_72

    .line 351
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_26
    :goto_26
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_5a

    .line 358
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .line 359
    :cond_30
    :goto_30
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_42

    .line 366
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 367
    invoke-interface {v1, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 368
    invoke-interface {v1, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    return-object v1

    .line 360
    :cond_42
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    .line 361
    sget-object v4, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v1, v4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->hasFileExt(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Z

    move-result v4

    if-eqz v4, :cond_30

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_30

    .line 362
    invoke-interface {v3}, Ljava/util/Iterator;->remove()V

    goto :goto_30

    .line 352
    :cond_5a
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    .line 353
    sget-object v4, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->REFTABLE:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->hasFileExt(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Z

    move-result v4

    if-eqz v4, :cond_26

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_26

    .line 354
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_26

    .line 347
    :cond_72
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;

    .line 348
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;->getPackDescription()Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1c

    .line 342
    :cond_80
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    .line 343
    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->getPackDescription()Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto/16 :goto_b
.end method

.method private static writeIndex(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;Lorg/eclipse/jgit/internal/storage/pack/PackWriter;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 461
    :try_start_1
    sget-object v1, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {p0, p1, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->writeFile(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;

    move-result-object p0
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_3b

    .line 462
    :try_start_7
    new-instance v1, Lorg/eclipse/jgit/util/io/CountingOutputStream;

    invoke-direct {v1, p0}, Lorg/eclipse/jgit/util/io/CountingOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 463
    invoke-virtual {p2, v1}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->writeIndex(Ljava/io/OutputStream;)V

    .line 464
    sget-object v2, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {p1, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->addFileExt(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)V

    .line 465
    sget-object v2, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/io/CountingOutputStream;->getCount()J

    move-result-wide v3

    invoke-virtual {p1, v2, v3, v4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->setFileSize(Lorg/eclipse/jgit/internal/storage/pack/PackExt;J)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    .line 466
    sget-object v1, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;->blockSize()I

    move-result v2

    invoke-virtual {p1, v1, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->setBlockSize(Lorg/eclipse/jgit/internal/storage/pack/PackExt;I)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    .line 467
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->getIndexVersion()I

    move-result p2

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->setIndexVersion(I)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;
    :try_end_2d
    .catchall {:try_start_7 .. :try_end_2d} :catchall_33

    if-eqz p0, :cond_32

    .line 468
    :try_start_2f
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;->close()V

    :cond_32
    return-void

    :catchall_33
    move-exception p1

    move-object v0, p1

    if-eqz p0, :cond_3a

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;->close()V

    :cond_3a
    throw v0
    :try_end_3b
    .catchall {:try_start_2f .. :try_end_3b} :catchall_3b

    :catchall_3b
    move-exception p0

    if-eqz v0, :cond_44

    if-eq v0, p0, :cond_43

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_43
    move-object p0, v0

    :cond_44
    throw p0
.end method

.method private static writePack(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;Lorg/eclipse/jgit/internal/storage/pack/PackWriter;Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 451
    :try_start_1
    sget-object v1, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {p0, p1, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->writeFile(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;

    move-result-object p0
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_26

    .line 452
    :try_start_7
    invoke-virtual {p2, p3, p3, p0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->writePack(Lorg/eclipse/jgit/lib/ProgressMonitor;Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/io/OutputStream;)V

    .line 453
    sget-object p2, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->addFileExt(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)V

    .line 454
    sget-object p2, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;->blockSize()I

    move-result p3

    invoke-virtual {p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->setBlockSize(Lorg/eclipse/jgit/internal/storage/pack/PackExt;I)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;
    :try_end_18
    .catchall {:try_start_7 .. :try_end_18} :catchall_1e

    if-eqz p0, :cond_1d

    .line 455
    :try_start_1a
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;->close()V

    :cond_1d
    return-void

    :catchall_1e
    move-exception p1

    move-object v0, p1

    if-eqz p0, :cond_25

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;->close()V

    :cond_25
    throw v0
    :try_end_26
    .catchall {:try_start_1a .. :try_end_26} :catchall_26

    :catchall_26
    move-exception p0

    if-eqz v0, :cond_2f

    if-eq v0, p0, :cond_2e

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2e
    move-object p0, v0

    :cond_2f
    throw p0
.end method


# virtual methods
.method public add(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;
    .registers 3

    .line 121
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->srcPacks:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public add(Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;
    .registers 3

    .line 133
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->srcReftables:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public autoAdd()Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 148
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->repo:Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;->getObjectDatabase()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    move-result-object v0

    .line 149
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->getPacks()[Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_d
    if-lt v4, v2, :cond_3d

    .line 157
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->reftableConfig:Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;

    if-eqz v1, :cond_3c

    .line 158
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->getReftables()[Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;

    move-result-object v0

    array-length v1, v0

    :goto_18
    if-lt v3, v1, :cond_1b

    goto :goto_3c

    :cond_1b
    aget-object v2, v0, v3

    .line 159
    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;->getPackDescription()Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    move-result-object v4

    .line 160
    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getPackSource()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    move-result-object v5

    sget-object v6, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->GC:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    if-eq v5, v6, :cond_39

    .line 161
    sget-object v5, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->REFTABLE:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v4, v5}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getFileSize(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)J

    move-result-wide v4

    iget v6, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->autoAddSize:I

    int-to-long v6, v6

    cmp-long v4, v4, v6

    if-gez v4, :cond_39

    .line 162
    invoke-virtual {p0, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->add(Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;

    :cond_39
    add-int/lit8 v3, v3, 0x1

    goto :goto_18

    :cond_3c
    :goto_3c
    return-object p0

    .line 149
    :cond_3d
    aget-object v5, v1, v4

    .line 150
    invoke-virtual {v5}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->getPackDescription()Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    move-result-object v6

    .line 151
    sget-object v7, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v6, v7}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getFileSize(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)J

    move-result-wide v6

    iget v8, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->autoAddSize:I

    int-to-long v8, v8

    cmp-long v6, v6, v8

    if-gez v6, :cond_54

    .line 152
    invoke-virtual {p0, v5}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->add(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;

    goto :goto_57

    .line 154
    :cond_54
    invoke-virtual {p0, v5}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->exclude(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;

    :goto_57
    add-int/lit8 v4, v4, 0x1

    goto :goto_d
.end method

.method public compact(Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p1, :cond_4

    .line 209
    sget-object p1, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    .line 212
    :cond_4
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->repo:Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;->getObjectDatabase()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    move-result-object v0

    const/4 v1, 0x0

    .line 213
    :try_start_b
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->newReader()Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    move-result-object v2
    :try_end_f
    .catchall {:try_start_b .. :try_end_f} :catchall_4c

    .line 214
    :try_start_f
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->reftableConfig:Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;

    if-eqz v3, :cond_1e

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->srcReftables:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1e

    .line 215
    invoke-direct {p0, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->compactReftables(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)V

    .line 217
    :cond_1e
    invoke-direct {p0, v2, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->compactPacks(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 219
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->getNewPacks()Ljava/util/List;

    move-result-object p1

    .line 220
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->toPrune()Ljava/util/Collection;

    move-result-object v3

    .line 221
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_35

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_38

    .line 222
    :cond_35
    invoke-virtual {v0, p1, v3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->commitPack(Ljava/util/Collection;Ljava/util/Collection;)V
    :try_end_38
    .catchall {:try_start_f .. :try_end_38} :catchall_40

    :cond_38
    if-eqz v2, :cond_3d

    .line 224
    :try_start_3a
    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->close()V
    :try_end_3d
    .catchall {:try_start_3a .. :try_end_3d} :catchall_4c

    .line 225
    :cond_3d
    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->rw:Lorg/eclipse/jgit/revwalk/RevWalk;

    return-void

    :catchall_40
    move-exception p1

    if-eqz v2, :cond_46

    .line 224
    :try_start_43
    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->close()V

    :cond_46
    throw p1
    :try_end_47
    .catchall {:try_start_43 .. :try_end_47} :catchall_47

    :catchall_47
    move-exception v0

    move-object v5, v0

    move-object v0, p1

    move-object p1, v5

    goto :goto_4e

    :catchall_4c
    move-exception p1

    move-object v0, v1

    :goto_4e
    if-eqz v0, :cond_56

    if-eq v0, p1, :cond_55

    :try_start_52
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_55
    move-object p1, v0

    :cond_56
    throw p1
    :try_end_57
    .catchall {:try_start_52 .. :try_end_57} :catchall_57

    :catchall_57
    move-exception p1

    .line 225
    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->rw:Lorg/eclipse/jgit/revwalk/RevWalk;

    .line 226
    throw p1
.end method

.method public exclude(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 192
    :try_start_1
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->repo:Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;->newObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_1e

    .line 193
    :try_start_9
    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->getPackIndex(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object p1
    :try_end_d
    .catchall {:try_start_9 .. :try_end_d} :catchall_17

    if-eqz v1, :cond_12

    .line 194
    :try_start_f
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->close()V
    :try_end_12
    .catchall {:try_start_f .. :try_end_12} :catchall_1e

    .line 195
    :cond_12
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->exclude(Lorg/eclipse/jgit/lib/ObjectIdSet;)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;

    move-result-object p1

    return-object p1

    :catchall_17
    move-exception v0

    if-eqz v1, :cond_1d

    .line 194
    :try_start_1a
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->close()V

    :cond_1d
    throw v0
    :try_end_1e
    .catchall {:try_start_1a .. :try_end_1e} :catchall_1e

    :catchall_1e
    move-exception p1

    if-eqz v0, :cond_27

    if-eq v0, p1, :cond_26

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_26
    move-object p1, v0

    :cond_27
    throw p1
.end method

.method public exclude(Lorg/eclipse/jgit/lib/ObjectIdSet;)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;
    .registers 3

    .line 177
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->exclude:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getNewPackStatistics()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/storage/pack/PackStatistics;",
            ">;"
        }
    .end annotation

    .line 335
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->outDesc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    if-eqz v0, :cond_b

    .line 336
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->newStats:Lorg/eclipse/jgit/storage/pack/PackStatistics;

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    goto :goto_f

    .line 337
    :cond_b
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    :goto_f
    return-object v0
.end method

.method public getNewPacks()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;",
            ">;"
        }
    .end annotation

    .line 322
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->outDesc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    if-eqz v0, :cond_9

    .line 323
    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    goto :goto_d

    .line 324
    :cond_9
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    :goto_d
    return-object v0
.end method

.method public getSourcePacks()Ljava/util/Collection;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;",
            ">;"
        }
    .end annotation

    .line 306
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 307
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->srcPacks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_2c

    .line 310
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->srcReftables:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_17
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1e

    return-object v0

    :cond_1e
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;

    .line 311
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;->getPackDescription()Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_17

    .line 307
    :cond_2c
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    .line 308
    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->getPackDescription()Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_b
.end method

.method public setReftableConfig(Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;
    .registers 2

    .line 104
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->reftableConfig:Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;

    return-object p0
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.DfsPackCompactor.ObjectIdWithOffset (org.eclipse.jgit.internal.storage.dfs.DfsPackCompactor$ObjectIdWithOffset)
.class Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor$ObjectIdWithOffset;
.super Lorg/eclipse/jgit/lib/ObjectId;
.source "DfsPackCompactor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ObjectIdWithOffset"
.end annotation


# instance fields
.field final offset:J


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/lib/AnyObjectId;J)V
    .registers 4

    .line 486
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/lib/ObjectId;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 487
    iput-wide p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor$ObjectIdWithOffset;->offset:J

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.DfsPackCompactor$$ExternalSyntheticLambda0 (org.eclipse.jgit.internal.storage.dfs.DfsPackCompactor$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor$$ExternalSyntheticLambda0;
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

    check-cast p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor$ObjectIdWithOffset;

    check-cast p2, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor$ObjectIdWithOffset;

    invoke-static {p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->lambda$1(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor$ObjectIdWithOffset;Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor$ObjectIdWithOffset;)I

    move-result p1

    return p1
.end method
