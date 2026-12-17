###### Class org.eclipse.jgit.api.SubmoduleSyncCommand (org.eclipse.jgit.api.SubmoduleSyncCommand)
.class public Lorg/eclipse/jgit/api/SubmoduleSyncCommand;
.super Lorg/eclipse/jgit/api/GitCommand;
.source "SubmoduleSyncCommand.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/GitCommand<",
        "Ljava/util/Map<",
        "Ljava/lang/String;",
        "Ljava/lang/String;",
        ">;>;"
    }
.end annotation


# instance fields
.field private final paths:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 50
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/GitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 51
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/api/SubmoduleSyncCommand;->paths:Ljava/util/Collection;

    return-void
.end method


# virtual methods
.method public addPath(Ljava/lang/String;)Lorg/eclipse/jgit/api/SubmoduleSyncCommand;
    .registers 3

    .line 62
    iget-object v0, p0, Lorg/eclipse/jgit/api/SubmoduleSyncCommand;->paths:Ljava/util/Collection;

    invoke-interface {v0, p1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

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
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/SubmoduleSyncCommand;->call()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/util/Map;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    const-string v0, "url"

    .line 85
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/SubmoduleSyncCommand;->checkCallable()V

    const/4 v1, 0x0

    .line 87
    :try_start_6
    iget-object v2, p0, Lorg/eclipse/jgit/api/SubmoduleSyncCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-static {v2}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->forIndex(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/submodule/SubmoduleWalk;

    move-result-object v2
    :try_end_c
    .catchall {:try_start_6 .. :try_end_c} :catchall_97

    .line 88
    :try_start_c
    iget-object v3, p0, Lorg/eclipse/jgit/api/SubmoduleSyncCommand;->paths:Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1d

    .line 89
    iget-object v3, p0, Lorg/eclipse/jgit/api/SubmoduleSyncCommand;->paths:Ljava/util/Collection;

    invoke-static {v3}, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup;->createFromStrings(Ljava/util/Collection;)Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->setFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)Lorg/eclipse/jgit/submodule/SubmoduleWalk;

    .line 90
    :cond_1d
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 91
    iget-object v4, p0, Lorg/eclipse/jgit/api/SubmoduleSyncCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v4

    .line 92
    :cond_28
    :goto_28
    invoke-virtual {v2}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->next()Z

    move-result v5

    if-nez v5, :cond_3d

    .line 129
    invoke-interface {v3}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_37

    .line 130
    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/StoredConfig;->save()V
    :try_end_37
    .catchall {:try_start_c .. :try_end_37} :catchall_8f

    :cond_37
    if-eqz v2, :cond_3c

    .line 132
    :try_start_39
    invoke-virtual {v2}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->close()V
    :try_end_3c
    .catchall {:try_start_39 .. :try_end_3c} :catchall_97

    :cond_3c
    return-object v3

    .line 93
    :cond_3d
    :try_start_3d
    invoke-virtual {v2}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getRemoteUrl()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_44

    goto :goto_28

    .line 97
    :cond_44
    invoke-virtual {v2}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getPath()Ljava/lang/String;

    move-result-object v6

    const-string v7, "submodule"

    .line 98
    invoke-virtual {v4, v7, v6, v0, v5}, Lorg/eclipse/jgit/lib/StoredConfig;->setString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 100
    invoke-interface {v3, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_50
    .catchall {:try_start_3d .. :try_end_50} :catchall_8f

    .line 102
    :try_start_50
    invoke-virtual {v2}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v6

    if-nez v6, :cond_5c

    if-eqz v6, :cond_28

    .line 127
    :goto_58
    invoke-virtual {v6}, Lorg/eclipse/jgit/lib/Repository;->close()V
    :try_end_5b
    .catchall {:try_start_50 .. :try_end_5b} :catchall_85

    goto :goto_28

    .line 110
    :cond_5c
    :try_start_5c
    invoke-virtual {v6}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v7

    .line 113
    invoke-virtual {p0, v6}, Lorg/eclipse/jgit/api/SubmoduleSyncCommand;->getHeadBranch(Lorg/eclipse/jgit/lib/Repository;)Ljava/lang/String;

    move-result-object v8
    :try_end_64
    .catchall {:try_start_5c .. :try_end_64} :catchall_7d

    const-string v9, "remote"

    if-eqz v8, :cond_6f

    :try_start_68
    const-string v10, "branch"

    .line 116
    invoke-virtual {v7, v10, v8, v9}, Lorg/eclipse/jgit/lib/StoredConfig;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    goto :goto_70

    :cond_6f
    move-object v8, v1

    :goto_70
    if-nez v8, :cond_74

    const-string v8, "origin"

    .line 124
    :cond_74
    invoke-virtual {v7, v9, v8, v0, v5}, Lorg/eclipse/jgit/lib/StoredConfig;->setString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 126
    invoke-virtual {v7}, Lorg/eclipse/jgit/lib/StoredConfig;->save()V
    :try_end_7a
    .catchall {:try_start_68 .. :try_end_7a} :catchall_7d

    if-eqz v6, :cond_28

    goto :goto_58

    :catchall_7d
    move-exception v0

    move-object v1, v0

    if-eqz v6, :cond_84

    .line 127
    :try_start_81
    invoke-virtual {v6}, Lorg/eclipse/jgit/lib/Repository;->close()V

    :cond_84
    throw v1
    :try_end_85
    .catchall {:try_start_81 .. :try_end_85} :catchall_85

    :catchall_85
    move-exception v0

    if-eqz v1, :cond_8e

    if-eq v1, v0, :cond_8d

    :try_start_8a
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_8d
    move-object v0, v1

    :cond_8e
    throw v0
    :try_end_8f
    .catchall {:try_start_8a .. :try_end_8f} :catchall_8f

    :catchall_8f
    move-exception v0

    move-object v1, v0

    if-eqz v2, :cond_96

    .line 132
    :try_start_93
    invoke-virtual {v2}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->close()V

    :cond_96
    throw v1
    :try_end_97
    .catchall {:try_start_93 .. :try_end_97} :catchall_97

    :catchall_97
    move-exception v0

    if-eqz v1, :cond_a0

    if-eq v1, v0, :cond_9f

    :try_start_9c
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_9f
    move-object v0, v1

    :cond_a0
    throw v0
    :try_end_a1
    .catch Ljava/io/IOException; {:try_start_9c .. :try_end_a1} :catch_a3
    .catch Lorg/eclipse/jgit/errors/ConfigInvalidException; {:try_start_9c .. :try_end_a1} :catch_a1

    :catch_a1
    move-exception v0

    goto :goto_a4

    :catch_a3
    move-exception v0

    .line 133
    :goto_a4
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method protected getHeadBranch(Lorg/eclipse/jgit/lib/Repository;)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "HEAD"

    .line 75
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/lib/Repository;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    if-eqz p1, :cond_1b

    .line 76
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 77
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getLeaf()Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/eclipse/jgit/lib/Repository;->shortenRefName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1b
    const/4 p1, 0x0

    return-object p1
.end method
