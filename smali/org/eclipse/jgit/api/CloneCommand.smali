###### Class org.eclipse.jgit.api.CloneCommand (org.eclipse.jgit.api.CloneCommand)
.class public Lorg/eclipse/jgit/api/CloneCommand;
.super Lorg/eclipse/jgit/api/TransportCommand;
.source "CloneCommand.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/api/CloneCommand$Callback;,
        Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/TransportCommand<",
        "Lorg/eclipse/jgit/api/CloneCommand;",
        "Lorg/eclipse/jgit/api/Git;",
        ">;"
    }
.end annotation


# instance fields
.field private bare:Z

.field private branch:Ljava/lang/String;

.field private branchesToClone:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private callback:Lorg/eclipse/jgit/api/CloneCommand$Callback;

.field private cloneAllBranches:Z

.field private cloneSubmodules:Z

.field private directory:Ljava/io/File;

.field private directoryExistsInitially:Z

.field private fetchType:Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;

.field private fs:Lorg/eclipse/jgit/util/FS;

.field private gitDir:Ljava/io/File;

.field private gitDirExistsInitially:Z

.field private mirror:Z

.field private monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

.field private noCheckout:Z

.field private remote:Ljava/lang/String;

.field private tagOption:Lorg/eclipse/jgit/transport/TagOpt;

.field private uri:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    .line 136
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/api/TransportCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    const-string v0, "origin"

    .line 68
    iput-object v0, p0, Lorg/eclipse/jgit/api/CloneCommand;->remote:Ljava/lang/String;

    const-string v0, "HEAD"

    .line 70
    iput-object v0, p0, Lorg/eclipse/jgit/api/CloneCommand;->branch:Ljava/lang/String;

    .line 72
    sget-object v0, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    iput-object v0, p0, Lorg/eclipse/jgit/api/CloneCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    return-void
.end method

.method private addMergeConfig(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/Ref;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 451
    invoke-interface {p2}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/lib/Repository;->shortenRefName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 452
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v1

    .line 453
    iget-object v2, p0, Lorg/eclipse/jgit/api/CloneCommand;->remote:Ljava/lang/String;

    const-string v3, "branch"

    const-string v4, "remote"

    .line 452
    invoke-virtual {v1, v3, v0, v4, v2}, Lorg/eclipse/jgit/lib/StoredConfig;->setString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 454
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v1

    const-string v2, "merge"

    .line 455
    invoke-interface {p2}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p2

    .line 454
    invoke-virtual {v1, v3, v0, v2, p2}, Lorg/eclipse/jgit/lib/StoredConfig;->setString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 456
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object p2

    const/4 v1, 0x0

    const-string v2, "autosetuprebase"

    invoke-virtual {p2, v3, v1, v2}, Lorg/eclipse/jgit/lib/StoredConfig;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v1, "always"

    .line 459
    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3b

    .line 460
    invoke-virtual {v4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_46

    .line 461
    :cond_3b
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object p2

    const-string v1, "rebase"

    .line 463
    sget-object v2, Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;->REBASE:Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;

    .line 461
    invoke-virtual {p2, v3, v0, v1, v2}, Lorg/eclipse/jgit/lib/StoredConfig;->setEnum(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Enum;)V

    .line 464
    :cond_46
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/StoredConfig;->save()V

    return-void
.end method

.method private calculateRefSpecs(Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;Ljava/lang/String;)Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/RefSpec;",
            ">;"
        }
    .end annotation

    .line 316
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 317
    sget-object v1, Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;->MIRROR:Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;

    const/4 v2, 0x1

    if-ne p1, v1, :cond_1e

    .line 318
    new-instance p1, Lorg/eclipse/jgit/transport/RefSpec;

    invoke-direct {p1}, Lorg/eclipse/jgit/transport/RefSpec;-><init>()V

    invoke-virtual {p1, v2}, Lorg/eclipse/jgit/transport/RefSpec;->setForceUpdate(Z)Lorg/eclipse/jgit/transport/RefSpec;

    move-result-object p1

    const-string p2, "refs/*"

    invoke-virtual {p1, p2, p2}, Lorg/eclipse/jgit/transport/RefSpec;->setSourceDestination(Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/transport/RefSpec;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_a1

    .line 321
    :cond_1e
    new-instance v1, Lorg/eclipse/jgit/transport/RefSpec;

    invoke-direct {v1}, Lorg/eclipse/jgit/transport/RefSpec;-><init>()V

    .line 322
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/transport/RefSpec;->setForceUpdate(Z)Lorg/eclipse/jgit/transport/RefSpec;

    move-result-object v1

    .line 323
    new-instance v3, Ljava/lang/StringBuilder;

    iget-boolean v4, p0, Lorg/eclipse/jgit/api/CloneCommand;->bare:Z

    if-eqz v4, :cond_30

    const-string p2, "refs/heads/"

    goto :goto_45

    .line 324
    :cond_30
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "refs/remotes/"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const/16 v4, 0x2f

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_45
    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {v3, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 p2, 0x2a

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 323
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v3, "refs/heads/*"

    .line 325
    invoke-virtual {v1, v3, p2}, Lorg/eclipse/jgit/transport/RefSpec;->setSourceDestination(Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/transport/RefSpec;

    move-result-object p2

    .line 326
    sget-object v1, Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;->MULTIPLE_BRANCHES:Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;

    if-ne p1, v1, :cond_9e

    .line 327
    new-instance p1, Lorg/eclipse/jgit/transport/RefSpec;

    invoke-direct {p1}, Lorg/eclipse/jgit/transport/RefSpec;-><init>()V

    invoke-virtual {p1, v2}, Lorg/eclipse/jgit/transport/RefSpec;->setForceUpdate(Z)Lorg/eclipse/jgit/transport/RefSpec;

    move-result-object p1

    const-string v1, "refs/tags/*"

    .line 328
    invoke-virtual {p1, v1, v1}, Lorg/eclipse/jgit/transport/RefSpec;->setSourceDestination(Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/transport/RefSpec;

    move-result-object p1

    .line 330
    iget-object v1, p0, Lorg/eclipse/jgit/api/CloneCommand;->branchesToClone:Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_75
    :goto_75
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_7c

    goto :goto_a1

    :cond_7c
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 331
    invoke-virtual {p2, v2}, Lorg/eclipse/jgit/transport/RefSpec;->matchSource(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_90

    .line 332
    invoke-virtual {p2, v2}, Lorg/eclipse/jgit/transport/RefSpec;->expandFromSource(Ljava/lang/String;)Lorg/eclipse/jgit/transport/RefSpec;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_75

    .line 333
    :cond_90
    invoke-virtual {p1, v2}, Lorg/eclipse/jgit/transport/RefSpec;->matchSource(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_75

    .line 334
    invoke-virtual {p1, v2}, Lorg/eclipse/jgit/transport/RefSpec;->expandFromSource(Ljava/lang/String;)Lorg/eclipse/jgit/transport/RefSpec;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_75

    .line 339
    :cond_9e
    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_a1
    return-object v0
.end method

.method private checkout(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/FetchResult;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 350
    iget-object v0, p0, Lorg/eclipse/jgit/api/CloneCommand;->branch:Ljava/lang/String;

    const-string v1, "HEAD"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 351
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/api/CloneCommand;->findBranchToCheckout(Lorg/eclipse/jgit/transport/FetchResult;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    if-eqz v0, :cond_11

    goto :goto_12

    :cond_11
    const/4 v0, 0x0

    :goto_12
    const-string v2, "refs/heads/"

    if-nez v0, :cond_48

    .line 356
    iget-object v0, p0, Lorg/eclipse/jgit/api/CloneCommand;->branch:Ljava/lang/String;

    invoke-virtual {p2, v0}, Lorg/eclipse/jgit/transport/FetchResult;->getAdvertisedRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    if-nez v0, :cond_31

    .line 358
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lorg/eclipse/jgit/api/CloneCommand;->branch:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lorg/eclipse/jgit/transport/FetchResult;->getAdvertisedRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    :cond_31
    if-nez v0, :cond_48

    .line 360
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "refs/tags/"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lorg/eclipse/jgit/api/CloneCommand;->branch:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lorg/eclipse/jgit/transport/FetchResult;->getAdvertisedRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    :cond_48
    if-eqz v0, :cond_a8

    .line 363
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p2

    if-nez p2, :cond_51

    goto :goto_a8

    .line 366
    :cond_51
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_6c

    .line 367
    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/lib/Repository;->updateRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefUpdate;

    move-result-object p2

    .line 368
    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/RefUpdate;->disableRefLog()V

    .line 369
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Lorg/eclipse/jgit/lib/RefUpdate;->link(Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefUpdate$Result;

    .line 370
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/api/CloneCommand;->addMergeConfig(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/Ref;)V

    .line 373
    :cond_6c
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/api/CloneCommand;->parseCommit(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p2

    .line 375
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 376
    invoke-virtual {p1, v1, v0}, Lorg/eclipse/jgit/lib/Repository;->updateRef(Ljava/lang/String;Z)Lorg/eclipse/jgit/lib/RefUpdate;

    move-result-object v0

    .line 377
    invoke-virtual {p2}, Lorg/eclipse/jgit/revwalk/RevCommit;->getId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/RefUpdate;->setNewObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 378
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/RefUpdate;->forceUpdate()Lorg/eclipse/jgit/lib/RefUpdate$Result;

    .line 380
    iget-boolean v0, p0, Lorg/eclipse/jgit/api/CloneCommand;->bare:Z

    if-nez v0, :cond_a8

    .line 381
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->lockDirCache()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v0

    .line 382
    new-instance v1, Lorg/eclipse/jgit/dircache/DirCacheCheckout;

    .line 383
    invoke-virtual {p2}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object p2

    .line 382
    invoke-direct {v1, p1, v0, p2}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/dircache/DirCache;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 384
    iget-object p2, p0, Lorg/eclipse/jgit/api/CloneCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-virtual {v1, p2}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 385
    invoke-virtual {v1}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->checkout()Z

    .line 386
    iget-boolean p2, p0, Lorg/eclipse/jgit/api/CloneCommand;->cloneSubmodules:Z

    if-eqz p2, :cond_a8

    .line 387
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/CloneCommand;->cloneSubmodules(Lorg/eclipse/jgit/lib/Repository;)V

    :cond_a8
    :goto_a8
    return-void
.end method

.method private cleanup()V
    .registers 4

    .line 768
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/api/CloneCommand;->directory:Ljava/io/File;

    const/16 v1, 0xd

    if-eqz v0, :cond_11

    .line 769
    iget-boolean v2, p0, Lorg/eclipse/jgit/api/CloneCommand;->directoryExistsInitially:Z

    if-nez v2, :cond_e

    .line 770
    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V

    goto :goto_11

    .line 773
    :cond_e
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/api/CloneCommand;->deleteChildren(Ljava/io/File;)V

    .line 776
    :cond_11
    :goto_11
    iget-object v0, p0, Lorg/eclipse/jgit/api/CloneCommand;->gitDir:Ljava/io/File;

    if-eqz v0, :cond_20

    .line 777
    iget-boolean v2, p0, Lorg/eclipse/jgit/api/CloneCommand;->gitDirExistsInitially:Z

    if-nez v2, :cond_1d

    .line 778
    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V

    goto :goto_20

    .line 781
    :cond_1d
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/api/CloneCommand;->deleteChildren(Ljava/io/File;)V
    :try_end_20
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_20} :catch_20

    :catch_20
    :cond_20
    :goto_20
    return-void
.end method

.method private cloneSubmodules(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 393
    new-instance v0, Lorg/eclipse/jgit/api/SubmoduleInitCommand;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/api/SubmoduleInitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 394
    invoke-virtual {v0}, Lorg/eclipse/jgit/api/SubmoduleInitCommand;->call()Ljava/util/Collection;

    move-result-object v0

    .line 395
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_10

    return-void

    .line 398
    :cond_10
    iget-object v1, p0, Lorg/eclipse/jgit/api/CloneCommand;->callback:Lorg/eclipse/jgit/api/CloneCommand$Callback;

    if-eqz v1, :cond_17

    .line 399
    invoke-interface {v1, v0}, Lorg/eclipse/jgit/api/CloneCommand$Callback;->initializedSubmodules(Ljava/util/Collection;)V

    .line 402
    :cond_17
    new-instance v0, Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 403
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/api/CloneCommand;->configure(Lorg/eclipse/jgit/api/TransportCommand;)Lorg/eclipse/jgit/api/GitCommand;

    .line 404
    iget-object v1, p0, Lorg/eclipse/jgit/api/CloneCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;->setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;

    .line 405
    iget-object v1, p0, Lorg/eclipse/jgit/api/CloneCommand;->callback:Lorg/eclipse/jgit/api/CloneCommand$Callback;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;->setCallback(Lorg/eclipse/jgit/api/CloneCommand$Callback;)Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;

    .line 406
    invoke-virtual {v0}, Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;->call()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_60

    .line 407
    invoke-static {p1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->forIndex(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/submodule/SubmoduleWalk;

    move-result-object p1

    .line 408
    :cond_37
    :goto_37
    invoke-virtual {p1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->next()Z

    move-result v0

    if-nez v0, :cond_3e

    goto :goto_60

    :cond_3e
    const/4 v0, 0x0

    .line 409
    :try_start_3f
    invoke-virtual {p1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v1
    :try_end_43
    .catchall {:try_start_3f .. :try_end_43} :catchall_56

    if-eqz v1, :cond_50

    .line 411
    :try_start_45
    invoke-direct {p0, v1}, Lorg/eclipse/jgit/api/CloneCommand;->cloneSubmodules(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_48
    .catchall {:try_start_45 .. :try_end_48} :catchall_49

    goto :goto_50

    :catchall_49
    move-exception v0

    if-eqz v1, :cond_4f

    .line 413
    :try_start_4c
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->close()V

    :cond_4f
    throw v0

    :cond_50
    :goto_50
    if-eqz v1, :cond_37

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->close()V
    :try_end_55
    .catchall {:try_start_4c .. :try_end_55} :catchall_56

    goto :goto_37

    :catchall_56
    move-exception p1

    if-eqz v0, :cond_5f

    if-eq v0, p1, :cond_5e

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5e
    move-object p1, v0

    :cond_5f
    throw p1

    :cond_60
    :goto_60
    return-void
.end method

.method private deleteChildren(Ljava/io/File;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 791
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    if-nez p1, :cond_7

    return-void

    .line 795
    :cond_7
    array-length v0, p1

    const/4 v1, 0x0

    :goto_9
    if-lt v1, v0, :cond_c

    return-void

    :cond_c
    aget-object v2, p1, v1

    const/16 v3, 0xd

    .line 796
    invoke-static {v2, v3}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_9
.end method

.method private fetch(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/URIish;)Lorg/eclipse/jgit/transport/FetchResult;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/URISyntaxException;,
            Lorg/eclipse/jgit/api/errors/TransportException;,
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 283
    new-instance v0, Lorg/eclipse/jgit/transport/RemoteConfig;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v1

    iget-object v2, p0, Lorg/eclipse/jgit/api/CloneCommand;->remote:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/transport/RemoteConfig;-><init>(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;)V

    .line 284
    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/transport/RemoteConfig;->addURI(Lorg/eclipse/jgit/transport/URIish;)Z

    .line 286
    iget-object p2, p0, Lorg/eclipse/jgit/api/CloneCommand;->fetchType:Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;

    sget-object v1, Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;->ALL_BRANCHES:Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq p2, v1, :cond_1e

    .line 287
    iget-object p2, p0, Lorg/eclipse/jgit/api/CloneCommand;->fetchType:Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;

    sget-object v1, Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;->MIRROR:Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;

    if-eq p2, v1, :cond_1e

    move p2, v2

    goto :goto_1f

    :cond_1e
    move p2, v3

    .line 289
    :goto_1f
    iget-object v1, p0, Lorg/eclipse/jgit/api/CloneCommand;->fetchType:Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/RemoteConfig;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v1, v4}, Lorg/eclipse/jgit/api/CloneCommand;->calculateRefSpecs(Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/RemoteConfig;->setFetchRefSpecs(Ljava/util/List;)V

    .line 290
    iget-object v1, p0, Lorg/eclipse/jgit/api/CloneCommand;->fetchType:Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;

    sget-object v4, Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;->MIRROR:Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;

    if-ne v1, v4, :cond_33

    move v2, v3

    :cond_33
    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/transport/RemoteConfig;->setMirror(Z)V

    .line 291
    iget-object v1, p0, Lorg/eclipse/jgit/api/CloneCommand;->tagOption:Lorg/eclipse/jgit/transport/TagOpt;

    if-eqz v1, :cond_3d

    .line 292
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/RemoteConfig;->setTagOpt(Lorg/eclipse/jgit/transport/TagOpt;)V

    .line 294
    :cond_3d
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/RemoteConfig;->update(Lorg/eclipse/jgit/lib/Config;)V

    .line 296
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/StoredConfig;->save()V

    .line 299
    new-instance v0, Lorg/eclipse/jgit/api/FetchCommand;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/api/FetchCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 300
    iget-object p1, p0, Lorg/eclipse/jgit/api/CloneCommand;->remote:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/api/FetchCommand;->setRemote(Ljava/lang/String;)Lorg/eclipse/jgit/api/FetchCommand;

    .line 301
    iget-object p1, p0, Lorg/eclipse/jgit/api/CloneCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/api/FetchCommand;->setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/api/FetchCommand;

    .line 302
    iget-object p1, p0, Lorg/eclipse/jgit/api/CloneCommand;->tagOption:Lorg/eclipse/jgit/transport/TagOpt;

    if-eqz p1, :cond_62

    .line 303
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/api/FetchCommand;->setTagOpt(Lorg/eclipse/jgit/transport/TagOpt;)Lorg/eclipse/jgit/api/FetchCommand;

    goto :goto_6c

    :cond_62
    if-eqz p2, :cond_67

    .line 306
    sget-object p1, Lorg/eclipse/jgit/transport/TagOpt;->FETCH_TAGS:Lorg/eclipse/jgit/transport/TagOpt;

    goto :goto_69

    :cond_67
    sget-object p1, Lorg/eclipse/jgit/transport/TagOpt;->AUTO_FOLLOW:Lorg/eclipse/jgit/transport/TagOpt;

    .line 305
    :goto_69
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/api/FetchCommand;->setTagOpt(Lorg/eclipse/jgit/transport/TagOpt;)Lorg/eclipse/jgit/api/FetchCommand;

    .line 308
    :goto_6c
    iget-object p1, p0, Lorg/eclipse/jgit/api/CloneCommand;->branch:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/api/FetchCommand;->setInitialBranch(Ljava/lang/String;)Lorg/eclipse/jgit/api/FetchCommand;

    .line 309
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/api/CloneCommand;->configure(Lorg/eclipse/jgit/api/TransportCommand;)Lorg/eclipse/jgit/api/GitCommand;

    .line 311
    invoke-virtual {v0}, Lorg/eclipse/jgit/api/FetchCommand;->call()Lorg/eclipse/jgit/transport/FetchResult;

    move-result-object p1

    return-object p1
.end method

.method private findBranchToCheckout(Lorg/eclipse/jgit/transport/FetchResult;)Lorg/eclipse/jgit/lib/Ref;
    .registers 7

    const-string v0, "HEAD"

    .line 419
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/transport/FetchResult;->getAdvertisedRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_e

    .line 420
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    goto :goto_f

    :cond_e
    move-object v2, v1

    :goto_f
    if-nez v2, :cond_12

    return-object v1

    :cond_12
    if-eqz v0, :cond_1f

    .line 425
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v3

    if-eqz v3, :cond_1f

    .line 426
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getTarget()Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    return-object p1

    :cond_1f
    const-string v0, "refs/heads/master"

    .line 429
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/transport/FetchResult;->getAdvertisedRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    if-eqz v0, :cond_2c

    .line 431
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    goto :goto_2d

    :cond_2c
    move-object v3, v1

    .line 432
    :goto_2d
    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v3

    if-eqz v3, :cond_34

    return-object v0

    .line 437
    :cond_34
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/FetchResult;->getAdvertisedRefs()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_3c
    :goto_3c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_43

    goto :goto_61

    :cond_43
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/Ref;

    .line 438
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "refs/heads/"

    .line 439
    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_56

    goto :goto_3c

    .line 441
    :cond_56
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v3

    if-eqz v3, :cond_3c

    move-object v1, v0

    :goto_61
    return-object v1
.end method

.method private init()Lorg/eclipse/jgit/lib/Repository;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 264
    invoke-static {}, Lorg/eclipse/jgit/api/Git;->init()Lorg/eclipse/jgit/api/InitCommand;

    move-result-object v0

    .line 265
    iget-boolean v1, p0, Lorg/eclipse/jgit/api/CloneCommand;->bare:Z

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/api/InitCommand;->setBare(Z)Lorg/eclipse/jgit/api/InitCommand;

    .line 266
    iget-object v1, p0, Lorg/eclipse/jgit/api/CloneCommand;->fs:Lorg/eclipse/jgit/util/FS;

    if-eqz v1, :cond_10

    .line 267
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/api/InitCommand;->setFs(Lorg/eclipse/jgit/util/FS;)Lorg/eclipse/jgit/api/InitCommand;

    .line 269
    :cond_10
    iget-object v1, p0, Lorg/eclipse/jgit/api/CloneCommand;->directory:Ljava/io/File;

    if-eqz v1, :cond_17

    .line 270
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/api/InitCommand;->setDirectory(Ljava/io/File;)Lorg/eclipse/jgit/api/InitCommand;

    .line 272
    :cond_17
    iget-object v1, p0, Lorg/eclipse/jgit/api/CloneCommand;->gitDir:Ljava/io/File;

    if-eqz v1, :cond_1e

    .line 273
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/api/InitCommand;->setGitDir(Ljava/io/File;)Lorg/eclipse/jgit/api/InitCommand;

    .line 275
    :cond_1e
    invoke-virtual {v0}, Lorg/eclipse/jgit/api/InitCommand;->call()Lorg/eclipse/jgit/api/Git;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/api/Git;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v0

    return-object v0
.end method

.method private static isNonEmptyDirectory(Ljava/io/File;)Z
    .registers 3

    const/4 v0, 0x0

    if-eqz p0, :cond_14

    .line 239
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_14

    .line 240
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_14

    .line 241
    array-length p0, p0

    if-eqz p0, :cond_14

    const/4 p0, 0x1

    return p0

    :cond_14
    return v0
.end method

.method private parseCommit(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 471
    :try_start_1
    new-instance v1, Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-direct {v1, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_18

    .line 472
    :try_start_6
    invoke-interface {p2}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1
    :try_end_e
    .catchall {:try_start_6 .. :try_end_e} :catchall_12

    .line 473
    :try_start_e
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    return-object p1

    :catchall_12
    move-exception p1

    move-object v0, p1

    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v0
    :try_end_18
    .catchall {:try_start_e .. :try_end_18} :catchall_18

    :catchall_18
    move-exception p1

    if-eqz v0, :cond_21

    if-eq v0, p1, :cond_20

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_20
    move-object p1, v0

    :cond_21
    throw p1
.end method

.method private setFetchType()V
    .registers 2

    .line 225
    iget-boolean v0, p0, Lorg/eclipse/jgit/api/CloneCommand;->mirror:Z

    if-eqz v0, :cond_d

    .line 226
    sget-object v0, Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;->MIRROR:Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;

    iput-object v0, p0, Lorg/eclipse/jgit/api/CloneCommand;->fetchType:Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;

    const/4 v0, 0x1

    .line 227
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/api/CloneCommand;->setBare(Z)Lorg/eclipse/jgit/api/CloneCommand;

    goto :goto_29

    .line 228
    :cond_d
    iget-boolean v0, p0, Lorg/eclipse/jgit/api/CloneCommand;->cloneAllBranches:Z

    if-eqz v0, :cond_16

    .line 229
    sget-object v0, Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;->ALL_BRANCHES:Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;

    iput-object v0, p0, Lorg/eclipse/jgit/api/CloneCommand;->fetchType:Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;

    goto :goto_29

    .line 230
    :cond_16
    iget-object v0, p0, Lorg/eclipse/jgit/api/CloneCommand;->branchesToClone:Ljava/util/Collection;

    if-eqz v0, :cond_25

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_25

    .line 231
    sget-object v0, Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;->MULTIPLE_BRANCHES:Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;

    iput-object v0, p0, Lorg/eclipse/jgit/api/CloneCommand;->fetchType:Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;

    goto :goto_29

    .line 234
    :cond_25
    sget-object v0, Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;->ALL_BRANCHES:Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;

    iput-object v0, p0, Lorg/eclipse/jgit/api/CloneCommand;->fetchType:Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;

    :goto_29
    return-void
.end method

.method private static validateDirs(Ljava/io/File;Ljava/io/File;Z)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    if-eqz p0, :cond_89

    .line 743
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_25

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_25

    .line 744
    :cond_11
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 745
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->initFailedDirIsNoDirectory:Ljava/lang/String;

    new-array v0, v2, [Ljava/lang/Object;

    aput-object p0, v0, v1

    .line 744
    invoke-static {p2, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_25
    :goto_25
    if-eqz p1, :cond_48

    .line 747
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_48

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_34

    goto :goto_48

    .line 748
    :cond_34
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 749
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->initFailedGitDirIsNoDirectory:Ljava/lang/String;

    new-array v0, v2, [Ljava/lang/Object;

    aput-object p1, v0, v1

    .line 748
    invoke-static {p2, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_48
    :goto_48
    const/4 v0, 0x2

    if-eqz p2, :cond_6a

    if-eqz p1, :cond_89

    .line 753
    invoke-virtual {p1, p0}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_54

    goto :goto_89

    .line 754
    :cond_54
    new-instance p2, Ljava/lang/IllegalStateException;

    .line 755
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->initFailedBareRepoDifferentDirs:Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p1, v0, v1

    aput-object p0, v0, v2

    .line 754
    invoke-static {v3, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_6a
    if-eqz p1, :cond_89

    .line 758
    invoke-virtual {p1, p0}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_73

    goto :goto_89

    .line 759
    :cond_73
    new-instance p2, Ljava/lang/IllegalStateException;

    .line 760
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->initFailedNonBareRepoSameDirs:Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p1, v0, v1

    aput-object p0, v0, v2

    .line 759
    invoke-static {v3, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_89
    :goto_89
    return-void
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
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/CloneCommand;->call()Lorg/eclipse/jgit/api/Git;

    move-result-object v0

    return-object v0
.end method

.method public call()Lorg/eclipse/jgit/api/Git;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;,
            Lorg/eclipse/jgit/api/errors/InvalidRemoteException;,
            Lorg/eclipse/jgit/api/errors/TransportException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 165
    :try_start_2
    new-instance v2, Lorg/eclipse/jgit/transport/URIish;

    iget-object v3, p0, Lorg/eclipse/jgit/api/CloneCommand;->uri:Ljava/lang/String;

    invoke-direct {v2, v3}, Lorg/eclipse/jgit/transport/URIish;-><init>(Ljava/lang/String;)V

    .line 166
    invoke-virtual {p0, v2}, Lorg/eclipse/jgit/api/CloneCommand;->verifyDirectories(Lorg/eclipse/jgit/transport/URIish;)V
    :try_end_c
    .catch Ljava/net/URISyntaxException; {:try_start_2 .. :try_end_c} :catch_9a

    .line 171
    invoke-direct {p0}, Lorg/eclipse/jgit/api/CloneCommand;->setFetchType()V

    .line 173
    invoke-direct {p0}, Lorg/eclipse/jgit/api/CloneCommand;->init()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v3

    .line 175
    new-instance v4, Ljava/lang/Thread;

    new-instance v5, Lorg/eclipse/jgit/api/CloneCommand$$ExternalSyntheticLambda0;

    invoke-direct {v5, p0}, Lorg/eclipse/jgit/api/CloneCommand$$ExternalSyntheticLambda0;-><init>(Lorg/eclipse/jgit/api/CloneCommand;)V

    invoke-direct {v4, v5}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 177
    :try_start_1d
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/Runtime;->addShutdownHook(Ljava/lang/Thread;)V
    :try_end_24
    .catch Ljava/lang/IllegalStateException; {:try_start_1d .. :try_end_24} :catch_24

    .line 182
    :catch_24
    :try_start_24
    invoke-direct {p0, v3, v2}, Lorg/eclipse/jgit/api/CloneCommand;->fetch(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/URIish;)Lorg/eclipse/jgit/transport/FetchResult;

    move-result-object v0
    :try_end_28
    .catch Ljava/io/IOException; {:try_start_24 .. :try_end_28} :catch_7f
    .catch Ljava/net/URISyntaxException; {:try_start_24 .. :try_end_28} :catch_60
    .catch Lorg/eclipse/jgit/api/errors/GitAPIException; {:try_start_24 .. :try_end_28} :catch_56
    .catch Ljava/lang/RuntimeException; {:try_start_24 .. :try_end_28} :catch_54
    .catchall {:try_start_24 .. :try_end_28} :catchall_52

    .line 205
    :try_start_28
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/Runtime;->removeShutdownHook(Ljava/lang/Thread;)Z
    :try_end_2f
    .catch Ljava/lang/IllegalStateException; {:try_start_28 .. :try_end_2f} :catch_2f

    .line 210
    :catch_2f
    iget-boolean v2, p0, Lorg/eclipse/jgit/api/CloneCommand;->noCheckout:Z

    if-nez v2, :cond_4c

    .line 212
    :try_start_33
    invoke-direct {p0, v3, v0}, Lorg/eclipse/jgit/api/CloneCommand;->checkout(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/FetchResult;)V
    :try_end_36
    .catch Ljava/io/IOException; {:try_start_33 .. :try_end_36} :catch_3e
    .catch Lorg/eclipse/jgit/api/errors/GitAPIException; {:try_start_33 .. :try_end_36} :catch_39
    .catch Ljava/lang/RuntimeException; {:try_start_33 .. :try_end_36} :catch_37

    goto :goto_4c

    :catch_37
    move-exception v0

    goto :goto_3a

    :catch_39
    move-exception v0

    .line 217
    :goto_3a
    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/Repository;->close()V

    .line 218
    throw v0

    :catch_3e
    move-exception v0

    .line 214
    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/Repository;->close()V

    .line 215
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 221
    :cond_4c
    :goto_4c
    new-instance v0, Lorg/eclipse/jgit/api/Git;

    invoke-direct {v0, v3, v1}, Lorg/eclipse/jgit/api/Git;-><init>(Lorg/eclipse/jgit/lib/Repository;Z)V

    return-object v0

    :catchall_52
    move-exception v0

    goto :goto_92

    :catch_54
    move-exception v0

    goto :goto_57

    :catch_56
    move-exception v0

    :goto_57
    if-eqz v3, :cond_5c

    .line 199
    :try_start_59
    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/Repository;->close()V

    .line 201
    :cond_5c
    invoke-direct {p0}, Lorg/eclipse/jgit/api/CloneCommand;->cleanup()V

    .line 202
    throw v0

    :catch_60
    move-exception v2

    if-eqz v3, :cond_66

    .line 191
    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/Repository;->close()V

    .line 193
    :cond_66
    invoke-direct {p0}, Lorg/eclipse/jgit/api/CloneCommand;->cleanup()V

    .line 194
    new-instance v3, Lorg/eclipse/jgit/api/errors/InvalidRemoteException;

    .line 195
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v5

    iget-object v5, v5, Lorg/eclipse/jgit/internal/JGitText;->invalidRemote:Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Object;

    iget-object v6, p0, Lorg/eclipse/jgit/api/CloneCommand;->remote:Ljava/lang/String;

    aput-object v6, v1, v0

    invoke-static {v5, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 194
    invoke-direct {v3, v0, v2}, Lorg/eclipse/jgit/api/errors/InvalidRemoteException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3

    :catch_7f
    move-exception v0

    if-eqz v3, :cond_85

    .line 185
    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/Repository;->close()V

    .line 187
    :cond_85
    invoke-direct {p0}, Lorg/eclipse/jgit/api/CloneCommand;->cleanup()V

    .line 188
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
    :try_end_92
    .catchall {:try_start_59 .. :try_end_92} :catchall_52

    .line 205
    :goto_92
    :try_start_92
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/Runtime;->removeShutdownHook(Ljava/lang/Thread;)Z
    :try_end_99
    .catch Ljava/lang/IllegalStateException; {:try_start_92 .. :try_end_99} :catch_99

    .line 209
    :catch_99
    throw v0

    :catch_9a
    move-exception v2

    .line 168
    new-instance v3, Lorg/eclipse/jgit/api/errors/InvalidRemoteException;

    .line 169
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->invalidURL:Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Object;

    iget-object v5, p0, Lorg/eclipse/jgit/api/CloneCommand;->uri:Ljava/lang/String;

    aput-object v5, v1, v0

    invoke-static {v4, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 168
    invoke-direct {v3, v0, v2}, Lorg/eclipse/jgit/api/errors/InvalidRemoteException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3
.end method

.method getDirectory()Ljava/io/File;
    .registers 2
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 146
    iget-object v0, p0, Lorg/eclipse/jgit/api/CloneCommand;->directory:Ljava/io/File;

    return-object v0
.end method

.method synthetic lambda$0$org-eclipse-jgit-api-CloneCommand()V
    .registers 1

    .line 175
    invoke-direct {p0}, Lorg/eclipse/jgit/api/CloneCommand;->cleanup()V

    return-void
.end method

.method public setBare(Z)Lorg/eclipse/jgit/api/CloneCommand;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 544
    iget-object v0, p0, Lorg/eclipse/jgit/api/CloneCommand;->directory:Ljava/io/File;

    iget-object v1, p0, Lorg/eclipse/jgit/api/CloneCommand;->gitDir:Ljava/io/File;

    invoke-static {v0, v1, p1}, Lorg/eclipse/jgit/api/CloneCommand;->validateDirs(Ljava/io/File;Ljava/io/File;Z)V

    .line 545
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/CloneCommand;->bare:Z

    return-object p0
.end method

.method public setBranch(Ljava/lang/String;)Lorg/eclipse/jgit/api/CloneCommand;
    .registers 2

    if-nez p1, :cond_4

    const-string p1, "HEAD"

    .line 598
    :cond_4
    iput-object p1, p0, Lorg/eclipse/jgit/api/CloneCommand;->branch:Ljava/lang/String;

    return-object p0
.end method

.method public setBranchesToClone(Ljava/util/Collection;)Lorg/eclipse/jgit/api/CloneCommand;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/eclipse/jgit/api/CloneCommand;"
        }
    .end annotation

    .line 685
    iput-object p1, p0, Lorg/eclipse/jgit/api/CloneCommand;->branchesToClone:Ljava/util/Collection;

    return-object p0
.end method

.method public setCallback(Lorg/eclipse/jgit/api/CloneCommand$Callback;)Lorg/eclipse/jgit/api/CloneCommand;
    .registers 2

    .line 736
    iput-object p1, p0, Lorg/eclipse/jgit/api/CloneCommand;->callback:Lorg/eclipse/jgit/api/CloneCommand$Callback;

    return-object p0
.end method

.method public setCloneAllBranches(Z)Lorg/eclipse/jgit/api/CloneCommand;
    .registers 2

    .line 632
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/CloneCommand;->cloneAllBranches:Z

    return-object p0
.end method

.method public setCloneSubmodules(Z)Lorg/eclipse/jgit/api/CloneCommand;
    .registers 2

    .line 665
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/CloneCommand;->cloneSubmodules:Z

    return-object p0
.end method

.method public setDirectory(Ljava/io/File;)Lorg/eclipse/jgit/api/CloneCommand;
    .registers 4

    .line 506
    iget-object v0, p0, Lorg/eclipse/jgit/api/CloneCommand;->gitDir:Ljava/io/File;

    iget-boolean v1, p0, Lorg/eclipse/jgit/api/CloneCommand;->bare:Z

    invoke-static {p1, v0, v1}, Lorg/eclipse/jgit/api/CloneCommand;->validateDirs(Ljava/io/File;Ljava/io/File;Z)V

    .line 507
    iput-object p1, p0, Lorg/eclipse/jgit/api/CloneCommand;->directory:Ljava/io/File;

    return-object p0
.end method

.method public setFs(Lorg/eclipse/jgit/util/FS;)Lorg/eclipse/jgit/api/CloneCommand;
    .registers 2

    .line 559
    iput-object p1, p0, Lorg/eclipse/jgit/api/CloneCommand;->fs:Lorg/eclipse/jgit/util/FS;

    return-object p0
.end method

.method public setGitDir(Ljava/io/File;)Lorg/eclipse/jgit/api/CloneCommand;
    .registers 4

    .line 526
    iget-object v0, p0, Lorg/eclipse/jgit/api/CloneCommand;->directory:Ljava/io/File;

    iget-boolean v1, p0, Lorg/eclipse/jgit/api/CloneCommand;->bare:Z

    invoke-static {v0, p1, v1}, Lorg/eclipse/jgit/api/CloneCommand;->validateDirs(Ljava/io/File;Ljava/io/File;Z)V

    .line 527
    iput-object p1, p0, Lorg/eclipse/jgit/api/CloneCommand;->gitDir:Ljava/io/File;

    return-object p0
.end method

.method public setMirror(Z)Lorg/eclipse/jgit/api/CloneCommand;
    .registers 2

    .line 652
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/CloneCommand;->mirror:Z

    return-object p0
.end method

.method public setNoCheckout(Z)Lorg/eclipse/jgit/api/CloneCommand;
    .registers 2

    .line 723
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/CloneCommand;->noCheckout:Z

    return-object p0
.end method

.method public setNoTags()Lorg/eclipse/jgit/api/CloneCommand;
    .registers 2

    .line 710
    sget-object v0, Lorg/eclipse/jgit/transport/TagOpt;->NO_TAGS:Lorg/eclipse/jgit/transport/TagOpt;

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/api/CloneCommand;->setTagOption(Lorg/eclipse/jgit/transport/TagOpt;)Lorg/eclipse/jgit/api/CloneCommand;

    move-result-object v0

    return-object v0
.end method

.method public setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/api/CloneCommand;
    .registers 2

    if-nez p1, :cond_4

    .line 613
    sget-object p1, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    .line 615
    :cond_4
    iput-object p1, p0, Lorg/eclipse/jgit/api/CloneCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    return-object p0
.end method

.method public setRemote(Ljava/lang/String;)Lorg/eclipse/jgit/api/CloneCommand;
    .registers 2

    if-nez p1, :cond_4

    const-string p1, "origin"

    .line 578
    :cond_4
    iput-object p1, p0, Lorg/eclipse/jgit/api/CloneCommand;->remote:Ljava/lang/String;

    return-object p0
.end method

.method public setTagOption(Lorg/eclipse/jgit/transport/TagOpt;)Lorg/eclipse/jgit/api/CloneCommand;
    .registers 2

    .line 698
    iput-object p1, p0, Lorg/eclipse/jgit/api/CloneCommand;->tagOption:Lorg/eclipse/jgit/transport/TagOpt;

    return-object p0
.end method

.method public setURI(Ljava/lang/String;)Lorg/eclipse/jgit/api/CloneCommand;
    .registers 2

    .line 486
    iput-object p1, p0, Lorg/eclipse/jgit/api/CloneCommand;->uri:Ljava/lang/String;

    return-object p0
.end method

.method verifyDirectories(Lorg/eclipse/jgit/transport/URIish;)V
    .registers 6

    .line 247
    iget-object v0, p0, Lorg/eclipse/jgit/api/CloneCommand;->directory:Ljava/io/File;

    if-nez v0, :cond_2d

    iget-object v0, p0, Lorg/eclipse/jgit/api/CloneCommand;->gitDir:Ljava/io/File;

    if-nez v0, :cond_2d

    .line 248
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getHumanishName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p1, p0, Lorg/eclipse/jgit/api/CloneCommand;->bare:Z

    if-eqz p1, :cond_1e

    const-string p1, ".git"

    goto :goto_20

    :cond_1e
    const-string p1, ""

    :goto_20
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lorg/eclipse/jgit/api/CloneCommand;->directory:Ljava/io/File;

    .line 250
    :cond_2d
    iget-object p1, p0, Lorg/eclipse/jgit/api/CloneCommand;->directory:Ljava/io/File;

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_3b

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_3b

    move p1, v0

    goto :goto_3c

    :cond_3b
    move p1, v1

    :goto_3c
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/CloneCommand;->directoryExistsInitially:Z

    .line 251
    iget-object p1, p0, Lorg/eclipse/jgit/api/CloneCommand;->gitDir:Ljava/io/File;

    if-eqz p1, :cond_4a

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_4a

    move p1, v0

    goto :goto_4b

    :cond_4a
    move p1, v1

    :goto_4b
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/CloneCommand;->gitDirExistsInitially:Z

    .line 252
    iget-object p1, p0, Lorg/eclipse/jgit/api/CloneCommand;->directory:Ljava/io/File;

    iget-object v2, p0, Lorg/eclipse/jgit/api/CloneCommand;->gitDir:Ljava/io/File;

    iget-boolean v3, p0, Lorg/eclipse/jgit/api/CloneCommand;->bare:Z

    invoke-static {p1, v2, v3}, Lorg/eclipse/jgit/api/CloneCommand;->validateDirs(Ljava/io/File;Ljava/io/File;Z)V

    .line 253
    iget-object p1, p0, Lorg/eclipse/jgit/api/CloneCommand;->directory:Ljava/io/File;

    invoke-static {p1}, Lorg/eclipse/jgit/api/CloneCommand;->isNonEmptyDirectory(Ljava/io/File;)Z

    move-result p1

    if-nez p1, :cond_81

    .line 257
    iget-object p1, p0, Lorg/eclipse/jgit/api/CloneCommand;->gitDir:Ljava/io/File;

    invoke-static {p1}, Lorg/eclipse/jgit/api/CloneCommand;->isNonEmptyDirectory(Ljava/io/File;)Z

    move-result p1

    if-nez p1, :cond_67

    return-void

    .line 258
    :cond_67
    new-instance p1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 259
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->cloneNonEmptyDirectory:Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/Object;

    iget-object v3, p0, Lorg/eclipse/jgit/api/CloneCommand;->gitDir:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v1

    .line 258
    invoke-static {v2, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 254
    :cond_81
    new-instance p1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 255
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->cloneNonEmptyDirectory:Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/Object;

    iget-object v3, p0, Lorg/eclipse/jgit/api/CloneCommand;->directory:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v1

    .line 254
    invoke-static {v2, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class org.eclipse.jgit.api.CloneCommand.Callback (org.eclipse.jgit.api.CloneCommand$Callback)
.class public interface abstract Lorg/eclipse/jgit/api/CloneCommand$Callback;
.super Ljava/lang/Object;
.source "CloneCommand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/CloneCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Callback"
.end annotation


# virtual methods
.method public abstract checkingOut(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V
.end method

.method public abstract cloningSubmodule(Ljava/lang/String;)V
.end method

.method public abstract initializedSubmodules(Ljava/util/Collection;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation
.end method

###### Class org.eclipse.jgit.api.CloneCommand.FETCH_TYPE (org.eclipse.jgit.api.CloneCommand$FETCH_TYPE)
.class final enum Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;
.super Ljava/lang/Enum;
.source "CloneCommand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/CloneCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "FETCH_TYPE"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum ALL_BRANCHES:Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;

.field public static final enum MIRROR:Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;

.field public static final enum MULTIPLE_BRANCHES:Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 95
    new-instance v0, Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;

    const-string v1, "MULTIPLE_BRANCHES"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;->MULTIPLE_BRANCHES:Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;

    new-instance v1, Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;

    const-string v3, "ALL_BRANCHES"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;->ALL_BRANCHES:Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;

    new-instance v3, Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;

    const-string v5, "MIRROR"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;->MIRROR:Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;

    const/4 v5, 0x3

    new-array v5, v5, [Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    .line 94
    sput-object v5, Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;->ENUM$VALUES:[Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 94
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;->ENUM$VALUES:[Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/api/CloneCommand$FETCH_TYPE;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method

###### Class org.eclipse.jgit.api.CloneCommand$$ExternalSyntheticLambda0 (org.eclipse.jgit.api.CloneCommand$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/api/CloneCommand$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/api/CloneCommand;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/api/CloneCommand;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/api/CloneCommand$$ExternalSyntheticLambda0;->f$0:Lorg/eclipse/jgit/api/CloneCommand;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lorg/eclipse/jgit/api/CloneCommand$$ExternalSyntheticLambda0;->f$0:Lorg/eclipse/jgit/api/CloneCommand;

    invoke-virtual {v0}, Lorg/eclipse/jgit/api/CloneCommand;->lambda$0$org-eclipse-jgit-api-CloneCommand()V

    return-void
.end method
