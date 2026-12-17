###### Class org.eclipse.jgit.api.ResetCommand (org.eclipse.jgit.api.ResetCommand)
.class public Lorg/eclipse/jgit/api/ResetCommand;
.super Lorg/eclipse/jgit/api/GitCommand;
.source "ResetCommand.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/api/ResetCommand$ResetType;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/GitCommand<",
        "Lorg/eclipse/jgit/lib/Ref;",
        ">;"
    }
.end annotation


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$api$ResetCommand$ResetType:[I


# instance fields
.field private filepaths:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private isReflogDisabled:Z

.field private mode:Lorg/eclipse/jgit/api/ResetCommand$ResetType;

.field private monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

.field private ref:Ljava/lang/String;


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$api$ResetCommand$ResetType()[I
    .registers 3

    .line 52
    sget-object v0, Lorg/eclipse/jgit/api/ResetCommand;->$SWITCH_TABLE$org$eclipse$jgit$api$ResetCommand$ResetType:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/api/ResetCommand$ResetType;->values()[Lorg/eclipse/jgit/api/ResetCommand$ResetType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/api/ResetCommand$ResetType;->HARD:Lorg/eclipse/jgit/api/ResetCommand$ResetType;

    invoke-virtual {v1}, Lorg/eclipse/jgit/api/ResetCommand$ResetType;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/api/ResetCommand$ResetType;->KEEP:Lorg/eclipse/jgit/api/ResetCommand$ResetType;

    invoke-virtual {v1}, Lorg/eclipse/jgit/api/ResetCommand$ResetType;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v1, Lorg/eclipse/jgit/api/ResetCommand$ResetType;->MERGE:Lorg/eclipse/jgit/api/ResetCommand$ResetType;

    invoke-virtual {v1}, Lorg/eclipse/jgit/api/ResetCommand$ResetType;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_27} :catch_27

    :catch_27
    :try_start_27
    sget-object v1, Lorg/eclipse/jgit/api/ResetCommand$ResetType;->MIXED:Lorg/eclipse/jgit/api/ResetCommand$ResetType;

    invoke-virtual {v1}, Lorg/eclipse/jgit/api/ResetCommand$ResetType;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_30
    .catch Ljava/lang/NoSuchFieldError; {:try_start_27 .. :try_end_30} :catch_30

    :catch_30
    :try_start_30
    sget-object v1, Lorg/eclipse/jgit/api/ResetCommand$ResetType;->SOFT:Lorg/eclipse/jgit/api/ResetCommand$ResetType;

    invoke-virtual {v1}, Lorg/eclipse/jgit/api/ResetCommand$ResetType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_39
    .catch Ljava/lang/NoSuchFieldError; {:try_start_30 .. :try_end_39} :catch_39

    :catch_39
    sput-object v0, Lorg/eclipse/jgit/api/ResetCommand;->$SWITCH_TABLE$org$eclipse$jgit$api$ResetCommand$ResetType:[I

    return-object v0
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 108
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/GitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    const/4 p1, 0x0

    .line 89
    iput-object p1, p0, Lorg/eclipse/jgit/api/ResetCommand;->ref:Ljava/lang/String;

    .line 93
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/api/ResetCommand;->filepaths:Ljava/util/Collection;

    .line 97
    sget-object p1, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    iput-object p1, p0, Lorg/eclipse/jgit/api/ResetCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    return-void
.end method

.method private checkoutIndex(Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 407
    iget-object v0, p0, Lorg/eclipse/jgit/api/ResetCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->lockDirCache()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v0

    .line 409
    :try_start_6
    new-instance v1, Lorg/eclipse/jgit/dircache/DirCacheCheckout;

    iget-object v2, p0, Lorg/eclipse/jgit/api/ResetCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v1, v2, v0, p1}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/dircache/DirCache;Lorg/eclipse/jgit/lib/ObjectId;)V

    const/4 p1, 0x0

    .line 411
    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->setFailOnConflict(Z)V

    .line 412
    iget-object p1, p0, Lorg/eclipse/jgit/api/ResetCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    :try_end_16
    .catchall {:try_start_6 .. :try_end_16} :catchall_28

    .line 414
    :try_start_16
    invoke-virtual {v1}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->checkout()Z
    :try_end_19
    .catch Lorg/eclipse/jgit/errors/CheckoutConflictException; {:try_start_16 .. :try_end_19} :catch_1d
    .catchall {:try_start_16 .. :try_end_19} :catchall_28

    .line 420
    invoke-virtual {v0}, Lorg/eclipse/jgit/dircache/DirCache;->unlock()V

    return-void

    :catch_1d
    move-exception p1

    .line 416
    :try_start_1e
    new-instance v2, Lorg/eclipse/jgit/api/errors/CheckoutConflictException;

    invoke-virtual {v1}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->getConflicts()Ljava/util/List;

    move-result-object v1

    invoke-direct {v2, v1, p1}, Lorg/eclipse/jgit/api/errors/CheckoutConflictException;-><init>(Ljava/util/List;Lorg/eclipse/jgit/errors/CheckoutConflictException;)V

    throw v2
    :try_end_28
    .catchall {:try_start_1e .. :try_end_28} :catchall_28

    :catchall_28
    move-exception p1

    .line 420
    invoke-virtual {v0}, Lorg/eclipse/jgit/dircache/DirCache;->unlock()V

    .line 421
    throw p1
.end method

.method private getRefOrHEAD()Ljava/lang/String;
    .registers 2

    .line 304
    iget-object v0, p0, Lorg/eclipse/jgit/api/ResetCommand;->ref:Ljava/lang/String;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    const-string v0, "HEAD"

    return-object v0
.end method

.method private parseCommit(Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 7

    const/4 v0, 0x0

    .line 216
    :try_start_1
    new-instance v1, Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v2, p0, Lorg/eclipse/jgit/api/ResetCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_15

    .line 217
    :try_start_8
    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v2
    :try_end_c
    .catchall {:try_start_8 .. :try_end_c} :catchall_10

    .line 218
    :try_start_c
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    return-object v2

    :catchall_10
    move-exception v0

    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v0
    :try_end_15
    .catchall {:try_start_c .. :try_end_15} :catchall_15

    :catchall_15
    move-exception v1

    if-eqz v0, :cond_1e

    if-eq v0, v1, :cond_1f

    :try_start_1a
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_1f

    :cond_1e
    move-object v0, v1

    :cond_1f
    :goto_1f
    throw v0
    :try_end_20
    .catch Ljava/io/IOException; {:try_start_1a .. :try_end_20} :catch_20

    :catch_20
    move-exception v0

    .line 219
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 220
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->cannotReadCommit:Ljava/lang/String;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectId;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v3, v4

    .line 219
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private resetCherryPick()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 430
    iget-object v0, p0, Lorg/eclipse/jgit/api/ResetCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/Repository;->writeCherryPickHead(Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 431
    iget-object v0, p0, Lorg/eclipse/jgit/api/ResetCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/Repository;->writeMergeCommitMsg(Ljava/lang/String;)V

    return-void
.end method

.method private resetIndex(Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 365
    iget-object v0, p0, Lorg/eclipse/jgit/api/ResetCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->lockDirCache()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v0

    const/4 v1, 0x0

    .line 366
    :try_start_7
    new-instance v2, Lorg/eclipse/jgit/treewalk/TreeWalk;

    iget-object v3, p0, Lorg/eclipse/jgit/api/ResetCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v2, v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_e
    .catchall {:try_start_7 .. :try_end_e} :catchall_8d

    .line 367
    :try_start_e
    invoke-virtual {v0}, Lorg/eclipse/jgit/dircache/DirCache;->builder()Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    move-result-object v3

    if-eqz p1, :cond_18

    .line 370
    invoke-virtual {v2, p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/lib/AnyObjectId;)I

    goto :goto_20

    .line 372
    :cond_18
    new-instance p1, Lorg/eclipse/jgit/treewalk/EmptyTreeIterator;

    invoke-direct {p1}, Lorg/eclipse/jgit/treewalk/EmptyTreeIterator;-><init>()V

    invoke-virtual {v2, p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    .line 373
    :goto_20
    new-instance p1, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/dircache/DirCacheIterator;-><init>(Lorg/eclipse/jgit/dircache/DirCache;)V

    invoke-virtual {v2, p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    const/4 p1, 0x1

    .line 374
    invoke-virtual {v2, p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setRecursive(Z)V

    .line 376
    :goto_2c
    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->next()Z

    move-result v4

    if-nez v4, :cond_3c

    .line 399
    invoke-virtual {v3}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->commit()Z
    :try_end_35
    .catchall {:try_start_e .. :try_end_35} :catchall_87

    .line 400
    :try_start_35
    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V
    :try_end_38
    .catchall {:try_start_35 .. :try_end_38} :catchall_8d

    .line 401
    invoke-virtual {v0}, Lorg/eclipse/jgit/dircache/DirCache;->unlock()V

    return-void

    .line 378
    :cond_3c
    :try_start_3c
    const-class v4, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    const/4 v5, 0x0

    .line 377
    invoke-virtual {v2, v5, v4}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v4

    if-nez v4, :cond_46

    goto :goto_2c

    .line 384
    :cond_46
    new-instance v5, Lorg/eclipse/jgit/dircache/DirCacheEntry;

    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getRawPath()[B

    move-result-object v6

    invoke-direct {v5, v6}, Lorg/eclipse/jgit/dircache/DirCacheEntry;-><init>([B)V

    .line 385
    invoke-virtual {v4}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->getEntryFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setFileMode(Lorg/eclipse/jgit/lib/FileMode;)V

    .line 386
    invoke-virtual {v4}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->idBuffer()[B

    move-result-object v6

    invoke-virtual {v4}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->idOffset()I

    move-result v7

    invoke-virtual {v5, v6, v7}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setObjectIdFromRaw([BI)V

    .line 389
    const-class v6, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    .line 388
    invoke-virtual {v2, p1, v6}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v6

    check-cast v6, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    if-eqz v6, :cond_83

    .line 390
    invoke-virtual {v6, v4}, Lorg/eclipse/jgit/dircache/DirCacheIterator;->idEqual(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Z

    move-result v4

    if-eqz v4, :cond_83

    .line 391
    invoke-virtual {v6}, Lorg/eclipse/jgit/dircache/DirCacheIterator;->getDirCacheEntry()Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object v4

    .line 392
    invoke-virtual {v4}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getLastModifiedInstant()Ljava/time/Instant;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setLastModified(Ljava/time/Instant;)V

    .line 393
    invoke-virtual {v4}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getLength()I

    move-result v4

    invoke-virtual {v5, v4}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setLength(I)V

    .line 396
    :cond_83
    invoke-virtual {v3, v5}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->add(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V
    :try_end_86
    .catchall {:try_start_3c .. :try_end_86} :catchall_87

    goto :goto_2c

    :catchall_87
    move-exception p1

    move-object v1, p1

    .line 400
    :try_start_89
    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V

    throw v1
    :try_end_8d
    .catchall {:try_start_89 .. :try_end_8d} :catchall_8d

    :catchall_8d
    move-exception p1

    if-eqz v1, :cond_96

    if-eq v1, p1, :cond_95

    :try_start_92
    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_95
    move-object p1, v1

    :cond_96
    throw p1
    :try_end_97
    .catchall {:try_start_92 .. :try_end_97} :catchall_97

    :catchall_97
    move-exception p1

    .line 401
    invoke-virtual {v0}, Lorg/eclipse/jgit/dircache/DirCache;->unlock()V

    .line 402
    throw p1
.end method

.method private resetIndexForPaths(Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 9

    const/4 v0, 0x0

    .line 330
    :try_start_1
    new-instance v1, Lorg/eclipse/jgit/treewalk/TreeWalk;

    iget-object v2, p0, Lorg/eclipse/jgit/api/ResetCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_77

    .line 331
    :try_start_8
    iget-object v2, p0, Lorg/eclipse/jgit/api/ResetCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/Repository;->lockDirCache()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v2
    :try_end_e
    .catchall {:try_start_8 .. :try_end_e} :catchall_6e

    .line 332
    :try_start_e
    invoke-virtual {v2}, Lorg/eclipse/jgit/dircache/DirCache;->builder()Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    move-result-object v3

    .line 334
    new-instance v4, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;

    invoke-direct {v4, v3}, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;-><init>(Lorg/eclipse/jgit/dircache/DirCacheBuilder;)V

    invoke-virtual {v1, v4}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    if-eqz p1, :cond_20

    .line 336
    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/lib/AnyObjectId;)I

    goto :goto_28

    .line 338
    :cond_20
    new-instance p1, Lorg/eclipse/jgit/treewalk/EmptyTreeIterator;

    invoke-direct {p1}, Lorg/eclipse/jgit/treewalk/EmptyTreeIterator;-><init>()V

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    .line 339
    :goto_28
    iget-object p1, p0, Lorg/eclipse/jgit/api/ResetCommand;->filepaths:Ljava/util/Collection;

    invoke-static {p1}, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup;->createFromStrings(Ljava/util/Collection;)Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object p1

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V

    const/4 p1, 0x1

    .line 340
    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setRecursive(Z)V

    .line 342
    :cond_35
    :goto_35
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->next()Z

    move-result v4

    if-nez v4, :cond_47

    .line 355
    invoke-virtual {v3}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->commit()Z
    :try_end_3e
    .catchall {:try_start_e .. :try_end_3e} :catchall_6c

    .line 356
    :try_start_3e
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V
    :try_end_41
    .catchall {:try_start_3e .. :try_end_41} :catchall_75

    if-eqz v2, :cond_46

    .line 360
    invoke-virtual {v2}, Lorg/eclipse/jgit/dircache/DirCache;->unlock()V

    :cond_46
    return-void

    .line 344
    :cond_47
    :try_start_47
    const-class v4, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    .line 343
    invoke-virtual {v1, p1, v4}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    if-eqz v4, :cond_35

    .line 348
    new-instance v5, Lorg/eclipse/jgit/dircache/DirCacheEntry;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getRawPath()[B

    move-result-object v6

    invoke-direct {v5, v6}, Lorg/eclipse/jgit/dircache/DirCacheEntry;-><init>([B)V

    .line 349
    invoke-virtual {v4}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getEntryFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setFileMode(Lorg/eclipse/jgit/lib/FileMode;)V

    .line 350
    invoke-virtual {v4}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getEntryObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    invoke-virtual {v5, v4}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 351
    invoke-virtual {v3, v5}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->add(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V
    :try_end_6b
    .catchall {:try_start_47 .. :try_end_6b} :catchall_6c

    goto :goto_35

    :catchall_6c
    move-exception p1

    goto :goto_70

    :catchall_6e
    move-exception p1

    move-object v2, v0

    :goto_70
    move-object v0, p1

    .line 356
    :try_start_71
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V

    throw v0
    :try_end_75
    .catchall {:try_start_71 .. :try_end_75} :catchall_75

    :catchall_75
    move-exception p1

    goto :goto_79

    :catchall_77
    move-exception p1

    move-object v2, v0

    :goto_79
    if-eqz v0, :cond_81

    if-eq v0, p1, :cond_80

    :try_start_7d
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_80
    move-object p1, v0

    :cond_81
    throw p1
    :try_end_82
    .catch Ljava/io/IOException; {:try_start_7d .. :try_end_82} :catch_84
    .catchall {:try_start_7d .. :try_end_82} :catchall_82

    :catchall_82
    move-exception p1

    goto :goto_8b

    :catch_84
    move-exception p1

    .line 357
    :try_start_85
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
    :try_end_8b
    .catchall {:try_start_85 .. :try_end_8b} :catchall_82

    :goto_8b
    if-eqz v2, :cond_90

    .line 360
    invoke-virtual {v2}, Lorg/eclipse/jgit/dircache/DirCache;->unlock()V

    .line 361
    :cond_90
    throw p1
.end method

.method private resetMerge()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 425
    iget-object v0, p0, Lorg/eclipse/jgit/api/ResetCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/Repository;->writeMergeHeads(Ljava/util/List;)V

    .line 426
    iget-object v0, p0, Lorg/eclipse/jgit/api/ResetCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/Repository;->writeMergeCommitMsg(Ljava/lang/String;)V

    return-void
.end method

.method private resetRevert()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 435
    iget-object v0, p0, Lorg/eclipse/jgit/api/ResetCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/Repository;->writeRevertHead(Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 436
    iget-object v0, p0, Lorg/eclipse/jgit/api/ResetCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/Repository;->writeMergeCommitMsg(Ljava/lang/String;)V

    return-void
.end method

.method private resolveRefToCommitId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 7

    .line 226
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/api/ResetCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lorg/eclipse/jgit/api/ResetCommand;->getRefOrHEAD()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "^{commit}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/Repository;->resolve(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_1d} :catch_1e

    return-object v0

    :catch_1e
    move-exception v0

    .line 228
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 229
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->cannotRead:Ljava/lang/String;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-direct {p0}, Lorg/eclipse/jgit/api/ResetCommand;->getRefOrHEAD()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 228
    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method


# virtual methods
.method public addPath(Ljava/lang/String;)Lorg/eclipse/jgit/api/ResetCommand;
    .registers 6

    .line 271
    iget-object v0, p0, Lorg/eclipse/jgit/api/ResetCommand;->mode:Lorg/eclipse/jgit/api/ResetCommand$ResetType;

    if-nez v0, :cond_a

    .line 275
    iget-object v0, p0, Lorg/eclipse/jgit/api/ResetCommand;->filepaths:Ljava/util/Collection;

    invoke-interface {v0, p1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    return-object p0

    .line 272
    :cond_a
    new-instance p1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 273
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->illegalCombinationOfArguments:Ljava/lang/String;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v3, "<paths>..."

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "[--mixed | --soft | --hard]"

    aput-object v3, v1, v2

    .line 272
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public bridge synthetic call()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/ResetCommand;->call()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    return-object v0
.end method

.method public call()Lorg/eclipse/jgit/lib/Ref;
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;,
            Lorg/eclipse/jgit/api/errors/CheckoutConflictException;
        }
    .end annotation

    const-string v0, ": updating HEAD"

    .line 120
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/ResetCommand;->checkCallable()V

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 123
    :try_start_7
    iget-object v3, p0, Lorg/eclipse/jgit/api/ResetCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/Repository;->getRepositoryState()Lorg/eclipse/jgit/lib/RepositoryState;

    move-result-object v3

    .line 124
    sget-object v4, Lorg/eclipse/jgit/lib/RepositoryState;->MERGING:Lorg/eclipse/jgit/lib/RepositoryState;

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/lib/RepositoryState;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1f

    .line 125
    sget-object v4, Lorg/eclipse/jgit/lib/RepositoryState;->MERGING_RESOLVED:Lorg/eclipse/jgit/lib/RepositoryState;

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/lib/RepositoryState;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1f

    move v4, v2

    goto :goto_20

    :cond_1f
    move v4, v1

    .line 127
    :goto_20
    sget-object v5, Lorg/eclipse/jgit/lib/RepositoryState;->CHERRY_PICKING:Lorg/eclipse/jgit/lib/RepositoryState;

    invoke-virtual {v3, v5}, Lorg/eclipse/jgit/lib/RepositoryState;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_32

    .line 128
    sget-object v5, Lorg/eclipse/jgit/lib/RepositoryState;->CHERRY_PICKING_RESOLVED:Lorg/eclipse/jgit/lib/RepositoryState;

    invoke-virtual {v3, v5}, Lorg/eclipse/jgit/lib/RepositoryState;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_32

    move v5, v2

    goto :goto_33

    :cond_32
    move v5, v1

    .line 129
    :goto_33
    sget-object v6, Lorg/eclipse/jgit/lib/RepositoryState;->REVERTING:Lorg/eclipse/jgit/lib/RepositoryState;

    invoke-virtual {v3, v6}, Lorg/eclipse/jgit/lib/RepositoryState;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_45

    .line 130
    sget-object v6, Lorg/eclipse/jgit/lib/RepositoryState;->REVERTING_RESOLVED:Lorg/eclipse/jgit/lib/RepositoryState;

    invoke-virtual {v3, v6}, Lorg/eclipse/jgit/lib/RepositoryState;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_45

    move v3, v2

    goto :goto_46

    :cond_45
    move v3, v1

    .line 132
    :goto_46
    invoke-direct {p0}, Lorg/eclipse/jgit/api/ResetCommand;->resolveRefToCommitId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v6

    .line 134
    iget-object v7, p0, Lorg/eclipse/jgit/api/ResetCommand;->ref:Ljava/lang/String;

    if-eqz v7, :cond_67

    if-eqz v6, :cond_51

    goto :goto_67

    .line 137
    :cond_51
    new-instance v0, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 138
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->invalidRefName:Ljava/lang/String;

    new-array v4, v1, [Ljava/lang/Object;

    iget-object v5, p0, Lorg/eclipse/jgit/api/ResetCommand;->ref:Ljava/lang/String;

    aput-object v5, v4, v2

    invoke-static {v3, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 137
    invoke-direct {v0, v3}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_67
    :goto_67
    const/4 v7, 0x0

    if-eqz v6, :cond_73

    .line 143
    invoke-direct {p0, v6}, Lorg/eclipse/jgit/api/ResetCommand;->parseCommit(Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v8

    invoke-virtual {v8}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v8

    goto :goto_74

    :cond_73
    move-object v8, v7

    .line 147
    :goto_74
    iget-object v9, p0, Lorg/eclipse/jgit/api/ResetCommand;->filepaths:Ljava/util/Collection;

    invoke-interface {v9}, Ljava/util/Collection;->isEmpty()Z

    move-result v9
    :try_end_7a
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7a} :catch_143

    const-string v10, "HEAD"

    if-nez v9, :cond_8b

    .line 149
    :try_start_7e
    invoke-direct {p0, v8}, Lorg/eclipse/jgit/api/ResetCommand;->resetIndexForPaths(Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 150
    invoke-virtual {p0, v2}, Lorg/eclipse/jgit/api/ResetCommand;->setCallable(Z)V

    .line 151
    iget-object v0, p0, Lorg/eclipse/jgit/api/ResetCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0, v10}, Lorg/eclipse/jgit/lib/Repository;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    return-object v0

    :cond_8b
    if-eqz v6, :cond_e6

    .line 157
    iget-object v9, p0, Lorg/eclipse/jgit/api/ResetCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v9, v10}, Lorg/eclipse/jgit/lib/Repository;->updateRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefUpdate;

    move-result-object v9

    .line 158
    invoke-virtual {v9, v6}, Lorg/eclipse/jgit/lib/RefUpdate;->setNewObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 160
    invoke-direct {p0}, Lorg/eclipse/jgit/api/ResetCommand;->getRefOrHEAD()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lorg/eclipse/jgit/lib/Repository;->shortenRefName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 161
    iget-boolean v11, p0, Lorg/eclipse/jgit/api/ResetCommand;->isReflogDisabled:Z

    if-eqz v11, :cond_a6

    .line 162
    invoke-virtual {v9}, Lorg/eclipse/jgit/lib/RefUpdate;->disableRefLog()V

    goto :goto_ba

    .line 164
    :cond_a6
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v11, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 165
    invoke-virtual {v9, v0, v2}, Lorg/eclipse/jgit/lib/RefUpdate;->setRefLogMessage(Ljava/lang/String;Z)V

    .line 167
    :goto_ba
    invoke-virtual {v9}, Lorg/eclipse/jgit/lib/RefUpdate;->forceUpdate()Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object v0

    sget-object v6, Lorg/eclipse/jgit/lib/RefUpdate$Result;->LOCK_FAILURE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    if-eq v0, v6, :cond_ce

    .line 171
    invoke-virtual {v9}, Lorg/eclipse/jgit/lib/RefUpdate;->getOldObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    if-eqz v0, :cond_e6

    .line 173
    iget-object v6, p0, Lorg/eclipse/jgit/api/ResetCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v6, v0}, Lorg/eclipse/jgit/lib/Repository;->writeOrigHead(Lorg/eclipse/jgit/lib/ObjectId;)V

    goto :goto_e6

    .line 168
    :cond_ce
    new-instance v0, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 169
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->cannotLock:Ljava/lang/String;

    new-array v4, v1, [Ljava/lang/Object;

    invoke-virtual {v9}, Lorg/eclipse/jgit/lib/RefUpdate;->getName()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v2

    .line 168
    invoke-static {v3, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 175
    :cond_e6
    :goto_e6
    iget-object v0, p0, Lorg/eclipse/jgit/api/ResetCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0, v10}, Lorg/eclipse/jgit/lib/Repository;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    .line 177
    iget-object v6, p0, Lorg/eclipse/jgit/api/ResetCommand;->mode:Lorg/eclipse/jgit/api/ResetCommand$ResetType;

    if-nez v6, :cond_f4

    .line 178
    sget-object v6, Lorg/eclipse/jgit/api/ResetCommand$ResetType;->MIXED:Lorg/eclipse/jgit/api/ResetCommand$ResetType;

    iput-object v6, p0, Lorg/eclipse/jgit/api/ResetCommand;->mode:Lorg/eclipse/jgit/api/ResetCommand$ResetType;

    .line 180
    :cond_f4
    invoke-static {}, Lorg/eclipse/jgit/api/ResetCommand;->$SWITCH_TABLE$org$eclipse$jgit$api$ResetCommand$ResetType()[I

    move-result-object v6

    iget-object v9, p0, Lorg/eclipse/jgit/api/ResetCommand;->mode:Lorg/eclipse/jgit/api/ResetCommand$ResetType;

    invoke-virtual {v9}, Lorg/eclipse/jgit/api/ResetCommand$ResetType;->ordinal()I

    move-result v9

    aget v6, v6, v9

    const/4 v9, 0x2

    if-eq v6, v9, :cond_117

    const/4 v9, 0x3

    if-eq v6, v9, :cond_113

    const/4 v8, 0x4

    if-eq v6, v8, :cond_10d

    const/4 v8, 0x5

    if-eq v6, v8, :cond_10d

    goto :goto_11a

    .line 191
    :cond_10d
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0

    .line 182
    :cond_113
    invoke-direct {p0, v8}, Lorg/eclipse/jgit/api/ResetCommand;->checkoutIndex(Lorg/eclipse/jgit/lib/ObjectId;)V

    goto :goto_11a

    .line 185
    :cond_117
    invoke-direct {p0, v8}, Lorg/eclipse/jgit/api/ResetCommand;->resetIndex(Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 195
    :goto_11a
    iget-object v6, p0, Lorg/eclipse/jgit/api/ResetCommand;->mode:Lorg/eclipse/jgit/api/ResetCommand$ResetType;

    sget-object v8, Lorg/eclipse/jgit/api/ResetCommand$ResetType;->SOFT:Lorg/eclipse/jgit/api/ResetCommand$ResetType;

    if-eq v6, v8, :cond_13f

    if-eqz v4, :cond_126

    .line 197
    invoke-direct {p0}, Lorg/eclipse/jgit/api/ResetCommand;->resetMerge()V

    goto :goto_13f

    :cond_126
    if-eqz v5, :cond_12c

    .line 199
    invoke-direct {p0}, Lorg/eclipse/jgit/api/ResetCommand;->resetCherryPick()V

    goto :goto_13f

    :cond_12c
    if-eqz v3, :cond_132

    .line 201
    invoke-direct {p0}, Lorg/eclipse/jgit/api/ResetCommand;->resetRevert()V

    goto :goto_13f

    .line 202
    :cond_132
    iget-object v3, p0, Lorg/eclipse/jgit/api/ResetCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/Repository;->readSquashCommitMsg()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_13f

    .line 203
    iget-object v3, p0, Lorg/eclipse/jgit/api/ResetCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v3, v7}, Lorg/eclipse/jgit/lib/Repository;->writeSquashCommitMsg(Ljava/lang/String;)V

    .line 206
    :cond_13f
    :goto_13f
    invoke-virtual {p0, v2}, Lorg/eclipse/jgit/api/ResetCommand;->setCallable(Z)V
    :try_end_142
    .catch Ljava/io/IOException; {:try_start_7e .. :try_end_142} :catch_143

    return-object v0

    :catch_143
    move-exception v0

    .line 209
    new-instance v3, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 210
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->exceptionCaughtDuringExecutionOfResetCommand:Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Object;

    .line 211
    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v1, v2

    .line 209
    invoke-static {v4, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3
.end method

.method public disableRefLog(Z)Lorg/eclipse/jgit/api/ResetCommand;
    .registers 2

    .line 289
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/ResetCommand;->isReflogDisabled:Z

    return-object p0
.end method

.method public isReflogDisabled()Z
    .registers 2

    .line 300
    iget-boolean v0, p0, Lorg/eclipse/jgit/api/ResetCommand;->isReflogDisabled:Z

    return v0
.end method

.method public setMode(Lorg/eclipse/jgit/api/ResetCommand$ResetType;)Lorg/eclipse/jgit/api/ResetCommand;
    .registers 6

    .line 254
    iget-object v0, p0, Lorg/eclipse/jgit/api/ResetCommand;->filepaths:Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 258
    iput-object p1, p0, Lorg/eclipse/jgit/api/ResetCommand;->mode:Lorg/eclipse/jgit/api/ResetCommand$ResetType;

    return-object p0

    .line 255
    :cond_b
    new-instance p1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 256
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->illegalCombinationOfArguments:Ljava/lang/String;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v3, "[--mixed | --soft | --hard]"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "<paths>..."

    aput-object v3, v1, v2

    .line 255
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/api/ResetCommand;
    .registers 2

    if-nez p1, :cond_4

    .line 322
    sget-object p1, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    .line 324
    :cond_4
    iput-object p1, p0, Lorg/eclipse/jgit/api/ResetCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    return-object p0
.end method

.method public setRef(Ljava/lang/String;)Lorg/eclipse/jgit/api/ResetCommand;
    .registers 2

    .line 242
    iput-object p1, p0, Lorg/eclipse/jgit/api/ResetCommand;->ref:Ljava/lang/String;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 443
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ResetCommand [repo="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/eclipse/jgit/api/ResetCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", ref="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/api/ResetCommand;->ref:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/api/ResetCommand;->mode:Lorg/eclipse/jgit/api/ResetCommand$ResetType;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", isReflogDisabled="

    .line 444
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lorg/eclipse/jgit/api/ResetCommand;->isReflogDisabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", filepaths="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 445
    iget-object v1, p0, Lorg/eclipse/jgit/api/ResetCommand;->filepaths:Ljava/util/Collection;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 443
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.api.ResetCommand.ResetType (org.eclipse.jgit.api.ResetCommand$ResetType)
.class public final enum Lorg/eclipse/jgit/api/ResetCommand$ResetType;
.super Ljava/lang/Enum;
.source "ResetCommand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/ResetCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ResetType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/api/ResetCommand$ResetType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/api/ResetCommand$ResetType;

.field public static final enum HARD:Lorg/eclipse/jgit/api/ResetCommand$ResetType;

.field public static final enum KEEP:Lorg/eclipse/jgit/api/ResetCommand$ResetType;

.field public static final enum MERGE:Lorg/eclipse/jgit/api/ResetCommand$ResetType;

.field public static final enum MIXED:Lorg/eclipse/jgit/api/ResetCommand$ResetType;

.field public static final enum SOFT:Lorg/eclipse/jgit/api/ResetCommand$ResetType;


# direct methods
.method static constructor <clinit>()V
    .registers 11

    .line 58
    new-instance v0, Lorg/eclipse/jgit/api/ResetCommand$ResetType;

    const-string v1, "SOFT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/api/ResetCommand$ResetType;-><init>(Ljava/lang/String;I)V

    .line 61
    sput-object v0, Lorg/eclipse/jgit/api/ResetCommand$ResetType;->SOFT:Lorg/eclipse/jgit/api/ResetCommand$ResetType;

    .line 63
    new-instance v1, Lorg/eclipse/jgit/api/ResetCommand$ResetType;

    const-string v3, "MIXED"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/api/ResetCommand$ResetType;-><init>(Ljava/lang/String;I)V

    .line 66
    sput-object v1, Lorg/eclipse/jgit/api/ResetCommand$ResetType;->MIXED:Lorg/eclipse/jgit/api/ResetCommand$ResetType;

    .line 68
    new-instance v3, Lorg/eclipse/jgit/api/ResetCommand$ResetType;

    const-string v5, "HARD"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/api/ResetCommand$ResetType;-><init>(Ljava/lang/String;I)V

    .line 71
    sput-object v3, Lorg/eclipse/jgit/api/ResetCommand$ResetType;->HARD:Lorg/eclipse/jgit/api/ResetCommand$ResetType;

    .line 73
    new-instance v5, Lorg/eclipse/jgit/api/ResetCommand$ResetType;

    const-string v7, "MERGE"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lorg/eclipse/jgit/api/ResetCommand$ResetType;-><init>(Ljava/lang/String;I)V

    .line 78
    sput-object v5, Lorg/eclipse/jgit/api/ResetCommand$ResetType;->MERGE:Lorg/eclipse/jgit/api/ResetCommand$ResetType;

    .line 84
    new-instance v7, Lorg/eclipse/jgit/api/ResetCommand$ResetType;

    const-string v9, "KEEP"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lorg/eclipse/jgit/api/ResetCommand$ResetType;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lorg/eclipse/jgit/api/ResetCommand$ResetType;->KEEP:Lorg/eclipse/jgit/api/ResetCommand$ResetType;

    const/4 v9, 0x5

    new-array v9, v9, [Lorg/eclipse/jgit/api/ResetCommand$ResetType;

    aput-object v0, v9, v2

    aput-object v1, v9, v4

    aput-object v3, v9, v6

    aput-object v5, v9, v8

    aput-object v7, v9, v10

    .line 57
    sput-object v9, Lorg/eclipse/jgit/api/ResetCommand$ResetType;->ENUM$VALUES:[Lorg/eclipse/jgit/api/ResetCommand$ResetType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 57
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/api/ResetCommand$ResetType;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/api/ResetCommand$ResetType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/api/ResetCommand$ResetType;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/api/ResetCommand$ResetType;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/api/ResetCommand$ResetType;->ENUM$VALUES:[Lorg/eclipse/jgit/api/ResetCommand$ResetType;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/api/ResetCommand$ResetType;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
