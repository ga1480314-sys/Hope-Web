###### Class org.eclipse.jgit.api.CheckoutCommand (org.eclipse.jgit.api.CheckoutCommand)
.class public Lorg/eclipse/jgit/api/CheckoutCommand;
.super Lorg/eclipse/jgit/api/GitCommand;
.source "CheckoutCommand.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/api/CheckoutCommand$Stage;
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
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result:[I


# instance fields
.field private actuallyModifiedPaths:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private checkoutAllPaths:Z

.field private checkoutStage:Lorg/eclipse/jgit/api/CheckoutCommand$Stage;

.field private createBranch:Z

.field private forceRefUpdate:Z

.field private forced:Z

.field private monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

.field private name:Ljava/lang/String;

.field private orphan:Z

.field private paths:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private startCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

.field private startPoint:Ljava/lang/String;

.field private status:Lorg/eclipse/jgit/api/CheckoutResult;

.field private upstreamMode:Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result()[I
    .registers 3

    .line 102
    sget-object v0, Lorg/eclipse/jgit/api/CheckoutCommand;->$SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->values()[Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->FAST_FORWARD:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->FORCED:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->IO_FAILURE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/16 v2, 0x9

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->LOCK_FAILURE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_31
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_31} :catch_31

    :catch_31
    :try_start_31
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->NEW:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_3a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_31 .. :try_end_3a} :catch_3a

    :catch_3a
    :try_start_3a
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->NOT_ATTEMPTED:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_43
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3a .. :try_end_43} :catch_43

    :catch_43
    :try_start_43
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->NO_CHANGE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_4c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_43 .. :try_end_4c} :catch_4c

    :catch_4c
    :try_start_4c
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->REJECTED:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x7

    aput v2, v0, v1
    :try_end_55
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4c .. :try_end_55} :catch_55

    :catch_55
    :try_start_55
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->REJECTED_CURRENT_BRANCH:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/16 v2, 0x8

    aput v2, v0, v1
    :try_end_5f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_55 .. :try_end_5f} :catch_5f

    :catch_5f
    :try_start_5f
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->REJECTED_MISSING_OBJECT:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/16 v2, 0xb

    aput v2, v0, v1
    :try_end_69
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5f .. :try_end_69} :catch_69

    :catch_69
    :try_start_69
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->REJECTED_OTHER_REASON:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/16 v2, 0xc

    aput v2, v0, v1
    :try_end_73
    .catch Ljava/lang/NoSuchFieldError; {:try_start_69 .. :try_end_73} :catch_73

    :catch_73
    :try_start_73
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->RENAMED:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/16 v2, 0xa

    aput v2, v0, v1
    :try_end_7d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_73 .. :try_end_7d} :catch_7d

    :catch_7d
    sput-object v0, Lorg/eclipse/jgit/api/CheckoutCommand;->$SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result:[I

    return-object v0
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 165
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/GitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    const/4 p1, 0x0

    .line 132
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->forceRefUpdate:Z

    .line 134
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->forced:Z

    .line 136
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->createBranch:Z

    .line 138
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->orphan:Z

    const/4 p1, 0x0

    .line 142
    iput-object p1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->startPoint:Ljava/lang/String;

    .line 146
    iput-object p1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->checkoutStage:Lorg/eclipse/jgit/api/CheckoutCommand$Stage;

    .line 156
    sget-object p1, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    iput-object p1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    .line 166
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->paths:Ljava/util/List;

    return-void
.end method

.method static synthetic access$2(Lorg/eclipse/jgit/api/CheckoutCommand;)Lorg/eclipse/jgit/api/CheckoutCommand$Stage;
    .registers 1

    .line 146
    iget-object p0, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->checkoutStage:Lorg/eclipse/jgit/api/CheckoutCommand$Stage;

    return-object p0
.end method

.method static synthetic access$3(Lorg/eclipse/jgit/api/CheckoutCommand;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;)V
    .registers 4

    .line 522
    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/api/CheckoutCommand;->checkoutPath(Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;)V

    return-void
.end method

.method static synthetic access$4(Lorg/eclipse/jgit/api/CheckoutCommand;)Ljava/util/Set;
    .registers 1

    .line 154
    iget-object p0, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->actuallyModifiedPaths:Ljava/util/Set;

    return-object p0
.end method

.method private checkOptions()V
    .registers 3

    .line 786
    iget-object v0, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->checkoutStage:Lorg/eclipse/jgit/api/CheckoutCommand$Stage;

    if-eqz v0, :cond_17

    invoke-direct {p0}, Lorg/eclipse/jgit/api/CheckoutCommand;->isCheckoutIndex()Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_17

    .line 787
    :cond_b
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 788
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->cannotCheckoutOursSwitchBranch:Ljava/lang/String;

    .line 787
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_17
    :goto_17
    return-void
.end method

.method private checkoutPath(Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;)V
    .registers 7

    const/4 v0, 0x1

    .line 525
    :try_start_1
    iget-object v1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-static {v1, p1, p2, v0, p3}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->checkoutEntry(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/lib/ObjectReader;ZLorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;)V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_6} :catch_7

    return-void

    :catch_7
    move-exception p2

    .line 528
    new-instance p3, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 529
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->checkoutConflictWithFile:Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 530
    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getPathString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v2

    .line 528
    invoke-static {v1, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, p1, p2}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p3
.end method

.method private checkoutPathsFromCommit(Lorg/eclipse/jgit/treewalk/TreeWalk;Lorg/eclipse/jgit/dircache/DirCache;Lorg/eclipse/jgit/revwalk/RevCommit;)V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 492
    invoke-virtual {p3}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object p3

    invoke-virtual {p1, p3}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/lib/AnyObjectId;)I

    .line 493
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object p3

    .line 494
    invoke-virtual {p2}, Lorg/eclipse/jgit/dircache/DirCache;->editor()Lorg/eclipse/jgit/dircache/DirCacheEditor;

    move-result-object p2

    .line 495
    :goto_f
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->next()Z

    move-result v0

    if-nez v0, :cond_19

    .line 519
    invoke-virtual {p2}, Lorg/eclipse/jgit/dircache/DirCacheEditor;->commit()Z

    return-void

    :cond_19
    const/4 v0, 0x0

    .line 496
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getObjectId(I)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    .line 497
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getFileMode(I)Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v4

    .line 499
    sget-object v0, Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;->CHECKOUT_OP:Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getEolStreamType(Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;)Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    move-result-object v6

    const-string v0, "smudge"

    .line 501
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getFilterCommand(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 502
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getPathString()Ljava/lang/String;

    move-result-object v8

    .line 503
    new-instance v9, Lorg/eclipse/jgit/api/CheckoutCommand$2;

    move-object v0, v9

    move-object v1, p0

    move-object v2, v8

    move-object v5, p3

    invoke-direct/range {v0 .. v8}, Lorg/eclipse/jgit/api/CheckoutCommand$2;-><init>(Lorg/eclipse/jgit/api/CheckoutCommand;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p2, v9}, Lorg/eclipse/jgit/dircache/DirCacheEditor;->add(Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;)V

    goto :goto_f
.end method

.method private checkoutPathsFromIndex(Lorg/eclipse/jgit/treewalk/TreeWalk;Lorg/eclipse/jgit/dircache/DirCache;)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 444
    new-instance v0, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    invoke-direct {v0, p2}, Lorg/eclipse/jgit/dircache/DirCacheIterator;-><init>(Lorg/eclipse/jgit/dircache/DirCache;)V

    .line 445
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    .line 449
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v0

    .line 450
    invoke-virtual {p2}, Lorg/eclipse/jgit/dircache/DirCache;->editor()Lorg/eclipse/jgit/dircache/DirCacheEditor;

    move-result-object p2

    const/4 v1, 0x0

    .line 451
    :goto_11
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->next()Z

    move-result v2

    if-nez v2, :cond_1b

    .line 487
    invoke-virtual {p2}, Lorg/eclipse/jgit/dircache/DirCacheEditor;->commit()Z

    return-void

    .line 452
    :cond_1b
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getPathString()Ljava/lang/String;

    move-result-object v8

    .line 454
    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_26

    goto :goto_11

    .line 458
    :cond_26
    sget-object v1, Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;->CHECKOUT_OP:Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;

    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getEolStreamType(Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;)Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    move-result-object v5

    const-string v1, "smudge"

    .line 460
    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getFilterCommand(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 461
    new-instance v9, Lorg/eclipse/jgit/api/CheckoutCommand$1;

    move-object v1, v9

    move-object v2, p0

    move-object v3, v8

    move-object v4, v0

    move-object v7, v8

    invoke-direct/range {v1 .. v7}, Lorg/eclipse/jgit/api/CheckoutCommand$1;-><init>(Lorg/eclipse/jgit/api/CheckoutCommand;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p2, v9}, Lorg/eclipse/jgit/dircache/DirCacheEditor;->add(Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;)V

    move-object v1, v8

    goto :goto_11
.end method

.method private getBranchName()Ljava/lang/String;
    .registers 3

    .line 569
    iget-object v0, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->name:Ljava/lang/String;

    const-string v1, "refs/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 570
    iget-object v0, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->name:Ljava/lang/String;

    return-object v0

    .line 572
    :cond_d
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "refs/heads/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getShortBranchName(Lorg/eclipse/jgit/lib/Ref;)Ljava/lang/String;
    .registers 3

    .line 315
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 316
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getTarget()Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/eclipse/jgit/lib/Repository;->shortenRefName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 320
    :cond_13
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    .line 322
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 324
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectId;->getName()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private getStartPointObjectId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/AmbiguousObjectException;,
            Lorg/eclipse/jgit/api/errors/RefNotFoundException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 540
    iget-object v0, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->startCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz v0, :cond_9

    .line 541
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->getId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    return-object v0

    .line 543
    :cond_9
    iget-object v0, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->startPoint:Ljava/lang/String;

    if-eqz v0, :cond_e

    goto :goto_10

    :cond_e
    const-string v0, "HEAD"

    .line 545
    :goto_10
    iget-object v1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/lib/Repository;->resolve(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    if-eqz v1, :cond_19

    return-object v1

    .line 547
    :cond_19
    new-instance v1, Lorg/eclipse/jgit/api/errors/RefNotFoundException;

    .line 548
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->refNotResolved:Ljava/lang/String;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    .line 547
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lorg/eclipse/jgit/api/errors/RefNotFoundException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private isCheckoutIndex()Z
    .registers 2

    .line 535
    iget-object v0, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->startCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    if-nez v0, :cond_a

    iget-object v0, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->startPoint:Ljava/lang/String;

    if-nez v0, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method private processOptions()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/InvalidRefNameException;,
            Lorg/eclipse/jgit/api/errors/RefAlreadyExistsException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 554
    iget-boolean v0, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->checkoutAllPaths:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_e

    iget-object v0, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->paths:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_12

    :cond_e
    iget-boolean v0, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->orphan:Z

    if-eqz v0, :cond_47

    .line 555
    :cond_12
    iget-object v0, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->name:Ljava/lang/String;

    if-eqz v0, :cond_2d

    .line 556
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "refs/heads/"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->name:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/lib/Repository;->isValidRefName(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_47

    .line 557
    :cond_2d
    new-instance v0, Lorg/eclipse/jgit/api/errors/InvalidRefNameException;

    .line 558
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->branchNameInvalid:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v4, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->name:Ljava/lang/String;

    if-nez v4, :cond_3d

    const-string v4, "<null>"

    :cond_3d
    aput-object v4, v2, v1

    .line 557
    invoke-static {v3, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/InvalidRefNameException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 560
    :cond_47
    iget-boolean v0, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->orphan:Z

    if-eqz v0, :cond_6e

    .line 561
    iget-object v0, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {p0}, Lorg/eclipse/jgit/api/CheckoutCommand;->getBranchName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lorg/eclipse/jgit/lib/Repository;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    if-nez v0, :cond_58

    goto :goto_6e

    .line 563
    :cond_58
    new-instance v0, Lorg/eclipse/jgit/api/errors/RefAlreadyExistsException;

    .line 564
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->refAlreadyExists:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v4, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->name:Ljava/lang/String;

    aput-object v4, v2, v1

    .line 563
    invoke-static {v3, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/RefAlreadyExistsException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_6e
    :goto_6e
    return-void
.end method


# virtual methods
.method public addPath(Ljava/lang/String;)Lorg/eclipse/jgit/api/CheckoutCommand;
    .registers 3

    .line 355
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/CheckoutCommand;->checkCallable()V

    .line 356
    iget-object v0, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->paths:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public addPaths(Ljava/util/List;)Lorg/eclipse/jgit/api/CheckoutCommand;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/eclipse/jgit/api/CheckoutCommand;"
        }
    .end annotation

    .line 375
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/CheckoutCommand;->checkCallable()V

    .line 376
    iget-object v0, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->paths:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-object p0
.end method

.method public bridge synthetic call()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/CheckoutCommand;->call()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    return-object v0
.end method

.method public call()Lorg/eclipse/jgit/lib/Ref;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;,
            Lorg/eclipse/jgit/api/errors/RefAlreadyExistsException;,
            Lorg/eclipse/jgit/api/errors/RefNotFoundException;,
            Lorg/eclipse/jgit/api/errors/InvalidRefNameException;,
            Lorg/eclipse/jgit/api/errors/CheckoutConflictException;
        }
    .end annotation

    const-string v0, "HEAD"

    .line 174
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/CheckoutCommand;->checkCallable()V

    .line 176
    :try_start_5
    invoke-direct {p0}, Lorg/eclipse/jgit/api/CheckoutCommand;->processOptions()V

    .line 177
    iget-boolean v1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->checkoutAllPaths:Z

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-nez v1, :cond_25f

    iget-object v1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->paths:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_18

    goto/16 :goto_25f

    .line 184
    :cond_18
    iget-boolean v1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->createBranch:Z
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_1a} :catch_27b
    .catchall {:try_start_5 .. :try_end_1a} :catchall_279

    if-eqz v1, :cond_57

    .line 185
    :try_start_1c
    new-instance v1, Lorg/eclipse/jgit/api/Git;

    iget-object v4, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v1, v4}, Lorg/eclipse/jgit/api/Git;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_23
    .catchall {:try_start_1c .. :try_end_23} :catchall_4d

    .line 186
    :try_start_23
    invoke-virtual {v1}, Lorg/eclipse/jgit/api/Git;->branchCreate()Lorg/eclipse/jgit/api/CreateBranchCommand;

    move-result-object v4

    .line 187
    iget-object v5, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->name:Ljava/lang/String;

    invoke-virtual {v4, v5}, Lorg/eclipse/jgit/api/CreateBranchCommand;->setName(Ljava/lang/String;)Lorg/eclipse/jgit/api/CreateBranchCommand;

    .line 188
    iget-object v5, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->startCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz v5, :cond_34

    .line 189
    invoke-virtual {v4, v5}, Lorg/eclipse/jgit/api/CreateBranchCommand;->setStartPoint(Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/api/CreateBranchCommand;

    goto :goto_39

    .line 191
    :cond_34
    iget-object v5, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->startPoint:Ljava/lang/String;

    invoke-virtual {v4, v5}, Lorg/eclipse/jgit/api/CreateBranchCommand;->setStartPoint(Ljava/lang/String;)Lorg/eclipse/jgit/api/CreateBranchCommand;

    .line 192
    :goto_39
    iget-object v5, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->upstreamMode:Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;

    if-eqz v5, :cond_40

    .line 193
    invoke-virtual {v4, v5}, Lorg/eclipse/jgit/api/CreateBranchCommand;->setUpstreamMode(Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;)Lorg/eclipse/jgit/api/CreateBranchCommand;

    .line 194
    :cond_40
    invoke-virtual {v4}, Lorg/eclipse/jgit/api/CreateBranchCommand;->call()Lorg/eclipse/jgit/lib/Ref;
    :try_end_43
    .catchall {:try_start_23 .. :try_end_43} :catchall_47

    .line 195
    :try_start_43
    invoke-virtual {v1}, Lorg/eclipse/jgit/api/Git;->close()V

    goto :goto_57

    :catchall_47
    move-exception v0

    move-object v2, v0

    invoke-virtual {v1}, Lorg/eclipse/jgit/api/Git;->close()V

    throw v2
    :try_end_4d
    .catchall {:try_start_43 .. :try_end_4d} :catchall_4d

    :catchall_4d
    move-exception v0

    if-eqz v2, :cond_56

    if-eq v2, v0, :cond_55

    :try_start_52
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_55
    move-object v0, v2

    :cond_56
    throw v0

    .line 198
    :cond_57
    :goto_57
    iget-object v1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/lib/Repository;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v1

    if-eqz v1, :cond_253

    .line 205
    invoke-direct {p0, v1}, Lorg/eclipse/jgit/api/CheckoutCommand;->getShortBranchName(Lorg/eclipse/jgit/lib/Ref;)Ljava/lang/String;

    move-result-object v4

    .line 206
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "checkout: moving from "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 208
    iget-boolean v5, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->orphan:Z

    const/4 v6, 0x1

    if-eqz v5, :cond_cb

    .line 209
    iget-object v5, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->startPoint:Ljava/lang/String;

    if-nez v5, :cond_c6

    iget-object v5, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->startCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    if-nez v5, :cond_c6

    .line 210
    iget-object v1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/lib/Repository;->updateRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefUpdate;

    move-result-object v1

    .line 211
    invoke-direct {p0}, Lorg/eclipse/jgit/api/CheckoutCommand;->getBranchName()Ljava/lang/String;

    move-result-object v2

    .line 210
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/lib/RefUpdate;->link(Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object v1

    .line 212
    sget-object v2, Lorg/eclipse/jgit/lib/RefUpdate$Result;->NEW:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    sget-object v4, Lorg/eclipse/jgit/lib/RefUpdate$Result;->FORCED:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-static {v2, v4}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_ae

    .line 216
    sget-object v1, Lorg/eclipse/jgit/api/CheckoutResult;->NOT_TRIED_RESULT:Lorg/eclipse/jgit/api/CheckoutResult;

    iput-object v1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->status:Lorg/eclipse/jgit/api/CheckoutResult;

    .line 217
    iget-object v1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/lib/Repository;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0
    :try_end_a5
    .catch Ljava/io/IOException; {:try_start_52 .. :try_end_a5} :catch_27b
    .catchall {:try_start_52 .. :try_end_a5} :catchall_279

    .line 309
    iget-object v1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->status:Lorg/eclipse/jgit/api/CheckoutResult;

    if-nez v1, :cond_ad

    .line 310
    sget-object v1, Lorg/eclipse/jgit/api/CheckoutResult;->ERROR_RESULT:Lorg/eclipse/jgit/api/CheckoutResult;

    iput-object v1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->status:Lorg/eclipse/jgit/api/CheckoutResult;

    :cond_ad
    return-object v0

    .line 213
    :cond_ae
    :try_start_ae
    new-instance v0, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 214
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->checkoutUnexpectedResult:Ljava/lang/String;

    new-array v4, v6, [Ljava/lang/Object;

    .line 215
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->name()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v4, v3

    .line 213
    invoke-static {v2, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 219
    :cond_c6
    invoke-direct {p0}, Lorg/eclipse/jgit/api/CheckoutCommand;->getStartPointObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    goto :goto_d5

    .line 221
    :cond_cb
    iget-object v5, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    iget-object v7, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->name:Ljava/lang/String;

    invoke-virtual {v5, v7}, Lorg/eclipse/jgit/lib/Repository;->resolve(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5
    :try_end_d3
    .catch Ljava/io/IOException; {:try_start_ae .. :try_end_d3} :catch_27b
    .catchall {:try_start_ae .. :try_end_d3} :catchall_279

    if-eqz v5, :cond_23d

    .line 229
    :goto_d5
    :try_start_d5
    new-instance v7, Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v8, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v7, v8}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_dc
    .catchall {:try_start_d5 .. :try_end_dc} :catchall_233

    .line 230
    :try_start_dc
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    if-nez v1, :cond_e4

    move-object v1, v2

    goto :goto_e8

    .line 232
    :cond_e4
    invoke-virtual {v7, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v1

    .line 233
    :goto_e8
    invoke-virtual {v7, v5}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v5
    :try_end_ec
    .catchall {:try_start_dc .. :try_end_ec} :catchall_22d

    .line 234
    :try_start_ec
    invoke-virtual {v7}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_ef
    .catchall {:try_start_ec .. :try_end_ef} :catchall_233

    if-nez v1, :cond_f3

    move-object v1, v2

    goto :goto_f7

    .line 235
    :cond_f3
    :try_start_f3
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v1

    .line 237
    :goto_f7
    iget-object v7, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v7}, Lorg/eclipse/jgit/lib/Repository;->lockDirCache()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v7
    :try_end_fd
    .catch Ljava/io/IOException; {:try_start_f3 .. :try_end_fd} :catch_27b
    .catchall {:try_start_f3 .. :try_end_fd} :catchall_279

    .line 239
    :try_start_fd
    new-instance v8, Lorg/eclipse/jgit/dircache/DirCacheCheckout;

    iget-object v9, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    .line 240
    invoke-virtual {v5}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v10

    .line 239
    invoke-direct {v8, v9, v1, v7, v10}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/dircache/DirCache;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 241
    invoke-virtual {v8, v6}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->setFailOnConflict(Z)V

    .line 242
    iget-boolean v1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->forced:Z

    invoke-virtual {v8, v1}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->setForce(Z)V

    .line 243
    iget-boolean v1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->forced:Z

    if-eqz v1, :cond_117

    .line 244
    invoke-virtual {v8, v3}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->setFailOnConflict(Z)V

    .line 246
    :cond_117
    iget-object v1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-virtual {v8, v1}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    :try_end_11c
    .catchall {:try_start_fd .. :try_end_11c} :catchall_228

    .line 248
    :try_start_11c
    invoke-virtual {v8}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->checkout()Z
    :try_end_11f
    .catch Lorg/eclipse/jgit/errors/CheckoutConflictException; {:try_start_11c .. :try_end_11f} :catch_210
    .catchall {:try_start_11c .. :try_end_11f} :catchall_228

    .line 255
    :try_start_11f
    invoke-virtual {v7}, Lorg/eclipse/jgit/dircache/DirCache;->unlock()V

    .line 257
    iget-object v1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    iget-object v7, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->name:Ljava/lang/String;

    invoke-virtual {v1, v7}, Lorg/eclipse/jgit/lib/Repository;->findRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v1

    if-eqz v1, :cond_139

    .line 258
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v9, "refs/heads/"

    invoke-virtual {v7, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_139

    goto :goto_13a

    :cond_139
    move-object v2, v1

    .line 260
    :goto_13a
    iget-object v1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->name:Ljava/lang/String;

    invoke-static {v1}, Lorg/eclipse/jgit/lib/Repository;->shortenRefName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 261
    iget-object v7, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    if-nez v2, :cond_146

    move v9, v6

    goto :goto_147

    :cond_146
    move v9, v3

    :goto_147
    invoke-virtual {v7, v0, v9}, Lorg/eclipse/jgit/lib/Repository;->updateRef(Ljava/lang/String;Z)Lorg/eclipse/jgit/lib/RefUpdate;

    move-result-object v7

    .line 262
    iget-boolean v9, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->forceRefUpdate:Z

    invoke-virtual {v7, v9}, Lorg/eclipse/jgit/lib/RefUpdate;->setForceUpdate(Z)V

    .line 263
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v9, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, " to "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1, v3}, Lorg/eclipse/jgit/lib/RefUpdate;->setRefLogMessage(Ljava/lang/String;Z)V

    if-eqz v2, :cond_175

    .line 266
    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Lorg/eclipse/jgit/lib/RefUpdate;->link(Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object v0

    goto :goto_190

    .line 267
    :cond_175
    iget-boolean v1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->orphan:Z

    if-eqz v1, :cond_189

    .line 268
    invoke-direct {p0}, Lorg/eclipse/jgit/api/CheckoutCommand;->getBranchName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Lorg/eclipse/jgit/lib/RefUpdate;->link(Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object v1

    .line 269
    iget-object v2, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/lib/Repository;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v2

    move-object v0, v1

    goto :goto_190

    .line 271
    :cond_189
    invoke-virtual {v7, v5}, Lorg/eclipse/jgit/lib/RefUpdate;->setNewObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 272
    invoke-virtual {v7}, Lorg/eclipse/jgit/lib/RefUpdate;->forceUpdate()Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object v0

    .line 275
    :goto_190
    invoke-virtual {p0, v3}, Lorg/eclipse/jgit/api/CheckoutCommand;->setCallable(Z)V

    .line 278
    invoke-static {}, Lorg/eclipse/jgit/api/CheckoutCommand;->$SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result()[I

    move-result-object v1

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v4

    aget v1, v1, v4

    const/4 v4, 0x3

    if-eq v1, v4, :cond_1ab

    const/4 v4, 0x4

    if-eq v1, v4, :cond_1ab

    const/4 v4, 0x5

    if-eq v1, v4, :cond_1ab

    const/4 v4, 0x6

    if-eq v1, v4, :cond_1ab

    move v1, v3

    goto :goto_1ac

    :cond_1ab
    move v1, v6

    :goto_1ac
    if-eqz v1, :cond_1f8

    .line 296
    invoke-virtual {v8}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->getToBeDeleted()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1d7

    .line 297
    new-instance v0, Lorg/eclipse/jgit/api/CheckoutResult;

    sget-object v1, Lorg/eclipse/jgit/api/CheckoutResult$Status;->NONDELETED:Lorg/eclipse/jgit/api/CheckoutResult$Status;

    .line 298
    invoke-virtual {v8}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->getToBeDeleted()Ljava/util/List;

    move-result-object v3

    .line 299
    new-instance v4, Ljava/util/ArrayList;

    invoke-virtual {v8}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->getUpdated()Ljava/util/Map;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 300
    invoke-virtual {v8}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->getRemoved()Ljava/util/List;

    move-result-object v5

    invoke-direct {v0, v1, v3, v4, v5}, Lorg/eclipse/jgit/api/CheckoutResult;-><init>(Lorg/eclipse/jgit/api/CheckoutResult$Status;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    .line 297
    iput-object v0, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->status:Lorg/eclipse/jgit/api/CheckoutResult;

    goto :goto_1ef

    .line 302
    :cond_1d7
    new-instance v0, Lorg/eclipse/jgit/api/CheckoutResult;

    new-instance v1, Ljava/util/ArrayList;

    .line 303
    invoke-virtual {v8}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->getUpdated()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v8}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->getRemoved()Ljava/util/List;

    move-result-object v3

    invoke-direct {v0, v1, v3}, Lorg/eclipse/jgit/api/CheckoutResult;-><init>(Ljava/util/List;Ljava/util/List;)V

    .line 302
    iput-object v0, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->status:Lorg/eclipse/jgit/api/CheckoutResult;
    :try_end_1ef
    .catch Ljava/io/IOException; {:try_start_11f .. :try_end_1ef} :catch_27b
    .catchall {:try_start_11f .. :try_end_1ef} :catchall_279

    .line 309
    :goto_1ef
    iget-object v0, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->status:Lorg/eclipse/jgit/api/CheckoutResult;

    if-nez v0, :cond_1f7

    .line 310
    sget-object v0, Lorg/eclipse/jgit/api/CheckoutResult;->ERROR_RESULT:Lorg/eclipse/jgit/api/CheckoutResult;

    iput-object v0, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->status:Lorg/eclipse/jgit/api/CheckoutResult;

    :cond_1f7
    return-object v2

    .line 292
    :cond_1f8
    :try_start_1f8
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 293
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->checkoutUnexpectedResult:Ljava/lang/String;

    new-array v4, v6, [Ljava/lang/Object;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->name()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v4, v3

    .line 292
    invoke-static {v2, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_210
    .catch Ljava/io/IOException; {:try_start_1f8 .. :try_end_210} :catch_27b
    .catchall {:try_start_1f8 .. :try_end_210} :catchall_279

    :catch_210
    move-exception v0

    .line 250
    :try_start_211
    new-instance v1, Lorg/eclipse/jgit/api/CheckoutResult;

    sget-object v2, Lorg/eclipse/jgit/api/CheckoutResult$Status;->CONFLICTS:Lorg/eclipse/jgit/api/CheckoutResult$Status;

    .line 251
    invoke-virtual {v8}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->getConflicts()Ljava/util/List;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lorg/eclipse/jgit/api/CheckoutResult;-><init>(Lorg/eclipse/jgit/api/CheckoutResult$Status;Ljava/util/List;)V

    .line 250
    iput-object v1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->status:Lorg/eclipse/jgit/api/CheckoutResult;

    .line 252
    new-instance v1, Lorg/eclipse/jgit/api/errors/CheckoutConflictException;

    invoke-virtual {v8}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->getConflicts()Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/CheckoutConflictException;-><init>(Ljava/util/List;Lorg/eclipse/jgit/errors/CheckoutConflictException;)V

    throw v1
    :try_end_228
    .catchall {:try_start_211 .. :try_end_228} :catchall_228

    :catchall_228
    move-exception v0

    .line 255
    :try_start_229
    invoke-virtual {v7}, Lorg/eclipse/jgit/dircache/DirCache;->unlock()V

    .line 256
    throw v0
    :try_end_22d
    .catch Ljava/io/IOException; {:try_start_229 .. :try_end_22d} :catch_27b
    .catchall {:try_start_229 .. :try_end_22d} :catchall_279

    :catchall_22d
    move-exception v0

    move-object v2, v0

    .line 234
    :try_start_22f
    invoke-virtual {v7}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v2
    :try_end_233
    .catchall {:try_start_22f .. :try_end_233} :catchall_233

    :catchall_233
    move-exception v0

    if-eqz v2, :cond_23c

    if-eq v2, v0, :cond_23b

    :try_start_238
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_23b
    move-object v0, v2

    :cond_23c
    throw v0

    .line 223
    :cond_23d
    new-instance v0, Lorg/eclipse/jgit/api/errors/RefNotFoundException;

    .line 224
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->refNotResolved:Ljava/lang/String;

    new-array v2, v6, [Ljava/lang/Object;

    iget-object v4, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->name:Ljava/lang/String;

    aput-object v4, v2, v3

    .line 223
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/RefNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 202
    :cond_253
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    .line 203
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->cannotCheckoutFromUnbornBranch:Ljava/lang/String;

    .line 202
    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 178
    :cond_25f
    :goto_25f
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/CheckoutCommand;->checkoutPaths()Lorg/eclipse/jgit/api/CheckoutCommand;

    .line 179
    new-instance v0, Lorg/eclipse/jgit/api/CheckoutResult;

    sget-object v1, Lorg/eclipse/jgit/api/CheckoutResult$Status;->OK:Lorg/eclipse/jgit/api/CheckoutResult$Status;

    iget-object v4, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->paths:Ljava/util/List;

    invoke-direct {v0, v1, v4}, Lorg/eclipse/jgit/api/CheckoutResult;-><init>(Lorg/eclipse/jgit/api/CheckoutResult$Status;Ljava/util/List;)V

    iput-object v0, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->status:Lorg/eclipse/jgit/api/CheckoutResult;

    .line 180
    invoke-virtual {p0, v3}, Lorg/eclipse/jgit/api/CheckoutCommand;->setCallable(Z)V
    :try_end_270
    .catch Ljava/io/IOException; {:try_start_238 .. :try_end_270} :catch_27b
    .catchall {:try_start_238 .. :try_end_270} :catchall_279

    .line 309
    iget-object v0, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->status:Lorg/eclipse/jgit/api/CheckoutResult;

    if-nez v0, :cond_278

    .line 310
    sget-object v0, Lorg/eclipse/jgit/api/CheckoutResult;->ERROR_RESULT:Lorg/eclipse/jgit/api/CheckoutResult;

    iput-object v0, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->status:Lorg/eclipse/jgit/api/CheckoutResult;

    :cond_278
    return-object v2

    :catchall_279
    move-exception v0

    goto :goto_286

    :catch_27b
    move-exception v0

    .line 307
    :try_start_27c
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
    :try_end_286
    .catchall {:try_start_27c .. :try_end_286} :catchall_279

    .line 309
    :goto_286
    iget-object v1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->status:Lorg/eclipse/jgit/api/CheckoutResult;

    if-nez v1, :cond_28e

    .line 310
    sget-object v1, Lorg/eclipse/jgit/api/CheckoutResult;->ERROR_RESULT:Lorg/eclipse/jgit/api/CheckoutResult;

    iput-object v1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->status:Lorg/eclipse/jgit/api/CheckoutResult;

    .line 311
    :cond_28e
    throw v0
.end method

.method protected checkoutPaths()Lorg/eclipse/jgit/api/CheckoutCommand;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/api/errors/RefNotFoundException;
        }
    .end annotation

    .line 413
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->actuallyModifiedPaths:Ljava/util/Set;

    .line 414
    iget-object v0, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->lockDirCache()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v0

    const/4 v1, 0x0

    .line 415
    :try_start_e
    new-instance v2, Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v3, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v2, v3}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_15
    .catchall {:try_start_e .. :try_end_15} :catchall_95

    .line 416
    :try_start_15
    new-instance v3, Lorg/eclipse/jgit/treewalk/TreeWalk;

    iget-object v4, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    .line 417
    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v5

    .line 416
    invoke-direct {v3, v4, v5}, Lorg/eclipse/jgit/treewalk/TreeWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/ObjectReader;)V
    :try_end_20
    .catchall {:try_start_15 .. :try_end_20} :catchall_81

    const/4 v4, 0x1

    .line 418
    :try_start_21
    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setRecursive(Z)V

    .line 419
    iget-boolean v4, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->checkoutAllPaths:Z

    if-nez v4, :cond_31

    .line 420
    iget-object v4, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->paths:Ljava/util/List;

    invoke-static {v4}, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup;->createFromStrings(Ljava/util/Collection;)Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V

    .line 421
    :cond_31
    invoke-direct {p0}, Lorg/eclipse/jgit/api/CheckoutCommand;->isCheckoutIndex()Z

    move-result v4

    if-eqz v4, :cond_3b

    .line 422
    invoke-direct {p0, v3, v0}, Lorg/eclipse/jgit/api/CheckoutCommand;->checkoutPathsFromIndex(Lorg/eclipse/jgit/treewalk/TreeWalk;Lorg/eclipse/jgit/dircache/DirCache;)V

    goto :goto_46

    .line 424
    :cond_3b
    invoke-direct {p0}, Lorg/eclipse/jgit/api/CheckoutCommand;->getStartPointObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    invoke-virtual {v2, v4}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v4

    .line 425
    invoke-direct {p0, v3, v0, v4}, Lorg/eclipse/jgit/api/CheckoutCommand;->checkoutPathsFromCommit(Lorg/eclipse/jgit/treewalk/TreeWalk;Lorg/eclipse/jgit/dircache/DirCache;Lorg/eclipse/jgit/revwalk/RevCommit;)V
    :try_end_46
    .catchall {:try_start_21 .. :try_end_46} :catchall_7a

    .line 427
    :goto_46
    :try_start_46
    invoke-virtual {v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V
    :try_end_49
    .catchall {:try_start_46 .. :try_end_49} :catchall_81

    :try_start_49
    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_4c
    .catchall {:try_start_49 .. :try_end_4c} :catchall_95

    .line 429
    :try_start_4c
    invoke-virtual {v0}, Lorg/eclipse/jgit/dircache/DirCache;->unlock()V
    :try_end_4f
    .catchall {:try_start_4c .. :try_end_4f} :catchall_64

    .line 431
    new-instance v0, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;

    .line 432
    iget-object v2, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->actuallyModifiedPaths:Ljava/util/Set;

    .line 431
    invoke-direct {v0, v2, v1}, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;-><init>(Ljava/util/Collection;Ljava/util/Collection;)V

    .line 433
    iput-object v1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->actuallyModifiedPaths:Ljava/util/Set;

    .line 434
    invoke-virtual {v0}, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_63

    .line 435
    iget-object v1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/lib/Repository;->fireEvent(Lorg/eclipse/jgit/events/RepositoryEvent;)V

    :cond_63
    return-object p0

    :catchall_64
    move-exception v0

    .line 431
    new-instance v2, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;

    .line 432
    iget-object v3, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->actuallyModifiedPaths:Ljava/util/Set;

    .line 431
    invoke-direct {v2, v3, v1}, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;-><init>(Ljava/util/Collection;Ljava/util/Collection;)V

    .line 433
    iput-object v1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->actuallyModifiedPaths:Ljava/util/Set;

    .line 434
    invoke-virtual {v2}, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_79

    .line 435
    iget-object v1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/lib/Repository;->fireEvent(Lorg/eclipse/jgit/events/RepositoryEvent;)V

    .line 437
    :cond_79
    throw v0

    :catchall_7a
    move-exception v4

    .line 427
    :try_start_7b
    invoke-virtual {v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V

    throw v4
    :try_end_7f
    .catchall {:try_start_7b .. :try_end_7f} :catchall_7f

    :catchall_7f
    move-exception v3

    goto :goto_83

    :catchall_81
    move-exception v3

    move-object v4, v1

    :goto_83
    if-eqz v4, :cond_8e

    if-eq v4, v3, :cond_8d

    :try_start_87
    invoke-virtual {v4, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V
    :try_end_8a
    .catchall {:try_start_87 .. :try_end_8a} :catchall_8b

    goto :goto_8d

    :catchall_8b
    move-exception v2

    goto :goto_97

    :cond_8d
    :goto_8d
    move-object v3, v4

    :cond_8e
    :try_start_8e
    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v3
    :try_end_92
    .catchall {:try_start_8e .. :try_end_92} :catchall_92

    :catchall_92
    move-exception v2

    move-object v4, v3

    goto :goto_97

    :catchall_95
    move-exception v2

    move-object v4, v1

    :goto_97
    if-eqz v4, :cond_9f

    if-eq v4, v2, :cond_9e

    :try_start_9b
    invoke-virtual {v4, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_9e
    move-object v2, v4

    :cond_9f
    throw v2
    :try_end_a0
    .catchall {:try_start_9b .. :try_end_a0} :catchall_a0

    :catchall_a0
    move-exception v2

    .line 429
    :try_start_a1
    invoke-virtual {v0}, Lorg/eclipse/jgit/dircache/DirCache;->unlock()V
    :try_end_a4
    .catchall {:try_start_a1 .. :try_end_a4} :catchall_b9

    .line 431
    new-instance v0, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;

    .line 432
    iget-object v3, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->actuallyModifiedPaths:Ljava/util/Set;

    .line 431
    invoke-direct {v0, v3, v1}, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;-><init>(Ljava/util/Collection;Ljava/util/Collection;)V

    .line 433
    iput-object v1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->actuallyModifiedPaths:Ljava/util/Set;

    .line 434
    invoke-virtual {v0}, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_b8

    .line 435
    iget-object v1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/lib/Repository;->fireEvent(Lorg/eclipse/jgit/events/RepositoryEvent;)V

    .line 438
    :cond_b8
    throw v2

    :catchall_b9
    move-exception v0

    .line 431
    new-instance v2, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;

    .line 432
    iget-object v3, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->actuallyModifiedPaths:Ljava/util/Set;

    .line 431
    invoke-direct {v2, v3, v1}, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;-><init>(Ljava/util/Collection;Ljava/util/Collection;)V

    .line 433
    iput-object v1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->actuallyModifiedPaths:Ljava/util/Set;

    .line 434
    invoke-virtual {v2}, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_ce

    .line 435
    iget-object v1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/lib/Repository;->fireEvent(Lorg/eclipse/jgit/events/RepositoryEvent;)V

    .line 437
    :cond_ce
    throw v0
.end method

.method public getResult()Lorg/eclipse/jgit/api/CheckoutResult;
    .registers 2

    .line 780
    iget-object v0, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->status:Lorg/eclipse/jgit/api/CheckoutResult;

    if-nez v0, :cond_6

    .line 781
    sget-object v0, Lorg/eclipse/jgit/api/CheckoutResult;->NOT_TRIED_RESULT:Lorg/eclipse/jgit/api/CheckoutResult;

    :cond_6
    return-object v0
.end method

.method public setAllPaths(Z)Lorg/eclipse/jgit/api/CheckoutCommand;
    .registers 2

    .line 398
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->checkoutAllPaths:Z

    return-object p0
.end method

.method public setCreateBranch(Z)Lorg/eclipse/jgit/api/CheckoutCommand;
    .registers 2

    .line 613
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/CheckoutCommand;->checkCallable()V

    .line 614
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->createBranch:Z

    return-object p0
.end method

.method public setForce(Z)Lorg/eclipse/jgit/api/CheckoutCommand;
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 653
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/api/CheckoutCommand;->setForceRefUpdate(Z)Lorg/eclipse/jgit/api/CheckoutCommand;

    move-result-object p1

    return-object p1
.end method

.method public setForceRefUpdate(Z)Lorg/eclipse/jgit/api/CheckoutCommand;
    .registers 2

    .line 672
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/CheckoutCommand;->checkCallable()V

    .line 673
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->forceRefUpdate:Z

    return-object p0
.end method

.method public setForced(Z)Lorg/eclipse/jgit/api/CheckoutCommand;
    .registers 2

    .line 693
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/CheckoutCommand;->checkCallable()V

    .line 694
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->forced:Z

    return-object p0
.end method

.method public setName(Ljava/lang/String;)Lorg/eclipse/jgit/api/CheckoutCommand;
    .registers 2

    .line 593
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/CheckoutCommand;->checkCallable()V

    .line 594
    iput-object p1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->name:Ljava/lang/String;

    return-object p0
.end method

.method public setOrphan(Z)Lorg/eclipse/jgit/api/CheckoutCommand;
    .registers 2

    .line 633
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/CheckoutCommand;->checkCallable()V

    .line 634
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->orphan:Z

    return-object p0
.end method

.method public setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/api/CheckoutCommand;
    .registers 2

    if-nez p1, :cond_4

    .line 335
    sget-object p1, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    .line 337
    :cond_4
    iput-object p1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    return-object p0
.end method

.method public setStage(Lorg/eclipse/jgit/api/CheckoutCommand$Stage;)Lorg/eclipse/jgit/api/CheckoutCommand;
    .registers 2

    .line 768
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/CheckoutCommand;->checkCallable()V

    .line 769
    iput-object p1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->checkoutStage:Lorg/eclipse/jgit/api/CheckoutCommand$Stage;

    .line 770
    invoke-direct {p0}, Lorg/eclipse/jgit/api/CheckoutCommand;->checkOptions()V

    return-object p0
.end method

.method public setStartPoint(Ljava/lang/String;)Lorg/eclipse/jgit/api/CheckoutCommand;
    .registers 2

    .line 712
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/CheckoutCommand;->checkCallable()V

    .line 713
    iput-object p1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->startPoint:Ljava/lang/String;

    const/4 p1, 0x0

    .line 714
    iput-object p1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->startCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 715
    invoke-direct {p0}, Lorg/eclipse/jgit/api/CheckoutCommand;->checkOptions()V

    return-object p0
.end method

.method public setStartPoint(Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/api/CheckoutCommand;
    .registers 2

    .line 733
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/CheckoutCommand;->checkCallable()V

    .line 734
    iput-object p1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->startCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    const/4 p1, 0x0

    .line 735
    iput-object p1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->startPoint:Ljava/lang/String;

    .line 736
    invoke-direct {p0}, Lorg/eclipse/jgit/api/CheckoutCommand;->checkOptions()V

    return-object p0
.end method

.method public setUpstreamMode(Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;)Lorg/eclipse/jgit/api/CheckoutCommand;
    .registers 2

    .line 751
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/CheckoutCommand;->checkCallable()V

    .line 752
    iput-object p1, p0, Lorg/eclipse/jgit/api/CheckoutCommand;->upstreamMode:Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;

    return-object p0
.end method

###### Class org.eclipse.jgit.api.CheckoutCommand.AnonymousClass1 (org.eclipse.jgit.api.CheckoutCommand$1)
.class Lorg/eclipse/jgit/api/CheckoutCommand$1;
.super Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;
.source "CheckoutCommand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/api/CheckoutCommand;->checkoutPathsFromIndex(Lorg/eclipse/jgit/treewalk/TreeWalk;Lorg/eclipse/jgit/dircache/DirCache;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/api/CheckoutCommand;

.field private final synthetic val$eolStreamType:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

.field private final synthetic val$filterCommand:Ljava/lang/String;

.field private final synthetic val$path:Ljava/lang/String;

.field private final synthetic val$r:Lorg/eclipse/jgit/lib/ObjectReader;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/api/CheckoutCommand;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 461
    iput-object p1, p0, Lorg/eclipse/jgit/api/CheckoutCommand$1;->this$0:Lorg/eclipse/jgit/api/CheckoutCommand;

    iput-object p3, p0, Lorg/eclipse/jgit/api/CheckoutCommand$1;->val$r:Lorg/eclipse/jgit/lib/ObjectReader;

    iput-object p4, p0, Lorg/eclipse/jgit/api/CheckoutCommand$1;->val$eolStreamType:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    iput-object p5, p0, Lorg/eclipse/jgit/api/CheckoutCommand$1;->val$filterCommand:Ljava/lang/String;

    iput-object p6, p0, Lorg/eclipse/jgit/api/CheckoutCommand$1;->val$path:Ljava/lang/String;

    invoke-direct {p0, p2}, Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public apply(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V
    .registers 7

    .line 464
    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getStage()I

    move-result v0

    if-lez v0, :cond_45

    .line 466
    iget-object v1, p0, Lorg/eclipse/jgit/api/CheckoutCommand$1;->this$0:Lorg/eclipse/jgit/api/CheckoutCommand;

    invoke-static {v1}, Lorg/eclipse/jgit/api/CheckoutCommand;->access$2(Lorg/eclipse/jgit/api/CheckoutCommand;)Lorg/eclipse/jgit/api/CheckoutCommand$Stage;

    move-result-object v1

    if-eqz v1, :cond_36

    .line 467
    iget-object v1, p0, Lorg/eclipse/jgit/api/CheckoutCommand$1;->this$0:Lorg/eclipse/jgit/api/CheckoutCommand;

    invoke-static {v1}, Lorg/eclipse/jgit/api/CheckoutCommand;->access$2(Lorg/eclipse/jgit/api/CheckoutCommand;)Lorg/eclipse/jgit/api/CheckoutCommand$Stage;

    move-result-object v1

    invoke-static {v1}, Lorg/eclipse/jgit/api/CheckoutCommand$Stage;->access$2(Lorg/eclipse/jgit/api/CheckoutCommand$Stage;)I

    move-result v1

    if-ne v0, v1, :cond_60

    .line 468
    iget-object v0, p0, Lorg/eclipse/jgit/api/CheckoutCommand$1;->this$0:Lorg/eclipse/jgit/api/CheckoutCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/CheckoutCommand$1;->val$r:Lorg/eclipse/jgit/lib/ObjectReader;

    new-instance v2, Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;

    .line 469
    iget-object v3, p0, Lorg/eclipse/jgit/api/CheckoutCommand$1;->val$eolStreamType:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    iget-object v4, p0, Lorg/eclipse/jgit/api/CheckoutCommand$1;->val$filterCommand:Ljava/lang/String;

    invoke-direct {v2, v3, v4}, Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;-><init>(Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;Ljava/lang/String;)V

    .line 468
    invoke-static {v0, p1, v1, v2}, Lorg/eclipse/jgit/api/CheckoutCommand;->access$3(Lorg/eclipse/jgit/api/CheckoutCommand;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;)V

    .line 470
    iget-object p1, p0, Lorg/eclipse/jgit/api/CheckoutCommand$1;->this$0:Lorg/eclipse/jgit/api/CheckoutCommand;

    invoke-static {p1}, Lorg/eclipse/jgit/api/CheckoutCommand;->access$4(Lorg/eclipse/jgit/api/CheckoutCommand;)Ljava/util/Set;

    move-result-object p1

    iget-object v0, p0, Lorg/eclipse/jgit/api/CheckoutCommand$1;->val$path:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_60

    .line 473
    :cond_36
    new-instance v0, Lorg/eclipse/jgit/errors/UnmergedPathException;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/errors/UnmergedPathException;-><init>(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V

    .line 475
    new-instance p1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-virtual {v0}, Lorg/eclipse/jgit/errors/UnmergedPathException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v1, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    .line 478
    :cond_45
    iget-object v0, p0, Lorg/eclipse/jgit/api/CheckoutCommand$1;->this$0:Lorg/eclipse/jgit/api/CheckoutCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/CheckoutCommand$1;->val$r:Lorg/eclipse/jgit/lib/ObjectReader;

    new-instance v2, Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;

    iget-object v3, p0, Lorg/eclipse/jgit/api/CheckoutCommand$1;->val$eolStreamType:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    .line 479
    iget-object v4, p0, Lorg/eclipse/jgit/api/CheckoutCommand$1;->val$filterCommand:Ljava/lang/String;

    invoke-direct {v2, v3, v4}, Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;-><init>(Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;Ljava/lang/String;)V

    .line 478
    invoke-static {v0, p1, v1, v2}, Lorg/eclipse/jgit/api/CheckoutCommand;->access$3(Lorg/eclipse/jgit/api/CheckoutCommand;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;)V

    .line 480
    iget-object p1, p0, Lorg/eclipse/jgit/api/CheckoutCommand$1;->this$0:Lorg/eclipse/jgit/api/CheckoutCommand;

    invoke-static {p1}, Lorg/eclipse/jgit/api/CheckoutCommand;->access$4(Lorg/eclipse/jgit/api/CheckoutCommand;)Ljava/util/Set;

    move-result-object p1

    iget-object v0, p0, Lorg/eclipse/jgit/api/CheckoutCommand$1;->val$path:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_60
    :goto_60
    return-void
.end method

###### Class org.eclipse.jgit.api.CheckoutCommand.AnonymousClass2 (org.eclipse.jgit.api.CheckoutCommand$2)
.class Lorg/eclipse/jgit/api/CheckoutCommand$2;
.super Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;
.source "CheckoutCommand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/api/CheckoutCommand;->checkoutPathsFromCommit(Lorg/eclipse/jgit/treewalk/TreeWalk;Lorg/eclipse/jgit/dircache/DirCache;Lorg/eclipse/jgit/revwalk/RevCommit;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/api/CheckoutCommand;

.field private final synthetic val$blobId:Lorg/eclipse/jgit/lib/ObjectId;

.field private final synthetic val$eolStreamType:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

.field private final synthetic val$filterCommand:Ljava/lang/String;

.field private final synthetic val$mode:Lorg/eclipse/jgit/lib/FileMode;

.field private final synthetic val$path:Ljava/lang/String;

.field private final synthetic val$r:Lorg/eclipse/jgit/lib/ObjectReader;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/api/CheckoutCommand;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;Ljava/lang/String;Ljava/lang/String;)V
    .registers 9

    .line 503
    iput-object p1, p0, Lorg/eclipse/jgit/api/CheckoutCommand$2;->this$0:Lorg/eclipse/jgit/api/CheckoutCommand;

    iput-object p3, p0, Lorg/eclipse/jgit/api/CheckoutCommand$2;->val$blobId:Lorg/eclipse/jgit/lib/ObjectId;

    iput-object p4, p0, Lorg/eclipse/jgit/api/CheckoutCommand$2;->val$mode:Lorg/eclipse/jgit/lib/FileMode;

    iput-object p5, p0, Lorg/eclipse/jgit/api/CheckoutCommand$2;->val$r:Lorg/eclipse/jgit/lib/ObjectReader;

    iput-object p6, p0, Lorg/eclipse/jgit/api/CheckoutCommand$2;->val$eolStreamType:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    iput-object p7, p0, Lorg/eclipse/jgit/api/CheckoutCommand$2;->val$filterCommand:Ljava/lang/String;

    iput-object p8, p0, Lorg/eclipse/jgit/api/CheckoutCommand$2;->val$path:Ljava/lang/String;

    invoke-direct {p0, p2}, Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public apply(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V
    .registers 7

    .line 506
    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getStage()I

    move-result v0

    if-eqz v0, :cond_a

    const/4 v0, 0x0

    .line 509
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setStage(I)V

    .line 511
    :cond_a
    iget-object v0, p0, Lorg/eclipse/jgit/api/CheckoutCommand$2;->val$blobId:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 512
    iget-object v0, p0, Lorg/eclipse/jgit/api/CheckoutCommand$2;->val$mode:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setFileMode(Lorg/eclipse/jgit/lib/FileMode;)V

    .line 513
    iget-object v0, p0, Lorg/eclipse/jgit/api/CheckoutCommand$2;->this$0:Lorg/eclipse/jgit/api/CheckoutCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/CheckoutCommand$2;->val$r:Lorg/eclipse/jgit/lib/ObjectReader;

    .line 514
    new-instance v2, Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;

    iget-object v3, p0, Lorg/eclipse/jgit/api/CheckoutCommand$2;->val$eolStreamType:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    iget-object v4, p0, Lorg/eclipse/jgit/api/CheckoutCommand$2;->val$filterCommand:Ljava/lang/String;

    invoke-direct {v2, v3, v4}, Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;-><init>(Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;Ljava/lang/String;)V

    .line 513
    invoke-static {v0, p1, v1, v2}, Lorg/eclipse/jgit/api/CheckoutCommand;->access$3(Lorg/eclipse/jgit/api/CheckoutCommand;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;)V

    .line 515
    iget-object p1, p0, Lorg/eclipse/jgit/api/CheckoutCommand$2;->this$0:Lorg/eclipse/jgit/api/CheckoutCommand;

    invoke-static {p1}, Lorg/eclipse/jgit/api/CheckoutCommand;->access$4(Lorg/eclipse/jgit/api/CheckoutCommand;)Ljava/util/Set;

    move-result-object p1

    iget-object v0, p0, Lorg/eclipse/jgit/api/CheckoutCommand$2;->val$path:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

###### Class org.eclipse.jgit.api.CheckoutCommand.Stage (org.eclipse.jgit.api.CheckoutCommand$Stage)
.class public final enum Lorg/eclipse/jgit/api/CheckoutCommand$Stage;
.super Ljava/lang/Enum;
.source "CheckoutCommand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/CheckoutCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Stage"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/api/CheckoutCommand$Stage;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum BASE:Lorg/eclipse/jgit/api/CheckoutCommand$Stage;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/api/CheckoutCommand$Stage;

.field public static final enum OURS:Lorg/eclipse/jgit/api/CheckoutCommand$Stage;

.field public static final enum THEIRS:Lorg/eclipse/jgit/api/CheckoutCommand$Stage;


# instance fields
.field private final number:I


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .line 108
    new-instance v0, Lorg/eclipse/jgit/api/CheckoutCommand$Stage;

    const-string v1, "BASE"

    const/4 v2, 0x0

    const/4 v3, 0x1

    .line 111
    invoke-direct {v0, v1, v2, v3}, Lorg/eclipse/jgit/api/CheckoutCommand$Stage;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/eclipse/jgit/api/CheckoutCommand$Stage;->BASE:Lorg/eclipse/jgit/api/CheckoutCommand$Stage;

    .line 113
    new-instance v1, Lorg/eclipse/jgit/api/CheckoutCommand$Stage;

    const-string v4, "OURS"

    const/4 v5, 0x2

    .line 116
    invoke-direct {v1, v4, v3, v5}, Lorg/eclipse/jgit/api/CheckoutCommand$Stage;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lorg/eclipse/jgit/api/CheckoutCommand$Stage;->OURS:Lorg/eclipse/jgit/api/CheckoutCommand$Stage;

    .line 118
    new-instance v4, Lorg/eclipse/jgit/api/CheckoutCommand$Stage;

    const-string v6, "THEIRS"

    const/4 v7, 0x3

    .line 121
    invoke-direct {v4, v6, v5, v7}, Lorg/eclipse/jgit/api/CheckoutCommand$Stage;-><init>(Ljava/lang/String;II)V

    sput-object v4, Lorg/eclipse/jgit/api/CheckoutCommand$Stage;->THEIRS:Lorg/eclipse/jgit/api/CheckoutCommand$Stage;

    new-array v6, v7, [Lorg/eclipse/jgit/api/CheckoutCommand$Stage;

    aput-object v0, v6, v2

    aput-object v1, v6, v3

    aput-object v4, v6, v5

    .line 107
    sput-object v6, Lorg/eclipse/jgit/api/CheckoutCommand$Stage;->ENUM$VALUES:[Lorg/eclipse/jgit/api/CheckoutCommand$Stage;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 125
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 126
    iput p3, p0, Lorg/eclipse/jgit/api/CheckoutCommand$Stage;->number:I

    return-void
.end method

.method static synthetic access$2(Lorg/eclipse/jgit/api/CheckoutCommand$Stage;)I
    .registers 1

    .line 123
    iget p0, p0, Lorg/eclipse/jgit/api/CheckoutCommand$Stage;->number:I

    return p0
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/api/CheckoutCommand$Stage;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/api/CheckoutCommand$Stage;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/api/CheckoutCommand$Stage;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/api/CheckoutCommand$Stage;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/api/CheckoutCommand$Stage;->ENUM$VALUES:[Lorg/eclipse/jgit/api/CheckoutCommand$Stage;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/api/CheckoutCommand$Stage;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
