###### Class org.eclipse.jgit.api.SubmoduleInitCommand (org.eclipse.jgit.api.SubmoduleInitCommand)
.class public Lorg/eclipse/jgit/api/SubmoduleInitCommand;
.super Lorg/eclipse/jgit/api/GitCommand;
.source "SubmoduleInitCommand.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/GitCommand<",
        "Ljava/util/Collection<",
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

    .line 48
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/GitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 49
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/api/SubmoduleInitCommand;->paths:Ljava/util/Collection;

    return-void
.end method


# virtual methods
.method public addPath(Ljava/lang/String;)Lorg/eclipse/jgit/api/SubmoduleInitCommand;
    .registers 3

    .line 60
    iget-object v0, p0, Lorg/eclipse/jgit/api/SubmoduleInitCommand;->paths:Ljava/util/Collection;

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
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/SubmoduleInitCommand;->call()Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/util/Collection;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 67
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/SubmoduleInitCommand;->checkCallable()V

    const/4 v0, 0x0

    .line 69
    :try_start_4
    iget-object v1, p0, Lorg/eclipse/jgit/api/SubmoduleInitCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-static {v1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->forIndex(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/submodule/SubmoduleWalk;

    move-result-object v1
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_71

    .line 70
    :try_start_a
    iget-object v2, p0, Lorg/eclipse/jgit/api/SubmoduleInitCommand;->paths:Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1b

    .line 71
    iget-object v2, p0, Lorg/eclipse/jgit/api/SubmoduleInitCommand;->paths:Ljava/util/Collection;

    invoke-static {v2}, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup;->createFromStrings(Ljava/util/Collection;)Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->setFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)Lorg/eclipse/jgit/submodule/SubmoduleWalk;

    .line 72
    :cond_1b
    iget-object v2, p0, Lorg/eclipse/jgit/api/SubmoduleInitCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v2

    .line 73
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 74
    :cond_26
    :goto_26
    invoke-virtual {v1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->next()Z

    move-result v4

    if-nez v4, :cond_3b

    .line 95
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_35

    .line 96
    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/StoredConfig;->save()V
    :try_end_35
    .catchall {:try_start_a .. :try_end_35} :catchall_6a

    :cond_35
    if-eqz v1, :cond_3a

    .line 98
    :try_start_37
    invoke-virtual {v1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->close()V
    :try_end_3a
    .catchall {:try_start_37 .. :try_end_3a} :catchall_71

    :cond_3a
    return-object v3

    .line 76
    :cond_3b
    :try_start_3b
    invoke-virtual {v1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getConfigUrl()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_42

    goto :goto_26

    .line 79
    :cond_42
    invoke-virtual {v1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getPath()Ljava/lang/String;

    move-result-object v4

    .line 80
    invoke-virtual {v1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getModuleName()Ljava/lang/String;

    move-result-object v5

    .line 83
    invoke-virtual {v1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getRemoteUrl()Ljava/lang/String;

    move-result-object v6

    .line 84
    invoke-virtual {v1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getModulesUpdate()Ljava/lang/String;

    move-result-object v7
    :try_end_52
    .catchall {:try_start_3b .. :try_end_52} :catchall_6a

    const-string v8, "submodule"

    if-eqz v6, :cond_5b

    :try_start_56
    const-string v9, "url"

    .line 86
    invoke-virtual {v2, v8, v5, v9, v6}, Lorg/eclipse/jgit/lib/StoredConfig;->setString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_5b
    if-eqz v7, :cond_62

    const-string v9, "update"

    .line 89
    invoke-virtual {v2, v8, v5, v9, v7}, Lorg/eclipse/jgit/lib/StoredConfig;->setString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_62
    if-nez v6, :cond_66

    if-eqz v7, :cond_26

    .line 92
    :cond_66
    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_69
    .catchall {:try_start_56 .. :try_end_69} :catchall_6a

    goto :goto_26

    :catchall_6a
    move-exception v0

    if-eqz v1, :cond_70

    .line 98
    :try_start_6d
    invoke-virtual {v1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->close()V

    :cond_70
    throw v0
    :try_end_71
    .catchall {:try_start_6d .. :try_end_71} :catchall_71

    :catchall_71
    move-exception v1

    if-eqz v0, :cond_7a

    if-eq v0, v1, :cond_7b

    :try_start_76
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_7b

    :cond_7a
    move-object v0, v1

    :cond_7b
    :goto_7b
    throw v0
    :try_end_7c
    .catch Ljava/io/IOException; {:try_start_76 .. :try_end_7c} :catch_7e
    .catch Lorg/eclipse/jgit/errors/ConfigInvalidException; {:try_start_76 .. :try_end_7c} :catch_7c

    :catch_7c
    move-exception v0

    goto :goto_7f

    :catch_7e
    move-exception v0

    .line 99
    :goto_7f
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method
