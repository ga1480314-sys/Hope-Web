###### Class org.eclipse.jgit.api.StashApplyCommand (org.eclipse.jgit.api.StashApplyCommand)
.class public Lorg/eclipse/jgit/api/StashApplyCommand;
.super Lorg/eclipse/jgit/api/GitCommand;
.source "StashApplyCommand.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/GitCommand<",
        "Lorg/eclipse/jgit/lib/ObjectId;",
        ">;"
    }
.end annotation


# static fields
.field private static final DEFAULT_REF:Ljava/lang/String; = "stash@{0}"


# instance fields
.field private contentStrategy:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

.field private ignoreRepositoryState:Z

.field private restoreIndex:Z

.field private restoreUntracked:Z

.field private stashRef:Ljava/lang/String;

.field private strategy:Lorg/eclipse/jgit/merge/MergeStrategy;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 86
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/GitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    const/4 p1, 0x1

    .line 68
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/StashApplyCommand;->restoreIndex:Z

    .line 70
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/StashApplyCommand;->restoreUntracked:Z

    .line 74
    sget-object p1, Lorg/eclipse/jgit/merge/MergeStrategy;->RECURSIVE:Lorg/eclipse/jgit/merge/ThreeWayMergeStrategy;

    iput-object p1, p0, Lorg/eclipse/jgit/api/StashApplyCommand;->strategy:Lorg/eclipse/jgit/merge/MergeStrategy;

    return-void
.end method

.method private checkoutPath(Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;)V
    .registers 7

    const/4 v0, 0x1

    .line 431
    :try_start_1
    iget-object v1, p0, Lorg/eclipse/jgit/api/StashApplyCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-static {v1, p1, p2, v0, p3}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->checkoutEntry(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/lib/ObjectReader;ZLorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;)V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_6} :catch_7

    return-void

    :catch_7
    move-exception p2

    .line 434
    new-instance p3, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 435
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->checkoutConflictWithFile:Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 436
    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getPathString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v2

    .line 434
    invoke-static {v1, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, p1, p2}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p3
.end method

.method private getStashId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 118
    iget-object v0, p0, Lorg/eclipse/jgit/api/StashApplyCommand;->stashRef:Ljava/lang/String;

    if-eqz v0, :cond_5

    goto :goto_7

    :cond_5
    const-string v0, "stash@{0}"

    :goto_7
    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 121
    :try_start_9
    iget-object v3, p0, Lorg/eclipse/jgit/api/StashApplyCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v3, v0}, Lorg/eclipse/jgit/lib/Repository;->resolve(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_f} :catch_26

    if-eqz v3, :cond_12

    return-object v3

    .line 127
    :cond_12
    new-instance v3, Lorg/eclipse/jgit/api/errors/InvalidRefNameException;

    .line 128
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->stashResolveFailed:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v0, v2, v1

    .line 127
    invoke-static {v4, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Lorg/eclipse/jgit/api/errors/InvalidRefNameException;-><init>(Ljava/lang/String;)V

    throw v3

    :catch_26
    move-exception v3

    .line 123
    new-instance v4, Lorg/eclipse/jgit/api/errors/InvalidRefNameException;

    .line 124
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v5

    iget-object v5, v5, Lorg/eclipse/jgit/internal/JGitText;->stashResolveFailed:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v0, v2, v1

    .line 123
    invoke-static {v5, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v0, v3}, Lorg/eclipse/jgit/api/errors/InvalidRefNameException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v4
.end method

.method private resetIndex(Lorg/eclipse/jgit/revwalk/RevTree;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 345
    iget-object v0, p0, Lorg/eclipse/jgit/api/StashApplyCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->lockDirCache()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v0

    const/4 v1, 0x0

    .line 346
    :try_start_7
    new-instance v2, Lorg/eclipse/jgit/treewalk/TreeWalk;

    iget-object v3, p0, Lorg/eclipse/jgit/api/StashApplyCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v2, v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_e
    .catchall {:try_start_7 .. :try_end_e} :catchall_82

    .line 347
    :try_start_e
    invoke-virtual {v0}, Lorg/eclipse/jgit/dircache/DirCache;->builder()Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    move-result-object v3

    .line 349
    invoke-virtual {v2, p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/lib/AnyObjectId;)I

    .line 350
    new-instance p1, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/dircache/DirCacheIterator;-><init>(Lorg/eclipse/jgit/dircache/DirCache;)V

    invoke-virtual {v2, p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    const/4 p1, 0x1

    .line 351
    invoke-virtual {v2, p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setRecursive(Z)V

    .line 353
    :goto_21
    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->next()Z

    move-result v4

    if-nez v4, :cond_31

    .line 376
    invoke-virtual {v3}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->commit()Z
    :try_end_2a
    .catchall {:try_start_e .. :try_end_2a} :catchall_7c

    .line 377
    :try_start_2a
    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V
    :try_end_2d
    .catchall {:try_start_2a .. :try_end_2d} :catchall_82

    .line 378
    invoke-virtual {v0}, Lorg/eclipse/jgit/dircache/DirCache;->unlock()V

    return-void

    .line 355
    :cond_31
    :try_start_31
    const-class v4, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    const/4 v5, 0x0

    .line 354
    invoke-virtual {v2, v5, v4}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v4

    if-nez v4, :cond_3b

    goto :goto_21

    .line 361
    :cond_3b
    new-instance v5, Lorg/eclipse/jgit/dircache/DirCacheEntry;

    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getRawPath()[B

    move-result-object v6

    invoke-direct {v5, v6}, Lorg/eclipse/jgit/dircache/DirCacheEntry;-><init>([B)V

    .line 362
    invoke-virtual {v4}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->getEntryFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setFileMode(Lorg/eclipse/jgit/lib/FileMode;)V

    .line 363
    invoke-virtual {v4}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->idBuffer()[B

    move-result-object v6

    invoke-virtual {v4}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->idOffset()I

    move-result v7

    invoke-virtual {v5, v6, v7}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setObjectIdFromRaw([BI)V

    .line 366
    const-class v6, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    .line 365
    invoke-virtual {v2, p1, v6}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v6

    check-cast v6, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    if-eqz v6, :cond_78

    .line 367
    invoke-virtual {v6, v4}, Lorg/eclipse/jgit/dircache/DirCacheIterator;->idEqual(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Z

    move-result v4

    if-eqz v4, :cond_78

    .line 368
    invoke-virtual {v6}, Lorg/eclipse/jgit/dircache/DirCacheIterator;->getDirCacheEntry()Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object v4

    .line 369
    invoke-virtual {v4}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getLastModifiedInstant()Ljava/time/Instant;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setLastModified(Ljava/time/Instant;)V

    .line 370
    invoke-virtual {v4}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getLength()I

    move-result v4

    invoke-virtual {v5, v4}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setLength(I)V

    .line 373
    :cond_78
    invoke-virtual {v3, v5}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->add(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V
    :try_end_7b
    .catchall {:try_start_31 .. :try_end_7b} :catchall_7c

    goto :goto_21

    :catchall_7c
    move-exception p1

    move-object v1, p1

    .line 377
    :try_start_7e
    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V

    throw v1
    :try_end_82
    .catchall {:try_start_7e .. :try_end_82} :catchall_82

    :catchall_82
    move-exception p1

    if-eqz v1, :cond_8b

    if-eq v1, p1, :cond_8a

    :try_start_87
    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_8a
    move-object p1, v1

    :cond_8b
    throw p1
    :try_end_8c
    .catchall {:try_start_87 .. :try_end_8c} :catchall_8c

    :catchall_8c
    move-exception p1

    .line 378
    invoke-virtual {v0}, Lorg/eclipse/jgit/dircache/DirCache;->unlock()V

    .line 379
    throw p1
.end method

.method private resetUntracked(Lorg/eclipse/jgit/revwalk/RevTree;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CheckoutConflictException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 384
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    const/4 v1, 0x0

    .line 386
    :try_start_6
    new-instance v2, Lorg/eclipse/jgit/treewalk/TreeWalk;

    iget-object v3, p0, Lorg/eclipse/jgit/api/StashApplyCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v2, v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_d
    .catchall {:try_start_6 .. :try_end_d} :catchall_9c

    .line 387
    :try_start_d
    invoke-virtual {v2, p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/lib/AnyObjectId;)I

    .line 388
    new-instance p1, Lorg/eclipse/jgit/treewalk/FileTreeIterator;

    iget-object v3, p0, Lorg/eclipse/jgit/api/StashApplyCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {p1, v3}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    invoke-virtual {v2, p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    const/4 p1, 0x1

    .line 389
    invoke-virtual {v2, p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setRecursive(Z)V

    .line 391
    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v3

    .line 393
    :goto_22
    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->next()Z

    move-result v4
    :try_end_26
    .catchall {:try_start_d .. :try_end_26} :catchall_92

    if-nez v4, :cond_3c

    .line 420
    :try_start_28
    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V
    :try_end_2b
    .catchall {:try_start_28 .. :try_end_2b} :catchall_9c

    .line 421
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3b

    .line 422
    iget-object p1, p0, Lorg/eclipse/jgit/api/StashApplyCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    new-instance v2, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;

    .line 423
    invoke-direct {v2, v0, v1}, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;-><init>(Ljava/util/Collection;Ljava/util/Collection;)V

    .line 422
    invoke-virtual {p1, v2}, Lorg/eclipse/jgit/lib/Repository;->fireEvent(Lorg/eclipse/jgit/events/RepositoryEvent;)V

    :cond_3b
    return-void

    .line 395
    :cond_3c
    :try_start_3c
    const-class v4, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    const/4 v5, 0x0

    .line 394
    invoke-virtual {v2, v5, v4}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v4

    if-nez v4, :cond_46

    goto :goto_22

    .line 401
    :cond_46
    sget-object v5, Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;->CHECKOUT_OP:Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;

    invoke-virtual {v2, v5}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getEolStreamType(Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;)Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    move-result-object v5

    .line 402
    new-instance v6, Lorg/eclipse/jgit/dircache/DirCacheEntry;

    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getRawPath()[B

    move-result-object v7

    invoke-direct {v6, v7}, Lorg/eclipse/jgit/dircache/DirCacheEntry;-><init>([B)V

    .line 403
    invoke-virtual {v4}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->getEntryFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v7

    invoke-virtual {v6, v7}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setFileMode(Lorg/eclipse/jgit/lib/FileMode;)V

    .line 404
    invoke-virtual {v4}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->idBuffer()[B

    move-result-object v7

    invoke-virtual {v4}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->idOffset()I

    move-result v4

    invoke-virtual {v6, v7, v4}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setObjectIdFromRaw([BI)V

    .line 407
    const-class v4, Lorg/eclipse/jgit/treewalk/FileTreeIterator;

    invoke-virtual {v2, p1, v4}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/treewalk/FileTreeIterator;

    if-eqz v4, :cond_82

    .line 409
    invoke-virtual {v4, v6, p1, v3}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->isModified(Lorg/eclipse/jgit/dircache/DirCacheEntry;ZLorg/eclipse/jgit/lib/ObjectReader;)Z

    move-result v4

    if-nez v4, :cond_78

    goto :goto_82

    .line 411
    :cond_78
    new-instance p1, Lorg/eclipse/jgit/errors/CheckoutConflictException;

    .line 412
    invoke-virtual {v6}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getPathString()Ljava/lang/String;

    move-result-object v3

    .line 411
    invoke-direct {p1, v3}, Lorg/eclipse/jgit/errors/CheckoutConflictException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 417
    :cond_82
    :goto_82
    new-instance v4, Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;

    invoke-direct {v4, v5, v1}, Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;-><init>(Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;Ljava/lang/String;)V

    .line 416
    invoke-direct {p0, v6, v3, v4}, Lorg/eclipse/jgit/api/StashApplyCommand;->checkoutPath(Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;)V

    .line 418
    invoke-virtual {v6}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getPathString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_91
    .catchall {:try_start_3c .. :try_end_91} :catchall_92

    goto :goto_22

    :catchall_92
    move-exception p1

    .line 420
    :try_start_93
    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V

    throw p1
    :try_end_97
    .catchall {:try_start_93 .. :try_end_97} :catchall_97

    :catchall_97
    move-exception v2

    move-object v8, v2

    move-object v2, p1

    move-object p1, v8

    goto :goto_9e

    :catchall_9c
    move-exception p1

    move-object v2, v1

    :goto_9e
    if-eqz v2, :cond_a6

    if-eq v2, p1, :cond_a5

    :try_start_a2
    invoke-virtual {v2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_a5
    move-object p1, v2

    :cond_a6
    throw p1
    :try_end_a7
    .catchall {:try_start_a2 .. :try_end_a7} :catchall_a7

    :catchall_a7
    move-exception p1

    .line 421
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_b8

    .line 422
    iget-object v2, p0, Lorg/eclipse/jgit/api/StashApplyCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    new-instance v3, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;

    .line 423
    invoke-direct {v3, v0, v1}, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;-><init>(Ljava/util/Collection;Ljava/util/Collection;)V

    .line 422
    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/lib/Repository;->fireEvent(Lorg/eclipse/jgit/events/RepositoryEvent;)V

    .line 425
    :cond_b8
    throw p1
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/StashApplyCommand;->call()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    return-object v0
.end method

.method public call()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;,
            Lorg/eclipse/jgit/api/errors/WrongRepositoryStateException;,
            Lorg/eclipse/jgit/api/errors/NoHeadException;,
            Lorg/eclipse/jgit/api/errors/StashApplyFailureException;
        }
    .end annotation

    move-object/from16 v1, p0

    const-string v0, "HEAD"

    .line 141
    invoke-virtual/range {p0 .. p0}, Lorg/eclipse/jgit/api/StashApplyCommand;->checkCallable()V

    .line 143
    iget-boolean v2, v1, Lorg/eclipse/jgit/api/StashApplyCommand;->ignoreRepositoryState:Z

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez v2, :cond_32

    .line 144
    iget-object v2, v1, Lorg/eclipse/jgit/api/StashApplyCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/Repository;->getRepositoryState()Lorg/eclipse/jgit/lib/RepositoryState;

    move-result-object v2

    sget-object v5, Lorg/eclipse/jgit/lib/RepositoryState;->SAFE:Lorg/eclipse/jgit/lib/RepositoryState;

    if-ne v2, v5, :cond_18

    goto :goto_32

    .line 145
    :cond_18
    new-instance v0, Lorg/eclipse/jgit/api/errors/WrongRepositoryStateException;

    .line 146
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->stashApplyOnUnsafeRepository:Ljava/lang/String;

    new-array v4, v4, [Ljava/lang/Object;

    .line 147
    iget-object v5, v1, Lorg/eclipse/jgit/api/StashApplyCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v5}, Lorg/eclipse/jgit/lib/Repository;->getRepositoryState()Lorg/eclipse/jgit/lib/RepositoryState;

    move-result-object v5

    aput-object v5, v4, v3

    .line 145
    invoke-static {v2, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lorg/eclipse/jgit/api/errors/WrongRepositoryStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 149
    :cond_32
    :goto_32
    :try_start_32
    iget-object v5, v1, Lorg/eclipse/jgit/api/StashApplyCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v5}, Lorg/eclipse/jgit/lib/Repository;->newObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v5
    :try_end_38
    .catchall {:try_start_32 .. :try_end_38} :catchall_20c

    .line 150
    :try_start_38
    new-instance v6, Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-direct {v6, v5}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;)V
    :try_end_3d
    .catchall {:try_start_38 .. :try_end_3d} :catchall_1f7

    .line 152
    :try_start_3d
    iget-object v7, v1, Lorg/eclipse/jgit/api/StashApplyCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v7, v0}, Lorg/eclipse/jgit/lib/Repository;->resolve(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v7

    if-eqz v7, :cond_1e3

    .line 156
    invoke-direct/range {p0 .. p0}, Lorg/eclipse/jgit/api/StashApplyCommand;->getStashId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v8

    .line 157
    invoke-virtual {v6, v8}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v9

    .line 158
    invoke-virtual {v9}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParentCount()I

    move-result v10

    const/4 v11, 0x2

    if-lt v10, v11, :cond_1be

    .line 159
    invoke-virtual {v9}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParentCount()I

    move-result v10

    const/4 v12, 0x3

    if-gt v10, v12, :cond_1be

    .line 165
    iget-object v10, v1, Lorg/eclipse/jgit/api/StashApplyCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    const-string v13, "HEAD^{tree}"

    invoke-virtual {v10, v13}, Lorg/eclipse/jgit/lib/Repository;->resolve(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v10

    .line 167
    invoke-virtual {v9, v4}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParent(I)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v13

    .line 166
    invoke-virtual {v6, v13}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v13

    .line 168
    invoke-virtual {v9, v3}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParent(I)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v14

    .line 170
    iget-boolean v15, v1, Lorg/eclipse/jgit/api/StashApplyCommand;->restoreUntracked:Z

    if-eqz v15, :cond_82

    invoke-virtual {v9}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParentCount()I

    move-result v15

    if-ne v15, v12, :cond_82

    .line 171
    invoke-virtual {v9, v11}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParent(I)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v12

    invoke-virtual {v6, v12}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v12

    goto :goto_83

    :cond_82
    const/4 v12, 0x0

    .line 173
    :goto_83
    iget-object v15, v1, Lorg/eclipse/jgit/api/StashApplyCommand;->strategy:Lorg/eclipse/jgit/merge/MergeStrategy;

    iget-object v2, v1, Lorg/eclipse/jgit/api/StashApplyCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v15, v2}, Lorg/eclipse/jgit/merge/MergeStrategy;->newMerger(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/merge/Merger;

    move-result-object v2

    .line 175
    instance-of v15, v2, Lorg/eclipse/jgit/merge/ResolveMerger;
    :try_end_8d
    .catchall {:try_start_3d .. :try_end_8d} :catchall_1ef

    const-string v4, "stashed HEAD"

    if-eqz v15, :cond_d9

    .line 176
    :try_start_91
    move-object v15, v2

    check-cast v15, Lorg/eclipse/jgit/merge/ResolveMerger;

    const-string v3, "stash"

    .line 179
    filled-new-array {v4, v0, v3}, [Ljava/lang/String;

    move-result-object v3

    .line 178
    invoke-virtual {v15, v3}, Lorg/eclipse/jgit/merge/ResolveMerger;->setCommitNames([Ljava/lang/String;)V

    .line 180
    invoke-virtual {v15, v14}, Lorg/eclipse/jgit/merge/ResolveMerger;->setBase(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 182
    new-instance v3, Lorg/eclipse/jgit/treewalk/FileTreeIterator;

    iget-object v11, v1, Lorg/eclipse/jgit/api/StashApplyCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v3, v11}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    invoke-virtual {v15, v3}, Lorg/eclipse/jgit/merge/ResolveMerger;->setWorkingTreeIterator(Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;)V

    .line 183
    iget-object v3, v1, Lorg/eclipse/jgit/api/StashApplyCommand;->contentStrategy:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    invoke-virtual {v15, v3}, Lorg/eclipse/jgit/merge/ResolveMerger;->setContentMergeStrategy(Lorg/eclipse/jgit/merge/ContentMergeStrategy;)V

    const/4 v3, 0x2

    new-array v11, v3, [Lorg/eclipse/jgit/lib/AnyObjectId;

    const/4 v3, 0x0

    aput-object v7, v11, v3

    const/4 v3, 0x1

    aput-object v9, v11, v3

    .line 184
    invoke-virtual {v15, v11}, Lorg/eclipse/jgit/merge/ResolveMerger;->merge([Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v3

    .line 185
    invoke-virtual {v15}, Lorg/eclipse/jgit/merge/ResolveMerger;->getModifiedFiles()Ljava/util/List;

    move-result-object v9

    .line 186
    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_d4

    .line 187
    iget-object v11, v1, Lorg/eclipse/jgit/api/StashApplyCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    new-instance v15, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;

    move/from16 v16, v3

    const/4 v3, 0x0

    .line 188
    invoke-direct {v15, v9, v3}, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;-><init>(Ljava/util/Collection;Ljava/util/Collection;)V

    .line 187
    invoke-virtual {v11, v15}, Lorg/eclipse/jgit/lib/Repository;->fireEvent(Lorg/eclipse/jgit/events/RepositoryEvent;)V

    goto :goto_d6

    :cond_d4
    move/from16 v16, v3

    :goto_d6
    move/from16 v3, v16

    goto :goto_e6

    :cond_d9
    move v3, v11

    new-array v11, v3, [Lorg/eclipse/jgit/lib/AnyObjectId;

    const/4 v3, 0x0

    aput-object v7, v11, v3

    const/4 v3, 0x1

    aput-object v9, v11, v3

    .line 191
    invoke-virtual {v2, v11}, Lorg/eclipse/jgit/merge/Merger;->merge([Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v3

    :goto_e6
    if-eqz v3, :cond_1b2

    .line 194
    iget-object v3, v1, Lorg/eclipse/jgit/api/StashApplyCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/Repository;->lockDirCache()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v3

    .line 195
    new-instance v9, Lorg/eclipse/jgit/dircache/DirCacheCheckout;

    iget-object v11, v1, Lorg/eclipse/jgit/api/StashApplyCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    .line 196
    invoke-virtual {v2}, Lorg/eclipse/jgit/merge/Merger;->getResultTreeId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    .line 195
    invoke-direct {v9, v11, v10, v3, v2}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/dircache/DirCache;Lorg/eclipse/jgit/lib/ObjectId;)V

    const/4 v2, 0x1

    .line 197
    invoke-virtual {v9, v2}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->setFailOnConflict(Z)V

    .line 198
    invoke-virtual {v9}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->checkout()Z

    .line 199
    iget-boolean v3, v1, Lorg/eclipse/jgit/api/StashApplyCommand;->restoreIndex:Z

    if-eqz v3, :cond_14b

    .line 200
    iget-object v3, v1, Lorg/eclipse/jgit/api/StashApplyCommand;->strategy:Lorg/eclipse/jgit/merge/MergeStrategy;

    iget-object v9, v1, Lorg/eclipse/jgit/api/StashApplyCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v3, v9, v2}, Lorg/eclipse/jgit/merge/MergeStrategy;->newMerger(Lorg/eclipse/jgit/lib/Repository;Z)Lorg/eclipse/jgit/merge/Merger;

    move-result-object v3

    .line 201
    instance-of v2, v3, Lorg/eclipse/jgit/merge/ResolveMerger;

    if-eqz v2, :cond_124

    .line 202
    move-object v2, v3

    check-cast v2, Lorg/eclipse/jgit/merge/ResolveMerger;

    const-string v9, "stashed index"

    .line 204
    filled-new-array {v4, v0, v9}, [Ljava/lang/String;

    move-result-object v4

    .line 203
    invoke-virtual {v2, v4}, Lorg/eclipse/jgit/merge/ResolveMerger;->setCommitNames([Ljava/lang/String;)V

    .line 205
    invoke-virtual {v2, v14}, Lorg/eclipse/jgit/merge/ResolveMerger;->setBase(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 206
    iget-object v4, v1, Lorg/eclipse/jgit/api/StashApplyCommand;->contentStrategy:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    invoke-virtual {v2, v4}, Lorg/eclipse/jgit/merge/ResolveMerger;->setContentMergeStrategy(Lorg/eclipse/jgit/merge/ContentMergeStrategy;)V

    :cond_124
    const/4 v2, 0x2

    new-array v4, v2, [Lorg/eclipse/jgit/lib/AnyObjectId;

    const/4 v2, 0x0

    aput-object v7, v4, v2

    const/4 v2, 0x1

    aput-object v13, v4, v2

    .line 208
    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/merge/Merger;->merge([Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v2

    if-eqz v2, :cond_13f

    .line 211
    invoke-virtual {v3}, Lorg/eclipse/jgit/merge/Merger;->getResultTreeId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-virtual {v6, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseTree(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v2

    .line 210
    invoke-direct {v1, v2}, Lorg/eclipse/jgit/api/StashApplyCommand;->resetIndex(Lorg/eclipse/jgit/revwalk/RevTree;)V

    goto :goto_14b

    .line 213
    :cond_13f
    new-instance v0, Lorg/eclipse/jgit/api/errors/StashApplyFailureException;

    .line 214
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->stashApplyConflict:Ljava/lang/String;

    .line 213
    invoke-direct {v0, v2}, Lorg/eclipse/jgit/api/errors/StashApplyFailureException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_14b
    :goto_14b
    if-eqz v12, :cond_1a3

    .line 219
    iget-object v2, v1, Lorg/eclipse/jgit/api/StashApplyCommand;->strategy:Lorg/eclipse/jgit/merge/MergeStrategy;

    iget-object v3, v1, Lorg/eclipse/jgit/api/StashApplyCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Lorg/eclipse/jgit/merge/MergeStrategy;->newMerger(Lorg/eclipse/jgit/lib/Repository;Z)Lorg/eclipse/jgit/merge/Merger;

    move-result-object v2

    .line 220
    instance-of v3, v2, Lorg/eclipse/jgit/merge/ResolveMerger;

    if-eqz v3, :cond_172

    .line 221
    move-object v3, v2

    check-cast v3, Lorg/eclipse/jgit/merge/ResolveMerger;

    const-string v4, "null"

    const-string v9, "untracked files"

    .line 223
    filled-new-array {v4, v0, v9}, [Ljava/lang/String;

    move-result-object v0

    .line 222
    invoke-virtual {v3, v0}, Lorg/eclipse/jgit/merge/ResolveMerger;->setCommitNames([Ljava/lang/String;)V

    const/4 v4, 0x0

    .line 230
    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/merge/ResolveMerger;->setBase(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 231
    iget-object v0, v1, Lorg/eclipse/jgit/api/StashApplyCommand;->contentStrategy:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    invoke-virtual {v3, v0}, Lorg/eclipse/jgit/merge/ResolveMerger;->setContentMergeStrategy(Lorg/eclipse/jgit/merge/ContentMergeStrategy;)V

    goto :goto_173

    :cond_172
    const/4 v4, 0x0

    :goto_173
    const/4 v0, 0x2

    new-array v0, v0, [Lorg/eclipse/jgit/lib/AnyObjectId;

    const/4 v3, 0x0

    aput-object v7, v0, v3

    const/4 v3, 0x1

    aput-object v12, v0, v3

    .line 233
    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/merge/Merger;->merge([Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v0
    :try_end_180
    .catchall {:try_start_91 .. :try_end_180} :catchall_1ef

    if-eqz v0, :cond_197

    .line 238
    :try_start_182
    invoke-virtual {v6, v12}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseTree(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v0

    .line 239
    invoke-direct {v1, v0}, Lorg/eclipse/jgit/api/StashApplyCommand;->resetUntracked(Lorg/eclipse/jgit/revwalk/RevTree;)V
    :try_end_189
    .catch Lorg/eclipse/jgit/errors/CheckoutConflictException; {:try_start_182 .. :try_end_189} :catch_18a
    .catchall {:try_start_182 .. :try_end_189} :catchall_1ef

    goto :goto_1a4

    :catch_18a
    move-exception v0

    .line 241
    :try_start_18b
    new-instance v2, Lorg/eclipse/jgit/api/errors/StashApplyFailureException;

    .line 242
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->stashApplyConflict:Ljava/lang/String;

    .line 241
    invoke-direct {v2, v3, v0}, Lorg/eclipse/jgit/api/errors/StashApplyFailureException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 245
    :cond_197
    new-instance v0, Lorg/eclipse/jgit/api/errors/StashApplyFailureException;

    .line 246
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->stashApplyConflict:Ljava/lang/String;

    .line 245
    invoke-direct {v0, v2}, Lorg/eclipse/jgit/api/errors/StashApplyFailureException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1a3
    .catchall {:try_start_18b .. :try_end_1a3} :catchall_1ef

    :cond_1a3
    const/4 v4, 0x0

    .line 255
    :goto_1a4
    :try_start_1a4
    invoke-virtual {v6}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_1a7
    .catchall {:try_start_1a4 .. :try_end_1a7} :catchall_1b0

    if-eqz v5, :cond_1af

    :try_start_1a9
    invoke-virtual {v5}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V
    :try_end_1ac
    .catchall {:try_start_1a9 .. :try_end_1ac} :catchall_1ad

    goto :goto_1af

    :catchall_1ad
    move-exception v0

    goto :goto_20e

    :cond_1af
    :goto_1af
    return-object v8

    :catchall_1b0
    move-exception v0

    goto :goto_1f9

    .line 250
    :cond_1b2
    :try_start_1b2
    new-instance v0, Lorg/eclipse/jgit/api/errors/StashApplyFailureException;

    .line 251
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->stashApplyConflict:Ljava/lang/String;

    .line 250
    invoke-direct {v0, v2}, Lorg/eclipse/jgit/api/errors/StashApplyFailureException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 160
    :cond_1be
    new-instance v0, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 161
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->stashCommitIncorrectNumberOfParents:Ljava/lang/String;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    .line 162
    invoke-virtual {v8}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x0

    aput-object v4, v3, v7

    .line 163
    invoke-virtual {v9}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParentCount()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v7, 0x1

    aput-object v4, v3, v7

    .line 160
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 154
    :cond_1e3
    new-instance v0, Lorg/eclipse/jgit/api/errors/NoHeadException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->stashApplyWithoutHead:Ljava/lang/String;

    invoke-direct {v0, v2}, Lorg/eclipse/jgit/api/errors/NoHeadException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1ef
    .catchall {:try_start_1b2 .. :try_end_1ef} :catchall_1ef

    :catchall_1ef
    move-exception v0

    move-object v2, v0

    .line 255
    :try_start_1f1
    invoke-virtual {v6}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v2
    :try_end_1f5
    .catchall {:try_start_1f1 .. :try_end_1f5} :catchall_1f5

    :catchall_1f5
    move-exception v0

    goto :goto_1fa

    :catchall_1f7
    move-exception v0

    const/4 v4, 0x0

    :goto_1f9
    move-object v2, v4

    :goto_1fa
    if-nez v2, :cond_1fe

    move-object v2, v0

    goto :goto_206

    :cond_1fe
    if-eq v2, v0, :cond_206

    :try_start_200
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_206

    :catchall_204
    move-exception v0

    goto :goto_20f

    :cond_206
    :goto_206
    if-eqz v5, :cond_20b

    invoke-virtual {v5}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V

    :cond_20b
    throw v2
    :try_end_20c
    .catchall {:try_start_200 .. :try_end_20c} :catchall_204

    :catchall_20c
    move-exception v0

    const/4 v4, 0x0

    :goto_20e
    move-object v2, v4

    :goto_20f
    if-eqz v2, :cond_217

    if-eq v2, v0, :cond_218

    :try_start_213
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_218

    :cond_217
    move-object v2, v0

    :cond_218
    :goto_218
    throw v2
    :try_end_219
    .catch Lorg/eclipse/jgit/api/errors/JGitInternalException; {:try_start_213 .. :try_end_219} :catch_226
    .catch Ljava/io/IOException; {:try_start_213 .. :try_end_219} :catch_219

    :catch_219
    move-exception v0

    .line 258
    new-instance v2, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->stashApplyFailed:Ljava/lang/String;

    invoke-direct {v2, v3, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    :catch_226
    move-exception v0

    .line 256
    throw v0
.end method

.method public ignoreRepositoryState(Z)Lorg/eclipse/jgit/api/StashApplyCommand;
    .registers 2

    .line 113
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/StashApplyCommand;->ignoreRepositoryState:Z

    return-object p0
.end method

.method public setApplyIndex(Z)V
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 271
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/StashApplyCommand;->restoreIndex:Z

    return-void
.end method

.method public setApplyUntracked(Z)V
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 328
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/StashApplyCommand;->restoreUntracked:Z

    return-void
.end method

.method public setContentMergeStrategy(Lorg/eclipse/jgit/merge/ContentMergeStrategy;)Lorg/eclipse/jgit/api/StashApplyCommand;
    .registers 2

    .line 313
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/StashApplyCommand;->checkCallable()V

    .line 314
    iput-object p1, p0, Lorg/eclipse/jgit/api/StashApplyCommand;->contentStrategy:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    return-object p0
.end method

.method public setRestoreIndex(Z)Lorg/eclipse/jgit/api/StashApplyCommand;
    .registers 2

    .line 283
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/StashApplyCommand;->restoreIndex:Z

    return-object p0
.end method

.method public setRestoreUntracked(Z)Lorg/eclipse/jgit/api/StashApplyCommand;
    .registers 2

    .line 340
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/StashApplyCommand;->restoreUntracked:Z

    return-object p0
.end method

.method public setStashRef(Ljava/lang/String;)Lorg/eclipse/jgit/api/StashApplyCommand;
    .registers 2

    .line 100
    iput-object p1, p0, Lorg/eclipse/jgit/api/StashApplyCommand;->stashRef:Ljava/lang/String;

    return-object p0
.end method

.method public setStrategy(Lorg/eclipse/jgit/merge/MergeStrategy;)Lorg/eclipse/jgit/api/StashApplyCommand;
    .registers 2

    .line 297
    iput-object p1, p0, Lorg/eclipse/jgit/api/StashApplyCommand;->strategy:Lorg/eclipse/jgit/merge/MergeStrategy;

    return-object p0
.end method
