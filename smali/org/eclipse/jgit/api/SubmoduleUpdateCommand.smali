###### Class org.eclipse.jgit.api.SubmoduleUpdateCommand (org.eclipse.jgit.api.SubmoduleUpdateCommand)
.class public Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;
.super Lorg/eclipse/jgit/api/TransportCommand;
.source "SubmoduleUpdateCommand.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/TransportCommand<",
        "Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;",
        "Ljava/util/Collection<",
        "Ljava/lang/String;",
        ">;>;"
    }
.end annotation


# instance fields
.field private callback:Lorg/eclipse/jgit/api/CloneCommand$Callback;

.field private fetch:Z

.field private fetchCallback:Lorg/eclipse/jgit/api/FetchCommand$Callback;

.field private monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

.field private final paths:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private strategy:Lorg/eclipse/jgit/merge/MergeStrategy;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 74
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/TransportCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 57
    sget-object p1, Lorg/eclipse/jgit/merge/MergeStrategy;->RECURSIVE:Lorg/eclipse/jgit/merge/ThreeWayMergeStrategy;

    iput-object p1, p0, Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;->strategy:Lorg/eclipse/jgit/merge/MergeStrategy;

    const/4 p1, 0x0

    .line 63
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;->fetch:Z

    .line 75
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;->paths:Ljava/util/Collection;

    return-void
.end method

.method private getOrCloneSubmodule(Lorg/eclipse/jgit/submodule/SubmoduleWalk;Ljava/lang/String;)Lorg/eclipse/jgit/lib/Repository;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 121
    invoke-virtual {p1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v0

    if-nez v0, :cond_4b

    .line 123
    iget-object v0, p0, Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;->callback:Lorg/eclipse/jgit/api/CloneCommand$Callback;

    if-eqz v0, :cond_11

    .line 124
    invoke-virtual {p1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lorg/eclipse/jgit/api/CloneCommand$Callback;->cloningSubmodule(Ljava/lang/String;)V

    .line 126
    :cond_11
    invoke-static {}, Lorg/eclipse/jgit/api/Git;->cloneRepository()Lorg/eclipse/jgit/api/CloneCommand;

    move-result-object v0

    .line 127
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;->configure(Lorg/eclipse/jgit/api/TransportCommand;)Lorg/eclipse/jgit/api/GitCommand;

    .line 128
    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/api/CloneCommand;->setURI(Ljava/lang/String;)Lorg/eclipse/jgit/api/CloneCommand;

    .line 129
    invoke-virtual {p1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getDirectory()Ljava/io/File;

    move-result-object p2

    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/api/CloneCommand;->setDirectory(Ljava/io/File;)Lorg/eclipse/jgit/api/CloneCommand;

    .line 131
    new-instance p2, Ljava/io/File;

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object v2

    const-string v3, "modules"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 132
    invoke-virtual {p1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getPath()Ljava/lang/String;

    move-result-object p1

    .line 131
    invoke-direct {p2, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 130
    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/api/CloneCommand;->setGitDir(Ljava/io/File;)Lorg/eclipse/jgit/api/CloneCommand;

    .line 133
    iget-object p1, p0, Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    if-eqz p1, :cond_42

    .line 134
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/api/CloneCommand;->setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/api/CloneCommand;

    .line 136
    :cond_42
    invoke-virtual {v0}, Lorg/eclipse/jgit/api/CloneCommand;->call()Lorg/eclipse/jgit/api/Git;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/api/Git;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v0

    goto :goto_6f

    .line 137
    :cond_4b
    iget-boolean p2, p0, Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;->fetch:Z

    if-eqz p2, :cond_6f

    .line 138
    iget-object p2, p0, Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;->fetchCallback:Lorg/eclipse/jgit/api/FetchCommand$Callback;

    if-eqz p2, :cond_5a

    .line 139
    invoke-virtual {p1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Lorg/eclipse/jgit/api/FetchCommand$Callback;->fetchingSubmodule(Ljava/lang/String;)V

    .line 141
    :cond_5a
    invoke-static {v0}, Lorg/eclipse/jgit/api/Git;->wrap(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/api/Git;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/api/Git;->fetch()Lorg/eclipse/jgit/api/FetchCommand;

    move-result-object p1

    .line 142
    iget-object p2, p0, Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    if-eqz p2, :cond_69

    .line 143
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/api/FetchCommand;->setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/api/FetchCommand;

    .line 145
    :cond_69
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;->configure(Lorg/eclipse/jgit/api/TransportCommand;)Lorg/eclipse/jgit/api/GitCommand;

    .line 146
    invoke-virtual {p1}, Lorg/eclipse/jgit/api/FetchCommand;->call()Lorg/eclipse/jgit/transport/FetchResult;

    :cond_6f
    :goto_6f
    return-object v0
.end method


# virtual methods
.method public addPath(Ljava/lang/String;)Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;
    .registers 3

    .line 115
    iget-object v0, p0, Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;->paths:Ljava/util/Collection;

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
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;->call()Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/util/Collection;
    .registers 10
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
            Lorg/eclipse/jgit/api/errors/InvalidConfigurationException;,
            Lorg/eclipse/jgit/api/errors/NoHeadException;,
            Lorg/eclipse/jgit/api/errors/ConcurrentRefUpdateException;,
            Lorg/eclipse/jgit/api/errors/CheckoutConflictException;,
            Lorg/eclipse/jgit/api/errors/InvalidMergeHeadsException;,
            Lorg/eclipse/jgit/api/errors/WrongRepositoryStateException;,
            Lorg/eclipse/jgit/api/errors/NoMessageException;,
            Lorg/eclipse/jgit/api/errors/NoHeadException;,
            Lorg/eclipse/jgit/api/errors/RefNotFoundException;,
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 162
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;->checkCallable()V

    const/4 v0, 0x0

    .line 164
    :try_start_4
    iget-object v1, p0, Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-static {v1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->forIndex(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/submodule/SubmoduleWalk;

    move-result-object v1
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_f3

    .line 165
    :try_start_a
    iget-object v2, p0, Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;->paths:Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1b

    .line 166
    iget-object v2, p0, Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;->paths:Ljava/util/Collection;

    invoke-static {v2}, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup;->createFromStrings(Ljava/util/Collection;)Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->setFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)Lorg/eclipse/jgit/submodule/SubmoduleWalk;

    .line 167
    :cond_1b
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 168
    :goto_20
    invoke-virtual {v1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->next()Z

    move-result v3
    :try_end_24
    .catchall {:try_start_a .. :try_end_24} :catchall_ec

    if-nez v3, :cond_2c

    if-eqz v1, :cond_2b

    .line 217
    :try_start_28
    invoke-virtual {v1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->close()V
    :try_end_2b
    .catchall {:try_start_28 .. :try_end_2b} :catchall_f3

    :cond_2b
    return-object v2

    .line 170
    :cond_2c
    :try_start_2c
    invoke-virtual {v1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getModulesPath()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_33

    goto :goto_20

    .line 173
    :cond_33
    invoke-virtual {v1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getConfigUrl()Ljava/lang/String;

    move-result-object v3
    :try_end_37
    .catchall {:try_start_2c .. :try_end_37} :catchall_ec

    if-nez v3, :cond_3a

    goto :goto_20

    .line 177
    :cond_3a
    :try_start_3a
    invoke-direct {p0, v1, v3}, Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;->getOrCloneSubmodule(Lorg/eclipse/jgit/submodule/SubmoduleWalk;Ljava/lang/String;)Lorg/eclipse/jgit/lib/Repository;

    move-result-object v3
    :try_end_3e
    .catchall {:try_start_3a .. :try_end_3e} :catchall_e1

    .line 178
    :try_start_3e
    new-instance v4, Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-direct {v4, v3}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_43
    .catchall {:try_start_3e .. :try_end_43} :catchall_d1

    .line 180
    :try_start_43
    invoke-virtual {v1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v5

    .line 182
    invoke-virtual {v1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getConfigUpdate()Ljava/lang/String;

    move-result-object v6

    const-string v7, "merge"

    .line 183
    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6d

    .line 184
    new-instance v6, Lorg/eclipse/jgit/api/MergeCommand;

    invoke-direct {v6, v3}, Lorg/eclipse/jgit/api/MergeCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 185
    invoke-virtual {v6, v5}, Lorg/eclipse/jgit/api/MergeCommand;->include(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/api/MergeCommand;

    .line 186
    iget-object v5, p0, Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-virtual {v6, v5}, Lorg/eclipse/jgit/api/MergeCommand;->setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/api/MergeCommand;

    .line 187
    iget-object v5, p0, Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;->strategy:Lorg/eclipse/jgit/merge/MergeStrategy;

    invoke-virtual {v6, v5}, Lorg/eclipse/jgit/api/MergeCommand;->setStrategy(Lorg/eclipse/jgit/merge/MergeStrategy;)Lorg/eclipse/jgit/api/MergeCommand;

    .line 188
    invoke-virtual {v6}, Lorg/eclipse/jgit/api/MergeCommand;->call()Lorg/eclipse/jgit/api/MergeResult;

    goto :goto_bb

    :cond_6d
    const-string v7, "rebase"

    .line 189
    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_8b

    .line 190
    new-instance v6, Lorg/eclipse/jgit/api/RebaseCommand;

    invoke-direct {v6, v3}, Lorg/eclipse/jgit/api/RebaseCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 191
    invoke-virtual {v6, v5}, Lorg/eclipse/jgit/api/RebaseCommand;->setUpstream(Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/api/RebaseCommand;

    .line 192
    iget-object v5, p0, Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-virtual {v6, v5}, Lorg/eclipse/jgit/api/RebaseCommand;->setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/api/RebaseCommand;

    .line 193
    iget-object v5, p0, Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;->strategy:Lorg/eclipse/jgit/merge/MergeStrategy;

    invoke-virtual {v6, v5}, Lorg/eclipse/jgit/api/RebaseCommand;->setStrategy(Lorg/eclipse/jgit/merge/MergeStrategy;)Lorg/eclipse/jgit/api/RebaseCommand;

    .line 194
    invoke-virtual {v6}, Lorg/eclipse/jgit/api/RebaseCommand;->call()Lorg/eclipse/jgit/api/RebaseResult;

    goto :goto_bb

    .line 198
    :cond_8b
    new-instance v6, Lorg/eclipse/jgit/dircache/DirCacheCheckout;

    .line 199
    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/Repository;->lockDirCache()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v7

    .line 200
    invoke-virtual {v5}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v8

    .line 198
    invoke-direct {v6, v3, v7, v8}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/dircache/DirCache;Lorg/eclipse/jgit/lib/ObjectId;)V

    const/4 v7, 0x1

    .line 201
    invoke-virtual {v6, v7}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->setFailOnConflict(Z)V

    .line 202
    iget-object v8, p0, Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-virtual {v6, v8}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 203
    invoke-virtual {v6}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->checkout()Z

    const-string v6, "HEAD"

    .line 204
    invoke-virtual {v3, v6, v7}, Lorg/eclipse/jgit/lib/Repository;->updateRef(Ljava/lang/String;Z)Lorg/eclipse/jgit/lib/RefUpdate;

    move-result-object v6

    .line 206
    invoke-virtual {v6, v5}, Lorg/eclipse/jgit/lib/RefUpdate;->setNewObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 207
    invoke-virtual {v6}, Lorg/eclipse/jgit/lib/RefUpdate;->forceUpdate()Lorg/eclipse/jgit/lib/RefUpdate$Result;

    .line 208
    iget-object v6, p0, Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;->callback:Lorg/eclipse/jgit/api/CloneCommand$Callback;

    if-eqz v6, :cond_bb

    .line 210
    invoke-virtual {v1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getPath()Ljava/lang/String;

    move-result-object v7

    .line 209
    invoke-interface {v6, v5, v7}, Lorg/eclipse/jgit/api/CloneCommand$Callback;->checkingOut(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V
    :try_end_bb
    .catchall {:try_start_43 .. :try_end_bb} :catchall_cc

    .line 213
    :cond_bb
    :goto_bb
    :try_start_bb
    invoke-virtual {v4}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_be
    .catchall {:try_start_bb .. :try_end_be} :catchall_d1

    if-eqz v3, :cond_c3

    :try_start_c0
    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/Repository;->close()V
    :try_end_c3
    .catchall {:try_start_c0 .. :try_end_c3} :catchall_e1

    .line 214
    :cond_c3
    :try_start_c3
    invoke-virtual {v1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_ca
    .catchall {:try_start_c3 .. :try_end_ca} :catchall_ec

    goto/16 :goto_20

    :catchall_cc
    move-exception v0

    .line 213
    :try_start_cd
    invoke-virtual {v4}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v0
    :try_end_d1
    .catchall {:try_start_cd .. :try_end_d1} :catchall_d1

    :catchall_d1
    move-exception v2

    if-nez v0, :cond_d6

    move-object v0, v2

    goto :goto_db

    :cond_d6
    if-eq v0, v2, :cond_db

    :try_start_d8
    invoke-virtual {v0, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_db
    :goto_db
    if-eqz v3, :cond_e0

    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/Repository;->close()V

    :cond_e0
    throw v0
    :try_end_e1
    .catchall {:try_start_d8 .. :try_end_e1} :catchall_e1

    :catchall_e1
    move-exception v2

    if-eqz v0, :cond_ea

    if-eq v0, v2, :cond_eb

    :try_start_e6
    invoke-virtual {v0, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_eb

    :cond_ea
    move-object v0, v2

    :cond_eb
    :goto_eb
    throw v0
    :try_end_ec
    .catchall {:try_start_e6 .. :try_end_ec} :catchall_ec

    :catchall_ec
    move-exception v0

    if-eqz v1, :cond_f2

    .line 217
    :try_start_ef
    invoke-virtual {v1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->close()V

    :cond_f2
    throw v0
    :try_end_f3
    .catchall {:try_start_ef .. :try_end_f3} :catchall_f3

    :catchall_f3
    move-exception v1

    if-eqz v0, :cond_fc

    if-eq v0, v1, :cond_fd

    :try_start_f8
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_fd

    :cond_fc
    move-object v0, v1

    :cond_fd
    :goto_fd
    throw v0
    :try_end_fe
    .catch Ljava/io/IOException; {:try_start_f8 .. :try_end_fe} :catch_109
    .catch Lorg/eclipse/jgit/errors/ConfigInvalidException; {:try_start_f8 .. :try_end_fe} :catch_fe

    :catch_fe
    move-exception v0

    .line 220
    new-instance v1, Lorg/eclipse/jgit/api/errors/InvalidConfigurationException;

    invoke-virtual {v0}, Lorg/eclipse/jgit/errors/ConfigInvalidException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/InvalidConfigurationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catch_109
    move-exception v0

    .line 218
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public setCallback(Lorg/eclipse/jgit/api/CloneCommand$Callback;)Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;
    .registers 2

    .line 246
    iput-object p1, p0, Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;->callback:Lorg/eclipse/jgit/api/CloneCommand$Callback;

    return-object p0
.end method

.method public setFetch(Z)Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;
    .registers 2

    .line 103
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;->fetch:Z

    return-object p0
.end method

.method public setFetchCallback(Lorg/eclipse/jgit/api/FetchCommand$Callback;)Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;
    .registers 2

    .line 260
    iput-object p1, p0, Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;->fetchCallback:Lorg/eclipse/jgit/api/FetchCommand$Callback;

    return-object p0
.end method

.method public setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;
    .registers 2

    .line 89
    iput-object p1, p0, Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    return-object p0
.end method

.method public setStrategy(Lorg/eclipse/jgit/merge/MergeStrategy;)Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;
    .registers 2

    .line 233
    iput-object p1, p0, Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;->strategy:Lorg/eclipse/jgit/merge/MergeStrategy;

    return-object p0
.end method
