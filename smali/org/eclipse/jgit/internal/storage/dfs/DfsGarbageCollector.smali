###### Class org.eclipse.jgit.internal.storage.dfs.DfsGarbageCollector (org.eclipse.jgit.internal.storage.dfs.DfsGarbageCollector)
.class public Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;
.super Ljava/lang/Object;
.source "DfsGarbageCollector.java"


# instance fields
.field private allHeadsAndTags:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation
.end field

.field private allTags:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation
.end field

.field private coalesceGarbageLimit:J

.field private convertToReftable:Z

.field private ctx:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

.field private expiredGarbagePacks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;",
            ">;"
        }
    .end annotation
.end field

.field private garbageTtlMillis:J

.field private includeDeletes:Z

.field private final newPackDesc:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;",
            ">;"
        }
    .end annotation
.end field

.field private final newPackObj:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ObjectIdSet;",
            ">;"
        }
    .end annotation
.end field

.field private final newPackStats:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/storage/pack/PackStatistics;",
            ">;"
        }
    .end annotation
.end field

.field private nonHeads:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation
.end field

.field private final objdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

.field private packConfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

.field private packsBefore:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;",
            ">;"
        }
    .end annotation
.end field

.field private final refdb:Lorg/eclipse/jgit/lib/RefDatabase;

.field private refsBefore:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation
.end field

.field private reftableConfig:Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;

.field private reftableInitialMaxUpdateIndex:J

.field private reftableInitialMinUpdateIndex:J

.field private reftablesBefore:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;",
            ">;"
        }
    .end annotation
.end field

.field private final repo:Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;

.field private startTimeMillis:J

.field private tagTargets:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;)V
    .registers 6

    .line 104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 77
    iput-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->convertToReftable:Z

    const-wide/16 v0, 0x1

    .line 79
    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->reftableInitialMinUpdateIndex:J

    .line 80
    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->reftableInitialMaxUpdateIndex:J

    const-wide/32 v2, 0x3200000

    .line 84
    iput-wide v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->coalesceGarbageLimit:J

    .line 85
    sget-object v2, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v2, v0, v1}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->garbageTtlMillis:J

    .line 105
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->repo:Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;

    .line 106
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->refdb:Lorg/eclipse/jgit/lib/RefDatabase;

    .line 107
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;->getObjectDatabase()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->objdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    .line 108
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->newPackDesc:Ljava/util/List;

    .line 109
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->newPackStats:Ljava/util/List;

    .line 110
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->newPackObj:Ljava/util/List;

    .line 112
    new-instance v0, Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/storage/pack/PackConfig;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->packConfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

    const/4 p1, 0x2

    .line 113
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/storage/pack/PackConfig;->setIndexVersion(I)V

    return-void
.end method

.method private anyPackHas(Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 4

    .line 594
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->newPackObj:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_e

    const/4 p1, 0x0

    return p1

    :cond_e
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/lib/ObjectIdSet;

    .line 595
    invoke-interface {v1, p1}, Lorg/eclipse/jgit/lib/ObjectIdSet;->contains(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v1

    if-eqz v1, :cond_6

    const/4 p1, 0x1

    return p1
.end method

.method private static dayStartInMillis(J)J
    .registers 4

    .line 468
    new-instance v0, Ljava/util/GregorianCalendar;

    .line 469
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/SystemReader;->getTimeZone()Ljava/util/TimeZone;

    move-result-object v1

    .line 468
    invoke-direct {v0, v1}, Ljava/util/GregorianCalendar;-><init>(Ljava/util/TimeZone;)V

    .line 470
    invoke-virtual {v0, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const/16 p0, 0xb

    const/4 p1, 0x0

    .line 471
    invoke-virtual {v0, p0, p1}, Ljava/util/Calendar;->set(II)V

    const/16 p0, 0xc

    .line 472
    invoke-virtual {v0, p0, p1}, Ljava/util/Calendar;->set(II)V

    const/16 p0, 0xd

    .line 473
    invoke-virtual {v0, p0, p1}, Ljava/util/Calendar;->set(II)V

    const/16 p0, 0xe

    .line 474
    invoke-virtual {v0, p0, p1}, Ljava/util/Calendar;->set(II)V

    .line 475
    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide p0

    return-wide p0
.end method

.method private varargs estimateGcPackSize(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;[Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;)J
    .registers 9

    .line 623
    invoke-static {p1, p2}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;[Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object p1

    .line 628
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->getSourcePacks()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const-wide/16 v0, 0x20

    move-wide v2, v0

    :cond_f
    :goto_f
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_16

    return-wide v2

    :cond_16
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    .line 629
    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getPackSource()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_f

    .line 630
    sget-object v5, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v4, v5}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getFileSize(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)J

    move-result-wide v4

    sub-long/2addr v4, v0

    add-long/2addr v2, v4

    goto :goto_f
.end method

.method private getAllRefs()Ljava/util/Collection;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 366
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->refdb:Lorg/eclipse/jgit/lib/RefDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/RefDatabase;->getRefs()Ljava/util/List;

    move-result-object v0

    .line 367
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->refdb:Lorg/eclipse/jgit/lib/RefDatabase;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefDatabase;->getAdditionalRefs()Ljava/util/List;

    move-result-object v1

    .line 368
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_44

    .line 369
    new-instance v2, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v3

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    add-int/2addr v3, v4

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 370
    invoke-interface {v2, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 372
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_27
    :goto_27
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_2e

    return-object v2

    :cond_2e
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/Ref;

    .line 373
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "refs/"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_27

    .line 374
    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_27

    :cond_44
    return-object v0
.end method

.method private hasGcReftable()Z
    .registers 4

    .line 707
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->reftablesBefore:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_e

    const/4 v0, 0x0

    return v0

    :cond_e
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;

    .line 708
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;->getPackDescription()Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getPackSource()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    move-result-object v1

    sget-object v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->GC:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    if-ne v1, v2, :cond_6

    const/4 v0, 0x1

    return v0
.end method

.method private static isHead(Lorg/eclipse/jgit/lib/Ref;)Z
    .registers 2

    .line 601
    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "refs/heads/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static isTag(Lorg/eclipse/jgit/lib/Ref;)Z
    .registers 2

    .line 605
    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "refs/tags/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private newPackWriter()Lorg/eclipse/jgit/internal/storage/pack/PackWriter;
    .registers 4

    .line 616
    new-instance v0, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->packConfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->ctx:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;-><init>(Lorg/eclipse/jgit/storage/pack/PackConfig;Lorg/eclipse/jgit/lib/ObjectReader;)V

    const/4 v1, 0x1

    .line 617
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->setDeltaBaseAsOffset(Z)V

    const/4 v1, 0x0

    .line 618
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->setReuseDeltaCommits(Z)V

    return-object v0
.end method

.method private objectsBefore()I
    .registers 5

    .line 610
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->packsBefore:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_e

    return v1

    :cond_e
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    .line 611
    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->getPackDescription()Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getObjectCount()J

    move-result-wide v2

    long-to-int v2, v2

    add-int/2addr v1, v2

    goto :goto_7
.end method

.method private packGarbage(Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    .registers 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v7, p0

    move-object/from16 v0, p1

    .line 556
    new-instance v1, Lorg/eclipse/jgit/storage/pack/PackConfig;

    iget-object v2, v7, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->packConfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/storage/pack/PackConfig;-><init>(Lorg/eclipse/jgit/storage/pack/PackConfig;)V

    const/4 v2, 0x1

    .line 557
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/storage/pack/PackConfig;->setReuseDeltas(Z)V

    .line 558
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/storage/pack/PackConfig;->setReuseObjects(Z)V

    const/4 v3, 0x0

    .line 559
    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/storage/pack/PackConfig;->setDeltaCompress(Z)V

    .line 560
    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/storage/pack/PackConfig;->setBuildBitmaps(Z)V

    .line 562
    :try_start_19
    new-instance v9, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;

    iget-object v3, v7, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->ctx:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    invoke-direct {v9, v1, v3}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;-><init>(Lorg/eclipse/jgit/storage/pack/PackConfig;Lorg/eclipse/jgit/lib/ObjectReader;)V
    :try_end_20
    .catchall {:try_start_19 .. :try_end_20} :catchall_f2

    .line 563
    :try_start_20
    new-instance v10, Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v1, v7, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->ctx:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    invoke-direct {v10, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;)V
    :try_end_27
    .catchall {:try_start_20 .. :try_end_27} :catchall_e0

    .line 564
    :try_start_27
    invoke-virtual {v9, v2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->setDeltaBaseAsOffset(Z)V

    .line 565
    invoke-virtual {v9, v2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->setReuseDeltaCommits(Z)V

    .line 566
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->findingGarbage:Ljava/lang/String;

    invoke-direct/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->objectsBefore()I

    move-result v3

    invoke-interface {v0, v1, v3}, Lorg/eclipse/jgit/lib/ProgressMonitor;->beginTask(Ljava/lang/String;I)V

    .line 568
    iget-object v1, v7, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->packsBefore:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const-wide/16 v3, 0x20

    move-wide v5, v3

    :goto_43
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3
    :try_end_47
    .catchall {:try_start_27 .. :try_end_47} :catchall_d7

    if-nez v3, :cond_6c

    .line 587
    :try_start_49
    invoke-interface/range {p1 .. p1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    .line 588
    invoke-virtual {v9}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->getObjectCount()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v3, v1

    if-gez v1, :cond_60

    .line 589
    sget-object v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->UNREACHABLE_GARBAGE:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    move-object/from16 v1, p0

    move-object v3, v9

    move-object/from16 v4, p1

    invoke-direct/range {v1 .. v6}, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->writePack(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;Lorg/eclipse/jgit/internal/storage/pack/PackWriter;Lorg/eclipse/jgit/lib/ProgressMonitor;J)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;
    :try_end_60
    .catchall {:try_start_49 .. :try_end_60} :catchall_67

    .line 590
    :cond_60
    :try_start_60
    invoke-virtual {v10}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_63
    .catchall {:try_start_60 .. :try_end_63} :catchall_e0

    :try_start_63
    invoke-virtual {v9}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->close()V
    :try_end_66
    .catchall {:try_start_63 .. :try_end_66} :catchall_f2

    return-void

    :catchall_67
    move-exception v0

    move-object v8, v0

    move-object v15, v9

    goto/16 :goto_da

    .line 568
    :cond_6c
    :try_start_6c
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    .line 569
    iget-object v4, v7, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->ctx:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->getPackIndex(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object v4

    .line 570
    iget-object v11, v7, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->ctx:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    invoke-virtual {v3, v11}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->getReverseIdx(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;

    move-result-object v11

    .line 571
    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->getPackDescription()Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    move-result-object v12

    sget-object v13, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v12, v13}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getFileSize(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)J

    move-result-wide v12

    const-wide/16 v14, 0x14

    sub-long/2addr v12, v14

    .line 573
    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_8f
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-nez v14, :cond_96

    goto :goto_43

    :cond_96
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;

    .line 574
    invoke-interface {v0, v2}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    .line 575
    invoke-virtual {v14}, Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v15

    .line 576
    invoke-virtual {v10, v15}, Lorg/eclipse/jgit/revwalk/RevWalk;->lookupOrNull(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v16

    if-nez v16, :cond_d4

    invoke-direct {v7, v15}, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->anyPackHas(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v16
    :try_end_ad
    .catchall {:try_start_6c .. :try_end_ad} :catchall_d7

    if-eqz v16, :cond_b0

    goto :goto_d4

    :cond_b0
    move-object/from16 v17, v9

    .line 579
    :try_start_b2
    invoke-virtual {v14}, Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;->getOffset()J

    move-result-wide v8

    .line 580
    iget-object v14, v7, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->ctx:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    invoke-virtual {v3, v14, v8, v9}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->getObjectType(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;J)I

    move-result v14

    .line 581
    invoke-virtual {v10, v15, v14}, Lorg/eclipse/jgit/revwalk/RevWalk;->lookupAny(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v14
    :try_end_c0
    .catchall {:try_start_b2 .. :try_end_c0} :catchall_d0

    move-object/from16 v15, v17

    :try_start_c2
    invoke-virtual {v15, v14}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->addObject(Lorg/eclipse/jgit/revwalk/RevObject;)V

    .line 582
    invoke-virtual {v11, v8, v9, v12, v13}, Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;->findNextOffset(JJ)J

    move-result-wide v17
    :try_end_c9
    .catchall {:try_start_c2 .. :try_end_c9} :catchall_ce

    sub-long v17, v17, v8

    add-long v5, v5, v17

    goto :goto_d5

    :catchall_ce
    move-exception v0

    goto :goto_d9

    :catchall_d0
    move-exception v0

    move-object/from16 v15, v17

    goto :goto_d9

    :cond_d4
    :goto_d4
    move-object v15, v9

    :goto_d5
    move-object v9, v15

    goto :goto_8f

    :catchall_d7
    move-exception v0

    move-object v15, v9

    :goto_d9
    move-object v8, v0

    .line 590
    :goto_da
    :try_start_da
    invoke-virtual {v10}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v8
    :try_end_de
    .catchall {:try_start_da .. :try_end_de} :catchall_de

    :catchall_de
    move-exception v0

    goto :goto_e3

    :catchall_e0
    move-exception v0

    move-object v15, v9

    const/4 v8, 0x0

    :goto_e3
    if-eqz v8, :cond_ed

    if-eq v8, v0, :cond_ee

    :try_start_e7
    invoke-virtual {v8, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_ee

    :catchall_eb
    move-exception v0

    goto :goto_f4

    :cond_ed
    move-object v8, v0

    :cond_ee
    :goto_ee
    invoke-virtual {v15}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->close()V

    throw v8
    :try_end_f2
    .catchall {:try_start_e7 .. :try_end_f2} :catchall_eb

    :catchall_f2
    move-exception v0

    const/4 v8, 0x0

    :goto_f4
    if-eqz v8, :cond_fc

    if-eq v8, v0, :cond_fd

    invoke-virtual {v8, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_fd

    :cond_fc
    move-object v8, v0

    :cond_fd
    :goto_fd
    throw v8
.end method

.method private packHeads(Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 524
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->allHeadsAndTags:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 525
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->writeReftable()V

    return-void

    :cond_c
    const/4 v0, 0x0

    .line 529
    :try_start_d
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->newPackWriter()Lorg/eclipse/jgit/internal/storage/pack/PackWriter;

    move-result-object v7
    :try_end_11
    .catchall {:try_start_d .. :try_end_11} :catchall_5f

    .line 530
    :try_start_11
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->tagTargets:Ljava/util/Set;

    invoke-virtual {v7, v1}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->setTagTargets(Ljava/util/Set;)V

    .line 531
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->allHeadsAndTags:Ljava/util/Set;

    sget-object v4, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->NONE:Ljava/util/Set;

    sget-object v5, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->NONE:Ljava/util/Set;

    iget-object v6, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->allTags:Ljava/util/Set;

    move-object v1, v7

    move-object v2, p1

    invoke-virtual/range {v1 .. v6}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->preparePack(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;)V

    .line 532
    invoke-virtual {v7}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->getObjectCount()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v3, v1

    if-gez v1, :cond_4e

    .line 533
    sget-object v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->INSERT:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    const/4 v2, 0x3

    new-array v2, v2, [Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    sget-object v3, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->RECEIVE:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    sget-object v3, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->COMPACT:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    const/4 v4, 0x1

    aput-object v3, v2, v4

    sget-object v3, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->GC:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    const/4 v4, 0x2

    aput-object v3, v2, v4

    invoke-direct {p0, v1, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->estimateGcPackSize(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;[Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;)J

    move-result-wide v5

    .line 534
    sget-object v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->GC:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    move-object v1, p0

    move-object v3, v7

    move-object v4, p1

    invoke-direct/range {v1 .. v6}, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->writePack(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;Lorg/eclipse/jgit/internal/storage/pack/PackWriter;Lorg/eclipse/jgit/lib/ProgressMonitor;J)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    goto :goto_51

    .line 536
    :cond_4e
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->writeReftable()V
    :try_end_51
    .catchall {:try_start_11 .. :try_end_51} :catchall_57

    :goto_51
    if-eqz v7, :cond_56

    .line 538
    :try_start_53
    invoke-virtual {v7}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->close()V

    :cond_56
    return-void

    :catchall_57
    move-exception p1

    move-object v0, p1

    if-eqz v7, :cond_5e

    invoke-virtual {v7}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->close()V

    :cond_5e
    throw v0
    :try_end_5f
    .catchall {:try_start_53 .. :try_end_5f} :catchall_5f

    :catchall_5f
    move-exception p1

    if-eqz v0, :cond_68

    if-eq v0, p1, :cond_67

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_67
    move-object p1, v0

    :cond_68
    throw p1
.end method

.method private packIsCoalesceableGarbage(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;J)Z
    .registers 20

    move-object/from16 v0, p0

    .line 436
    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getPackSource()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    move-result-object v1

    sget-object v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->UNREACHABLE_GARBAGE:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    const/4 v3, 0x0

    if-ne v1, v2, :cond_58

    .line 437
    sget-object v1, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    move-object/from16 v2, p1

    invoke-virtual {v2, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getFileSize(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)J

    move-result-wide v4

    iget-wide v6, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->coalesceGarbageLimit:J

    cmp-long v1, v4, v6

    if-ltz v1, :cond_1a

    goto :goto_58

    .line 441
    :cond_1a
    iget-wide v4, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->garbageTtlMillis:J

    const-wide/16 v6, 0x0

    cmp-long v1, v4, v6

    const/4 v4, 0x1

    if-nez v1, :cond_24

    return v4

    .line 445
    :cond_24
    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getLastModified()J

    move-result-wide v1

    .line 446
    invoke-static {v1, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->dayStartInMillis(J)J

    move-result-wide v8

    .line 447
    invoke-static/range {p2 .. p3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->dayStartInMillis(J)J

    move-result-wide v10

    cmp-long v5, v8, v10

    if-eqz v5, :cond_35

    return v3

    .line 453
    :cond_35
    iget-wide v12, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->garbageTtlMillis:J

    sget-object v5, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v14, 0x1

    invoke-virtual {v5, v14, v15}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v14

    cmp-long v5, v12, v14

    if-lez v5, :cond_44

    return v4

    .line 457
    :cond_44
    iget-wide v12, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->garbageTtlMillis:J

    const-wide/16 v14, 0x3

    div-long/2addr v12, v14

    cmp-long v5, v12, v6

    if-nez v5, :cond_4e

    return v3

    :cond_4e
    sub-long/2addr v1, v8

    .line 462
    div-long/2addr v1, v12

    sub-long v5, p2, v10

    .line 463
    div-long/2addr v5, v12

    cmp-long v1, v1, v5

    if-nez v1, :cond_58

    return v4

    :cond_58
    :goto_58
    return v3
.end method

.method private packIsExpiredGarbage(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;J)Z
    .registers 8

    .line 411
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getPackSource()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    move-result-object v0

    sget-object v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->UNREACHABLE_GARBAGE:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    if-ne v0, v1, :cond_1d

    .line 412
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->garbageTtlMillis:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_1d

    .line 413
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getLastModified()J

    move-result-wide v0

    sub-long/2addr p2, v0

    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->garbageTtlMillis:J

    cmp-long p1, p2, v0

    if-ltz p1, :cond_1d

    const/4 p1, 0x1

    return p1

    :cond_1d
    const/4 p1, 0x0

    return p1
.end method

.method private packRest(Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 542
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->nonHeads:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    :cond_9
    const/4 v0, 0x0

    .line 545
    :try_start_a
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->newPackWriter()Lorg/eclipse/jgit/internal/storage/pack/PackWriter;

    move-result-object v7
    :try_end_e
    .catchall {:try_start_a .. :try_end_e} :catchall_63

    .line 546
    :try_start_e
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->newPackObj:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_14
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_51

    .line 548
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->nonHeads:Ljava/util/Set;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->allHeadsAndTags:Ljava/util/Set;

    invoke-virtual {v7, p1, v1, v2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->preparePack(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Set;Ljava/util/Set;)V

    .line 549
    invoke-virtual {v7}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->getObjectCount()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v3, v1

    if-gez v1, :cond_4b

    .line 550
    sget-object v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->GC_REST:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    .line 551
    sget-object v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->INSERT:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    const/4 v3, 0x3

    new-array v3, v3, [Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    sget-object v4, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->RECEIVE:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    sget-object v4, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->COMPACT:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    const/4 v5, 0x1

    aput-object v4, v3, v5

    sget-object v4, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->GC_REST:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    const/4 v5, 0x2

    aput-object v4, v3, v5

    invoke-direct {p0, v1, v3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->estimateGcPackSize(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;[Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;)J

    move-result-wide v5

    move-object v1, p0

    move-object v3, v7

    move-object v4, p1

    .line 550
    invoke-direct/range {v1 .. v6}, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->writePack(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;Lorg/eclipse/jgit/internal/storage/pack/PackWriter;Lorg/eclipse/jgit/lib/ProgressMonitor;J)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;
    :try_end_4b
    .catchall {:try_start_e .. :try_end_4b} :catchall_5b

    :cond_4b
    if-eqz v7, :cond_50

    .line 552
    :try_start_4d
    invoke-virtual {v7}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->close()V
    :try_end_50
    .catchall {:try_start_4d .. :try_end_50} :catchall_63

    :cond_50
    return-void

    .line 546
    :cond_51
    :try_start_51
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/lib/ObjectIdSet;

    .line 547
    invoke-virtual {v7, v2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->excludeObjects(Lorg/eclipse/jgit/lib/ObjectIdSet;)V
    :try_end_5a
    .catchall {:try_start_51 .. :try_end_5a} :catchall_5b

    goto :goto_14

    :catchall_5b
    move-exception p1

    move-object v0, p1

    if-eqz v7, :cond_62

    .line 552
    :try_start_5f
    invoke-virtual {v7}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->close()V

    :cond_62
    throw v0
    :try_end_63
    .catchall {:try_start_5f .. :try_end_63} :catchall_63

    :catchall_63
    move-exception p1

    if-eqz v0, :cond_6c

    if-eq v0, p1, :cond_6b

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6b
    move-object p1, v0

    :cond_6c
    throw p1
.end method

.method private readPacksBefore()V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 383
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->objdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->getPacks()[Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    move-result-object v0

    .line 384
    new-instance v1, Ljava/util/ArrayList;

    array-length v2, v0

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->packsBefore:Ljava/util/List;

    .line 385
    new-instance v1, Ljava/util/ArrayList;

    array-length v2, v0

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->expiredGarbagePacks:Ljava/util/List;

    .line 387
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/SystemReader;->getCurrentTime()J

    move-result-wide v1

    .line 388
    array-length v3, v0

    const/4 v4, 0x0

    :goto_20
    if-lt v4, v3, :cond_23

    return-void

    :cond_23
    aget-object v5, v0, v4

    .line 389
    invoke-virtual {v5}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->getPackDescription()Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    move-result-object v6

    .line 390
    invoke-virtual {v6}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getPackSource()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    move-result-object v7

    sget-object v8, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->UNREACHABLE_GARBAGE:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    if-eq v7, v8, :cond_37

    .line 391
    iget-object v6, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->packsBefore:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4e

    .line 392
    :cond_37
    invoke-direct {p0, v6, v1, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->packIsExpiredGarbage(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;J)Z

    move-result v7

    if-eqz v7, :cond_43

    .line 393
    iget-object v6, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->expiredGarbagePacks:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4e

    .line 394
    :cond_43
    invoke-direct {p0, v6, v1, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->packIsCoalesceableGarbage(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;J)Z

    move-result v6

    if-eqz v6, :cond_4e

    .line 395
    iget-object v6, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->packsBefore:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4e
    :goto_4e
    add-int/lit8 v4, v4, 0x1

    goto :goto_20
.end method

.method private readReftablesBefore()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 401
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->objdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->getReftables()[Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;

    move-result-object v0

    .line 402
    new-instance v1, Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->reftablesBefore:Ljava/util/List;

    return-void
.end method

.method private toPrune()Ljava/util/Set;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;",
            ">;"
        }
    .end annotation

    .line 508
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 509
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->packsBefore:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_4b

    .line 512
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->reftableConfig:Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;

    if-eqz v1, :cond_30

    .line 513
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->reftablesBefore:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_22

    goto :goto_30

    :cond_22
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;

    .line 514
    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;->getPackDescription()Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1b

    .line 517
    :cond_30
    :goto_30
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->expiredGarbagePacks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_36
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_3d

    return-object v0

    :cond_3d
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    .line 518
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->getPackDescription()Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_36

    .line 509
    :cond_4b
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    .line 510
    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->getPackDescription()Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_b
.end method

.method private writePack(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;Lorg/eclipse/jgit/internal/storage/pack/PackWriter;Lorg/eclipse/jgit/lib/ProgressMonitor;J)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 638
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->repo:Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;->getObjectDatabase()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    move-result-object v0

    invoke-virtual {v0, p1, p4, p5}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->newPack(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;J)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    move-result-object p4

    .line 641
    sget-object p5, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->GC:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    if-ne p1, p5, :cond_15

    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->reftableConfig:Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;

    if-eqz p1, :cond_15

    .line 642
    invoke-direct {p0, p4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->writeReftable(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;)V

    :cond_15
    const/4 p1, 0x0

    .line 645
    :try_start_16
    iget-object p5, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->objdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    sget-object v0, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {p5, p4, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->writeFile(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;

    move-result-object p5
    :try_end_1e
    .catchall {:try_start_16 .. :try_end_1e} :catchall_e5

    .line 646
    :try_start_1e
    invoke-virtual {p2, p3, p3, p5}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->writePack(Lorg/eclipse/jgit/lib/ProgressMonitor;Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/io/OutputStream;)V

    .line 647
    sget-object v0, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {p4, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->addFileExt(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)V

    .line 648
    sget-object v0, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {p5}, Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;->blockSize()I

    move-result v1

    invoke-virtual {p4, v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->setBlockSize(Lorg/eclipse/jgit/internal/storage/pack/PackExt;I)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;
    :try_end_2f
    .catchall {:try_start_1e .. :try_end_2f} :catchall_de

    if-eqz p5, :cond_34

    .line 649
    :try_start_31
    invoke-virtual {p5}, Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;->close()V
    :try_end_34
    .catchall {:try_start_31 .. :try_end_34} :catchall_e5

    .line 651
    :cond_34
    :try_start_34
    iget-object p5, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->objdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    sget-object v0, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {p5, p4, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->writeFile(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;

    move-result-object p5
    :try_end_3c
    .catchall {:try_start_34 .. :try_end_3c} :catchall_d3

    .line 652
    :try_start_3c
    new-instance v0, Lorg/eclipse/jgit/util/io/CountingOutputStream;

    invoke-direct {v0, p5}, Lorg/eclipse/jgit/util/io/CountingOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 653
    invoke-virtual {p2, v0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->writeIndex(Ljava/io/OutputStream;)V

    .line 654
    sget-object v1, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {p4, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->addFileExt(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)V

    .line 655
    sget-object v1, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/io/CountingOutputStream;->getCount()J

    move-result-wide v2

    invoke-virtual {p4, v1, v2, v3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->setFileSize(Lorg/eclipse/jgit/internal/storage/pack/PackExt;J)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    .line 656
    sget-object v0, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {p5}, Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;->blockSize()I

    move-result v1

    invoke-virtual {p4, v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->setBlockSize(Lorg/eclipse/jgit/internal/storage/pack/PackExt;I)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    .line 657
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->getIndexVersion()I

    move-result v0

    invoke-virtual {p4, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->setIndexVersion(I)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;
    :try_end_62
    .catchall {:try_start_3c .. :try_end_62} :catchall_cc

    if-eqz p5, :cond_67

    .line 658
    :try_start_64
    invoke-virtual {p5}, Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;->close()V
    :try_end_67
    .catchall {:try_start_64 .. :try_end_67} :catchall_d3

    .line 660
    :cond_67
    invoke-virtual {p2, p3}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->prepareBitmapIndex(Lorg/eclipse/jgit/lib/ProgressMonitor;)Z

    move-result p3

    if-eqz p3, :cond_ac

    .line 661
    :try_start_6d
    iget-object p3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->objdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    sget-object p5, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->BITMAP_INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {p3, p4, p5}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->writeFile(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;

    move-result-object p3
    :try_end_75
    .catchall {:try_start_6d .. :try_end_75} :catchall_a1

    .line 662
    :try_start_75
    new-instance p5, Lorg/eclipse/jgit/util/io/CountingOutputStream;

    invoke-direct {p5, p3}, Lorg/eclipse/jgit/util/io/CountingOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 663
    invoke-virtual {p2, p5}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->writeBitmapIndex(Ljava/io/OutputStream;)V

    .line 664
    sget-object v0, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->BITMAP_INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {p4, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->addFileExt(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)V

    .line 665
    sget-object v0, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->BITMAP_INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {p5}, Lorg/eclipse/jgit/util/io/CountingOutputStream;->getCount()J

    move-result-wide v1

    invoke-virtual {p4, v0, v1, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->setFileSize(Lorg/eclipse/jgit/internal/storage/pack/PackExt;J)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    .line 666
    sget-object p5, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->BITMAP_INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {p3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;->blockSize()I

    move-result v0

    invoke-virtual {p4, p5, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->setBlockSize(Lorg/eclipse/jgit/internal/storage/pack/PackExt;I)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;
    :try_end_94
    .catchall {:try_start_75 .. :try_end_94} :catchall_9a

    if-eqz p3, :cond_ac

    .line 667
    :try_start_96
    invoke-virtual {p3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;->close()V

    goto :goto_ac

    :catchall_9a
    move-exception p1

    if-eqz p3, :cond_a0

    invoke-virtual {p3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;->close()V

    :cond_a0
    throw p1
    :try_end_a1
    .catchall {:try_start_96 .. :try_end_a1} :catchall_a1

    :catchall_a1
    move-exception p2

    if-eqz p1, :cond_aa

    if-eq p1, p2, :cond_ab

    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_ab

    :cond_aa
    move-object p1, p2

    :cond_ab
    :goto_ab
    throw p1

    .line 670
    :cond_ac
    :goto_ac
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->getStatistics()Lorg/eclipse/jgit/storage/pack/PackStatistics;

    move-result-object p1

    .line 671
    invoke-virtual {p4, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->setPackStats(Lorg/eclipse/jgit/storage/pack/PackStatistics;)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    .line 672
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->startTimeMillis:J

    invoke-virtual {p4, v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->setLastModified(J)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    .line 673
    iget-object p3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->newPackDesc:Ljava/util/List;

    invoke-interface {p3, p4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 674
    iget-object p3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->newPackStats:Ljava/util/List;

    invoke-interface {p3, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 675
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->newPackObj:Ljava/util/List;

    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->getObjectSet()Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p4

    :catchall_cc
    move-exception p1

    if-eqz p5, :cond_d2

    .line 658
    :try_start_cf
    invoke-virtual {p5}, Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;->close()V

    :cond_d2
    throw p1
    :try_end_d3
    .catchall {:try_start_cf .. :try_end_d3} :catchall_d3

    :catchall_d3
    move-exception p2

    if-eqz p1, :cond_dc

    if-eq p1, p2, :cond_dd

    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_dd

    :cond_dc
    move-object p1, p2

    :cond_dd
    :goto_dd
    throw p1

    :catchall_de
    move-exception p1

    if-eqz p5, :cond_e4

    .line 649
    :try_start_e1
    invoke-virtual {p5}, Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;->close()V

    :cond_e4
    throw p1
    :try_end_e5
    .catchall {:try_start_e1 .. :try_end_e5} :catchall_e5

    :catchall_e5
    move-exception p2

    if-eqz p1, :cond_ee

    if-eq p1, p2, :cond_ef

    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_ef

    :cond_ee
    move-object p1, p2

    :cond_ef
    :goto_ef
    throw p1
.end method

.method private writeReftable()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 680
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->reftableConfig:Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;

    if-eqz v0, :cond_1a

    .line 681
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->objdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    sget-object v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->GC:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->newPack(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    move-result-object v0

    .line 682
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->newPackDesc:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 683
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->newPackStats:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 684
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->writeReftable(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;)V

    :cond_1a
    return-void
.end method

.method private writeReftable(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 689
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->convertToReftable:Z

    if-eqz v0, :cond_10

    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->hasGcReftable()Z

    move-result v0

    if-nez v0, :cond_10

    .line 690
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->refsBefore:Ljava/util/Collection;

    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->writeReftable(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;Ljava/util/Collection;)V

    return-void

    :cond_10
    const/4 v0, 0x0

    .line 694
    :try_start_11
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->ctx:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->reftablesBefore:Ljava/util/List;

    invoke-static {v1, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableStack;->open(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Ljava/util/List;)Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableStack;

    move-result-object v1
    :try_end_19
    .catchall {:try_start_11 .. :try_end_19} :catchall_6d

    .line 695
    :try_start_19
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->objdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    sget-object v3, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->REFTABLE:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v2, p1, v3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->writeFile(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;

    move-result-object v2
    :try_end_21
    .catchall {:try_start_19 .. :try_end_21} :catchall_5d

    .line 696
    :try_start_21
    new-instance v3, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;

    invoke-direct {v3, v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;-><init>(Ljava/io/OutputStream;)V

    .line 697
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableStack;->readers()Ljava/util/List;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->addAll(Ljava/util/List;)V

    .line 698
    iget-boolean v4, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->includeDeletes:Z

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->setIncludeDeletes(Z)Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;

    .line 699
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->reftableConfig:Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;

    invoke-static {v4, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->configureReftable(Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->setConfig(Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;

    .line 700
    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->compact()V

    .line 701
    sget-object v4, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->REFTABLE:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {p1, v4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->addFileExt(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)V

    .line 702
    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableCompactor;->getStats()Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;

    move-result-object v3

    invoke-virtual {p1, v3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->setReftableStats(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;)V
    :try_end_4a
    .catchall {:try_start_21 .. :try_end_4a} :catchall_55

    if-eqz v2, :cond_4f

    .line 703
    :try_start_4c
    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;->close()V
    :try_end_4f
    .catchall {:try_start_4c .. :try_end_4f} :catchall_5d

    :cond_4f
    if-eqz v1, :cond_54

    :try_start_51
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableStack;->close()V
    :try_end_54
    .catchall {:try_start_51 .. :try_end_54} :catchall_6d

    :cond_54
    return-void

    :catchall_55
    move-exception p1

    move-object v0, p1

    if-eqz v2, :cond_5c

    :try_start_59
    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;->close()V

    :cond_5c
    throw v0
    :try_end_5d
    .catchall {:try_start_59 .. :try_end_5d} :catchall_5d

    :catchall_5d
    move-exception p1

    if-nez v0, :cond_62

    move-object v0, p1

    goto :goto_67

    :cond_62
    if-eq v0, p1, :cond_67

    :try_start_64
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_67
    :goto_67
    if-eqz v1, :cond_6c

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftableStack;->close()V

    :cond_6c
    throw v0
    :try_end_6d
    .catchall {:try_start_64 .. :try_end_6d} :catchall_6d

    :catchall_6d
    move-exception p1

    if-eqz v0, :cond_76

    if-eq v0, p1, :cond_75

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_75
    move-object p1, v0

    :cond_76
    throw p1
.end method

.method private writeReftable(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;Ljava/util/Collection;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 717
    :try_start_1
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->objdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    sget-object v2, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->REFTABLE:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v1, p1, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->writeFile(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;

    move-result-object v1
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_46

    .line 718
    :try_start_9
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->reftableConfig:Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;

    invoke-static {v2, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor;->configureReftable(Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;

    move-result-object v2

    .line 719
    new-instance v3, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    invoke-direct {v3, v2, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;-><init>(Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;Ljava/io/OutputStream;)V

    .line 720
    iget-wide v4, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->reftableInitialMinUpdateIndex:J

    invoke-virtual {v3, v4, v5}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->setMinUpdateIndex(J)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    move-result-object v2

    .line 721
    iget-wide v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->reftableInitialMaxUpdateIndex:J

    invoke-virtual {v2, v3, v4}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->setMaxUpdateIndex(J)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->begin()Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    move-result-object v2

    .line 722
    invoke-virtual {v2, p2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->sortAndWriteRefs(Ljava/util/Collection;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    move-result-object p2

    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->finish()Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    move-result-object p2

    .line 723
    sget-object v2, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->REFTABLE:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {p1, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->addFileExt(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)V

    .line 724
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->getStats()Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->setReftableStats(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter$Stats;)V
    :try_end_38
    .catchall {:try_start_9 .. :try_end_38} :catchall_3e

    if-eqz v1, :cond_3d

    .line 725
    :try_start_3a
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;->close()V

    :cond_3d
    return-void

    :catchall_3e
    move-exception p1

    move-object v0, p1

    if-eqz v1, :cond_45

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;->close()V

    :cond_45
    throw v0
    :try_end_46
    .catchall {:try_start_3a .. :try_end_46} :catchall_46

    :catchall_46
    move-exception p1

    if-eqz v0, :cond_4f

    if-eq v0, p1, :cond_4e

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4e
    move-object p1, v0

    :cond_4f
    throw p1
.end method


# virtual methods
.method public getCoalesceGarbageLimit()J
    .registers 3

    .line 220
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->coalesceGarbageLimit:J

    return-wide v0
.end method

.method public getGarbageTtlMillis()J
    .registers 3

    .line 259
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->garbageTtlMillis:J

    return-wide v0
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

    .line 504
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->newPackStats:Ljava/util/List;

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

    .line 493
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->newPackDesc:Ljava/util/List;

    return-object v0
.end method

.method public getPackConfig()Lorg/eclipse/jgit/storage/pack/PackConfig;
    .registers 2

    .line 122
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->packConfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

    return-object v0
.end method

.method public getSourcePacks()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;",
            ">;"
        }
    .end annotation

    .line 484
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->toPrune()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public pack(Lorg/eclipse/jgit/lib/ProgressMonitor;)Z
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p1, :cond_4

    .line 299
    sget-object p1, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    .line 300
    :cond_4
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->packConfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-virtual {v0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getIndexVersion()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_104

    .line 304
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/SystemReader;->getCurrentTime()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->startTimeMillis:J

    .line 305
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->objdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->newReader()Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->ctx:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    .line 307
    :try_start_1f
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->refdb:Lorg/eclipse/jgit/lib/RefDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/RefDatabase;->refresh()V

    .line 308
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->objdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->clearCache()V

    .line 310
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->getAllRefs()Ljava/util/Collection;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->refsBefore:Ljava/util/Collection;

    .line 311
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->readPacksBefore()V

    .line 312
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->readReftablesBefore()V

    .line 314
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 315
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->allHeadsAndTags:Ljava/util/Set;

    .line 316
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->allTags:Ljava/util/Set;

    .line 317
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->nonHeads:Ljava/util/Set;

    .line 318
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->tagTargets:Ljava/util/Set;

    .line 319
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->refsBefore:Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_5c
    :goto_5c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_b2

    .line 335
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->allTags:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    .line 336
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->allHeadsAndTags:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 337
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->allHeadsAndTags:Ljava/util/Set;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->allTags:Ljava/util/Set;

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 340
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->tagTargets:Ljava/util/Set;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->allHeadsAndTags:Ljava/util/Set;

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 343
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->packConfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-virtual {v0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getSinglePack()Z

    move-result v0

    if-eqz v0, :cond_8e

    .line 344
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->allHeadsAndTags:Ljava/util/Set;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->nonHeads:Ljava/util/Set;

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 345
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->nonHeads:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V
    :try_end_8e
    .catchall {:try_start_1f .. :try_end_8e} :catchall_fd

    .line 350
    :cond_8e
    :try_start_8e
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->packHeads(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 351
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->packRest(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 352
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->packGarbage(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 353
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->objdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->newPackDesc:Ljava/util/List;

    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->toPrune()Ljava/util/Set;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->commitPack(Ljava/util/Collection;Ljava/util/Collection;)V
    :try_end_a2
    .catchall {:try_start_8e .. :try_end_a2} :catchall_a9

    .line 361
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->ctx:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->close()V

    const/4 p1, 0x1

    return p1

    :catchall_a9
    move-exception p1

    .line 358
    :try_start_aa
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->objdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->newPackDesc:Ljava/util/List;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->rollbackPack(Ljava/util/Collection;)V

    .line 359
    throw p1

    .line 319
    :cond_b2
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/lib/Ref;

    .line 320
    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v3

    if-nez v3, :cond_5c

    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    if-nez v3, :cond_c5

    goto :goto_5c

    .line 323
    :cond_c5
    invoke-static {v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->isHead(Lorg/eclipse/jgit/lib/Ref;)Z

    move-result v3

    if-eqz v3, :cond_d3

    .line 324
    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_ec

    .line 325
    :cond_d3
    invoke-static {v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->isTag(Lorg/eclipse/jgit/lib/Ref;)Z

    move-result v3

    if-eqz v3, :cond_e3

    .line 326
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->allTags:Ljava/util/Set;

    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_ec

    .line 328
    :cond_e3
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->nonHeads:Ljava/util/Set;

    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 330
    :goto_ec
    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->getPeeledObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    if-eqz v3, :cond_5c

    .line 331
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->tagTargets:Ljava/util/Set;

    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->getPeeledObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-interface {v3, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_fb
    .catchall {:try_start_aa .. :try_end_fb} :catchall_fd

    goto/16 :goto_5c

    :catchall_fd
    move-exception p1

    .line 361
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->ctx:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->close()V

    .line 362
    throw p1

    .line 301
    :cond_104
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 302
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->supportOnlyPackIndexVersion2:Ljava/lang/String;

    .line 301
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setCoalesceGarbageLimit(J)Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;
    .registers 3

    .line 247
    iput-wide p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->coalesceGarbageLimit:J

    return-object p0
.end method

.method public setConvertToReftable(Z)Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;
    .registers 2

    .line 162
    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->convertToReftable:Z

    return-object p0
.end method

.method public setGarbageTtl(JLjava/util/concurrent/TimeUnit;)Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;
    .registers 4

    .line 277
    invoke-virtual {p3, p1, p2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide p1

    iput-wide p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->garbageTtlMillis:J

    return-object p0
.end method

.method public setIncludeDeletes(Z)Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;
    .registers 2

    .line 177
    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->includeDeletes:Z

    return-object p0
.end method

.method public setPackConfig(Lorg/eclipse/jgit/storage/pack/PackConfig;)Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;
    .registers 2

    .line 133
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->packConfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

    return-object p0
.end method

.method public setReftableConfig(Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;)Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;
    .registers 2

    .line 146
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->reftableConfig:Lorg/eclipse/jgit/internal/storage/reftable/ReftableConfig;

    return-object p0
.end method

.method public setReftableInitialMaxUpdateIndex(J)Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;
    .registers 5

    const-wide/16 v0, 0x0

    .line 209
    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    iput-wide p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->reftableInitialMaxUpdateIndex:J

    return-object p0
.end method

.method public setReftableInitialMinUpdateIndex(J)Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;
    .registers 5

    const-wide/16 v0, 0x0

    .line 193
    invoke-static {p1, p2, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    iput-wide p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->reftableInitialMinUpdateIndex:J

    return-object p0
.end method
