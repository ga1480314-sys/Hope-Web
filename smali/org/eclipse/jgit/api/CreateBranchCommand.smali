###### Class org.eclipse.jgit.api.CreateBranchCommand (org.eclipse.jgit.api.CreateBranchCommand)
.class public Lorg/eclipse/jgit/api/CreateBranchCommand;
.super Lorg/eclipse/jgit/api/GitCommand;
.source "CreateBranchCommand.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;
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
.field private force:Z

.field private name:Ljava/lang/String;

.field private startCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

.field private startPoint:Ljava/lang/String;

.field private upstreamMode:Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result()[I
    .registers 3

    .line 44
    sget-object v0, Lorg/eclipse/jgit/api/CreateBranchCommand;->$SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result:[I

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
    sput-object v0, Lorg/eclipse/jgit/api/CreateBranchCommand;->$SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result:[I

    return-object v0
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 82
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/GitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    const/4 p1, 0x0

    .line 47
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/CreateBranchCommand;->force:Z

    const-string p1, "HEAD"

    .line 51
    iput-object p1, p0, Lorg/eclipse/jgit/api/CreateBranchCommand;->startPoint:Ljava/lang/String;

    return-void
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

    .line 241
    iget-object v0, p0, Lorg/eclipse/jgit/api/CreateBranchCommand;->startCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz v0, :cond_9

    .line 242
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->getId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    return-object v0

    .line 243
    :cond_9
    invoke-direct {p0}, Lorg/eclipse/jgit/api/CreateBranchCommand;->getStartPointOrHead()Ljava/lang/String;

    move-result-object v0

    .line 244
    iget-object v1, p0, Lorg/eclipse/jgit/api/CreateBranchCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/lib/Repository;->resolve(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    if-eqz v1, :cond_16

    return-object v1

    .line 246
    :cond_16
    new-instance v1, Lorg/eclipse/jgit/api/errors/RefNotFoundException;

    .line 247
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->refNotResolved:Ljava/lang/String;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    .line 246
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lorg/eclipse/jgit/api/errors/RefNotFoundException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private getStartPointOrHead()Ljava/lang/String;
    .registers 2

    .line 252
    iget-object v0, p0, Lorg/eclipse/jgit/api/CreateBranchCommand;->startPoint:Ljava/lang/String;

    if-eqz v0, :cond_5

    goto :goto_7

    :cond_5
    const-string v0, "HEAD"

    :goto_7
    return-object v0
.end method

.method public static isValidBranchName(Ljava/lang/String;)Z
    .registers 2

    const-string v0, "HEAD"

    .line 273
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 p0, 0x0

    return p0

    :cond_a
    const-string v0, "-"

    .line 276
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private processOptions()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/InvalidRefNameException;
        }
    .end annotation

    .line 256
    iget-object v0, p0, Lorg/eclipse/jgit/api/CreateBranchCommand;->name:Ljava/lang/String;

    if-eqz v0, :cond_25

    .line 257
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "refs/heads/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/eclipse/jgit/api/CreateBranchCommand;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/lib/Repository;->isValidRefName(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 258
    iget-object v0, p0, Lorg/eclipse/jgit/api/CreateBranchCommand;->name:Ljava/lang/String;

    invoke-static {v0}, Lorg/eclipse/jgit/api/CreateBranchCommand;->isValidBranchName(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_24

    goto :goto_25

    :cond_24
    return-void

    .line 259
    :cond_25
    :goto_25
    new-instance v0, Lorg/eclipse/jgit/api/errors/InvalidRefNameException;

    .line 260
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->branchNameInvalid:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v3, p0, Lorg/eclipse/jgit/api/CreateBranchCommand;->name:Ljava/lang/String;

    if-nez v3, :cond_36

    const-string v3, "<null>"

    :cond_36
    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 259
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/InvalidRefNameException;-><init>(Ljava/lang/String;)V

    throw v0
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
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/CreateBranchCommand;->call()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    return-object v0
.end method

.method public call()Lorg/eclipse/jgit/lib/Ref;
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;,
            Lorg/eclipse/jgit/api/errors/RefAlreadyExistsException;,
            Lorg/eclipse/jgit/api/errors/RefNotFoundException;,
            Lorg/eclipse/jgit/api/errors/InvalidRefNameException;
        }
    .end annotation

    .line 89
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/CreateBranchCommand;->checkCallable()V

    .line 90
    invoke-direct {p0}, Lorg/eclipse/jgit/api/CreateBranchCommand;->processOptions()V

    const/4 v0, 0x0

    .line 91
    :try_start_7
    new-instance v1, Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v2, p0, Lorg/eclipse/jgit/api/CreateBranchCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_e
    .catchall {:try_start_7 .. :try_end_e} :catchall_201

    .line 92
    :try_start_e
    iget-object v2, p0, Lorg/eclipse/jgit/api/CreateBranchCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    iget-object v3, p0, Lorg/eclipse/jgit/api/CreateBranchCommand;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/lib/Repository;->findRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v2
    :try_end_16
    .catchall {:try_start_e .. :try_end_16} :catchall_1fc

    const-string v3, "refs/heads/"

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v2, :cond_28

    .line 94
    :try_start_1c
    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_28

    move v2, v4

    goto :goto_29

    :cond_28
    move v2, v5

    .line 95
    :goto_29
    iget-boolean v6, p0, Lorg/eclipse/jgit/api/CreateBranchCommand;->force:Z

    if-nez v6, :cond_46

    if-nez v2, :cond_30

    goto :goto_46

    .line 96
    :cond_30
    new-instance v0, Lorg/eclipse/jgit/api/errors/RefAlreadyExistsException;

    .line 97
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->refAlreadyExists1:Ljava/lang/String;

    new-array v3, v4, [Ljava/lang/Object;

    iget-object v4, p0, Lorg/eclipse/jgit/api/CreateBranchCommand;->name:Ljava/lang/String;

    aput-object v4, v3, v5

    .line 96
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lorg/eclipse/jgit/api/errors/RefAlreadyExistsException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 99
    :cond_46
    :goto_46
    invoke-direct {p0}, Lorg/eclipse/jgit/api/CreateBranchCommand;->getStartPointObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v6

    .line 101
    iget-object v7, p0, Lorg/eclipse/jgit/api/CreateBranchCommand;->startPoint:Ljava/lang/String;

    if-eqz v7, :cond_5d

    .line 102
    iget-object v7, p0, Lorg/eclipse/jgit/api/CreateBranchCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    iget-object v8, p0, Lorg/eclipse/jgit/api/CreateBranchCommand;->startPoint:Ljava/lang/String;

    invoke-virtual {v7, v8}, Lorg/eclipse/jgit/lib/Repository;->findRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v7

    if-eqz v7, :cond_5d

    .line 104
    invoke-interface {v7}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v7

    goto :goto_5e

    :cond_5d
    move-object v7, v0

    :goto_5e
    const-string v8, ""
    :try_end_60
    .catchall {:try_start_1c .. :try_end_60} :catchall_1fc

    const-string v9, "refs/remotes/"

    if-nez v7, :cond_a2

    .line 113
    :try_start_64
    iget-object v7, p0, Lorg/eclipse/jgit/api/CreateBranchCommand;->startCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz v7, :cond_6d

    .line 114
    invoke-virtual {v7}, Lorg/eclipse/jgit/revwalk/RevCommit;->getShortMessage()Ljava/lang/String;

    move-result-object v7

    goto :goto_7f

    .line 116
    :cond_6d
    iget-object v7, p0, Lorg/eclipse/jgit/api/CreateBranchCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    .line 117
    invoke-direct {p0}, Lorg/eclipse/jgit/api/CreateBranchCommand;->getStartPointOrHead()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Lorg/eclipse/jgit/lib/Repository;->resolve(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v7

    .line 116
    invoke-virtual {v1, v7}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v7

    .line 118
    invoke-virtual {v7}, Lorg/eclipse/jgit/revwalk/RevCommit;->getShortMessage()Ljava/lang/String;

    move-result-object v7

    :goto_7f
    if-eqz v2, :cond_92

    .line 121
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "branch: Reset start-point to commit "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 122
    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 121
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto/16 :goto_fd

    .line 124
    :cond_92
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "branch: Created from commit "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_fd

    .line 126
    :cond_a2
    invoke-virtual {v7, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_d9

    .line 127
    invoke-virtual {v7, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_af

    goto :goto_d9

    .line 135
    :cond_af
    invoke-virtual {v1, v6}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v6

    invoke-virtual {v1, v6}, Lorg/eclipse/jgit/revwalk/RevWalk;->peel(Lorg/eclipse/jgit/revwalk/RevObject;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v6

    if-eqz v2, :cond_c9

    .line 137
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "branch: Reset start-point to tag "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 138
    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 137
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_fd

    .line 140
    :cond_c9
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "branch: Created from tag "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 141
    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 140
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_fd

    :cond_d9
    :goto_d9
    if-eqz v2, :cond_eb

    .line 130
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v10, "branch: Reset start-point to branch "

    invoke-direct {v8, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 131
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 130
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_fa

    .line 133
    :cond_eb
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v10, "branch: Created from branch "

    invoke-direct {v8, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    :goto_fa
    move-object v13, v8

    move-object v8, v7

    move-object v7, v13

    .line 144
    :goto_fd
    iget-object v10, p0, Lorg/eclipse/jgit/api/CreateBranchCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v12, p0, Lorg/eclipse/jgit/api/CreateBranchCommand;->name:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Lorg/eclipse/jgit/lib/Repository;->updateRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefUpdate;

    move-result-object v10

    .line 145
    invoke-virtual {v10, v6}, Lorg/eclipse/jgit/lib/RefUpdate;->setNewObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 146
    invoke-virtual {v10, v7, v5}, Lorg/eclipse/jgit/lib/RefUpdate;->setRefLogMessage(Ljava/lang/String;Z)V

    if-eqz v2, :cond_123

    .line 148
    iget-boolean v6, p0, Lorg/eclipse/jgit/api/CreateBranchCommand;->force:Z

    if-eqz v6, :cond_123

    .line 149
    invoke-virtual {v10}, Lorg/eclipse/jgit/lib/RefUpdate;->forceUpdate()Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object v6

    goto :goto_127

    .line 151
    :cond_123
    invoke-virtual {v10}, Lorg/eclipse/jgit/lib/RefUpdate;->update()Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object v6

    .line 153
    :goto_127
    invoke-virtual {p0, v5}, Lorg/eclipse/jgit/api/CreateBranchCommand;->setCallable(Z)V

    .line 156
    invoke-static {}, Lorg/eclipse/jgit/api/CreateBranchCommand;->$SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result()[I

    move-result-object v7

    invoke-virtual {v6}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v10

    aget v7, v7, v10

    const/4 v10, 0x3

    if-eq v7, v10, :cond_144

    const/4 v10, 0x4

    if-eq v7, v10, :cond_142

    const/4 v10, 0x5

    if-eq v7, v10, :cond_144

    const/4 v10, 0x6

    if-eq v7, v10, :cond_144

    move v2, v5

    goto :goto_144

    :cond_142
    xor-int/lit8 v2, v2, 0x1

    :cond_144
    :goto_144
    if-eqz v2, :cond_1e4

    .line 174
    iget-object v2, p0, Lorg/eclipse/jgit/api/CreateBranchCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    iget-object v6, p0, Lorg/eclipse/jgit/api/CreateBranchCommand;->name:Ljava/lang/String;

    invoke-virtual {v2, v6}, Lorg/eclipse/jgit/lib/Repository;->findRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v2

    if-eqz v2, :cond_1d8

    .line 179
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v6
    :try_end_154
    .catchall {:try_start_64 .. :try_end_154} :catchall_1fc

    if-nez v6, :cond_15a

    .line 234
    :try_start_156
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_159
    .catchall {:try_start_156 .. :try_end_159} :catchall_201

    return-object v2

    .line 187
    :cond_15a
    :try_start_15a
    iget-object v6, p0, Lorg/eclipse/jgit/api/CreateBranchCommand;->upstreamMode:Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;

    sget-object v7, Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;->SET_UPSTREAM:Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;
    :try_end_15e
    .catchall {:try_start_15a .. :try_end_15e} :catchall_1fc

    const-string v10, "branch"

    if-eq v6, v7, :cond_193

    .line 188
    :try_start_162
    iget-object v6, p0, Lorg/eclipse/jgit/api/CreateBranchCommand;->upstreamMode:Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;

    sget-object v7, Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;->TRACK:Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;

    if-ne v6, v7, :cond_169

    goto :goto_193

    .line 191
    :cond_169
    iget-object v6, p0, Lorg/eclipse/jgit/api/CreateBranchCommand;->upstreamMode:Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;

    sget-object v7, Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;->NOTRACK:Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;

    if-ne v6, v7, :cond_171

    :goto_16f
    move v4, v5

    goto :goto_193

    .line 196
    :cond_171
    iget-object v6, p0, Lorg/eclipse/jgit/api/CreateBranchCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v6}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v6

    const-string v7, "autosetupmerge"

    invoke-virtual {v6, v10, v0, v7}, Lorg/eclipse/jgit/lib/StoredConfig;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "false"

    .line 199
    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_186

    goto :goto_16f

    :cond_186
    const-string v5, "always"

    .line 201
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_18f

    goto :goto_193

    .line 206
    :cond_18f
    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    :cond_193
    :goto_193
    if-eqz v4, :cond_1d4

    .line 211
    iget-object v4, p0, Lorg/eclipse/jgit/api/CreateBranchCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v4

    .line 213
    iget-object v5, p0, Lorg/eclipse/jgit/api/CreateBranchCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v5, v8}, Lorg/eclipse/jgit/lib/Repository;->getRemoteName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5
    :try_end_1a1
    .catchall {:try_start_162 .. :try_end_1a1} :catchall_1fc

    const-string v6, "merge"

    const-string v7, "remote"

    if-eqz v5, :cond_1c5

    .line 215
    :try_start_1a7
    iget-object v9, p0, Lorg/eclipse/jgit/api/CreateBranchCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    .line 216
    invoke-virtual {v9, v8}, Lorg/eclipse/jgit/lib/Repository;->shortenRemoteBranchName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 219
    iget-object v9, p0, Lorg/eclipse/jgit/api/CreateBranchCommand;->name:Ljava/lang/String;

    .line 218
    invoke-virtual {v4, v10, v9, v7, v5}, Lorg/eclipse/jgit/lib/StoredConfig;->setString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 222
    iget-object v5, p0, Lorg/eclipse/jgit/api/CreateBranchCommand;->name:Ljava/lang/String;

    .line 223
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 221
    invoke-virtual {v4, v10, v5, v6, v3}, Lorg/eclipse/jgit/lib/StoredConfig;->setString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1d1

    .line 227
    :cond_1c5
    iget-object v3, p0, Lorg/eclipse/jgit/api/CreateBranchCommand;->name:Ljava/lang/String;

    const-string v5, "."

    .line 226
    invoke-virtual {v4, v10, v3, v7, v5}, Lorg/eclipse/jgit/lib/StoredConfig;->setString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 229
    iget-object v3, p0, Lorg/eclipse/jgit/api/CreateBranchCommand;->name:Ljava/lang/String;

    .line 228
    invoke-virtual {v4, v10, v3, v6, v8}, Lorg/eclipse/jgit/lib/StoredConfig;->setString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 231
    :goto_1d1
    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/StoredConfig;->save()V
    :try_end_1d4
    .catchall {:try_start_1a7 .. :try_end_1d4} :catchall_1fc

    .line 234
    :cond_1d4
    :try_start_1d4
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_1d7
    .catchall {:try_start_1d4 .. :try_end_1d7} :catchall_201

    return-object v2

    .line 176
    :cond_1d8
    :try_start_1d8
    new-instance v0, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 177
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->createBranchFailedUnknownReason:Ljava/lang/String;

    .line 176
    invoke-direct {v0, v2}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 170
    :cond_1e4
    new-instance v0, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 171
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->createBranchUnexpectedResult:Ljava/lang/String;

    new-array v3, v4, [Ljava/lang/Object;

    .line 172
    invoke-virtual {v6}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->name()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v5

    .line 170
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1fc
    .catchall {:try_start_1d8 .. :try_end_1fc} :catchall_1fc

    :catchall_1fc
    move-exception v0

    .line 234
    :try_start_1fd
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v0
    :try_end_201
    .catchall {:try_start_1fd .. :try_end_201} :catchall_201

    :catchall_201
    move-exception v1

    if-eqz v0, :cond_20a

    if-eq v0, v1, :cond_20b

    :try_start_206
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_20b

    :cond_20a
    move-object v0, v1

    :cond_20b
    :goto_20b
    throw v0
    :try_end_20c
    .catch Ljava/io/IOException; {:try_start_206 .. :try_end_20c} :catch_20c

    :catch_20c
    move-exception v0

    .line 235
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public setForce(Z)Lorg/eclipse/jgit/api/CreateBranchCommand;
    .registers 2

    .line 303
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/CreateBranchCommand;->checkCallable()V

    .line 304
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/CreateBranchCommand;->force:Z

    return-object p0
.end method

.method public setName(Ljava/lang/String;)Lorg/eclipse/jgit/api/CreateBranchCommand;
    .registers 2

    .line 287
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/CreateBranchCommand;->checkCallable()V

    .line 288
    iput-object p1, p0, Lorg/eclipse/jgit/api/CreateBranchCommand;->name:Ljava/lang/String;

    return-object p0
.end method

.method public setStartPoint(Ljava/lang/String;)Lorg/eclipse/jgit/api/CreateBranchCommand;
    .registers 2

    .line 317
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/CreateBranchCommand;->checkCallable()V

    .line 318
    iput-object p1, p0, Lorg/eclipse/jgit/api/CreateBranchCommand;->startPoint:Ljava/lang/String;

    const/4 p1, 0x0

    .line 319
    iput-object p1, p0, Lorg/eclipse/jgit/api/CreateBranchCommand;->startCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    return-object p0
.end method

.method public setStartPoint(Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/api/CreateBranchCommand;
    .registers 2

    .line 332
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/CreateBranchCommand;->checkCallable()V

    .line 333
    iput-object p1, p0, Lorg/eclipse/jgit/api/CreateBranchCommand;->startCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    const/4 p1, 0x0

    .line 334
    iput-object p1, p0, Lorg/eclipse/jgit/api/CreateBranchCommand;->startPoint:Ljava/lang/String;

    return-object p0
.end method

.method public setUpstreamMode(Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;)Lorg/eclipse/jgit/api/CreateBranchCommand;
    .registers 2

    .line 347
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/CreateBranchCommand;->checkCallable()V

    .line 348
    iput-object p1, p0, Lorg/eclipse/jgit/api/CreateBranchCommand;->upstreamMode:Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;

    return-object p0
.end method

###### Class org.eclipse.jgit.api.CreateBranchCommand.SetupUpstreamMode (org.eclipse.jgit.api.CreateBranchCommand$SetupUpstreamMode)
.class public final enum Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;
.super Ljava/lang/Enum;
.source "CreateBranchCommand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/CreateBranchCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "SetupUpstreamMode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;

.field public static final enum NOTRACK:Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;

.field public static final enum SET_UPSTREAM:Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;

.field public static final enum TRACK:Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 61
    new-instance v0, Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;

    const-string v1, "TRACK"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;-><init>(Ljava/lang/String;I)V

    .line 64
    sput-object v0, Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;->TRACK:Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;

    .line 65
    new-instance v1, Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;

    const-string v3, "NOTRACK"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;-><init>(Ljava/lang/String;I)V

    .line 68
    sput-object v1, Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;->NOTRACK:Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;

    .line 69
    new-instance v3, Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;

    const-string v5, "SET_UPSTREAM"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;-><init>(Ljava/lang/String;I)V

    .line 72
    sput-object v3, Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;->SET_UPSTREAM:Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;

    const/4 v5, 0x3

    new-array v5, v5, [Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    .line 60
    sput-object v5, Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;->ENUM$VALUES:[Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 60
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;->ENUM$VALUES:[Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/api/CreateBranchCommand$SetupUpstreamMode;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
