###### Class org.eclipse.jgit.api.DeleteBranchCommand (org.eclipse.jgit.api.DeleteBranchCommand)
.class public Lorg/eclipse/jgit/api/DeleteBranchCommand;
.super Lorg/eclipse/jgit/api/GitCommand;
.source "DeleteBranchCommand.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/GitCommand<",
        "Ljava/util/List<",
        "Ljava/lang/String;",
        ">;>;"
    }
.end annotation


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result:[I


# instance fields
.field private final branchNames:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private force:Z


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result()[I
    .registers 3

    .line 49
    sget-object v0, Lorg/eclipse/jgit/api/DeleteBranchCommand;->$SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result:[I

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
    sput-object v0, Lorg/eclipse/jgit/api/DeleteBranchCommand;->$SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result:[I

    return-object v0
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 61
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/GitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 50
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/api/DeleteBranchCommand;->branchNames:Ljava/util/Set;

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
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/DeleteBranchCommand;->call()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/util/List;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;,
            Lorg/eclipse/jgit/api/errors/NotMergedException;,
            Lorg/eclipse/jgit/api/errors/CannotDeleteCurrentBranchException;
        }
    .end annotation

    .line 68
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/DeleteBranchCommand;->checkCallable()V

    .line 69
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 70
    iget-object v1, p0, Lorg/eclipse/jgit/api/DeleteBranchCommand;->branchNames:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_11

    return-object v0

    .line 73
    :cond_11
    :try_start_11
    iget-object v1, p0, Lorg/eclipse/jgit/api/DeleteBranchCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->getFullBranch()Ljava/lang/String;

    move-result-object v1

    .line 74
    iget-boolean v2, p0, Lorg/eclipse/jgit/api/DeleteBranchCommand;->force:Z
    :try_end_19
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_19} :catch_11d

    if-nez v2, :cond_78

    const/4 v2, 0x0

    .line 77
    :try_start_1c
    new-instance v3, Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v4, p0, Lorg/eclipse/jgit/api/DeleteBranchCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v3, v4}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_23
    .catchall {:try_start_1c .. :try_end_23} :catchall_6e

    .line 79
    :try_start_23
    iget-object v4, p0, Lorg/eclipse/jgit/api/DeleteBranchCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    const-string v5, "HEAD"

    invoke-virtual {v4, v5}, Lorg/eclipse/jgit/lib/Repository;->resolve(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v4

    .line 80
    iget-object v5, p0, Lorg/eclipse/jgit/api/DeleteBranchCommand;->branchNames:Ljava/util/Set;

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_35
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6
    :try_end_39
    .catchall {:try_start_23 .. :try_end_39} :catchall_68

    if-nez v6, :cond_3f

    .line 93
    :try_start_3b
    invoke-virtual {v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_3e
    .catchall {:try_start_3b .. :try_end_3e} :catchall_6e

    goto :goto_78

    .line 80
    :cond_3f
    :try_start_3f
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-nez v6, :cond_48

    goto :goto_35

    .line 83
    :cond_48
    iget-object v7, p0, Lorg/eclipse/jgit/api/DeleteBranchCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v7, v6}, Lorg/eclipse/jgit/lib/Repository;->findRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v7

    if-nez v7, :cond_51

    goto :goto_35

    .line 88
    :cond_51
    iget-object v7, p0, Lorg/eclipse/jgit/api/DeleteBranchCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v7, v6}, Lorg/eclipse/jgit/lib/Repository;->resolve(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v6

    invoke-virtual {v3, v6}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v6

    .line 89
    invoke-virtual {v3, v6, v4}, Lorg/eclipse/jgit/revwalk/RevWalk;->isMergedInto(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevCommit;)Z

    move-result v6

    if-eqz v6, :cond_62

    goto :goto_35

    .line 90
    :cond_62
    new-instance v0, Lorg/eclipse/jgit/api/errors/NotMergedException;

    invoke-direct {v0}, Lorg/eclipse/jgit/api/errors/NotMergedException;-><init>()V

    throw v0
    :try_end_68
    .catchall {:try_start_3f .. :try_end_68} :catchall_68

    :catchall_68
    move-exception v0

    move-object v2, v0

    .line 93
    :try_start_6a
    invoke-virtual {v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v2
    :try_end_6e
    .catchall {:try_start_6a .. :try_end_6e} :catchall_6e

    :catchall_6e
    move-exception v0

    if-eqz v2, :cond_77

    if-eq v2, v0, :cond_76

    :try_start_73
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_76
    move-object v0, v2

    :cond_77
    throw v0

    :cond_78
    :goto_78
    const/4 v2, 0x0

    .line 95
    invoke-virtual {p0, v2}, Lorg/eclipse/jgit/api/DeleteBranchCommand;->setCallable(Z)V

    .line 96
    iget-object v3, p0, Lorg/eclipse/jgit/api/DeleteBranchCommand;->branchNames:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_82
    :goto_82
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_89

    return-object v0

    :cond_89
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-nez v4, :cond_92

    goto :goto_82

    .line 99
    :cond_92
    iget-object v5, p0, Lorg/eclipse/jgit/api/DeleteBranchCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v5, v4}, Lorg/eclipse/jgit/lib/Repository;->findRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v5

    if-nez v5, :cond_9b

    goto :goto_82

    .line 102
    :cond_9b
    invoke-interface {v5}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v5

    .line 103
    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    const/4 v7, 0x1

    if-nez v6, :cond_109

    .line 109
    iget-object v4, p0, Lorg/eclipse/jgit/api/DeleteBranchCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v4, v5}, Lorg/eclipse/jgit/lib/Repository;->updateRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefUpdate;

    move-result-object v4

    const-string v6, "branch deleted"

    .line 110
    invoke-virtual {v4, v6, v2}, Lorg/eclipse/jgit/lib/RefUpdate;->setRefLogMessage(Ljava/lang/String;Z)V

    .line 111
    invoke-virtual {v4, v7}, Lorg/eclipse/jgit/lib/RefUpdate;->setForceUpdate(Z)V

    .line 112
    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/RefUpdate;->delete()Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object v4

    .line 115
    invoke-static {}, Lorg/eclipse/jgit/api/DeleteBranchCommand;->$SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result()[I

    move-result-object v6

    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v8

    aget v6, v6, v8

    const/4 v8, 0x2

    if-eq v6, v8, :cond_ce

    const/4 v8, 0x7

    if-eq v6, v8, :cond_ce

    const/16 v8, 0x9

    if-eq v6, v8, :cond_ce

    move v6, v7

    goto :goto_cf

    :cond_ce
    move v6, v2

    :goto_cf
    if-eqz v6, :cond_f1

    .line 126
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v4, "refs/heads/"

    .line 127
    invoke-virtual {v5, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_82

    const/16 v4, 0xb

    .line 129
    invoke-virtual {v5, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 131
    iget-object v5, p0, Lorg/eclipse/jgit/api/DeleteBranchCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v5}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v5

    const-string v6, "branch"

    .line 132
    invoke-virtual {v5, v6, v4}, Lorg/eclipse/jgit/lib/StoredConfig;->unsetSection(Ljava/lang/String;Ljava/lang/String;)V

    .line 135
    invoke-virtual {v5}, Lorg/eclipse/jgit/lib/StoredConfig;->save()V

    goto :goto_82

    .line 138
    :cond_f1
    new-instance v0, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 139
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->deleteBranchUnexpectedResult:Ljava/lang/String;

    new-array v3, v7, [Ljava/lang/Object;

    .line 140
    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->name()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v2

    .line 138
    invoke-static {v1, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 104
    :cond_109
    new-instance v0, Lorg/eclipse/jgit/api/errors/CannotDeleteCurrentBranchException;

    .line 107
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->cannotDeleteCheckedOutBranch:Ljava/lang/String;

    new-array v3, v7, [Ljava/lang/Object;

    aput-object v4, v3, v2

    .line 106
    invoke-static {v1, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 104
    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/CannotDeleteCurrentBranchException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_11d
    .catch Ljava/io/IOException; {:try_start_73 .. :try_end_11d} :catch_11d

    :catch_11d
    move-exception v0

    .line 144
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public varargs setBranchNames([Ljava/lang/String;)Lorg/eclipse/jgit/api/DeleteBranchCommand;
    .registers 3

    .line 157
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/DeleteBranchCommand;->checkCallable()V

    .line 158
    iget-object v0, p0, Lorg/eclipse/jgit/api/DeleteBranchCommand;->branchNames:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 159
    iget-object v0, p0, Lorg/eclipse/jgit/api/DeleteBranchCommand;->branchNames:Ljava/util/Set;

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    return-object p0
.end method

.method public setForce(Z)Lorg/eclipse/jgit/api/DeleteBranchCommand;
    .registers 2

    .line 175
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/DeleteBranchCommand;->checkCallable()V

    .line 176
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/DeleteBranchCommand;->force:Z

    return-object p0
.end method
