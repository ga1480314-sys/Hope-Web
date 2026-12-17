###### Class org.eclipse.jgit.api.StashListCommand (org.eclipse.jgit.api.StashListCommand)
.class public Lorg/eclipse/jgit/api/StashListCommand;
.super Lorg/eclipse/jgit/api/GitCommand;
.source "StashListCommand.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/GitCommand<",
        "Ljava/util/Collection<",
        "Lorg/eclipse/jgit/revwalk/RevCommit;",
        ">;>;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 43
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/GitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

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
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/StashListCommand;->call()Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/util/Collection;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/revwalk/RevCommit;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;,
            Lorg/eclipse/jgit/api/errors/InvalidRefNameException;
        }
    .end annotation

    const-string v0, "refs/stash"

    .line 50
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/StashListCommand;->checkCallable()V

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 53
    :try_start_7
    iget-object v3, p0, Lorg/eclipse/jgit/api/StashListCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v3, v0}, Lorg/eclipse/jgit/lib/Repository;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v3

    if-nez v3, :cond_14

    .line 54
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_13} :catch_87

    return-object v0

    .line 60
    :cond_14
    new-instance v3, Lorg/eclipse/jgit/api/ReflogCommand;

    iget-object v4, p0, Lorg/eclipse/jgit/api/StashListCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v3, v4}, Lorg/eclipse/jgit/api/ReflogCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 61
    invoke-virtual {v3, v0}, Lorg/eclipse/jgit/api/ReflogCommand;->setRef(Ljava/lang/String;)Lorg/eclipse/jgit/api/ReflogCommand;

    .line 62
    invoke-virtual {v3}, Lorg/eclipse/jgit/api/ReflogCommand;->call()Ljava/util/Collection;

    move-result-object v0

    .line 63
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2d

    .line 64
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 66
    :cond_2d
    new-instance v3, Ljava/util/ArrayList;

    .line 67
    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v4

    .line 66
    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v4, 0x0

    .line 68
    :try_start_37
    new-instance v5, Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v6, p0, Lorg/eclipse/jgit/api/StashListCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v5, v6}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_3e
    .catchall {:try_start_37 .. :try_end_3e} :catchall_7d

    .line 69
    :try_start_3e
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_42
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6
    :try_end_46
    .catchall {:try_start_3e .. :try_end_46} :catchall_77

    if-nez v6, :cond_4c

    .line 78
    :try_start_48
    invoke-virtual {v5}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_4b
    .catchall {:try_start_48 .. :try_end_4b} :catchall_7d

    return-object v3

    .line 69
    :cond_4c
    :try_start_4c
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/eclipse/jgit/lib/ReflogEntry;
    :try_end_52
    .catchall {:try_start_4c .. :try_end_52} :catchall_77

    .line 71
    :try_start_52
    invoke-interface {v6}, Lorg/eclipse/jgit/lib/ReflogEntry;->getNewId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v7

    invoke-virtual {v5, v7}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v7

    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_5d
    .catch Ljava/io/IOException; {:try_start_52 .. :try_end_5d} :catch_5e
    .catchall {:try_start_52 .. :try_end_5d} :catchall_77

    goto :goto_42

    :catch_5e
    move-exception v0

    .line 73
    :try_start_5f
    new-instance v3, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 74
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->cannotReadCommit:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-interface {v6}, Lorg/eclipse/jgit/lib/ReflogEntry;->getNewId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v6

    aput-object v6, v2, v1

    .line 73
    invoke-static {v4, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3
    :try_end_77
    .catchall {:try_start_5f .. :try_end_77} :catchall_77

    :catchall_77
    move-exception v0

    move-object v4, v0

    .line 78
    :try_start_79
    invoke-virtual {v5}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v4
    :try_end_7d
    .catchall {:try_start_79 .. :try_end_7d} :catchall_7d

    :catchall_7d
    move-exception v0

    if-eqz v4, :cond_86

    if-eq v4, v0, :cond_85

    invoke-virtual {v4, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_85
    move-object v0, v4

    :cond_86
    throw v0

    :catch_87
    move-exception v3

    .line 56
    new-instance v4, Lorg/eclipse/jgit/api/errors/InvalidRefNameException;

    .line 57
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v5

    iget-object v5, v5, Lorg/eclipse/jgit/internal/JGitText;->cannotRead:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v0, v2, v1

    .line 56
    invoke-static {v5, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v0, v3}, Lorg/eclipse/jgit/api/errors/InvalidRefNameException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v4
.end method
