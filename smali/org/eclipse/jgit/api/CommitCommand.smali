###### Class org.eclipse.jgit.api.CommitCommand (org.eclipse.jgit.api.CommitCommand)
.class public Lorg/eclipse/jgit/api/CommitCommand;
.super Lorg/eclipse/jgit/api/GitCommand;
.source "CommitCommand.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/GitCommand<",
        "Lorg/eclipse/jgit/revwalk/RevCommit;",
        ">;"
    }
.end annotation


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result:[I

.field private static final log:Lorg/slf4j/Logger;


# instance fields
.field private all:Z

.field private allowEmpty:Ljava/lang/Boolean;

.field private amend:Z

.field private author:Lorg/eclipse/jgit/lib/PersonIdent;

.field private committer:Lorg/eclipse/jgit/lib/PersonIdent;

.field private credentialsProvider:Lorg/eclipse/jgit/transport/CredentialsProvider;

.field private gpgConfig:Lorg/eclipse/jgit/lib/GpgConfig;

.field private gpgSigner:Lorg/eclipse/jgit/lib/GpgSigner;

.field private hookErrRedirect:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/io/PrintStream;",
            ">;"
        }
    .end annotation
.end field

.field private hookOutRedirect:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/io/PrintStream;",
            ">;"
        }
    .end annotation
.end field

.field private insertChangeId:Z

.field private message:Ljava/lang/String;

.field private noVerify:Z

.field private only:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private onlyProcessed:[Z

.field private parents:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation
.end field

.field private reflogComment:Ljava/lang/String;

.field private signCommit:Ljava/lang/Boolean;

.field private signingKey:Ljava/lang/String;

.field private useDefaultReflogMessage:Z


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result()[I
    .registers 3

    .line 85
    sget-object v0, Lorg/eclipse/jgit/api/CommitCommand;->$SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result:[I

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
    sput-object v0, Lorg/eclipse/jgit/api/CommitCommand;->$SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result:[I

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 87
    const-class v0, Lorg/eclipse/jgit/api/CommitCommand;

    invoke-static {v0}, Lorg/slf4j/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/slf4j/Logger;

    move-result-object v0

    .line 86
    sput-object v0, Lorg/eclipse/jgit/api/CommitCommand;->log:Lorg/slf4j/Logger;

    return-void
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 3

    .line 143
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/GitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 97
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->only:Ljava/util/List;

    .line 109
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->parents:Ljava/util/List;

    const/4 p1, 0x1

    .line 113
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->useDefaultReflogMessage:Z

    .line 120
    new-instance p1, Ljava/util/HashMap;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Ljava/util/HashMap;-><init>(I)V

    iput-object p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->hookOutRedirect:Ljava/util/HashMap;

    .line 122
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1, v0}, Ljava/util/HashMap;-><init>(I)V

    iput-object p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->hookErrRedirect:Ljava/util/HashMap;

    .line 144
    invoke-static {}, Lorg/eclipse/jgit/transport/CredentialsProvider;->getDefault()Lorg/eclipse/jgit/transport/CredentialsProvider;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->credentialsProvider:Lorg/eclipse/jgit/transport/CredentialsProvider;

    return-void
.end method

.method private checkIfEmpty(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/EmptyCommitException;,
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p2, :cond_28

    .line 278
    iget-object v0, p0, Lorg/eclipse/jgit/api/CommitCommand;->allowEmpty:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_28

    .line 279
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1

    .line 280
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    .line 281
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object p1

    invoke-virtual {p3, p1}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1

    if-nez p1, :cond_1c

    goto :goto_28

    .line 282
    :cond_1c
    new-instance p1, Lorg/eclipse/jgit/api/errors/EmptyCommitException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->emptyCommit:Ljava/lang/String;

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/api/errors/EmptyCommitException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_28
    :goto_28
    return-void
.end method

.method private createTemporaryIndex(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/dircache/DirCache;Lorg/eclipse/jgit/revwalk/RevWalk;)Lorg/eclipse/jgit/dircache/DirCache;
    .registers 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    .line 377
    invoke-virtual/range {p2 .. p2}, Lorg/eclipse/jgit/dircache/DirCache;->builder()Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    move-result-object v2

    .line 381
    invoke-static {}, Lorg/eclipse/jgit/dircache/DirCache;->newInCore()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v3

    .line 382
    invoke-virtual {v3}, Lorg/eclipse/jgit/dircache/DirCache;->builder()Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    move-result-object v4

    .line 384
    iget-object v5, v1, Lorg/eclipse/jgit/api/CommitCommand;->only:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    new-array v5, v5, [Z

    iput-object v5, v1, Lorg/eclipse/jgit/api/CommitCommand;->onlyProcessed:[Z

    .line 387
    :try_start_1a
    new-instance v6, Lorg/eclipse/jgit/treewalk/TreeWalk;

    iget-object v7, v1, Lorg/eclipse/jgit/api/CommitCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v6, v7}, Lorg/eclipse/jgit/treewalk/TreeWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_21
    .catchall {:try_start_1a .. :try_end_21} :catchall_1ce

    .line 388
    :try_start_21
    sget-object v7, Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;->CHECKIN_OP:Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;

    invoke-virtual {v6, v7}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setOperationType(Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;)V

    .line 390
    new-instance v7, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;

    invoke-direct {v7, v2}, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;-><init>(Lorg/eclipse/jgit/dircache/DirCacheBuilder;)V

    invoke-virtual {v6, v7}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    move-result v7

    .line 391
    new-instance v8, Lorg/eclipse/jgit/treewalk/FileTreeIterator;

    iget-object v9, v1, Lorg/eclipse/jgit/api/CommitCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v8, v9}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    const/4 v9, 0x0

    .line 392
    invoke-virtual {v8, v6, v9}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->setDirCacheIterator(Lorg/eclipse/jgit/treewalk/TreeWalk;I)V

    .line 393
    invoke-virtual {v6, v8}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    move-result v8

    const/4 v10, -0x1

    if-eqz v0, :cond_4c

    move-object/from16 v11, p3

    .line 396
    invoke-virtual {v11, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseTree(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v0

    invoke-virtual {v6, v0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/lib/AnyObjectId;)I

    move-result v0

    goto :goto_4d

    :cond_4c
    move v0, v10

    :goto_4d
    const/4 v11, 0x1

    .line 397
    invoke-virtual {v6, v11}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setRecursive(Z)V

    move v12, v11

    const/4 v13, 0x0

    const/4 v14, 0x0

    .line 400
    :goto_54
    invoke-virtual {v6}, Lorg/eclipse/jgit/treewalk/TreeWalk;->next()Z

    move-result v15
    :try_end_58
    .catchall {:try_start_21 .. :try_end_58} :catchall_1c6

    if-nez v15, :cond_a2

    .line 502
    :try_start_5a
    invoke-virtual {v6}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V
    :try_end_5d
    .catchall {:try_start_5a .. :try_end_5d} :catchall_1ce

    move v0, v9

    .line 506
    :goto_5e
    iget-object v5, v1, Lorg/eclipse/jgit/api/CommitCommand;->onlyProcessed:[Z

    array-length v6, v5

    if-lt v0, v6, :cond_81

    if-eqz v12, :cond_7a

    .line 512
    iget-object v0, v1, Lorg/eclipse/jgit/api/CommitCommand;->allowEmpty:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_6e

    goto :goto_7a

    .line 515
    :cond_6e
    new-instance v0, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->emptyCommit:Ljava/lang/String;

    invoke-direct {v0, v2}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 518
    :cond_7a
    :goto_7a
    invoke-virtual {v2}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->commit()Z

    .line 520
    invoke-virtual {v4}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->finish()V

    return-object v3

    .line 507
    :cond_81
    aget-boolean v5, v5, v0

    if-eqz v5, :cond_88

    add-int/lit8 v0, v0, 0x1

    goto :goto_5e

    .line 508
    :cond_88
    new-instance v2, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 509
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->entryNotFoundByPath:Ljava/lang/String;

    new-array v4, v11, [Ljava/lang/Object;

    iget-object v5, v1, Lorg/eclipse/jgit/api/CommitCommand;->only:Ljava/util/List;

    invoke-interface {v5, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    aput-object v0, v4, v9

    .line 508
    invoke-static {v3, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 401
    :cond_a2
    :try_start_a2
    invoke-virtual {v6}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getPathString()Ljava/lang/String;

    move-result-object v15

    .line 403
    invoke-direct {v1, v15}, Lorg/eclipse/jgit/api/CommitCommand;->lookupOnly(Ljava/lang/String;)I

    move-result v16

    if-eq v0, v10, :cond_b5

    .line 407
    const-class v5, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    invoke-virtual {v6, v0, v5}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v5

    check-cast v5, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    goto :goto_b6

    :cond_b5
    const/4 v5, 0x0

    .line 410
    :goto_b6
    const-class v9, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    .line 409
    invoke-virtual {v6, v7, v9}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v9

    check-cast v9, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    if-ltz v16, :cond_197

    .line 416
    const-class v10, Lorg/eclipse/jgit/treewalk/FileTreeIterator;

    .line 415
    invoke-virtual {v6, v8, v10}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v10

    check-cast v10, Lorg/eclipse/jgit/treewalk/FileTreeIterator;

    if-nez v9, :cond_cf

    if-nez v5, :cond_cf

    const/16 v17, 0x0

    goto :goto_d1

    :cond_cf
    move/from16 v17, v11

    :goto_d1
    if-nez v17, :cond_da

    :goto_d3
    move/from16 v17, v0

    move v10, v11

    move/from16 p1, v12

    goto/16 :goto_1bd

    .line 425
    :cond_da
    invoke-virtual {v15, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_e1

    goto :goto_d3

    :cond_e1
    if-eqz v10, :cond_183

    .line 433
    new-instance v13, Lorg/eclipse/jgit/dircache/DirCacheEntry;

    invoke-direct {v13, v15}, Lorg/eclipse/jgit/dircache/DirCacheEntry;-><init>(Ljava/lang/String;)V

    move/from16 p1, v12

    .line 434
    invoke-virtual {v10}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->getEntryLength()J

    move-result-wide v11

    .line 435
    invoke-virtual {v13, v11, v12}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setLength(J)V

    .line 436
    invoke-virtual {v10}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->getEntryLastModifiedInstant()Ljava/time/Instant;

    move-result-object v11

    invoke-virtual {v13, v11}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setLastModified(Ljava/time/Instant;)V

    .line 437
    invoke-virtual {v10, v9}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->getIndexFileMode(Lorg/eclipse/jgit/dircache/DirCacheIterator;)Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v11

    invoke-virtual {v13, v11}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setFileMode(Lorg/eclipse/jgit/lib/FileMode;)V

    if-eqz v9, :cond_107

    .line 440
    invoke-virtual {v10, v9}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->idEqual(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Z

    move-result v9

    if-nez v9, :cond_110

    :cond_107
    if-eqz v5, :cond_112

    .line 441
    invoke-virtual {v10, v5}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->idEqual(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Z

    move-result v9

    if-nez v9, :cond_110

    goto :goto_112

    :cond_110
    const/4 v9, 0x1

    goto :goto_113

    :cond_112
    :goto_112
    const/4 v9, 0x0

    :goto_113
    if-eqz v9, :cond_11d

    .line 443
    invoke-virtual {v10}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->getEntryObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v9

    invoke-virtual {v13, v9}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    goto :goto_130

    .line 445
    :cond_11d
    sget-object v9, Lorg/eclipse/jgit/lib/FileMode;->GITLINK:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {v13}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_133

    .line 446
    invoke-virtual {v10}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->getEntryObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v9

    invoke-virtual {v13, v9}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    :goto_130
    move/from16 v17, v0

    goto :goto_152

    :cond_133
    if-nez v14, :cond_13b

    .line 450
    iget-object v9, v1, Lorg/eclipse/jgit/api/CommitCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v9}, Lorg/eclipse/jgit/lib/Repository;->newObjectInserter()Lorg/eclipse/jgit/lib/ObjectInserter;

    move-result-object v14

    .line 452
    :cond_13b
    invoke-virtual {v10}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->getEntryContentLength()J

    move-result-wide v11
    :try_end_13f
    .catchall {:try_start_a2 .. :try_end_13f} :catchall_1c6

    .line 454
    :try_start_13f
    invoke-virtual {v10}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->openEntryStream()Ljava/io/InputStream;

    move-result-object v9
    :try_end_143
    .catchall {:try_start_13f .. :try_end_143} :catchall_177

    move/from16 v17, v0

    const/4 v0, 0x3

    .line 455
    :try_start_146
    invoke-virtual {v14, v0, v11, v12, v9}, Lorg/eclipse/jgit/lib/ObjectInserter;->insert(IJLjava/io/InputStream;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-virtual {v13, v0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V
    :try_end_14d
    .catchall {:try_start_146 .. :try_end_14d} :catchall_16d

    if-eqz v9, :cond_152

    .line 458
    :try_start_14f
    invoke-virtual {v9}, Ljava/io/InputStream;->close()V
    :try_end_152
    .catchall {:try_start_14f .. :try_end_152} :catchall_177

    .line 463
    :cond_152
    :goto_152
    :try_start_152
    invoke-virtual {v2, v13}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->add(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V

    .line 465
    invoke-virtual {v4, v13}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->add(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V

    if-eqz p1, :cond_18d

    if-eqz v5, :cond_18b

    .line 468
    invoke-virtual {v5, v10}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->idEqual(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Z

    move-result v0

    if-eqz v0, :cond_18b

    .line 469
    invoke-virtual {v5}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getEntryRawMode()I

    move-result v0

    .line 470
    invoke-virtual {v10}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->getEntryRawMode()I

    move-result v5
    :try_end_16a
    .catchall {:try_start_152 .. :try_end_16a} :catchall_1c6

    if-eq v0, v5, :cond_18d

    goto :goto_18b

    :catchall_16d
    move-exception v0

    move-object v5, v0

    if-eqz v9, :cond_174

    .line 458
    :try_start_171
    invoke-virtual {v9}, Ljava/io/InputStream;->close()V

    :cond_174
    throw v5
    :try_end_175
    .catchall {:try_start_171 .. :try_end_175} :catchall_175

    :catchall_175
    move-exception v0

    goto :goto_179

    :catchall_177
    move-exception v0

    const/4 v5, 0x0

    :goto_179
    if-eqz v5, :cond_181

    if-eq v5, v0, :cond_182

    :try_start_17d
    invoke-virtual {v5, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_182

    :cond_181
    move-object v5, v0

    :cond_182
    :goto_182
    throw v5

    :cond_183
    move/from16 v17, v0

    move/from16 p1, v12

    if-eqz p1, :cond_18d

    if-eqz v5, :cond_18d

    :cond_18b
    :goto_18b
    const/4 v12, 0x0

    goto :goto_18f

    :cond_18d
    move/from16 v12, p1

    .line 483
    :goto_18f
    iget-object v0, v1, Lorg/eclipse/jgit/api/CommitCommand;->onlyProcessed:[Z

    const/4 v10, 0x1

    aput-boolean v10, v0, v16

    move v11, v10

    move-object v13, v15

    goto :goto_1c0

    :cond_197
    move/from16 v17, v0

    move v10, v11

    move/from16 p1, v12

    if-eqz v5, :cond_1b4

    .line 489
    new-instance v0, Lorg/eclipse/jgit/dircache/DirCacheEntry;

    invoke-direct {v0, v15}, Lorg/eclipse/jgit/dircache/DirCacheEntry;-><init>(Ljava/lang/String;)V

    .line 490
    invoke-virtual {v5}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getEntryObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v11

    invoke-virtual {v0, v11}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 491
    invoke-virtual {v5}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getEntryFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v5

    invoke-virtual {v0, v5}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setFileMode(Lorg/eclipse/jgit/lib/FileMode;)V

    .line 494
    invoke-virtual {v4, v0}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->add(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V

    :cond_1b4
    if-eqz v9, :cond_1bd

    .line 499
    invoke-virtual {v9}, Lorg/eclipse/jgit/dircache/DirCacheIterator;->getDirCacheEntry()Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object v0

    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->add(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V
    :try_end_1bd
    .catchall {:try_start_17d .. :try_end_1bd} :catchall_1c6

    :cond_1bd
    :goto_1bd
    move/from16 v12, p1

    move v11, v10

    :goto_1c0
    move/from16 v0, v17

    const/4 v9, 0x0

    const/4 v10, -0x1

    goto/16 :goto_54

    :catchall_1c6
    move-exception v0

    move-object v5, v0

    .line 502
    :try_start_1c8
    invoke-virtual {v6}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V

    throw v5
    :try_end_1cc
    .catchall {:try_start_1c8 .. :try_end_1cc} :catchall_1cc

    :catchall_1cc
    move-exception v0

    goto :goto_1d0

    :catchall_1ce
    move-exception v0

    const/4 v5, 0x0

    :goto_1d0
    if-eqz v5, :cond_1d8

    if-eq v5, v0, :cond_1d9

    invoke-virtual {v5, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_1d9

    :cond_1d8
    move-object v5, v0

    :cond_1d9
    :goto_1d9
    throw v5
.end method

.method private insertChangeId(Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 7

    .line 360
    iget-object v0, p0, Lorg/eclipse/jgit/api/CommitCommand;->parents:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_12

    .line 361
    iget-object v0, p0, Lorg/eclipse/jgit/api/CommitCommand;->parents:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/ObjectId;

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    .line 363
    :goto_13
    iget-object v1, p0, Lorg/eclipse/jgit/api/CommitCommand;->author:Lorg/eclipse/jgit/lib/PersonIdent;

    iget-object v2, p0, Lorg/eclipse/jgit/api/CommitCommand;->committer:Lorg/eclipse/jgit/lib/PersonIdent;

    iget-object v3, p0, Lorg/eclipse/jgit/api/CommitCommand;->message:Ljava/lang/String;

    .line 362
    invoke-static {p1, v0, v1, v2, v3}, Lorg/eclipse/jgit/util/ChangeIdUtil;->computeChangeId(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/PersonIdent;Lorg/eclipse/jgit/lib/PersonIdent;Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    .line 364
    iget-object v0, p0, Lorg/eclipse/jgit/api/CommitCommand;->message:Ljava/lang/String;

    invoke-static {v0, p1}, Lorg/eclipse/jgit/util/ChangeIdUtil;->insertId(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/api/CommitCommand;->message:Ljava/lang/String;

    if-eqz p1, :cond_5f

    .line 366
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\nChange-Id: I"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 367
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/ObjectId;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 368
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectId;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 366
    invoke-virtual {v0, v1, p1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->message:Ljava/lang/String;

    :cond_5f
    return-void
.end method

.method private isMergeDuringRebase(Lorg/eclipse/jgit/lib/RepositoryState;)Z
    .registers 8

    .line 635
    sget-object v0, Lorg/eclipse/jgit/lib/RepositoryState;->REBASING_INTERACTIVE:Lorg/eclipse/jgit/lib/RepositoryState;

    const/4 v1, 0x0

    if-eq p1, v0, :cond_a

    .line 636
    sget-object v0, Lorg/eclipse/jgit/lib/RepositoryState;->REBASING_MERGE:Lorg/eclipse/jgit/lib/RepositoryState;

    if-eq p1, v0, :cond_a

    return v1

    :cond_a
    const/4 p1, 0x1

    .line 639
    :try_start_b
    iget-object v0, p0, Lorg/eclipse/jgit/api/CommitCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->readMergeHeads()Ljava/util/List;

    move-result-object v0
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_11} :catch_15

    if-eqz v0, :cond_14

    return p1

    :cond_14
    return v1

    :catch_15
    move-exception v0

    .line 641
    new-instance v2, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 642
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->exceptionOccurredDuringReadingOfGIT_DIR:Ljava/lang/String;

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const-string v5, "MERGE_HEAD"

    aput-object v5, v4, v1

    aput-object v0, v4, p1

    .line 641
    invoke-static {v3, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
.end method

.method private lookupOnly(Ljava/lang/String;)I
    .registers 4

    .line 539
    :goto_0
    iget-object v0, p0, Lorg/eclipse/jgit/api/CommitCommand;->only:Ljava/util/List;

    invoke-static {v0, p1}, Ljava/util/Collections;->binarySearch(Ljava/util/List;Ljava/lang/Object;)I

    move-result v0

    if-ltz v0, :cond_9

    return v0

    :cond_9
    const/16 v0, 0x2f

    .line 542
    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_14

    const/4 p1, -0x1

    return p1

    :cond_14
    const/4 v1, 0x0

    .line 545
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    goto :goto_0
.end method

.method private processOptions(Lorg/eclipse/jgit/lib/RepositoryState;Lorg/eclipse/jgit/revwalk/RevWalk;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/NoMessageException;,
            Lorg/eclipse/jgit/api/errors/UnsupportedSigningFormatException;
        }
    .end annotation

    .line 566
    iget-object v0, p0, Lorg/eclipse/jgit/api/CommitCommand;->committer:Lorg/eclipse/jgit/lib/PersonIdent;

    if-nez v0, :cond_d

    .line 567
    new-instance v0, Lorg/eclipse/jgit/lib/PersonIdent;

    iget-object v1, p0, Lorg/eclipse/jgit/api/CommitCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/lib/PersonIdent;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    iput-object v0, p0, Lorg/eclipse/jgit/api/CommitCommand;->committer:Lorg/eclipse/jgit/lib/PersonIdent;

    .line 568
    :cond_d
    iget-object v0, p0, Lorg/eclipse/jgit/api/CommitCommand;->author:Lorg/eclipse/jgit/lib/PersonIdent;

    if-nez v0, :cond_19

    iget-boolean v0, p0, Lorg/eclipse/jgit/api/CommitCommand;->amend:Z

    if-nez v0, :cond_19

    .line 569
    iget-object v0, p0, Lorg/eclipse/jgit/api/CommitCommand;->committer:Lorg/eclipse/jgit/lib/PersonIdent;

    iput-object v0, p0, Lorg/eclipse/jgit/api/CommitCommand;->author:Lorg/eclipse/jgit/lib/PersonIdent;

    .line 570
    :cond_19
    iget-object v0, p0, Lorg/eclipse/jgit/api/CommitCommand;->allowEmpty:Ljava/lang/Boolean;

    if-nez v0, :cond_2c

    .line 575
    iget-object v0, p0, Lorg/eclipse/jgit/api/CommitCommand;->only:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_28

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_2a

    :cond_28
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :goto_2a
    iput-object v0, p0, Lorg/eclipse/jgit/api/CommitCommand;->allowEmpty:Ljava/lang/Boolean;

    .line 578
    :cond_2c
    sget-object v0, Lorg/eclipse/jgit/lib/RepositoryState;->MERGING_RESOLVED:Lorg/eclipse/jgit/lib/RepositoryState;

    const-string v1, "MERGE_MSG"

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eq p1, v0, :cond_6c

    .line 579
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/CommitCommand;->isMergeDuringRebase(Lorg/eclipse/jgit/lib/RepositoryState;)Z

    move-result v0

    if-eqz v0, :cond_3c

    goto :goto_6c

    .line 602
    :cond_3c
    sget-object p2, Lorg/eclipse/jgit/lib/RepositoryState;->SAFE:Lorg/eclipse/jgit/lib/RepositoryState;

    if-ne p1, p2, :cond_c0

    iget-object p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->message:Ljava/lang/String;

    if-nez p1, :cond_c0

    .line 604
    :try_start_44
    iget-object p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->readSquashCommitMsg()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->message:Ljava/lang/String;

    if-eqz p1, :cond_c0

    .line 606
    iget-object p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/lib/Repository;->writeSquashCommitMsg(Ljava/lang/String;)V
    :try_end_54
    .catch Ljava/io/IOException; {:try_start_44 .. :try_end_54} :catch_55

    goto :goto_c0

    :catch_55
    move-exception p1

    .line 608
    new-instance p2, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 609
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->exceptionOccurredDuringReadingOfGIT_DIR:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v1, v2, v4

    aput-object p1, v2, v3

    .line 608
    invoke-static {v0, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0, p1}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    .line 581
    :cond_6c
    :goto_6c
    :try_start_6c
    iget-object p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->readMergeHeads()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->parents:Ljava/util/List;

    if-eqz p1, :cond_9c

    move p1, v4

    .line 583
    :goto_77
    iget-object v0, p0, Lorg/eclipse/jgit/api/CommitCommand;->parents:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_80

    goto :goto_9c

    .line 584
    :cond_80
    iget-object v0, p0, Lorg/eclipse/jgit/api/CommitCommand;->parents:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/AnyObjectId;

    invoke-virtual {p2, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v0

    .line 585
    instance-of v5, v0, Lorg/eclipse/jgit/revwalk/RevTag;

    if-eqz v5, :cond_99

    .line 586
    iget-object v5, p0, Lorg/eclipse/jgit/api/CommitCommand;->parents:Ljava/util/List;

    invoke-virtual {p2, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->peel(Lorg/eclipse/jgit/revwalk/RevObject;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v0

    invoke-interface {v5, p1, v0}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;
    :try_end_99
    .catch Ljava/io/IOException; {:try_start_6c .. :try_end_99} :catch_10b

    :cond_99
    add-int/lit8 p1, p1, 0x1

    goto :goto_77

    .line 593
    :cond_9c
    :goto_9c
    iget-object p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->message:Ljava/lang/String;

    if-nez p1, :cond_c0

    .line 595
    :try_start_a0
    iget-object p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->readMergeCommitMsg()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->message:Ljava/lang/String;
    :try_end_a8
    .catch Ljava/io/IOException; {:try_start_a0 .. :try_end_a8} :catch_a9

    goto :goto_c0

    :catch_a9
    move-exception p1

    .line 597
    new-instance p2, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 598
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->exceptionOccurredDuringReadingOfGIT_DIR:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v1, v2, v4

    aput-object p1, v2, v3

    .line 597
    invoke-static {v0, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0, p1}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    .line 614
    :cond_c0
    :goto_c0
    iget-object p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->message:Ljava/lang/String;

    if-eqz p1, :cond_ff

    .line 619
    iget-object p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->gpgConfig:Lorg/eclipse/jgit/lib/GpgConfig;

    if-nez p1, :cond_d5

    .line 620
    new-instance p1, Lorg/eclipse/jgit/lib/GpgConfig;

    iget-object p2, p0, Lorg/eclipse/jgit/api/CommitCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/lib/GpgConfig;-><init>(Lorg/eclipse/jgit/lib/Config;)V

    iput-object p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->gpgConfig:Lorg/eclipse/jgit/lib/GpgConfig;

    .line 622
    :cond_d5
    iget-object p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->signCommit:Ljava/lang/Boolean;

    if-nez p1, :cond_e8

    .line 623
    iget-object p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->gpgConfig:Lorg/eclipse/jgit/lib/GpgConfig;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/GpgConfig;->isSignCommits()Z

    move-result p1

    if-eqz p1, :cond_e4

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_e6

    .line 624
    :cond_e4
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 623
    :goto_e6
    iput-object p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->signCommit:Ljava/lang/Boolean;

    .line 626
    :cond_e8
    iget-object p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->signingKey:Ljava/lang/String;

    if-nez p1, :cond_f4

    .line 627
    iget-object p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->gpgConfig:Lorg/eclipse/jgit/lib/GpgConfig;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/GpgConfig;->getSigningKey()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->signingKey:Ljava/lang/String;

    .line 629
    :cond_f4
    iget-object p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->gpgSigner:Lorg/eclipse/jgit/lib/GpgSigner;

    if-nez p1, :cond_fe

    .line 630
    invoke-static {}, Lorg/eclipse/jgit/lib/GpgSigner;->getDefault()Lorg/eclipse/jgit/lib/GpgSigner;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->gpgSigner:Lorg/eclipse/jgit/lib/GpgSigner;

    :cond_fe
    return-void

    .line 617
    :cond_ff
    new-instance p1, Lorg/eclipse/jgit/api/errors/NoMessageException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->commitMessageNotSpecified:Ljava/lang/String;

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/api/errors/NoMessageException;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_10b
    move-exception p1

    .line 589
    new-instance p2, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 590
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->exceptionOccurredDuringReadingOfGIT_DIR:Ljava/lang/String;

    new-array v1, v2, [Ljava/lang/Object;

    const-string v2, "MERGE_HEAD"

    aput-object v2, v1, v4

    aput-object p1, v1, v3

    .line 589
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0, p1}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method

.method private sign(Lorg/eclipse/jgit/lib/CommitBuilder;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/ServiceUnavailableException;,
            Lorg/eclipse/jgit/api/errors/CanceledException;,
            Lorg/eclipse/jgit/api/errors/UnsupportedSigningFormatException;
        }
    .end annotation

    .line 289
    iget-object v0, p0, Lorg/eclipse/jgit/api/CommitCommand;->gpgSigner:Lorg/eclipse/jgit/lib/GpgSigner;

    if-eqz v0, :cond_3a

    .line 293
    instance-of v1, v0, Lorg/eclipse/jgit/lib/GpgObjectSigner;

    if-eqz v1, :cond_18

    .line 294
    move-object v2, v0

    check-cast v2, Lorg/eclipse/jgit/lib/GpgObjectSigner;

    .line 295
    iget-object v4, p0, Lorg/eclipse/jgit/api/CommitCommand;->signingKey:Ljava/lang/String;

    iget-object v5, p0, Lorg/eclipse/jgit/api/CommitCommand;->committer:Lorg/eclipse/jgit/lib/PersonIdent;

    iget-object v6, p0, Lorg/eclipse/jgit/api/CommitCommand;->credentialsProvider:Lorg/eclipse/jgit/transport/CredentialsProvider;

    .line 296
    iget-object v7, p0, Lorg/eclipse/jgit/api/CommitCommand;->gpgConfig:Lorg/eclipse/jgit/lib/GpgConfig;

    move-object v3, p1

    .line 294
    invoke-interface/range {v2 .. v7}, Lorg/eclipse/jgit/lib/GpgObjectSigner;->signObject(Lorg/eclipse/jgit/lib/ObjectBuilder;Ljava/lang/String;Lorg/eclipse/jgit/lib/PersonIdent;Lorg/eclipse/jgit/transport/CredentialsProvider;Lorg/eclipse/jgit/lib/GpgConfig;)V

    goto :goto_2d

    .line 298
    :cond_18
    iget-object v0, p0, Lorg/eclipse/jgit/api/CommitCommand;->gpgConfig:Lorg/eclipse/jgit/lib/GpgConfig;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/GpgConfig;->getKeyFormat()Lorg/eclipse/jgit/lib/GpgConfig$GpgFormat;

    move-result-object v0

    sget-object v1, Lorg/eclipse/jgit/lib/GpgConfig$GpgFormat;->OPENPGP:Lorg/eclipse/jgit/lib/GpgConfig$GpgFormat;

    if-ne v0, v1, :cond_2e

    .line 302
    iget-object v0, p0, Lorg/eclipse/jgit/api/CommitCommand;->gpgSigner:Lorg/eclipse/jgit/lib/GpgSigner;

    iget-object v1, p0, Lorg/eclipse/jgit/api/CommitCommand;->signingKey:Ljava/lang/String;

    iget-object v2, p0, Lorg/eclipse/jgit/api/CommitCommand;->committer:Lorg/eclipse/jgit/lib/PersonIdent;

    .line 303
    iget-object v3, p0, Lorg/eclipse/jgit/api/CommitCommand;->credentialsProvider:Lorg/eclipse/jgit/transport/CredentialsProvider;

    .line 302
    invoke-virtual {v0, p1, v1, v2, v3}, Lorg/eclipse/jgit/lib/GpgSigner;->sign(Lorg/eclipse/jgit/lib/CommitBuilder;Ljava/lang/String;Lorg/eclipse/jgit/lib/PersonIdent;Lorg/eclipse/jgit/transport/CredentialsProvider;)V

    :goto_2d
    return-void

    .line 299
    :cond_2e
    new-instance p1, Lorg/eclipse/jgit/api/errors/UnsupportedSigningFormatException;

    .line 300
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->onlyOpenPgpSupportedForSigning:Ljava/lang/String;

    .line 299
    invoke-direct {p1, v0}, Lorg/eclipse/jgit/api/errors/UnsupportedSigningFormatException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 290
    :cond_3a
    new-instance p1, Lorg/eclipse/jgit/api/errors/ServiceUnavailableException;

    .line 291
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->signingServiceUnavailable:Ljava/lang/String;

    .line 290
    invoke-direct {p1, v0}, Lorg/eclipse/jgit/api/errors/ServiceUnavailableException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private updateRef(Lorg/eclipse/jgit/lib/RepositoryState;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/ConcurrentRefUpdateException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 310
    iget-object v0, p0, Lorg/eclipse/jgit/api/CommitCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    const-string v1, "HEAD"

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/Repository;->updateRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefUpdate;

    move-result-object v0

    .line 311
    invoke-virtual {v0, p4}, Lorg/eclipse/jgit/lib/RefUpdate;->setNewObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 312
    iget-boolean v2, p0, Lorg/eclipse/jgit/api/CommitCommand;->useDefaultReflogMessage:Z

    const/4 v3, 0x0

    if-nez v2, :cond_16

    .line 313
    iget-object p3, p0, Lorg/eclipse/jgit/api/CommitCommand;->reflogComment:Ljava/lang/String;

    invoke-virtual {v0, p3, v3}, Lorg/eclipse/jgit/lib/RefUpdate;->setRefLogMessage(Ljava/lang/String;Z)V

    goto :goto_3e

    .line 315
    :cond_16
    iget-boolean v2, p0, Lorg/eclipse/jgit/api/CommitCommand;->amend:Z

    if-eqz v2, :cond_1d

    const-string v2, "commit (amend): "

    goto :goto_2a

    .line 316
    :cond_1d
    iget-object v2, p0, Lorg/eclipse/jgit/api/CommitCommand;->parents:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_28

    const-string v2, "commit (initial): "

    goto :goto_2a

    :cond_28
    const-string v2, "commit: "

    .line 318
    :goto_2a
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3}, Lorg/eclipse/jgit/revwalk/RevCommit;->getShortMessage()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3, v3}, Lorg/eclipse/jgit/lib/RefUpdate;->setRefLogMessage(Ljava/lang/String;Z)V

    :goto_3e
    if-eqz p2, :cond_44

    .line 322
    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/lib/RefUpdate;->setExpectedOldObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    goto :goto_4b

    .line 324
    :cond_44
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p2

    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/lib/RefUpdate;->setExpectedOldObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 326
    :goto_4b
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/RefUpdate;->forceUpdate()Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object p2

    .line 327
    invoke-static {}, Lorg/eclipse/jgit/api/CommitCommand;->$SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result()[I

    move-result-object p3

    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v2

    aget p3, p3, v2

    const/4 v2, 0x2

    if-eq p3, v2, :cond_be

    const/4 v4, 0x4

    if-eq p3, v4, :cond_86

    const/4 v4, 0x5

    if-eq p3, v4, :cond_86

    const/4 v4, 0x6

    if-eq p3, v4, :cond_86

    const/4 p1, 0x7

    if-eq p3, p1, :cond_be

    .line 352
    new-instance p1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 353
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->updatingRefFailed:Ljava/lang/String;

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    aput-object v1, v0, v3

    const/4 v1, 0x1

    .line 354
    invoke-virtual {p4}, Lorg/eclipse/jgit/lib/ObjectId;->toString()Ljava/lang/String;

    move-result-object p4

    aput-object p4, v0, v1

    aput-object p2, v0, v2

    .line 352
    invoke-static {p3, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 331
    :cond_86
    invoke-virtual {p0, v3}, Lorg/eclipse/jgit/api/CommitCommand;->setCallable(Z)V

    .line 332
    sget-object p2, Lorg/eclipse/jgit/lib/RepositoryState;->MERGING_RESOLVED:Lorg/eclipse/jgit/lib/RepositoryState;

    const/4 p3, 0x0

    if-eq p1, p2, :cond_b3

    .line 333
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/CommitCommand;->isMergeDuringRebase(Lorg/eclipse/jgit/lib/RepositoryState;)Z

    move-result p2

    if-eqz p2, :cond_95

    goto :goto_b3

    .line 338
    :cond_95
    sget-object p2, Lorg/eclipse/jgit/lib/RepositoryState;->CHERRY_PICKING_RESOLVED:Lorg/eclipse/jgit/lib/RepositoryState;

    if-ne p1, p2, :cond_a4

    .line 339
    iget-object p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {p1, p3}, Lorg/eclipse/jgit/lib/Repository;->writeMergeCommitMsg(Ljava/lang/String;)V

    .line 340
    iget-object p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {p1, p3}, Lorg/eclipse/jgit/lib/Repository;->writeCherryPickHead(Lorg/eclipse/jgit/lib/ObjectId;)V

    goto :goto_bd

    .line 341
    :cond_a4
    sget-object p2, Lorg/eclipse/jgit/lib/RepositoryState;->REVERTING_RESOLVED:Lorg/eclipse/jgit/lib/RepositoryState;

    if-ne p1, p2, :cond_bd

    .line 342
    iget-object p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {p1, p3}, Lorg/eclipse/jgit/lib/Repository;->writeMergeCommitMsg(Ljava/lang/String;)V

    .line 343
    iget-object p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {p1, p3}, Lorg/eclipse/jgit/lib/Repository;->writeRevertHead(Lorg/eclipse/jgit/lib/ObjectId;)V

    goto :goto_bd

    .line 336
    :cond_b3
    :goto_b3
    iget-object p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {p1, p3}, Lorg/eclipse/jgit/lib/Repository;->writeMergeCommitMsg(Ljava/lang/String;)V

    .line 337
    iget-object p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {p1, p3}, Lorg/eclipse/jgit/lib/Repository;->writeMergeHeads(Ljava/util/List;)V

    :cond_bd
    :goto_bd
    return-void

    .line 349
    :cond_be
    new-instance p1, Lorg/eclipse/jgit/api/errors/ConcurrentRefUpdateException;

    .line 350
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->couldNotLockHEAD:Ljava/lang/String;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/RefUpdate;->getRef()Lorg/eclipse/jgit/lib/Ref;

    move-result-object p4

    .line 349
    invoke-direct {p1, p3, p4, p2}, Lorg/eclipse/jgit/api/errors/ConcurrentRefUpdateException;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/RefUpdate$Result;)V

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
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/CommitCommand;->call()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    return-object v0
.end method

.method public call()Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;,
            Lorg/eclipse/jgit/api/errors/AbortedByHookException;,
            Lorg/eclipse/jgit/api/errors/ConcurrentRefUpdateException;,
            Lorg/eclipse/jgit/api/errors/NoHeadException;,
            Lorg/eclipse/jgit/api/errors/NoMessageException;,
            Lorg/eclipse/jgit/api/errors/ServiceUnavailableException;,
            Lorg/eclipse/jgit/api/errors/UnmergedPathsException;,
            Lorg/eclipse/jgit/api/errors/WrongRepositoryStateException;
        }
    .end annotation

    const-string v0, "post-commit"

    const-string v1, "commit-msg"

    const-string v2, "pre-commit"

    .line 164
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/CommitCommand;->checkCallable()V

    .line 165
    iget-object v3, p0, Lorg/eclipse/jgit/api/CommitCommand;->only:Ljava/util/List;

    invoke-static {v3}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    const/4 v3, 0x0

    .line 167
    :try_start_f
    new-instance v4, Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v5, p0, Lorg/eclipse/jgit/api/CommitCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v4, v5}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_16
    .catchall {:try_start_f .. :try_end_16} :catchall_1dc

    .line 168
    :try_start_16
    iget-object v5, p0, Lorg/eclipse/jgit/api/CommitCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v5}, Lorg/eclipse/jgit/lib/Repository;->getRepositoryState()Lorg/eclipse/jgit/lib/RepositoryState;

    move-result-object v5

    .line 169
    invoke-virtual {v5}, Lorg/eclipse/jgit/lib/RepositoryState;->canCommit()Z

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-eqz v6, :cond_1be

    .line 174
    iget-boolean v6, p0, Lorg/eclipse/jgit/api/CommitCommand;->noVerify:Z

    if-nez v6, :cond_41

    .line 175
    iget-object v6, p0, Lorg/eclipse/jgit/api/CommitCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    iget-object v9, p0, Lorg/eclipse/jgit/api/CommitCommand;->hookOutRedirect:Ljava/util/HashMap;

    invoke-virtual {v9, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/io/PrintStream;

    .line 176
    iget-object v10, p0, Lorg/eclipse/jgit/api/CommitCommand;->hookErrRedirect:Ljava/util/HashMap;

    invoke-virtual {v10, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/PrintStream;

    .line 175
    invoke-static {v6, v9, v2}, Lorg/eclipse/jgit/hooks/Hooks;->preCommit(Lorg/eclipse/jgit/lib/Repository;Ljava/io/PrintStream;Ljava/io/PrintStream;)Lorg/eclipse/jgit/hooks/PreCommitHook;

    move-result-object v2

    .line 177
    invoke-virtual {v2}, Lorg/eclipse/jgit/hooks/PreCommitHook;->call()Ljava/lang/Void;

    .line 180
    :cond_41
    invoke-direct {p0, v5, v4}, Lorg/eclipse/jgit/api/CommitCommand;->processOptions(Lorg/eclipse/jgit/lib/RepositoryState;Lorg/eclipse/jgit/revwalk/RevWalk;)V

    .line 182
    iget-boolean v2, p0, Lorg/eclipse/jgit/api/CommitCommand;->all:Z

    if-eqz v2, :cond_87

    iget-object v2, p0, Lorg/eclipse/jgit/api/CommitCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/Repository;->isBare()Z

    move-result v2
    :try_end_4e
    .catchall {:try_start_16 .. :try_end_4e} :catchall_1d6

    if-nez v2, :cond_87

    .line 183
    :try_start_50
    new-instance v2, Lorg/eclipse/jgit/api/Git;

    iget-object v6, p0, Lorg/eclipse/jgit/api/CommitCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v2, v6}, Lorg/eclipse/jgit/api/Git;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_57
    .catchall {:try_start_50 .. :try_end_57} :catchall_72

    .line 184
    :try_start_57
    invoke-virtual {v2}, Lorg/eclipse/jgit/api/Git;->add()Lorg/eclipse/jgit/api/AddCommand;

    move-result-object v6

    const-string v9, "."

    invoke-virtual {v6, v9}, Lorg/eclipse/jgit/api/AddCommand;->addFilepattern(Ljava/lang/String;)Lorg/eclipse/jgit/api/AddCommand;

    move-result-object v6

    .line 185
    invoke-virtual {v6, v8}, Lorg/eclipse/jgit/api/AddCommand;->setUpdate(Z)Lorg/eclipse/jgit/api/AddCommand;

    move-result-object v6

    invoke-virtual {v6}, Lorg/eclipse/jgit/api/AddCommand;->call()Lorg/eclipse/jgit/dircache/DirCache;
    :try_end_68
    .catchall {:try_start_57 .. :try_end_68} :catchall_6c

    .line 186
    :try_start_68
    invoke-virtual {v2}, Lorg/eclipse/jgit/api/Git;->close()V

    goto :goto_87

    :catchall_6c
    move-exception v0

    move-object v3, v0

    invoke-virtual {v2}, Lorg/eclipse/jgit/api/Git;->close()V

    throw v3
    :try_end_72
    .catchall {:try_start_68 .. :try_end_72} :catchall_72

    :catchall_72
    move-exception v0

    if-eqz v3, :cond_7b

    if-eq v3, v0, :cond_7a

    :try_start_77
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7a
    move-object v0, v3

    :cond_7b
    throw v0
    :try_end_7c
    .catch Lorg/eclipse/jgit/api/errors/NoFilepatternException; {:try_start_77 .. :try_end_7c} :catch_7c
    .catchall {:try_start_77 .. :try_end_7c} :catchall_1d6

    :catch_7c
    move-exception v0

    .line 188
    :try_start_7d
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-virtual {v0}, Lorg/eclipse/jgit/api/errors/NoFilepatternException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 192
    :cond_87
    :goto_87
    iget-object v2, p0, Lorg/eclipse/jgit/api/CommitCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    const-string v6, "HEAD"

    invoke-virtual {v2, v6}, Lorg/eclipse/jgit/lib/Repository;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v2

    if-eqz v2, :cond_1b2

    .line 198
    iget-object v2, p0, Lorg/eclipse/jgit/api/CommitCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    const-string v6, "HEAD^{commit}"

    invoke-virtual {v2, v6}, Lorg/eclipse/jgit/lib/Repository;->resolve(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    if-nez v2, :cond_ac

    .line 199
    iget-boolean v6, p0, Lorg/eclipse/jgit/api/CommitCommand;->amend:Z

    if-nez v6, :cond_a0

    goto :goto_ac

    .line 200
    :cond_a0
    new-instance v0, Lorg/eclipse/jgit/api/errors/WrongRepositoryStateException;

    .line 201
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->commitAmendOnInitialNotPossible:Ljava/lang/String;

    .line 200
    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/WrongRepositoryStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_ac
    :goto_ac
    if-eqz v2, :cond_dc

    .line 204
    iget-boolean v6, p0, Lorg/eclipse/jgit/api/CommitCommand;->amend:Z

    if-eqz v6, :cond_d7

    .line 205
    invoke-virtual {v4, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v6

    .line 206
    invoke-virtual {v6}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParents()[Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v9

    array-length v10, v9

    move v11, v7

    :goto_bc
    if-lt v11, v10, :cond_c9

    .line 208
    iget-object v9, p0, Lorg/eclipse/jgit/api/CommitCommand;->author:Lorg/eclipse/jgit/lib/PersonIdent;

    if-nez v9, :cond_dc

    .line 209
    invoke-virtual {v6}, Lorg/eclipse/jgit/revwalk/RevCommit;->getAuthorIdent()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v6

    iput-object v6, p0, Lorg/eclipse/jgit/api/CommitCommand;->author:Lorg/eclipse/jgit/lib/PersonIdent;

    goto :goto_dc

    .line 206
    :cond_c9
    aget-object v12, v9, v11

    .line 207
    iget-object v13, p0, Lorg/eclipse/jgit/api/CommitCommand;->parents:Ljava/util/List;

    invoke-virtual {v12}, Lorg/eclipse/jgit/revwalk/RevCommit;->getId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v12

    invoke-interface {v13, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v11, v11, 0x1

    goto :goto_bc

    .line 211
    :cond_d7
    iget-object v6, p0, Lorg/eclipse/jgit/api/CommitCommand;->parents:Ljava/util/List;

    invoke-interface {v6, v7, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 214
    :cond_dc
    :goto_dc
    iget-boolean v6, p0, Lorg/eclipse/jgit/api/CommitCommand;->noVerify:Z

    if-nez v6, :cond_102

    .line 216
    iget-object v6, p0, Lorg/eclipse/jgit/api/CommitCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    .line 217
    iget-object v9, p0, Lorg/eclipse/jgit/api/CommitCommand;->hookOutRedirect:Ljava/util/HashMap;

    invoke-virtual {v9, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/io/PrintStream;

    .line 218
    iget-object v10, p0, Lorg/eclipse/jgit/api/CommitCommand;->hookErrRedirect:Ljava/util/HashMap;

    invoke-virtual {v10, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/PrintStream;

    .line 216
    invoke-static {v6, v9, v1}, Lorg/eclipse/jgit/hooks/Hooks;->commitMsg(Lorg/eclipse/jgit/lib/Repository;Ljava/io/PrintStream;Ljava/io/PrintStream;)Lorg/eclipse/jgit/hooks/CommitMsgHook;

    move-result-object v1

    .line 219
    iget-object v6, p0, Lorg/eclipse/jgit/api/CommitCommand;->message:Ljava/lang/String;

    invoke-virtual {v1, v6}, Lorg/eclipse/jgit/hooks/CommitMsgHook;->setCommitMessage(Ljava/lang/String;)Lorg/eclipse/jgit/hooks/CommitMsgHook;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/hooks/CommitMsgHook;->call()Ljava/lang/String;

    move-result-object v1

    .line 215
    iput-object v1, p0, Lorg/eclipse/jgit/api/CommitCommand;->message:Ljava/lang/String;

    .line 223
    :cond_102
    iget-object v1, p0, Lorg/eclipse/jgit/api/CommitCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->lockDirCache()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v1
    :try_end_108
    .catchall {:try_start_7d .. :try_end_108} :catchall_1d6

    .line 224
    :try_start_108
    iget-object v6, p0, Lorg/eclipse/jgit/api/CommitCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v6}, Lorg/eclipse/jgit/lib/Repository;->newObjectInserter()Lorg/eclipse/jgit/lib/ObjectInserter;

    move-result-object v6
    :try_end_10e
    .catchall {:try_start_108 .. :try_end_10e} :catchall_1a3

    .line 225
    :try_start_10e
    iget-object v9, p0, Lorg/eclipse/jgit/api/CommitCommand;->only:Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_11a

    .line 226
    invoke-direct {p0, v2, v1, v4}, Lorg/eclipse/jgit/api/CommitCommand;->createTemporaryIndex(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/dircache/DirCache;Lorg/eclipse/jgit/revwalk/RevWalk;)Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v1

    .line 231
    :cond_11a
    invoke-virtual {v1, v6}, Lorg/eclipse/jgit/dircache/DirCache;->writeTree(Lorg/eclipse/jgit/lib/ObjectInserter;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v9

    .line 233
    iget-boolean v10, p0, Lorg/eclipse/jgit/api/CommitCommand;->insertChangeId:Z

    if-eqz v10, :cond_125

    .line 234
    invoke-direct {p0, v9}, Lorg/eclipse/jgit/api/CommitCommand;->insertChangeId(Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 236
    :cond_125
    invoke-direct {p0, v4, v2, v9}, Lorg/eclipse/jgit/api/CommitCommand;->checkIfEmpty(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 239
    new-instance v10, Lorg/eclipse/jgit/lib/CommitBuilder;

    invoke-direct {v10}, Lorg/eclipse/jgit/lib/CommitBuilder;-><init>()V

    .line 240
    iget-object v11, p0, Lorg/eclipse/jgit/api/CommitCommand;->committer:Lorg/eclipse/jgit/lib/PersonIdent;

    invoke-virtual {v10, v11}, Lorg/eclipse/jgit/lib/CommitBuilder;->setCommitter(Lorg/eclipse/jgit/lib/PersonIdent;)V

    .line 241
    iget-object v11, p0, Lorg/eclipse/jgit/api/CommitCommand;->author:Lorg/eclipse/jgit/lib/PersonIdent;

    invoke-virtual {v10, v11}, Lorg/eclipse/jgit/lib/CommitBuilder;->setAuthor(Lorg/eclipse/jgit/lib/PersonIdent;)V

    .line 242
    iget-object v11, p0, Lorg/eclipse/jgit/api/CommitCommand;->message:Ljava/lang/String;

    invoke-virtual {v10, v11}, Lorg/eclipse/jgit/lib/CommitBuilder;->setMessage(Ljava/lang/String;)V

    .line 243
    iget-object v11, p0, Lorg/eclipse/jgit/api/CommitCommand;->parents:Ljava/util/List;

    invoke-virtual {v10, v11}, Lorg/eclipse/jgit/lib/CommitBuilder;->setParentIds(Ljava/util/List;)V

    .line 244
    invoke-virtual {v10, v9}, Lorg/eclipse/jgit/lib/CommitBuilder;->setTreeId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 246
    iget-object v9, p0, Lorg/eclipse/jgit/api/CommitCommand;->signCommit:Ljava/lang/Boolean;

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    if-eqz v9, :cond_14f

    .line 247
    invoke-direct {p0, v10}, Lorg/eclipse/jgit/api/CommitCommand;->sign(Lorg/eclipse/jgit/lib/CommitBuilder;)V

    .line 250
    :cond_14f
    invoke-virtual {v6, v10}, Lorg/eclipse/jgit/lib/ObjectInserter;->insert(Lorg/eclipse/jgit/lib/CommitBuilder;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v9

    .line 251
    invoke-virtual {v6}, Lorg/eclipse/jgit/lib/ObjectInserter;->flush()V

    .line 252
    invoke-virtual {v4, v9}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v10

    .line 254
    invoke-direct {p0, v5, v2, v10, v9}, Lorg/eclipse/jgit/api/CommitCommand;->updateRef(Lorg/eclipse/jgit/lib/RepositoryState;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/lib/ObjectId;)V
    :try_end_15d
    .catchall {:try_start_10e .. :try_end_15d} :catchall_19b

    if-eqz v6, :cond_162

    .line 255
    :try_start_15f
    invoke-virtual {v6}, Lorg/eclipse/jgit/lib/ObjectInserter;->close()V
    :try_end_162
    .catchall {:try_start_15f .. :try_end_162} :catchall_1a3

    .line 256
    :cond_162
    :try_start_162
    invoke-virtual {v1}, Lorg/eclipse/jgit/dircache/DirCache;->unlock()V
    :try_end_165
    .catchall {:try_start_162 .. :try_end_165} :catchall_1d6

    .line 259
    :try_start_165
    iget-object v1, p0, Lorg/eclipse/jgit/api/CommitCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    iget-object v2, p0, Lorg/eclipse/jgit/api/CommitCommand;->hookOutRedirect:Ljava/util/HashMap;

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/PrintStream;

    .line 260
    iget-object v5, p0, Lorg/eclipse/jgit/api/CommitCommand;->hookErrRedirect:Ljava/util/HashMap;

    invoke-virtual {v5, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/PrintStream;

    .line 259
    invoke-static {v1, v2, v0}, Lorg/eclipse/jgit/hooks/Hooks;->postCommit(Lorg/eclipse/jgit/lib/Repository;Ljava/io/PrintStream;Ljava/io/PrintStream;)Lorg/eclipse/jgit/hooks/PostCommitHook;

    move-result-object v0

    .line 260
    invoke-virtual {v0}, Lorg/eclipse/jgit/hooks/PostCommitHook;->call()Ljava/lang/Void;
    :try_end_17e
    .catch Ljava/lang/Exception; {:try_start_165 .. :try_end_17e} :catch_17f
    .catchall {:try_start_165 .. :try_end_17e} :catchall_1d6

    goto :goto_197

    :catch_17f
    move-exception v0

    .line 262
    :try_start_180
    sget-object v1, Lorg/eclipse/jgit/api/CommitCommand;->log:Lorg/slf4j/Logger;

    .line 263
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->postCommitHookFailed:Ljava/lang/String;

    new-array v5, v8, [Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v7

    .line 262
    invoke-static {v2, v5}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_197
    .catchall {:try_start_180 .. :try_end_197} :catchall_1d6

    .line 267
    :goto_197
    :try_start_197
    invoke-virtual {v4}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_19a
    .catchall {:try_start_197 .. :try_end_19a} :catchall_1dc

    return-object v10

    :catchall_19b
    move-exception v0

    move-object v3, v0

    if-eqz v6, :cond_1a2

    .line 255
    :try_start_19f
    invoke-virtual {v6}, Lorg/eclipse/jgit/lib/ObjectInserter;->close()V

    :cond_1a2
    throw v3
    :try_end_1a3
    .catchall {:try_start_19f .. :try_end_1a3} :catchall_1a3

    :catchall_1a3
    move-exception v0

    if-eqz v3, :cond_1ac

    if-eq v3, v0, :cond_1ab

    :try_start_1a8
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1ab
    move-object v0, v3

    :cond_1ac
    throw v0
    :try_end_1ad
    .catchall {:try_start_1a8 .. :try_end_1ad} :catchall_1ad

    :catchall_1ad
    move-exception v0

    .line 256
    :try_start_1ae
    invoke-virtual {v1}, Lorg/eclipse/jgit/dircache/DirCache;->unlock()V

    .line 257
    throw v0

    .line 194
    :cond_1b2
    new-instance v0, Lorg/eclipse/jgit/api/errors/NoHeadException;

    .line 195
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->commitOnRepoWithoutHEADCurrentlyNotSupported:Ljava/lang/String;

    .line 194
    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/NoHeadException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 170
    :cond_1be
    new-instance v0, Lorg/eclipse/jgit/api/errors/WrongRepositoryStateException;

    .line 171
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->cannotCommitOnARepoWithState:Ljava/lang/String;

    new-array v2, v8, [Ljava/lang/Object;

    .line 172
    invoke-virtual {v5}, Lorg/eclipse/jgit/lib/RepositoryState;->name()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v7

    .line 170
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/WrongRepositoryStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1d6
    .catchall {:try_start_1ae .. :try_end_1d6} :catchall_1d6

    :catchall_1d6
    move-exception v0

    move-object v3, v0

    .line 267
    :try_start_1d8
    invoke-virtual {v4}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v3
    :try_end_1dc
    .catchall {:try_start_1d8 .. :try_end_1dc} :catchall_1dc

    :catchall_1dc
    move-exception v0

    if-eqz v3, :cond_1e5

    if-eq v3, v0, :cond_1e4

    :try_start_1e1
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1e4
    move-object v0, v3

    :cond_1e5
    throw v0
    :try_end_1e6
    .catch Lorg/eclipse/jgit/errors/UnmergedPathException; {:try_start_1e1 .. :try_end_1e6} :catch_1f3
    .catch Ljava/io/IOException; {:try_start_1e1 .. :try_end_1e6} :catch_1e6

    :catch_1e6
    move-exception v0

    .line 270
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 271
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->exceptionCaughtDuringExecutionOfCommitCommand:Ljava/lang/String;

    .line 270
    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catch_1f3
    move-exception v0

    .line 268
    new-instance v1, Lorg/eclipse/jgit/api/errors/UnmergedPathsException;

    invoke-direct {v1, v0}, Lorg/eclipse/jgit/api/errors/UnmergedPathsException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public getAuthor()Lorg/eclipse/jgit/lib/PersonIdent;
    .registers 2

    .line 778
    iget-object v0, p0, Lorg/eclipse/jgit/api/CommitCommand;->author:Lorg/eclipse/jgit/lib/PersonIdent;

    return-object v0
.end method

.method public getCommitter()Lorg/eclipse/jgit/lib/PersonIdent;
    .registers 2

    .line 734
    iget-object v0, p0, Lorg/eclipse/jgit/api/CommitCommand;->committer:Lorg/eclipse/jgit/lib/PersonIdent;

    return-object v0
.end method

.method public getMessage()Ljava/lang/String;
    .registers 2

    .line 690
    iget-object v0, p0, Lorg/eclipse/jgit/api/CommitCommand;->message:Ljava/lang/String;

    return-object v0
.end method

.method public setAll(Z)Lorg/eclipse/jgit/api/CommitCommand;
    .registers 6

    .line 794
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/CommitCommand;->checkCallable()V

    if-eqz p1, :cond_2b

    .line 795
    iget-object v0, p0, Lorg/eclipse/jgit/api/CommitCommand;->only:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    goto :goto_2b

    .line 796
    :cond_e
    new-instance p1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 797
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->illegalCombinationOfArguments:Ljava/lang/String;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v3, "--all"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "--only"

    aput-object v3, v1, v2

    .line 796
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 799
    :cond_2b
    :goto_2b
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->all:Z

    return-object p0
.end method

.method public setAllowEmpty(Z)Lorg/eclipse/jgit/api/CommitCommand;
    .registers 2

    .line 680
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->allowEmpty:Ljava/lang/Boolean;

    return-object p0
.end method

.method public setAmend(Z)Lorg/eclipse/jgit/api/CommitCommand;
    .registers 2

    .line 813
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/CommitCommand;->checkCallable()V

    .line 814
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->amend:Z

    return-object p0
.end method

.method public setAuthor(Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/api/CommitCommand;
    .registers 4

    .line 765
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/CommitCommand;->checkCallable()V

    .line 766
    new-instance v0, Lorg/eclipse/jgit/lib/PersonIdent;

    invoke-direct {v0, p1, p2}, Lorg/eclipse/jgit/lib/PersonIdent;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/api/CommitCommand;->setAuthor(Lorg/eclipse/jgit/lib/PersonIdent;)Lorg/eclipse/jgit/api/CommitCommand;

    move-result-object p1

    return-object p1
.end method

.method public setAuthor(Lorg/eclipse/jgit/lib/PersonIdent;)Lorg/eclipse/jgit/api/CommitCommand;
    .registers 2

    .line 748
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/CommitCommand;->checkCallable()V

    .line 749
    iput-object p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->author:Lorg/eclipse/jgit/lib/PersonIdent;

    return-object p0
.end method

.method public setCommitter(Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/api/CommitCommand;
    .registers 4

    .line 721
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/CommitCommand;->checkCallable()V

    .line 722
    new-instance v0, Lorg/eclipse/jgit/lib/PersonIdent;

    invoke-direct {v0, p1, p2}, Lorg/eclipse/jgit/lib/PersonIdent;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/api/CommitCommand;->setCommitter(Lorg/eclipse/jgit/lib/PersonIdent;)Lorg/eclipse/jgit/api/CommitCommand;

    move-result-object p1

    return-object p1
.end method

.method public setCommitter(Lorg/eclipse/jgit/lib/PersonIdent;)Lorg/eclipse/jgit/api/CommitCommand;
    .registers 2

    .line 704
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/CommitCommand;->checkCallable()V

    .line 705
    iput-object p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->committer:Lorg/eclipse/jgit/lib/PersonIdent;

    return-object p0
.end method

.method public setCredentialsProvider(Lorg/eclipse/jgit/transport/CredentialsProvider;)V
    .registers 2

    .line 1053
    iput-object p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->credentialsProvider:Lorg/eclipse/jgit/transport/CredentialsProvider;

    return-void
.end method

.method public setGpgConfig(Lorg/eclipse/jgit/lib/GpgConfig;)Lorg/eclipse/jgit/api/CommitCommand;
    .registers 2

    .line 1038
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/CommitCommand;->checkCallable()V

    .line 1039
    iput-object p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->gpgConfig:Lorg/eclipse/jgit/lib/GpgConfig;

    return-object p0
.end method

.method public setGpgSigner(Lorg/eclipse/jgit/lib/GpgSigner;)Lorg/eclipse/jgit/api/CommitCommand;
    .registers 2

    .line 1022
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/CommitCommand;->checkCallable()V

    .line 1023
    iput-object p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->gpgSigner:Lorg/eclipse/jgit/lib/GpgSigner;

    return-object p0
.end method

.method public setHookErrorStream(Ljava/io/PrintStream;)Lorg/eclipse/jgit/api/CommitCommand;
    .registers 3

    const-string v0, "pre-commit"

    .line 920
    invoke-virtual {p0, v0, p1}, Lorg/eclipse/jgit/api/CommitCommand;->setHookErrorStream(Ljava/lang/String;Ljava/io/PrintStream;)Lorg/eclipse/jgit/api/CommitCommand;

    const-string v0, "commit-msg"

    .line 921
    invoke-virtual {p0, v0, p1}, Lorg/eclipse/jgit/api/CommitCommand;->setHookErrorStream(Ljava/lang/String;Ljava/io/PrintStream;)Lorg/eclipse/jgit/api/CommitCommand;

    const-string v0, "post-commit"

    .line 922
    invoke-virtual {p0, v0, p1}, Lorg/eclipse/jgit/api/CommitCommand;->setHookErrorStream(Ljava/lang/String;Ljava/io/PrintStream;)Lorg/eclipse/jgit/api/CommitCommand;

    return-object p0
.end method

.method public setHookErrorStream(Ljava/lang/String;Ljava/io/PrintStream;)Lorg/eclipse/jgit/api/CommitCommand;
    .registers 6

    const-string v0, "pre-commit"

    .line 965
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2f

    const-string v0, "commit-msg"

    .line 966
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2f

    const-string v0, "post-commit"

    .line 967
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    goto :goto_2f

    .line 968
    :cond_19
    new-instance p2, Ljava/lang/IllegalArgumentException;

    .line 969
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->illegalHookName:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 968
    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 971
    :cond_2f
    :goto_2f
    iget-object v0, p0, Lorg/eclipse/jgit/api/CommitCommand;->hookErrRedirect:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public setHookOutputStream(Ljava/io/PrintStream;)Lorg/eclipse/jgit/api/CommitCommand;
    .registers 3

    const-string v0, "pre-commit"

    .line 903
    invoke-virtual {p0, v0, p1}, Lorg/eclipse/jgit/api/CommitCommand;->setHookOutputStream(Ljava/lang/String;Ljava/io/PrintStream;)Lorg/eclipse/jgit/api/CommitCommand;

    const-string v0, "commit-msg"

    .line 904
    invoke-virtual {p0, v0, p1}, Lorg/eclipse/jgit/api/CommitCommand;->setHookOutputStream(Ljava/lang/String;Ljava/io/PrintStream;)Lorg/eclipse/jgit/api/CommitCommand;

    const-string v0, "post-commit"

    .line 905
    invoke-virtual {p0, v0, p1}, Lorg/eclipse/jgit/api/CommitCommand;->setHookOutputStream(Ljava/lang/String;Ljava/io/PrintStream;)Lorg/eclipse/jgit/api/CommitCommand;

    return-object p0
.end method

.method public setHookOutputStream(Ljava/lang/String;Ljava/io/PrintStream;)Lorg/eclipse/jgit/api/CommitCommand;
    .registers 6

    const-string v0, "pre-commit"

    .line 940
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2f

    const-string v0, "commit-msg"

    .line 941
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2f

    const-string v0, "post-commit"

    .line 942
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    goto :goto_2f

    .line 943
    :cond_19
    new-instance p2, Ljava/lang/IllegalArgumentException;

    .line 944
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->illegalHookName:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 943
    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 947
    :cond_2f
    :goto_2f
    iget-object v0, p0, Lorg/eclipse/jgit/api/CommitCommand;->hookOutRedirect:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public setInsertChangeId(Z)Lorg/eclipse/jgit/api/CommitCommand;
    .registers 2

    .line 854
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/CommitCommand;->checkCallable()V

    .line 855
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->insertChangeId:Z

    return-object p0
.end method

.method public setMessage(Ljava/lang/String;)Lorg/eclipse/jgit/api/CommitCommand;
    .registers 2

    .line 655
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/CommitCommand;->checkCallable()V

    .line 656
    iput-object p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->message:Ljava/lang/String;

    return-object p0
.end method

.method public setNoVerify(Z)Lorg/eclipse/jgit/api/CommitCommand;
    .registers 2

    .line 888
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->noVerify:Z

    return-object p0
.end method

.method public setOnly(Ljava/lang/String;)Lorg/eclipse/jgit/api/CommitCommand;
    .registers 7

    .line 830
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/CommitCommand;->checkCallable()V

    .line 831
    iget-boolean v0, p0, Lorg/eclipse/jgit/api/CommitCommand;->all:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_28

    const-string v0, "/"

    .line 835
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 838
    :cond_1a
    iget-object v0, p0, Lorg/eclipse/jgit/api/CommitCommand;->only:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_27

    .line 839
    iget-object v0, p0, Lorg/eclipse/jgit/api/CommitCommand;->only:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_27
    return-object p0

    .line 832
    :cond_28
    new-instance p1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 833
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->illegalCombinationOfArguments:Ljava/lang/String;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const-string v4, "--only"

    aput-object v4, v3, v2

    const-string v2, "--all"

    aput-object v2, v3, v1

    .line 832
    invoke-static {v0, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setReflogComment(Ljava/lang/String;)Lorg/eclipse/jgit/api/CommitCommand;
    .registers 2

    .line 868
    iput-object p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->reflogComment:Ljava/lang/String;

    const/4 p1, 0x0

    .line 869
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->useDefaultReflogMessage:Z

    return-object p0
.end method

.method public setSign(Ljava/lang/Boolean;)Lorg/eclipse/jgit/api/CommitCommand;
    .registers 2

    .line 1008
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/CommitCommand;->checkCallable()V

    .line 1009
    iput-object p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->signCommit:Ljava/lang/Boolean;

    return-object p0
.end method

.method public setSigningKey(Ljava/lang/String;)Lorg/eclipse/jgit/api/CommitCommand;
    .registers 2

    .line 992
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/CommitCommand;->checkCallable()V

    .line 993
    iput-object p1, p0, Lorg/eclipse/jgit/api/CommitCommand;->signingKey:Ljava/lang/String;

    return-object p0
.end method
