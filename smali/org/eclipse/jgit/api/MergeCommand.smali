###### Class org.eclipse.jgit.api.MergeCommand (org.eclipse.jgit.api.MergeCommand)
.class public Lorg/eclipse/jgit/api/MergeCommand;
.super Lorg/eclipse/jgit/api/GitCommand;
.source "MergeCommand.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/api/MergeCommand$ConflictStyle;,
        Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/GitCommand<",
        "Lorg/eclipse/jgit/api/MergeResult;",
        ">;"
    }
.end annotation


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result:[I


# instance fields
.field private commit:Ljava/lang/Boolean;

.field private commits:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation
.end field

.field private contentStrategy:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

.field private fastForwardMode:Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

.field private insertChangeId:Z

.field private mergeStrategy:Lorg/eclipse/jgit/merge/MergeStrategy;

.field private message:Ljava/lang/String;

.field private monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

.field private squash:Ljava/lang/Boolean;


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result()[I
    .registers 3

    .line 71
    sget-object v0, Lorg/eclipse/jgit/api/MergeCommand;->$SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result:[I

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
    sput-object v0, Lorg/eclipse/jgit/api/MergeCommand;->$SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result:[I

    return-object v0
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 206
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/GitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 73
    sget-object p1, Lorg/eclipse/jgit/merge/MergeStrategy;->RECURSIVE:Lorg/eclipse/jgit/merge/ThreeWayMergeStrategy;

    iput-object p1, p0, Lorg/eclipse/jgit/api/MergeCommand;->mergeStrategy:Lorg/eclipse/jgit/merge/MergeStrategy;

    .line 77
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/api/MergeCommand;->commits:Ljava/util/List;

    .line 87
    sget-object p1, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    iput-object p1, p0, Lorg/eclipse/jgit/api/MergeCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    return-void
.end method

.method private checkParameters()V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/InvalidMergeHeadsException;
        }
    .end annotation

    .line 429
    iget-object v0, p0, Lorg/eclipse/jgit/api/MergeCommand;->squash:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lorg/eclipse/jgit/api/MergeCommand;->fastForwardMode:Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

    sget-object v1, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;->NO_FF:Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

    if-eq v0, v1, :cond_f

    goto :goto_1b

    .line 430
    :cond_f
    new-instance v0, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 431
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->cannotCombineSquashWithNoff:Ljava/lang/String;

    .line 430
    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 434
    :cond_1b
    :goto_1b
    iget-object v0, p0, Lorg/eclipse/jgit/api/MergeCommand;->commits:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_5b

    .line 435
    new-instance v0, Lorg/eclipse/jgit/api/errors/InvalidMergeHeadsException;

    .line 436
    iget-object v2, p0, Lorg/eclipse/jgit/api/MergeCommand;->commits:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_35

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->noMergeHeadSpecified:Ljava/lang/String;

    goto :goto_57

    .line 438
    :cond_35
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->mergeStrategyDoesNotSupportHeads:Ljava/lang/String;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    .line 439
    iget-object v4, p0, Lorg/eclipse/jgit/api/MergeCommand;->mergeStrategy:Lorg/eclipse/jgit/merge/MergeStrategy;

    invoke-virtual {v4}, Lorg/eclipse/jgit/merge/MergeStrategy;->getName()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    .line 440
    iget-object v4, p0, Lorg/eclipse/jgit/api/MergeCommand;->commits:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v1

    .line 437
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 435
    :goto_57
    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/InvalidMergeHeadsException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_5b
    return-void
.end method

.method private fallBackToConfiguration()V
    .registers 3

    .line 448
    iget-object v0, p0, Lorg/eclipse/jgit/api/MergeCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-static {v0}, Lorg/eclipse/jgit/merge/MergeConfig;->getConfigForCurrentBranch(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/merge/MergeConfig;

    move-result-object v0

    .line 449
    iget-object v1, p0, Lorg/eclipse/jgit/api/MergeCommand;->squash:Ljava/lang/Boolean;

    if-nez v1, :cond_14

    .line 450
    invoke-virtual {v0}, Lorg/eclipse/jgit/merge/MergeConfig;->isSquash()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, Lorg/eclipse/jgit/api/MergeCommand;->squash:Ljava/lang/Boolean;

    .line 451
    :cond_14
    iget-object v1, p0, Lorg/eclipse/jgit/api/MergeCommand;->commit:Ljava/lang/Boolean;

    if-nez v1, :cond_22

    .line 452
    invoke-virtual {v0}, Lorg/eclipse/jgit/merge/MergeConfig;->isCommit()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, Lorg/eclipse/jgit/api/MergeCommand;->commit:Ljava/lang/Boolean;

    .line 453
    :cond_22
    iget-object v1, p0, Lorg/eclipse/jgit/api/MergeCommand;->fastForwardMode:Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

    if-nez v1, :cond_2c

    .line 454
    invoke-virtual {v0}, Lorg/eclipse/jgit/merge/MergeConfig;->getFastForwardMode()Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/api/MergeCommand;->fastForwardMode:Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

    :cond_2c
    return-void
.end method

.method private updateHead(Ljava/lang/StringBuilder;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/api/errors/ConcurrentRefUpdateException;
        }
    .end annotation

    .line 460
    iget-object v0, p0, Lorg/eclipse/jgit/api/MergeCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    const-string v1, "HEAD"

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/Repository;->updateRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefUpdate;

    move-result-object v0

    .line 461
    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/lib/RefUpdate;->setNewObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 462
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v2}, Lorg/eclipse/jgit/lib/RefUpdate;->setRefLogMessage(Ljava/lang/String;Z)V

    .line 463
    invoke-virtual {v0, p3}, Lorg/eclipse/jgit/lib/RefUpdate;->setExpectedOldObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 464
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/RefUpdate;->update()Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object p1

    .line 465
    invoke-static {}, Lorg/eclipse/jgit/api/MergeCommand;->$SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result()[I

    move-result-object p3

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v3

    aget p3, p3, v3

    const/4 v3, 0x2

    if-eq p3, v3, :cond_4f

    const/4 v4, 0x4

    if-eq p3, v4, :cond_4e

    const/4 v4, 0x6

    if-eq p3, v4, :cond_4e

    const/4 v4, 0x7

    if-eq p3, v4, :cond_4f

    .line 474
    new-instance p3, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 475
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->updatingRefFailed:Ljava/lang/String;

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v1, v4, v2

    const/4 v1, 0x1

    .line 476
    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/ObjectId;->toString()Ljava/lang/String;

    move-result-object p2

    aput-object p2, v4, v1

    aput-object p1, v4, v3

    .line 474
    invoke-static {v0, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, p1}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;)V

    throw p3

    :cond_4e
    return-void

    .line 471
    :cond_4f
    new-instance p2, Lorg/eclipse/jgit/api/errors/ConcurrentRefUpdateException;

    .line 472
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->couldNotLockHEAD:Ljava/lang/String;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/RefUpdate;->getRef()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    .line 471
    invoke-direct {p2, p3, v0, p1}, Lorg/eclipse/jgit/api/errors/ConcurrentRefUpdateException;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/RefUpdate$Result;)V

    throw p2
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
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/MergeCommand;->call()Lorg/eclipse/jgit/api/MergeResult;

    move-result-object v0

    return-object v0
.end method

.method public call()Lorg/eclipse/jgit/api/MergeResult;
    .registers 28
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;,
            Lorg/eclipse/jgit/api/errors/NoHeadException;,
            Lorg/eclipse/jgit/api/errors/ConcurrentRefUpdateException;,
            Lorg/eclipse/jgit/api/errors/CheckoutConflictException;,
            Lorg/eclipse/jgit/api/errors/InvalidMergeHeadsException;,
            Lorg/eclipse/jgit/api/errors/WrongRepositoryStateException;,
            Lorg/eclipse/jgit/api/errors/NoMessageException;
        }
    .end annotation

    move-object/from16 v1, p0

    const-string v0, "HEAD"

    .line 222
    invoke-virtual/range {p0 .. p0}, Lorg/eclipse/jgit/api/MergeCommand;->checkCallable()V

    .line 223
    invoke-direct/range {p0 .. p0}, Lorg/eclipse/jgit/api/MergeCommand;->fallBackToConfiguration()V

    .line 224
    invoke-direct/range {p0 .. p0}, Lorg/eclipse/jgit/api/MergeCommand;->checkParameters()V

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 227
    :try_start_10
    new-instance v5, Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v6, v1, Lorg/eclipse/jgit/api/MergeCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v5, v6}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_17
    .catchall {:try_start_10 .. :try_end_17} :catchall_3f2

    .line 228
    :try_start_17
    iget-object v6, v1, Lorg/eclipse/jgit/api/MergeCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v6, v0}, Lorg/eclipse/jgit/lib/Repository;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v6

    if-eqz v6, :cond_3dd

    .line 232
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "merge "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 237
    iget-object v8, v1, Lorg/eclipse/jgit/api/MergeCommand;->commits:Ljava/util/List;

    invoke-interface {v8, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/eclipse/jgit/lib/Ref;

    .line 239
    invoke-interface {v8}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 242
    iget-object v9, v1, Lorg/eclipse/jgit/api/MergeCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v9}, Lorg/eclipse/jgit/lib/Repository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v9

    invoke-virtual {v9, v8}, Lorg/eclipse/jgit/lib/RefDatabase;->peel(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v8

    .line 243
    invoke-interface {v8}, Lorg/eclipse/jgit/lib/Ref;->getPeeledObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v9

    if-nez v9, :cond_49

    .line 245
    invoke-interface {v8}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v9

    .line 247
    :cond_49
    invoke-virtual {v5, v9}, Lorg/eclipse/jgit/revwalk/RevWalk;->lookupCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v12

    .line 249
    invoke-interface {v6}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v10

    const/4 v11, 0x2

    if-nez v10, :cond_c3

    .line 251
    invoke-virtual {v5, v12}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseHeaders(Lorg/eclipse/jgit/revwalk/RevObject;)V

    .line 252
    new-instance v7, Lorg/eclipse/jgit/dircache/DirCacheCheckout;

    iget-object v0, v1, Lorg/eclipse/jgit/api/MergeCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    .line 253
    iget-object v8, v1, Lorg/eclipse/jgit/api/MergeCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v8}, Lorg/eclipse/jgit/lib/Repository;->lockDirCache()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v8

    invoke-virtual {v12}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v10

    .line 252
    invoke-direct {v7, v0, v8, v10}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/dircache/DirCache;Lorg/eclipse/jgit/lib/ObjectId;)V
    :try_end_68
    .catchall {:try_start_17 .. :try_end_68} :catchall_3e9

    .line 254
    :try_start_68
    invoke-virtual {v7, v2}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->setFailOnConflict(Z)V

    .line 255
    iget-object v0, v1, Lorg/eclipse/jgit/api/MergeCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-virtual {v7, v0}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 256
    invoke-virtual {v7}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->checkout()Z

    .line 257
    iget-object v0, v1, Lorg/eclipse/jgit/api/MergeCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    .line 258
    invoke-interface {v6}, Lorg/eclipse/jgit/lib/Ref;->getTarget()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v6

    invoke-interface {v6}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Lorg/eclipse/jgit/lib/Repository;->updateRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefUpdate;

    move-result-object v0

    .line 259
    invoke-virtual {v0, v9}, Lorg/eclipse/jgit/lib/RefUpdate;->setNewObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 260
    invoke-virtual {v0, v4}, Lorg/eclipse/jgit/lib/RefUpdate;->setExpectedOldObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    const-string v6, "initial pull"

    .line 261
    invoke-virtual {v0, v6, v3}, Lorg/eclipse/jgit/lib/RefUpdate;->setRefLogMessage(Ljava/lang/String;Z)V

    .line 262
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/RefUpdate;->update()Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object v0

    sget-object v6, Lorg/eclipse/jgit/lib/RefUpdate$Result;->NEW:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    if-ne v0, v6, :cond_b2

    .line 265
    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/api/MergeCommand;->setCallable(Z)V

    .line 266
    new-instance v0, Lorg/eclipse/jgit/api/MergeResult;

    new-array v13, v11, [Lorg/eclipse/jgit/lib/ObjectId;

    aput-object v12, v13, v2

    .line 267
    sget-object v14, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;->FAST_FORWARD:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

    .line 268
    iget-object v15, v1, Lorg/eclipse/jgit/api/MergeCommand;->mergeStrategy:Lorg/eclipse/jgit/merge/MergeStrategy;

    const/16 v16, 0x0

    const/16 v17, 0x0

    move-object v10, v0

    move-object v11, v12

    .line 266
    invoke-direct/range {v10 .. v17}, Lorg/eclipse/jgit/api/MergeResult;-><init>(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;[Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/api/MergeResult$MergeStatus;Lorg/eclipse/jgit/merge/MergeStrategy;Ljava/util/Map;Ljava/lang/String;)V
    :try_end_aa
    .catchall {:try_start_68 .. :try_end_aa} :catchall_be

    .line 416
    :try_start_aa
    invoke-virtual {v5}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_ad
    .catchall {:try_start_aa .. :try_end_ad} :catchall_ae

    return-object v0

    :catchall_ae
    move-exception v0

    move-object v2, v7

    goto/16 :goto_3f4

    .line 263
    :cond_b2
    :try_start_b2
    new-instance v0, Lorg/eclipse/jgit/api/errors/NoHeadException;

    .line 264
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->commitOnRepoWithoutHEADCurrentlyNotSupported:Ljava/lang/String;

    .line 263
    invoke-direct {v0, v4}, Lorg/eclipse/jgit/api/errors/NoHeadException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_be
    .catchall {:try_start_b2 .. :try_end_be} :catchall_be

    :catchall_be
    move-exception v0

    move-object v4, v0

    move-object v2, v7

    goto/16 :goto_3ec

    .line 271
    :cond_c3
    :try_start_c3
    invoke-virtual {v5, v10}, Lorg/eclipse/jgit/revwalk/RevWalk;->lookupCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v9

    .line 273
    invoke-virtual {v5, v12, v9}, Lorg/eclipse/jgit/revwalk/RevWalk;->isMergedInto(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevCommit;)Z

    move-result v13

    if-eqz v13, :cond_e9

    .line 274
    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/api/MergeCommand;->setCallable(Z)V

    .line 275
    new-instance v0, Lorg/eclipse/jgit/api/MergeResult;

    new-array v13, v11, [Lorg/eclipse/jgit/lib/ObjectId;

    aput-object v9, v13, v3

    aput-object v12, v13, v2

    .line 277
    sget-object v14, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;->ALREADY_UP_TO_DATE:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

    iget-object v15, v1, Lorg/eclipse/jgit/api/MergeCommand;->mergeStrategy:Lorg/eclipse/jgit/merge/MergeStrategy;

    const/16 v16, 0x0

    const/16 v17, 0x0

    move-object v10, v0

    move-object v11, v9

    .line 275
    invoke-direct/range {v10 .. v17}, Lorg/eclipse/jgit/api/MergeResult;-><init>(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;[Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/api/MergeResult$MergeStatus;Lorg/eclipse/jgit/merge/MergeStrategy;Ljava/util/Map;Ljava/lang/String;)V
    :try_end_e5
    .catchall {:try_start_c3 .. :try_end_e5} :catchall_3e9

    .line 416
    :try_start_e5
    invoke-virtual {v5}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_e8
    .catchall {:try_start_e5 .. :try_end_e8} :catchall_3f2

    return-object v0

    .line 278
    :cond_e9
    :try_start_e9
    invoke-virtual {v5, v9, v12}, Lorg/eclipse/jgit/revwalk/RevWalk;->isMergedInto(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevCommit;)Z

    move-result v13

    if-eqz v13, :cond_183

    .line 279
    iget-object v13, v1, Lorg/eclipse/jgit/api/MergeCommand;->fastForwardMode:Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

    sget-object v14, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;->NO_FF:Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

    if-eq v13, v14, :cond_183

    .line 282
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v8, ": "

    invoke-direct {v0, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v8, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;->FAST_FORWARD:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 283
    new-instance v8, Lorg/eclipse/jgit/dircache/DirCacheCheckout;

    iget-object v0, v1, Lorg/eclipse/jgit/api/MergeCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    .line 284
    invoke-virtual {v9}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v13

    iget-object v14, v1, Lorg/eclipse/jgit/api/MergeCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v14}, Lorg/eclipse/jgit/lib/Repository;->lockDirCache()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v14

    .line 285
    invoke-virtual {v12}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v15

    .line 283
    invoke-direct {v8, v0, v13, v14, v15}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/dircache/DirCache;Lorg/eclipse/jgit/lib/ObjectId;)V
    :try_end_11e
    .catchall {:try_start_e9 .. :try_end_11e} :catchall_3e9

    .line 286
    :try_start_11e
    iget-object v0, v1, Lorg/eclipse/jgit/api/MergeCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-virtual {v8, v0}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 287
    invoke-virtual {v8, v2}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->setFailOnConflict(Z)V

    .line 288
    invoke-virtual {v8}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->checkout()Z

    .line 292
    iget-object v0, v1, Lorg/eclipse/jgit/api/MergeCommand;->squash:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_13d

    .line 293
    invoke-direct {v1, v7, v12, v10}, Lorg/eclipse/jgit/api/MergeCommand;->updateHead(Ljava/lang/StringBuilder;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 295
    sget-object v0, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;->FAST_FORWARD:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

    move-object/from16 v18, v0

    move-object/from16 v21, v4

    move-object/from16 v16, v12

    goto :goto_15d

    .line 297
    :cond_13d
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->squashCommitNotUpdatingHEAD:Ljava/lang/String;

    .line 299
    sget-object v7, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;->FAST_FORWARD_SQUASHED:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

    .line 300
    invoke-static {v5, v12, v9}, Lorg/eclipse/jgit/revwalk/RevWalkUtils;->find(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevCommit;)Ljava/util/List;

    move-result-object v13

    .line 302
    new-instance v14, Lorg/eclipse/jgit/merge/SquashMessageFormatter;

    invoke-direct {v14}, Lorg/eclipse/jgit/merge/SquashMessageFormatter;-><init>()V

    invoke-virtual {v14, v13, v6}, Lorg/eclipse/jgit/merge/SquashMessageFormatter;->format(Ljava/util/List;Lorg/eclipse/jgit/lib/Ref;)Ljava/lang/String;

    move-result-object v6

    .line 304
    iget-object v13, v1, Lorg/eclipse/jgit/api/MergeCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v13, v6}, Lorg/eclipse/jgit/lib/Repository;->writeSquashCommitMsg(Ljava/lang/String;)V

    move-object/from16 v21, v0

    move-object/from16 v18, v7

    move-object/from16 v16, v10

    .line 306
    :goto_15d
    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/api/MergeCommand;->setCallable(Z)V

    .line 307
    new-instance v0, Lorg/eclipse/jgit/api/MergeResult;

    new-array v6, v11, [Lorg/eclipse/jgit/lib/ObjectId;

    aput-object v9, v6, v3

    aput-object v12, v6, v2

    .line 308
    iget-object v7, v1, Lorg/eclipse/jgit/api/MergeCommand;->mergeStrategy:Lorg/eclipse/jgit/merge/MergeStrategy;

    const/16 v20, 0x0

    move-object v14, v0

    move-object/from16 v15, v16

    move-object/from16 v17, v6

    move-object/from16 v19, v7

    .line 307
    invoke-direct/range {v14 .. v21}, Lorg/eclipse/jgit/api/MergeResult;-><init>(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;[Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/api/MergeResult$MergeStatus;Lorg/eclipse/jgit/merge/MergeStrategy;Ljava/util/Map;Ljava/lang/String;)V
    :try_end_176
    .catchall {:try_start_11e .. :try_end_176} :catchall_17e

    .line 416
    :try_start_176
    invoke-virtual {v5}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_179
    .catchall {:try_start_176 .. :try_end_179} :catchall_17a

    return-object v0

    :catchall_17a
    move-exception v0

    move-object v2, v8

    goto/16 :goto_3f4

    :catchall_17e
    move-exception v0

    move-object v4, v0

    move-object v2, v8

    goto/16 :goto_3ec

    .line 311
    :cond_183
    :try_start_183
    iget-object v10, v1, Lorg/eclipse/jgit/api/MergeCommand;->fastForwardMode:Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

    sget-object v13, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;->FF_ONLY:Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

    if-ne v10, v13, :cond_1a2

    .line 312
    new-instance v0, Lorg/eclipse/jgit/api/MergeResult;

    new-array v13, v11, [Lorg/eclipse/jgit/lib/ObjectId;

    aput-object v9, v13, v3

    aput-object v12, v13, v2

    .line 314
    sget-object v14, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;->ABORTED:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

    iget-object v15, v1, Lorg/eclipse/jgit/api/MergeCommand;->mergeStrategy:Lorg/eclipse/jgit/merge/MergeStrategy;

    const/16 v16, 0x0

    const/16 v17, 0x0

    move-object v10, v0

    move-object v11, v9

    .line 312
    invoke-direct/range {v10 .. v17}, Lorg/eclipse/jgit/api/MergeResult;-><init>(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;[Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/api/MergeResult$MergeStatus;Lorg/eclipse/jgit/merge/MergeStrategy;Ljava/util/Map;Ljava/lang/String;)V
    :try_end_19e
    .catchall {:try_start_183 .. :try_end_19e} :catchall_3e9

    .line 416
    :try_start_19e
    invoke-virtual {v5}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_1a1
    .catchall {:try_start_19e .. :try_end_1a1} :catchall_3f2

    return-object v0

    :cond_1a2
    :try_start_1a2
    const-string v10, ""

    .line 317
    iget-object v13, v1, Lorg/eclipse/jgit/api/MergeCommand;->squash:Ljava/lang/Boolean;

    invoke-virtual {v13}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v13

    if-nez v13, :cond_1d4

    .line 318
    iget-object v10, v1, Lorg/eclipse/jgit/api/MergeCommand;->message:Ljava/lang/String;

    if-eqz v10, :cond_1b1

    goto :goto_1bd

    .line 321
    :cond_1b1
    new-instance v10, Lorg/eclipse/jgit/merge/MergeMessageFormatter;

    invoke-direct {v10}, Lorg/eclipse/jgit/merge/MergeMessageFormatter;-><init>()V

    .line 322
    iget-object v13, v1, Lorg/eclipse/jgit/api/MergeCommand;->commits:Ljava/util/List;

    .line 321
    invoke-virtual {v10, v13, v6}, Lorg/eclipse/jgit/merge/MergeMessageFormatter;->format(Ljava/util/List;Lorg/eclipse/jgit/lib/Ref;)Ljava/lang/String;

    move-result-object v6

    move-object v10, v6

    .line 323
    :goto_1bd
    iget-object v6, v1, Lorg/eclipse/jgit/api/MergeCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v6, v10}, Lorg/eclipse/jgit/lib/Repository;->writeMergeCommitMsg(Ljava/lang/String;)V

    .line 324
    iget-object v6, v1, Lorg/eclipse/jgit/api/MergeCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    new-array v13, v2, [Lorg/eclipse/jgit/lib/ObjectId;

    invoke-interface {v8}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v14

    aput-object v14, v13, v3

    invoke-static {v13}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v13

    invoke-virtual {v6, v13}, Lorg/eclipse/jgit/lib/Repository;->writeMergeHeads(Ljava/util/List;)V

    goto :goto_1e6

    .line 326
    :cond_1d4
    invoke-static {v5, v12, v9}, Lorg/eclipse/jgit/revwalk/RevWalkUtils;->find(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevCommit;)Ljava/util/List;

    move-result-object v13

    .line 328
    new-instance v14, Lorg/eclipse/jgit/merge/SquashMessageFormatter;

    invoke-direct {v14}, Lorg/eclipse/jgit/merge/SquashMessageFormatter;-><init>()V

    invoke-virtual {v14, v13, v6}, Lorg/eclipse/jgit/merge/SquashMessageFormatter;->format(Ljava/util/List;Lorg/eclipse/jgit/lib/Ref;)Ljava/lang/String;

    move-result-object v6

    .line 330
    iget-object v13, v1, Lorg/eclipse/jgit/api/MergeCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v13, v6}, Lorg/eclipse/jgit/lib/Repository;->writeSquashCommitMsg(Ljava/lang/String;)V

    .line 332
    :goto_1e6
    iget-object v6, v1, Lorg/eclipse/jgit/api/MergeCommand;->mergeStrategy:Lorg/eclipse/jgit/merge/MergeStrategy;

    iget-object v13, v1, Lorg/eclipse/jgit/api/MergeCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v6, v13}, Lorg/eclipse/jgit/merge/MergeStrategy;->newMerger(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/merge/Merger;

    move-result-object v6

    .line 333
    iget-object v13, v1, Lorg/eclipse/jgit/api/MergeCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-virtual {v6, v13}, Lorg/eclipse/jgit/merge/Merger;->setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 338
    instance-of v13, v6, Lorg/eclipse/jgit/merge/ResolveMerger;

    if-eqz v13, :cond_24e

    .line 339
    move-object v13, v6

    check-cast v13, Lorg/eclipse/jgit/merge/ResolveMerger;

    .line 340
    iget-object v14, v1, Lorg/eclipse/jgit/api/MergeCommand;->contentStrategy:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    invoke-virtual {v13, v14}, Lorg/eclipse/jgit/merge/ResolveMerger;->setContentMergeStrategy(Lorg/eclipse/jgit/merge/ContentMergeStrategy;)V

    const/4 v14, 0x3

    new-array v14, v14, [Ljava/lang/String;

    const-string v15, "BASE"

    aput-object v15, v14, v3

    aput-object v0, v14, v2

    .line 342
    invoke-interface {v8}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v14, v11

    .line 341
    invoke-virtual {v13, v14}, Lorg/eclipse/jgit/merge/ResolveMerger;->setCommitNames([Ljava/lang/String;)V

    .line 343
    new-instance v0, Lorg/eclipse/jgit/treewalk/FileTreeIterator;

    iget-object v8, v1, Lorg/eclipse/jgit/api/MergeCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v8}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    invoke-virtual {v13, v0}, Lorg/eclipse/jgit/merge/ResolveMerger;->setWorkingTreeIterator(Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;)V

    new-array v0, v11, [Lorg/eclipse/jgit/lib/AnyObjectId;

    aput-object v9, v0, v3

    aput-object v12, v0, v2

    .line 344
    invoke-virtual {v6, v0}, Lorg/eclipse/jgit/merge/Merger;->merge([Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v0

    .line 346
    invoke-virtual {v13}, Lorg/eclipse/jgit/merge/ResolveMerger;->getMergeResults()Ljava/util/Map;

    move-result-object v8

    .line 347
    invoke-virtual {v13}, Lorg/eclipse/jgit/merge/ResolveMerger;->getFailingPaths()Ljava/util/Map;

    move-result-object v14

    .line 348
    invoke-virtual {v13}, Lorg/eclipse/jgit/merge/ResolveMerger;->getUnmergedPaths()Ljava/util/List;

    move-result-object v15

    .line 349
    invoke-virtual {v13}, Lorg/eclipse/jgit/merge/ResolveMerger;->getModifiedFiles()Ljava/util/List;

    move-result-object v16

    invoke-interface/range {v16 .. v16}, Ljava/util/List;->isEmpty()Z

    move-result v16

    if-nez v16, :cond_249

    .line 350
    iget-object v2, v1, Lorg/eclipse/jgit/api/MergeCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    new-instance v3, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;

    .line 351
    invoke-virtual {v13}, Lorg/eclipse/jgit/merge/ResolveMerger;->getModifiedFiles()Ljava/util/List;

    move-result-object v13

    invoke-direct {v3, v13, v4}, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;-><init>(Ljava/util/Collection;Ljava/util/Collection;)V

    .line 350
    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/lib/Repository;->fireEvent(Lorg/eclipse/jgit/events/RepositoryEvent;)V

    :cond_249
    move-object/from16 v24, v8

    move-object/from16 v25, v14

    goto :goto_25f

    :cond_24e
    new-array v0, v11, [Lorg/eclipse/jgit/lib/AnyObjectId;

    const/4 v2, 0x0

    aput-object v9, v0, v2

    const/4 v2, 0x1

    aput-object v12, v0, v2

    .line 354
    invoke-virtual {v6, v0}, Lorg/eclipse/jgit/merge/Merger;->merge([Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v0

    move-object v15, v4

    move-object/from16 v24, v15

    move-object/from16 v25, v24

    :goto_25f
    const-string v2, ": Merge made by "

    .line 355
    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 356
    invoke-virtual {v5, v9, v12}, Lorg/eclipse/jgit/revwalk/RevWalk;->isMergedInto(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevCommit;)Z

    move-result v2

    if-nez v2, :cond_274

    .line 357
    iget-object v2, v1, Lorg/eclipse/jgit/api/MergeCommand;->mergeStrategy:Lorg/eclipse/jgit/merge/MergeStrategy;

    invoke-virtual {v2}, Lorg/eclipse/jgit/merge/MergeStrategy;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_279

    :cond_274
    const-string v2, "recursive"

    .line 359
    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_279
    const/16 v2, 0x2e

    .line 360
    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    if-eqz v0, :cond_36d

    .line 362
    new-instance v2, Lorg/eclipse/jgit/dircache/DirCacheCheckout;

    iget-object v0, v1, Lorg/eclipse/jgit/api/MergeCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    .line 363
    invoke-virtual {v9}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v3

    iget-object v8, v1, Lorg/eclipse/jgit/api/MergeCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v8}, Lorg/eclipse/jgit/lib/Repository;->lockDirCache()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v8

    .line 364
    invoke-virtual {v6}, Lorg/eclipse/jgit/merge/Merger;->getResultTreeId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v6

    .line 362
    invoke-direct {v2, v0, v3, v8, v6}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/dircache/DirCache;Lorg/eclipse/jgit/lib/ObjectId;)V
    :try_end_295
    .catchall {:try_start_1a2 .. :try_end_295} :catchall_3e9

    const/4 v3, 0x1

    .line 365
    :try_start_296
    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->setFailOnConflict(Z)V

    .line 366
    iget-object v0, v1, Lorg/eclipse/jgit/api/MergeCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 367
    invoke-virtual {v2}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->checkout()Z

    .line 372
    iget-object v0, v1, Lorg/eclipse/jgit/api/MergeCommand;->commit:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_2b4

    iget-object v0, v1, Lorg/eclipse/jgit/api/MergeCommand;->squash:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_2b4

    .line 373
    sget-object v0, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;->MERGED_SQUASHED_NOT_COMMITTED:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

    goto :goto_2b5

    :cond_2b4
    move-object v0, v4

    .line 375
    :goto_2b5
    iget-object v3, v1, Lorg/eclipse/jgit/api/MergeCommand;->commit:Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-nez v3, :cond_2c7

    iget-object v3, v1, Lorg/eclipse/jgit/api/MergeCommand;->squash:Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-nez v3, :cond_2c7

    .line 376
    sget-object v0, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;->MERGED_NOT_COMMITTED:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

    .line 378
    :cond_2c7
    iget-object v3, v1, Lorg/eclipse/jgit/api/MergeCommand;->commit:Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_31a

    iget-object v3, v1, Lorg/eclipse/jgit/api/MergeCommand;->squash:Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3
    :try_end_2d5
    .catchall {:try_start_296 .. :try_end_2d5} :catchall_36a

    if-nez v3, :cond_31a

    .line 379
    :try_start_2d7
    new-instance v3, Lorg/eclipse/jgit/api/Git;

    invoke-virtual/range {p0 .. p0}, Lorg/eclipse/jgit/api/MergeCommand;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v0

    invoke-direct {v3, v0}, Lorg/eclipse/jgit/api/Git;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_2e0
    .catchall {:try_start_2d7 .. :try_end_2e0} :catchall_30f

    .line 380
    :try_start_2e0
    invoke-virtual {v3}, Lorg/eclipse/jgit/api/Git;->commit()Lorg/eclipse/jgit/api/CommitCommand;

    move-result-object v0

    .line 381
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Lorg/eclipse/jgit/api/CommitCommand;->setReflogComment(Ljava/lang/String;)Lorg/eclipse/jgit/api/CommitCommand;

    move-result-object v0

    .line 382
    iget-boolean v6, v1, Lorg/eclipse/jgit/api/MergeCommand;->insertChangeId:Z

    invoke-virtual {v0, v6}, Lorg/eclipse/jgit/api/CommitCommand;->setInsertChangeId(Z)Lorg/eclipse/jgit/api/CommitCommand;

    move-result-object v0

    .line 383
    invoke-virtual {v0}, Lorg/eclipse/jgit/api/CommitCommand;->call()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->getId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0
    :try_end_2fa
    .catchall {:try_start_2e0 .. :try_end_2fa} :catchall_309

    .line 384
    :try_start_2fa
    invoke-virtual {v3}, Lorg/eclipse/jgit/api/Git;->close()V
    :try_end_2fd
    .catchall {:try_start_2fa .. :try_end_2fd} :catchall_30f

    .line 385
    :try_start_2fd
    sget-object v3, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;->MERGED:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

    .line 386
    invoke-virtual/range {p0 .. p0}, Lorg/eclipse/jgit/api/MergeCommand;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v6

    iget-object v7, v1, Lorg/eclipse/jgit/api/MergeCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-virtual {v6, v7}, Lorg/eclipse/jgit/lib/Repository;->autoGC(Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    :try_end_308
    .catchall {:try_start_2fd .. :try_end_308} :catchall_36a

    goto :goto_31c

    :catchall_309
    move-exception v0

    move-object v4, v0

    .line 384
    :try_start_30b
    invoke-virtual {v3}, Lorg/eclipse/jgit/api/Git;->close()V

    throw v4
    :try_end_30f
    .catchall {:try_start_30b .. :try_end_30f} :catchall_30f

    :catchall_30f
    move-exception v0

    if-eqz v4, :cond_318

    if-eq v4, v0, :cond_319

    :try_start_314
    invoke-virtual {v4, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_319

    :cond_318
    move-object v4, v0

    :cond_319
    :goto_319
    throw v4

    :cond_31a
    move-object v3, v0

    move-object v0, v4

    .line 388
    :goto_31c
    iget-object v6, v1, Lorg/eclipse/jgit/api/MergeCommand;->commit:Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    if-eqz v6, :cond_33f

    iget-object v6, v1, Lorg/eclipse/jgit/api/MergeCommand;->squash:Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    if-eqz v6, :cond_33f

    .line 389
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->squashCommitNotUpdatingHEAD:Ljava/lang/String;

    .line 390
    invoke-virtual {v9}, Lorg/eclipse/jgit/revwalk/RevCommit;->getId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    .line 391
    sget-object v6, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;->MERGED_SQUASHED:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

    move-object/from16 v25, v0

    move-object/from16 v19, v3

    move-object/from16 v22, v6

    goto :goto_345

    :cond_33f
    move-object/from16 v19, v0

    move-object/from16 v22, v3

    move-object/from16 v25, v4

    .line 393
    :goto_345
    new-instance v0, Lorg/eclipse/jgit/api/MergeResult;

    const/16 v20, 0x0

    new-array v3, v11, [Lorg/eclipse/jgit/lib/ObjectId;

    .line 394
    invoke-virtual {v9}, Lorg/eclipse/jgit/revwalk/RevCommit;->getId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v6

    const/4 v7, 0x0

    aput-object v6, v3, v7

    .line 395
    invoke-virtual {v12}, Lorg/eclipse/jgit/revwalk/RevCommit;->getId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v6

    const/4 v7, 0x1

    aput-object v6, v3, v7

    .line 396
    iget-object v6, v1, Lorg/eclipse/jgit/api/MergeCommand;->mergeStrategy:Lorg/eclipse/jgit/merge/MergeStrategy;

    const/16 v24, 0x0

    move-object/from16 v18, v0

    move-object/from16 v21, v3

    move-object/from16 v23, v6

    .line 393
    invoke-direct/range {v18 .. v25}, Lorg/eclipse/jgit/api/MergeResult;-><init>(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;[Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/api/MergeResult$MergeStatus;Lorg/eclipse/jgit/merge/MergeStrategy;Ljava/util/Map;Ljava/lang/String;)V
    :try_end_366
    .catchall {:try_start_314 .. :try_end_366} :catchall_36a

    .line 416
    :try_start_366
    invoke-virtual {v5}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_369
    .catchall {:try_start_366 .. :try_end_369} :catchall_3f0

    return-object v0

    :catchall_36a
    move-exception v0

    goto/16 :goto_3eb

    :cond_36d
    if-eqz v25, :cond_3a4

    .line 399
    :try_start_36f
    iget-object v0, v1, Lorg/eclipse/jgit/api/MergeCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0, v4}, Lorg/eclipse/jgit/lib/Repository;->writeMergeCommitMsg(Ljava/lang/String;)V

    .line 400
    iget-object v0, v1, Lorg/eclipse/jgit/api/MergeCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0, v4}, Lorg/eclipse/jgit/lib/Repository;->writeMergeHeads(Ljava/util/List;)V

    .line 401
    new-instance v0, Lorg/eclipse/jgit/api/MergeResult;

    const/16 v19, 0x0

    invoke-virtual {v6}, Lorg/eclipse/jgit/merge/Merger;->getBaseCommitId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v20

    new-array v2, v11, [Lorg/eclipse/jgit/lib/ObjectId;

    .line 402
    invoke-virtual {v9}, Lorg/eclipse/jgit/revwalk/RevCommit;->getId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    const/4 v6, 0x0

    aput-object v3, v2, v6

    .line 403
    invoke-virtual {v12}, Lorg/eclipse/jgit/revwalk/RevCommit;->getId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    const/4 v6, 0x1

    aput-object v3, v2, v6

    .line 404
    sget-object v22, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;->FAILED:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

    iget-object v3, v1, Lorg/eclipse/jgit/api/MergeCommand;->mergeStrategy:Lorg/eclipse/jgit/merge/MergeStrategy;

    const/16 v26, 0x0

    move-object/from16 v18, v0

    move-object/from16 v21, v2

    move-object/from16 v23, v3

    .line 401
    invoke-direct/range {v18 .. v26}, Lorg/eclipse/jgit/api/MergeResult;-><init>(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;[Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/api/MergeResult$MergeStatus;Lorg/eclipse/jgit/merge/MergeStrategy;Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;)V
    :try_end_3a0
    .catchall {:try_start_36f .. :try_end_3a0} :catchall_3e9

    .line 416
    :try_start_3a0
    invoke-virtual {v5}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_3a3
    .catchall {:try_start_3a0 .. :try_end_3a3} :catchall_3f2

    return-object v0

    .line 407
    :cond_3a4
    :try_start_3a4
    new-instance v0, Lorg/eclipse/jgit/merge/MergeMessageFormatter;

    invoke-direct {v0}, Lorg/eclipse/jgit/merge/MergeMessageFormatter;-><init>()V

    .line 408
    invoke-virtual {v0, v10, v15}, Lorg/eclipse/jgit/merge/MergeMessageFormatter;->formatWithConflicts(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    .line 409
    iget-object v2, v1, Lorg/eclipse/jgit/api/MergeCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/lib/Repository;->writeMergeCommitMsg(Ljava/lang/String;)V

    .line 410
    new-instance v0, Lorg/eclipse/jgit/api/MergeResult;

    const/16 v19, 0x0

    invoke-virtual {v6}, Lorg/eclipse/jgit/merge/Merger;->getBaseCommitId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v20

    new-array v2, v11, [Lorg/eclipse/jgit/lib/ObjectId;

    .line 411
    invoke-virtual {v9}, Lorg/eclipse/jgit/revwalk/RevCommit;->getId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    const/4 v6, 0x0

    aput-object v3, v2, v6

    .line 412
    invoke-virtual {v12}, Lorg/eclipse/jgit/revwalk/RevCommit;->getId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    const/4 v6, 0x1

    aput-object v3, v2, v6

    .line 413
    sget-object v22, Lorg/eclipse/jgit/api/MergeResult$MergeStatus;->CONFLICTING:Lorg/eclipse/jgit/api/MergeResult$MergeStatus;

    iget-object v3, v1, Lorg/eclipse/jgit/api/MergeCommand;->mergeStrategy:Lorg/eclipse/jgit/merge/MergeStrategy;

    const/16 v25, 0x0

    move-object/from16 v18, v0

    move-object/from16 v21, v2

    move-object/from16 v23, v3

    .line 410
    invoke-direct/range {v18 .. v25}, Lorg/eclipse/jgit/api/MergeResult;-><init>(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;[Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/api/MergeResult$MergeStatus;Lorg/eclipse/jgit/merge/MergeStrategy;Ljava/util/Map;Ljava/lang/String;)V
    :try_end_3d9
    .catchall {:try_start_3a4 .. :try_end_3d9} :catchall_3e9

    .line 416
    :try_start_3d9
    invoke-virtual {v5}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_3dc
    .catchall {:try_start_3d9 .. :try_end_3dc} :catchall_3f2

    return-object v0

    .line 230
    :cond_3dd
    :try_start_3dd
    new-instance v0, Lorg/eclipse/jgit/api/errors/NoHeadException;

    .line 231
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->commitOnRepoWithoutHEADCurrentlyNotSupported:Ljava/lang/String;

    .line 230
    invoke-direct {v0, v2}, Lorg/eclipse/jgit/api/errors/NoHeadException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_3e9
    .catchall {:try_start_3dd .. :try_end_3e9} :catchall_3e9

    :catchall_3e9
    move-exception v0

    move-object v2, v4

    :goto_3eb
    move-object v4, v0

    .line 416
    :goto_3ec
    :try_start_3ec
    invoke-virtual {v5}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v4
    :try_end_3f0
    .catchall {:try_start_3ec .. :try_end_3f0} :catchall_3f0

    :catchall_3f0
    move-exception v0

    goto :goto_3f4

    :catchall_3f2
    move-exception v0

    move-object v2, v4

    :goto_3f4
    if-eqz v4, :cond_3fc

    if-eq v4, v0, :cond_3fd

    :try_start_3f8
    invoke-virtual {v4, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_3fd

    :cond_3fc
    move-object v4, v0

    :cond_3fd
    :goto_3fd
    throw v4
    :try_end_3fe
    .catch Lorg/eclipse/jgit/errors/CheckoutConflictException; {:try_start_3f8 .. :try_end_3fe} :catch_415
    .catch Ljava/io/IOException; {:try_start_3f8 .. :try_end_3fe} :catch_3fe

    :catch_3fe
    move-exception v0

    .line 421
    new-instance v2, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 423
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->exceptionCaughtDuringExecutionOfMergeCommand:Ljava/lang/String;

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v0, v4, v5

    .line 422
    invoke-static {v3, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 421
    invoke-direct {v2, v3, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    :catch_415
    move-exception v0

    if-nez v2, :cond_41d

    .line 418
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v2

    goto :goto_421

    :cond_41d
    invoke-virtual {v2}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->getConflicts()Ljava/util/List;

    move-result-object v2

    .line 419
    :goto_421
    new-instance v3, Lorg/eclipse/jgit/api/errors/CheckoutConflictException;

    invoke-direct {v3, v2, v0}, Lorg/eclipse/jgit/api/errors/CheckoutConflictException;-><init>(Ljava/util/List;Lorg/eclipse/jgit/errors/CheckoutConflictException;)V

    throw v3
.end method

.method public include(Ljava/lang/String;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/api/MergeCommand;
    .registers 5

    .line 543
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;

    sget-object v1, Lorg/eclipse/jgit/lib/Ref$Storage;->LOOSE:Lorg/eclipse/jgit/lib/Ref$Storage;

    .line 544
    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/AnyObjectId;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p2

    invoke-direct {v0, v1, p1, p2}, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 543
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/api/MergeCommand;->include(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/api/MergeCommand;

    move-result-object p1

    return-object p1
.end method

.method public include(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/api/MergeCommand;
    .registers 3

    .line 530
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lorg/eclipse/jgit/api/MergeCommand;->include(Ljava/lang/String;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/api/MergeCommand;

    move-result-object p1

    return-object p1
.end method

.method public include(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/api/MergeCommand;
    .registers 3

    .line 517
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/MergeCommand;->checkCallable()V

    .line 518
    iget-object v0, p0, Lorg/eclipse/jgit/api/MergeCommand;->commits:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public setCommit(Z)Lorg/eclipse/jgit/api/MergeCommand;
    .registers 2

    .line 604
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/api/MergeCommand;->commit:Ljava/lang/Boolean;

    return-object p0
.end method

.method public setContentMergeStrategy(Lorg/eclipse/jgit/merge/ContentMergeStrategy;)Lorg/eclipse/jgit/api/MergeCommand;
    .registers 2

    .line 504
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/MergeCommand;->checkCallable()V

    .line 505
    iput-object p1, p0, Lorg/eclipse/jgit/api/MergeCommand;->contentStrategy:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    return-object p0
.end method

.method public setFastForward(Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;)Lorg/eclipse/jgit/api/MergeCommand;
    .registers 2
    .param p1    # Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    .line 582
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/MergeCommand;->checkCallable()V

    .line 583
    iput-object p1, p0, Lorg/eclipse/jgit/api/MergeCommand;->fastForwardMode:Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

    return-object p0
.end method

.method public setInsertChangeId(Z)Lorg/eclipse/jgit/api/MergeCommand;
    .registers 2

    .line 634
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/MergeCommand;->checkCallable()V

    .line 635
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/MergeCommand;->insertChangeId:Z

    return-object p0
.end method

.method public setMessage(Ljava/lang/String;)Lorg/eclipse/jgit/api/MergeCommand;
    .registers 2

    .line 618
    iput-object p1, p0, Lorg/eclipse/jgit/api/MergeCommand;->message:Ljava/lang/String;

    return-object p0
.end method

.method public setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/api/MergeCommand;
    .registers 2

    if-nez p1, :cond_4

    .line 651
    sget-object p1, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    .line 653
    :cond_4
    iput-object p1, p0, Lorg/eclipse/jgit/api/MergeCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    return-object p0
.end method

.method public setSquash(Z)Lorg/eclipse/jgit/api/MergeCommand;
    .registers 2

    .line 564
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/MergeCommand;->checkCallable()V

    .line 565
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/api/MergeCommand;->squash:Ljava/lang/Boolean;

    return-object p0
.end method

.method public setStrategy(Lorg/eclipse/jgit/merge/MergeStrategy;)Lorg/eclipse/jgit/api/MergeCommand;
    .registers 2

    .line 488
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/MergeCommand;->checkCallable()V

    .line 489
    iput-object p1, p0, Lorg/eclipse/jgit/api/MergeCommand;->mergeStrategy:Lorg/eclipse/jgit/merge/MergeStrategy;

    return-object p0
.end method

###### Class org.eclipse.jgit.api.MergeCommand.ConflictStyle (org.eclipse.jgit.api.MergeCommand$ConflictStyle)
.class public final enum Lorg/eclipse/jgit/api/MergeCommand$ConflictStyle;
.super Ljava/lang/Enum;
.source "MergeCommand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/MergeCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ConflictStyle"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/api/MergeCommand$ConflictStyle;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum DIFF3:Lorg/eclipse/jgit/api/MergeCommand$ConflictStyle;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/api/MergeCommand$ConflictStyle;

.field public static final enum MERGE:Lorg/eclipse/jgit/api/MergeCommand$ConflictStyle;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 96
    new-instance v0, Lorg/eclipse/jgit/api/MergeCommand$ConflictStyle;

    const-string v1, "MERGE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/api/MergeCommand$ConflictStyle;-><init>(Ljava/lang/String;I)V

    .line 97
    sput-object v0, Lorg/eclipse/jgit/api/MergeCommand$ConflictStyle;->MERGE:Lorg/eclipse/jgit/api/MergeCommand$ConflictStyle;

    .line 99
    new-instance v1, Lorg/eclipse/jgit/api/MergeCommand$ConflictStyle;

    const-string v3, "DIFF3"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/api/MergeCommand$ConflictStyle;-><init>(Ljava/lang/String;I)V

    .line 100
    sput-object v1, Lorg/eclipse/jgit/api/MergeCommand$ConflictStyle;->DIFF3:Lorg/eclipse/jgit/api/MergeCommand$ConflictStyle;

    const/4 v3, 0x2

    new-array v3, v3, [Lorg/eclipse/jgit/api/MergeCommand$ConflictStyle;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    .line 94
    sput-object v3, Lorg/eclipse/jgit/api/MergeCommand$ConflictStyle;->ENUM$VALUES:[Lorg/eclipse/jgit/api/MergeCommand$ConflictStyle;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 94
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/api/MergeCommand$ConflictStyle;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/api/MergeCommand$ConflictStyle;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/api/MergeCommand$ConflictStyle;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/api/MergeCommand$ConflictStyle;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/api/MergeCommand$ConflictStyle;->ENUM$VALUES:[Lorg/eclipse/jgit/api/MergeCommand$ConflictStyle;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/api/MergeCommand$ConflictStyle;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method

###### Class org.eclipse.jgit.api.MergeCommand.FastForwardMode (org.eclipse.jgit.api.MergeCommand$FastForwardMode)
.class public final enum Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;
.super Ljava/lang/Enum;
.source "MergeCommand.java"

# interfaces
.implements Lorg/eclipse/jgit/lib/Config$ConfigEnum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/MergeCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "FastForwardMode"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;",
        ">;",
        "Lorg/eclipse/jgit/lib/Config$ConfigEnum;"
    }
.end annotation


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$api$MergeCommand$FastForwardMode$Merge:[I

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

.field public static final enum FF:Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

.field public static final enum FF_ONLY:Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

.field public static final enum NO_FF:Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$api$MergeCommand$FastForwardMode$Merge()[I
    .registers 3

    .line 108
    sget-object v0, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;->$SWITCH_TABLE$org$eclipse$jgit$api$MergeCommand$FastForwardMode$Merge:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;->values()[Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;->FALSE:Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;

    invoke-virtual {v1}, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;->ONLY:Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;

    invoke-virtual {v1}, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v1, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;->TRUE:Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;

    invoke-virtual {v1}, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_27} :catch_27

    :catch_27
    sput-object v0, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;->$SWITCH_TABLE$org$eclipse$jgit$api$MergeCommand$FastForwardMode$Merge:[I

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 7

    .line 109
    new-instance v0, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

    const-string v1, "FF"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;-><init>(Ljava/lang/String;I)V

    .line 113
    sput-object v0, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;->FF:Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

    .line 114
    new-instance v1, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

    const-string v3, "NO_FF"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;-><init>(Ljava/lang/String;I)V

    .line 118
    sput-object v1, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;->NO_FF:Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

    .line 119
    new-instance v3, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

    const-string v5, "FF_ONLY"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;-><init>(Ljava/lang/String;I)V

    .line 123
    sput-object v3, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;->FF_ONLY:Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

    const/4 v5, 0x3

    new-array v5, v5, [Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    .line 108
    sput-object v5, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;->ENUM$VALUES:[Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 108
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

    return-object p0
.end method

.method public static valueOf(Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;)Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;
    .registers 2

    .line 186
    invoke-static {}, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;->$SWITCH_TABLE$org$eclipse$jgit$api$MergeCommand$FastForwardMode$Merge()[I

    move-result-object v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x2

    if-eq p0, v0, :cond_16

    const/4 v0, 0x3

    if-eq p0, v0, :cond_13

    .line 192
    sget-object p0, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;->FF:Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

    return-object p0

    .line 190
    :cond_13
    sget-object p0, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;->FF_ONLY:Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

    return-object p0

    .line 188
    :cond_16
    sget-object p0, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;->NO_FF:Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;->ENUM$VALUES:[Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method


# virtual methods
.method public matchConfigValue(Ljava/lang/String;)Z
    .registers 5

    .line 132
    invoke-static {p1}, Lorg/eclipse/jgit/util/StringUtils;->isEmptyOrNull(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    :cond_8
    const-string v0, "--"

    .line 134
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_11

    return v1

    .line 136
    :cond_11
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;->name()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const/16 v1, 0x2d

    const/16 v2, 0x5f

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public toConfigValue()Ljava/lang/String;
    .registers 5

    .line 127
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "--"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;->name()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x5f

    const/16 v3, 0x2d

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.api.MergeCommand.FastForwardMode.Merge (org.eclipse.jgit.api.MergeCommand$FastForwardMode$Merge)
.class public final enum Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;
.super Ljava/lang/Enum;
.source "MergeCommand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Merge"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;",
        ">;"
    }
.end annotation


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$api$MergeCommand$FastForwardMode:[I

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;

.field public static final enum FALSE:Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;

.field public static final enum ONLY:Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;

.field public static final enum TRUE:Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$api$MergeCommand$FastForwardMode()[I
    .registers 3

    .line 143
    sget-object v0, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;->$SWITCH_TABLE$org$eclipse$jgit$api$MergeCommand$FastForwardMode:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;->values()[Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;->FF:Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

    invoke-virtual {v1}, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;->FF_ONLY:Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

    invoke-virtual {v1}, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v1, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;->NO_FF:Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

    invoke-virtual {v1}, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_27} :catch_27

    :catch_27
    sput-object v0, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;->$SWITCH_TABLE$org$eclipse$jgit$api$MergeCommand$FastForwardMode:[I

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 7

    .line 144
    new-instance v0, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;

    const-string v1, "TRUE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;-><init>(Ljava/lang/String;I)V

    .line 147
    sput-object v0, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;->TRUE:Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;

    .line 148
    new-instance v1, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;

    const-string v3, "FALSE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;-><init>(Ljava/lang/String;I)V

    .line 151
    sput-object v1, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;->FALSE:Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;

    .line 152
    new-instance v3, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;

    const-string v5, "ONLY"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;-><init>(Ljava/lang/String;I)V

    .line 155
    sput-object v3, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;->ONLY:Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;

    const/4 v5, 0x3

    new-array v5, v5, [Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    .line 143
    sput-object v5, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;->ENUM$VALUES:[Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 143
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;

    return-object p0
.end method

.method public static valueOf(Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;)Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;
    .registers 2

    .line 166
    invoke-static {}, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;->$SWITCH_TABLE$org$eclipse$jgit$api$MergeCommand$FastForwardMode()[I

    move-result-object v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x2

    if-eq p0, v0, :cond_16

    const/4 v0, 0x3

    if-eq p0, v0, :cond_13

    .line 172
    sget-object p0, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;->TRUE:Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;

    return-object p0

    .line 170
    :cond_13
    sget-object p0, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;->ONLY:Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;

    return-object p0

    .line 168
    :cond_16
    sget-object p0, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;->FALSE:Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;->ENUM$VALUES:[Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
