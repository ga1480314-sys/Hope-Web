###### Class org.eclipse.jgit.api.FetchCommand (org.eclipse.jgit.api.FetchCommand)
.class public Lorg/eclipse/jgit/api/FetchCommand;
.super Lorg/eclipse/jgit/api/TransportCommand;
.source "FetchCommand.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/api/FetchCommand$Callback;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/TransportCommand<",
        "Lorg/eclipse/jgit/api/FetchCommand;",
        "Lorg/eclipse/jgit/transport/FetchResult;",
        ">;"
    }
.end annotation


# instance fields
.field private callback:Lorg/eclipse/jgit/api/FetchCommand$Callback;

.field private checkFetchedObjects:Z

.field private dryRun:Z

.field private initialBranch:Ljava/lang/String;

.field private isForceUpdate:Z

.field private monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

.field private refSpecs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/RefSpec;",
            ">;"
        }
    .end annotation
.end field

.field private remote:Ljava/lang/String;

.field private removeDeletedRefs:Ljava/lang/Boolean;

.field private submoduleRecurseMode:Lorg/eclipse/jgit/lib/SubmoduleConfig$FetchRecurseSubmodulesMode;

.field private tagOption:Lorg/eclipse/jgit/transport/TagOpt;

.field private thin:Z


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 3

    .line 102
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/TransportCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    const-string p1, "origin"

    .line 55
    iput-object p1, p0, Lorg/eclipse/jgit/api/FetchCommand;->remote:Ljava/lang/String;

    .line 59
    sget-object p1, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    iput-object p1, p0, Lorg/eclipse/jgit/api/FetchCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    const/4 p1, 0x1

    .line 67
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/FetchCommand;->thin:Z

    const/4 p1, 0x0

    .line 71
    iput-object p1, p0, Lorg/eclipse/jgit/api/FetchCommand;->submoduleRecurseMode:Lorg/eclipse/jgit/lib/SubmoduleConfig$FetchRecurseSubmodulesMode;

    .line 103
    new-instance p1, Ljava/util/ArrayList;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p1, p0, Lorg/eclipse/jgit/api/FetchCommand;->refSpecs:Ljava/util/List;

    return-void
.end method

.method private applyOptions(Ljava/util/List;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/RefSpec;",
            ">;)",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/RefSpec;",
            ">;"
        }
    .end annotation

    .line 238
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/FetchCommand;->isForceUpdate()Z

    move-result v0

    if-nez v0, :cond_7

    return-object p1

    .line 241
    :cond_7
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 242
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_11
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_18

    return-object v0

    :cond_18
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/RefSpec;

    const/4 v2, 0x1

    .line 243
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/transport/RefSpec;->setForceUpdate(Z)Lorg/eclipse/jgit/transport/RefSpec;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_11
.end method

.method private fetchSubmodules(Lorg/eclipse/jgit/transport/FetchResult;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/TransportException;,
            Lorg/eclipse/jgit/api/errors/GitAPIException;,
            Lorg/eclipse/jgit/api/errors/InvalidConfigurationException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 136
    :try_start_1
    new-instance v1, Lorg/eclipse/jgit/submodule/SubmoduleWalk;

    iget-object v2, p0, Lorg/eclipse/jgit/api/FetchCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_e8

    .line 137
    :try_start_8
    new-instance v2, Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v3, p0, Lorg/eclipse/jgit/api/FetchCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v2, v3}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_f
    .catchall {:try_start_8 .. :try_end_f} :catchall_da

    .line 139
    :try_start_f
    iget-object v3, p0, Lorg/eclipse/jgit/api/FetchCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    const-string v4, "FETCH_HEAD"

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/lib/Repository;->resolve(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3
    :try_end_17
    .catchall {:try_start_f .. :try_end_17} :catchall_d4

    if-nez v3, :cond_20

    .line 185
    :try_start_19
    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_1c
    .catchall {:try_start_19 .. :try_end_1c} :catchall_da

    :try_start_1c
    invoke-virtual {v1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->close()V
    :try_end_1f
    .catchall {:try_start_1c .. :try_end_1f} :catchall_e8

    return-void

    .line 143
    :cond_20
    :try_start_20
    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseTree(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v3

    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->setTree(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/submodule/SubmoduleWalk;

    .line 144
    :cond_27
    :goto_27
    invoke-virtual {v1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->next()Z

    move-result v3
    :try_end_2b
    .catchall {:try_start_20 .. :try_end_2b} :catchall_d4

    if-nez v3, :cond_34

    .line 185
    :try_start_2d
    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_30
    .catchall {:try_start_2d .. :try_end_30} :catchall_da

    :try_start_30
    invoke-virtual {v1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->close()V
    :try_end_33
    .catchall {:try_start_30 .. :try_end_33} :catchall_e8

    return-void

    .line 145
    :cond_34
    :try_start_34
    invoke-virtual {v1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v3
    :try_end_38
    .catchall {:try_start_34 .. :try_end_38} :catchall_ca

    if-eqz v3, :cond_c7

    .line 150
    :try_start_3a
    invoke-virtual {v1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getModulesPath()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_c7

    .line 151
    invoke-virtual {v1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getConfigUrl()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_48

    goto/16 :goto_c7

    .line 156
    :cond_48
    invoke-virtual {v1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getPath()Ljava/lang/String;

    move-result-object v4

    .line 155
    invoke-direct {p0, v4}, Lorg/eclipse/jgit/api/FetchCommand;->getRecurseMode(Ljava/lang/String;)Lorg/eclipse/jgit/lib/SubmoduleConfig$FetchRecurseSubmodulesMode;

    move-result-object v4

    .line 164
    sget-object v5, Lorg/eclipse/jgit/lib/SubmoduleConfig$FetchRecurseSubmodulesMode;->ON_DEMAND:Lorg/eclipse/jgit/lib/SubmoduleConfig$FetchRecurseSubmodulesMode;

    if-ne v4, v5, :cond_62

    .line 165
    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/Repository;->getObjectDatabase()Lorg/eclipse/jgit/lib/ObjectDatabase;

    move-result-object v5

    .line 166
    invoke-virtual {v1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/eclipse/jgit/lib/ObjectDatabase;->has(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v5

    if-eqz v5, :cond_66

    .line 167
    :cond_62
    sget-object v5, Lorg/eclipse/jgit/lib/SubmoduleConfig$FetchRecurseSubmodulesMode;->YES:Lorg/eclipse/jgit/lib/SubmoduleConfig$FetchRecurseSubmodulesMode;

    if-ne v4, v5, :cond_b8

    .line 168
    :cond_66
    new-instance v5, Lorg/eclipse/jgit/api/FetchCommand;

    invoke-direct {v5, v3}, Lorg/eclipse/jgit/api/FetchCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 169
    iget-object v6, p0, Lorg/eclipse/jgit/api/FetchCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-virtual {v5, v6}, Lorg/eclipse/jgit/api/FetchCommand;->setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/api/FetchCommand;

    move-result-object v5

    .line 170
    iget-object v6, p0, Lorg/eclipse/jgit/api/FetchCommand;->tagOption:Lorg/eclipse/jgit/transport/TagOpt;

    invoke-virtual {v5, v6}, Lorg/eclipse/jgit/api/FetchCommand;->setTagOpt(Lorg/eclipse/jgit/transport/TagOpt;)Lorg/eclipse/jgit/api/FetchCommand;

    move-result-object v5

    .line 171
    iget-boolean v6, p0, Lorg/eclipse/jgit/api/FetchCommand;->checkFetchedObjects:Z

    invoke-virtual {v5, v6}, Lorg/eclipse/jgit/api/FetchCommand;->setCheckFetchedObjects(Z)Lorg/eclipse/jgit/api/FetchCommand;

    move-result-object v5

    .line 172
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/FetchCommand;->isRemoveDeletedRefs()Z

    move-result v6

    invoke-virtual {v5, v6}, Lorg/eclipse/jgit/api/FetchCommand;->setRemoveDeletedRefs(Z)Lorg/eclipse/jgit/api/FetchCommand;

    move-result-object v5

    .line 173
    iget-boolean v6, p0, Lorg/eclipse/jgit/api/FetchCommand;->thin:Z

    invoke-virtual {v5, v6}, Lorg/eclipse/jgit/api/FetchCommand;->setThin(Z)Lorg/eclipse/jgit/api/FetchCommand;

    move-result-object v5

    .line 174
    iget-object v6, p0, Lorg/eclipse/jgit/api/FetchCommand;->refSpecs:Ljava/util/List;

    invoke-direct {p0, v6}, Lorg/eclipse/jgit/api/FetchCommand;->applyOptions(Ljava/util/List;)Ljava/util/List;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/eclipse/jgit/api/FetchCommand;->setRefSpecs(Ljava/util/List;)Lorg/eclipse/jgit/api/FetchCommand;

    move-result-object v5

    .line 175
    iget-boolean v6, p0, Lorg/eclipse/jgit/api/FetchCommand;->dryRun:Z

    invoke-virtual {v5, v6}, Lorg/eclipse/jgit/api/FetchCommand;->setDryRun(Z)Lorg/eclipse/jgit/api/FetchCommand;

    move-result-object v5

    .line 176
    invoke-virtual {v5, v4}, Lorg/eclipse/jgit/api/FetchCommand;->setRecurseSubmodules(Lorg/eclipse/jgit/lib/SubmoduleConfig$FetchRecurseSubmodulesMode;)Lorg/eclipse/jgit/api/FetchCommand;

    move-result-object v4

    .line 177
    invoke-virtual {p0, v4}, Lorg/eclipse/jgit/api/FetchCommand;->configure(Lorg/eclipse/jgit/api/TransportCommand;)Lorg/eclipse/jgit/api/GitCommand;

    .line 178
    iget-object v5, p0, Lorg/eclipse/jgit/api/FetchCommand;->callback:Lorg/eclipse/jgit/api/FetchCommand$Callback;

    if-eqz v5, :cond_ad

    .line 179
    invoke-virtual {v1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Lorg/eclipse/jgit/api/FetchCommand$Callback;->fetchingSubmodule(Ljava/lang/String;)V

    .line 181
    :cond_ad
    invoke-virtual {v1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4}, Lorg/eclipse/jgit/api/FetchCommand;->call()Lorg/eclipse/jgit/transport/FetchResult;

    move-result-object v4

    invoke-virtual {p1, v5, v4}, Lorg/eclipse/jgit/transport/FetchResult;->addSubmodule(Ljava/lang/String;Lorg/eclipse/jgit/transport/FetchResult;)V
    :try_end_b8
    .catchall {:try_start_3a .. :try_end_b8} :catchall_bf

    :cond_b8
    if-eqz v3, :cond_27

    .line 183
    :goto_ba
    :try_start_ba
    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/Repository;->close()V

    goto/16 :goto_27

    :catchall_bf
    move-exception p1

    move-object v0, p1

    if-eqz v3, :cond_c6

    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/Repository;->close()V

    :cond_c6
    throw v0
    :try_end_c7
    .catchall {:try_start_ba .. :try_end_c7} :catchall_ca

    :cond_c7
    :goto_c7
    if-eqz v3, :cond_27

    goto :goto_ba

    :catchall_ca
    move-exception p1

    if-eqz v0, :cond_d3

    if-eq v0, p1, :cond_d2

    :try_start_cf
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_d2
    move-object p1, v0

    :cond_d3
    throw p1
    :try_end_d4
    .catchall {:try_start_cf .. :try_end_d4} :catchall_d4

    :catchall_d4
    move-exception p1

    move-object v0, p1

    .line 185
    :try_start_d6
    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v0
    :try_end_da
    .catchall {:try_start_d6 .. :try_end_da} :catchall_da

    :catchall_da
    move-exception p1

    if-eqz v0, :cond_e3

    if-eq v0, p1, :cond_e4

    :try_start_df
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_e4

    :cond_e3
    move-object v0, p1

    :cond_e4
    :goto_e4
    invoke-virtual {v1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->close()V

    throw v0
    :try_end_e8
    .catchall {:try_start_df .. :try_end_e8} :catchall_e8

    :catchall_e8
    move-exception p1

    if-eqz v0, :cond_f1

    if-eq v0, p1, :cond_f0

    :try_start_ed
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_f0
    move-object p1, v0

    :cond_f1
    throw p1
    :try_end_f2
    .catch Ljava/io/IOException; {:try_start_ed .. :try_end_f2} :catch_fd
    .catch Lorg/eclipse/jgit/errors/ConfigInvalidException; {:try_start_ed .. :try_end_f2} :catch_f2

    :catch_f2
    move-exception p1

    .line 188
    new-instance v0, Lorg/eclipse/jgit/api/errors/InvalidConfigurationException;

    invoke-virtual {p1}, Lorg/eclipse/jgit/errors/ConfigInvalidException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lorg/eclipse/jgit/api/errors/InvalidConfigurationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :catch_fd
    move-exception p1

    .line 186
    new-instance v0, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method private getRecurseMode(Ljava/lang/String;)Lorg/eclipse/jgit/lib/SubmoduleConfig$FetchRecurseSubmodulesMode;
    .registers 9

    .line 108
    iget-object v0, p0, Lorg/eclipse/jgit/api/FetchCommand;->submoduleRecurseMode:Lorg/eclipse/jgit/lib/SubmoduleConfig$FetchRecurseSubmodulesMode;

    if-eqz v0, :cond_5

    return-object v0

    .line 113
    :cond_5
    iget-object v0, p0, Lorg/eclipse/jgit/api/FetchCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v1

    .line 114
    invoke-static {}, Lorg/eclipse/jgit/lib/SubmoduleConfig$FetchRecurseSubmodulesMode;->values()[Lorg/eclipse/jgit/lib/SubmoduleConfig$FetchRecurseSubmodulesMode;

    move-result-object v2

    const-string v3, "submodule"

    const-string v5, "fetchRecurseSubmodules"

    const/4 v6, 0x0

    move-object v4, p1

    .line 113
    invoke-virtual/range {v1 .. v6}, Lorg/eclipse/jgit/lib/StoredConfig;->getEnum([Ljava/lang/Enum;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Enum;)Ljava/lang/Enum;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/lib/SubmoduleConfig$FetchRecurseSubmodulesMode;

    if-eqz p1, :cond_1e

    return-object p1

    .line 122
    :cond_1e
    iget-object p1, p0, Lorg/eclipse/jgit/api/FetchCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v0

    invoke-static {}, Lorg/eclipse/jgit/lib/SubmoduleConfig$FetchRecurseSubmodulesMode;->values()[Lorg/eclipse/jgit/lib/SubmoduleConfig$FetchRecurseSubmodulesMode;

    move-result-object v1

    const-string v2, "fetch"

    const/4 v3, 0x0

    const-string v4, "recurseSubmodules"

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Lorg/eclipse/jgit/lib/StoredConfig;->getEnum([Ljava/lang/Enum;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Enum;)Ljava/lang/Enum;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/lib/SubmoduleConfig$FetchRecurseSubmodulesMode;

    if-eqz p1, :cond_37

    return-object p1

    .line 130
    :cond_37
    sget-object p1, Lorg/eclipse/jgit/lib/SubmoduleConfig$FetchRecurseSubmodulesMode;->ON_DEMAND:Lorg/eclipse/jgit/lib/SubmoduleConfig$FetchRecurseSubmodulesMode;

    return-object p1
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
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/FetchCommand;->call()Lorg/eclipse/jgit/transport/FetchResult;

    move-result-object v0

    return-object v0
.end method

.method public call()Lorg/eclipse/jgit/transport/FetchResult;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;,
            Lorg/eclipse/jgit/api/errors/InvalidRemoteException;,
            Lorg/eclipse/jgit/api/errors/TransportException;
        }
    .end annotation

    .line 203
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/FetchCommand;->checkCallable()V

    const/4 v0, 0x0

    .line 205
    :try_start_4
    iget-object v1, p0, Lorg/eclipse/jgit/api/FetchCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    iget-object v2, p0, Lorg/eclipse/jgit/api/FetchCommand;->remote:Ljava/lang/String;

    invoke-static {v1, v2}, Lorg/eclipse/jgit/transport/Transport;->open(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;)Lorg/eclipse/jgit/transport/Transport;

    move-result-object v1
    :try_end_c
    .catchall {:try_start_4 .. :try_end_c} :catchall_52

    .line 206
    :try_start_c
    iget-boolean v2, p0, Lorg/eclipse/jgit/api/FetchCommand;->checkFetchedObjects:Z

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/transport/Transport;->setCheckFetchedObjects(Z)V

    .line 207
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/FetchCommand;->isRemoveDeletedRefs()Z

    move-result v2

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/transport/Transport;->setRemoveDeletedRefs(Z)V

    .line 208
    iget-boolean v2, p0, Lorg/eclipse/jgit/api/FetchCommand;->dryRun:Z

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/transport/Transport;->setDryRun(Z)V

    .line 209
    iget-object v2, p0, Lorg/eclipse/jgit/api/FetchCommand;->tagOption:Lorg/eclipse/jgit/transport/TagOpt;

    if-eqz v2, :cond_24

    .line 210
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/transport/Transport;->setTagOpt(Lorg/eclipse/jgit/transport/TagOpt;)V

    .line 211
    :cond_24
    iget-boolean v2, p0, Lorg/eclipse/jgit/api/FetchCommand;->thin:Z

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/transport/Transport;->setFetchThin(Z)V

    .line 212
    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/api/FetchCommand;->configure(Lorg/eclipse/jgit/transport/Transport;)Lorg/eclipse/jgit/api/GitCommand;

    .line 213
    iget-object v2, p0, Lorg/eclipse/jgit/api/FetchCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    .line 214
    iget-object v3, p0, Lorg/eclipse/jgit/api/FetchCommand;->refSpecs:Ljava/util/List;

    invoke-direct {p0, v3}, Lorg/eclipse/jgit/api/FetchCommand;->applyOptions(Ljava/util/List;)Ljava/util/List;

    move-result-object v3

    iget-object v4, p0, Lorg/eclipse/jgit/api/FetchCommand;->initialBranch:Ljava/lang/String;

    .line 213
    invoke-virtual {v1, v2, v3, v4}, Lorg/eclipse/jgit/transport/Transport;->fetch(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Collection;Ljava/lang/String;)Lorg/eclipse/jgit/transport/FetchResult;

    move-result-object v2

    .line 215
    iget-object v3, p0, Lorg/eclipse/jgit/api/FetchCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/Repository;->isBare()Z

    move-result v3

    if-nez v3, :cond_45

    .line 216
    invoke-direct {p0, v2}, Lorg/eclipse/jgit/api/FetchCommand;->fetchSubmodules(Lorg/eclipse/jgit/transport/FetchResult;)V
    :try_end_45
    .catchall {:try_start_c .. :try_end_45} :catchall_4b

    :cond_45
    if-eqz v1, :cond_4a

    .line 220
    :try_start_47
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/Transport;->close()V

    :cond_4a
    return-object v2

    :catchall_4b
    move-exception v0

    if-eqz v1, :cond_51

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/Transport;->close()V

    :cond_51
    throw v0
    :try_end_52
    .catchall {:try_start_47 .. :try_end_52} :catchall_52

    :catchall_52
    move-exception v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_5d

    if-eq v0, v1, :cond_5e

    :try_start_59
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_5e

    :cond_5d
    move-object v0, v1

    :cond_5e
    :goto_5e
    throw v0
    :try_end_5f
    .catch Lorg/eclipse/jgit/errors/NoRemoteRepositoryException; {:try_start_59 .. :try_end_5f} :catch_8e
    .catch Lorg/eclipse/jgit/errors/TransportException; {:try_start_59 .. :try_end_5f} :catch_83
    .catch Ljava/net/URISyntaxException; {:try_start_59 .. :try_end_5f} :catch_6c
    .catch Lorg/eclipse/jgit/errors/NotSupportedException; {:try_start_59 .. :try_end_5f} :catch_5f

    :catch_5f
    move-exception v0

    .line 230
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 231
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->exceptionCaughtDuringExecutionOfFetchCommand:Ljava/lang/String;

    .line 230
    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catch_6c
    move-exception v0

    .line 227
    new-instance v1, Lorg/eclipse/jgit/api/errors/InvalidRemoteException;

    .line 228
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->invalidRemote:Ljava/lang/String;

    new-array v3, v3, [Ljava/lang/Object;

    iget-object v5, p0, Lorg/eclipse/jgit/api/FetchCommand;->remote:Ljava/lang/String;

    aput-object v5, v3, v2

    .line 227
    invoke-static {v4, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/InvalidRemoteException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catch_83
    move-exception v0

    .line 224
    new-instance v1, Lorg/eclipse/jgit/api/errors/TransportException;

    .line 225
    invoke-virtual {v0}, Lorg/eclipse/jgit/errors/TransportException;->getMessage()Ljava/lang/String;

    move-result-object v2

    .line 224
    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/TransportException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catch_8e
    move-exception v0

    .line 221
    new-instance v1, Lorg/eclipse/jgit/api/errors/InvalidRemoteException;

    .line 222
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->invalidRemote:Ljava/lang/String;

    new-array v3, v3, [Ljava/lang/Object;

    iget-object v5, p0, Lorg/eclipse/jgit/api/FetchCommand;->remote:Ljava/lang/String;

    aput-object v5, v3, v2

    .line 221
    invoke-static {v4, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/InvalidRemoteException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public getProgressMonitor()Lorg/eclipse/jgit/lib/ProgressMonitor;
    .registers 2

    .line 365
    iget-object v0, p0, Lorg/eclipse/jgit/api/FetchCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    return-object v0
.end method

.method public getRefSpecs()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/RefSpec;",
            ">;"
        }
    .end annotation

    .line 392
    iget-object v0, p0, Lorg/eclipse/jgit/api/FetchCommand;->refSpecs:Ljava/util/List;

    return-object v0
.end method

.method public getRemote()Ljava/lang/String;
    .registers 2

    .line 292
    iget-object v0, p0, Lorg/eclipse/jgit/api/FetchCommand;->remote:Ljava/lang/String;

    return-object v0
.end method

.method public getTimeout()I
    .registers 2

    .line 301
    iget v0, p0, Lorg/eclipse/jgit/api/FetchCommand;->timeout:I

    return v0
.end method

.method public isCheckFetchedObjects()Z
    .registers 2

    .line 310
    iget-boolean v0, p0, Lorg/eclipse/jgit/api/FetchCommand;->checkFetchedObjects:Z

    return v0
.end method

.method public isDryRun()Z
    .registers 2

    .line 439
    iget-boolean v0, p0, Lorg/eclipse/jgit/api/FetchCommand;->dryRun:Z

    return v0
.end method

.method public isForceUpdate()Z
    .registers 2

    .line 530
    iget-boolean v0, p0, Lorg/eclipse/jgit/api/FetchCommand;->isForceUpdate:Z

    return v0
.end method

.method public isRemoveDeletedRefs()Z
    .registers 6

    .line 332
    iget-object v0, p0, Lorg/eclipse/jgit/api/FetchCommand;->removeDeletedRefs:Ljava/lang/Boolean;

    if-eqz v0, :cond_9

    .line 333
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    .line 337
    :cond_9
    iget-object v0, p0, Lorg/eclipse/jgit/api/FetchCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v0

    const-string v1, "fetch"

    const/4 v2, 0x0

    const-string v3, "prune"

    const/4 v4, 0x0

    .line 338
    invoke-virtual {v0, v1, v2, v3, v4}, Lorg/eclipse/jgit/lib/StoredConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    const-string v2, "remote"

    .line 341
    iget-object v4, p0, Lorg/eclipse/jgit/api/FetchCommand;->remote:Ljava/lang/String;

    .line 340
    invoke-virtual {v0, v2, v4, v3, v1}, Lorg/eclipse/jgit/lib/StoredConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public isThin()Z
    .registers 2

    .line 461
    iget-boolean v0, p0, Lorg/eclipse/jgit/api/FetchCommand;->thin:Z

    return v0
.end method

.method public setCallback(Lorg/eclipse/jgit/api/FetchCommand$Callback;)Lorg/eclipse/jgit/api/FetchCommand;
    .registers 2

    .line 519
    iput-object p1, p0, Lorg/eclipse/jgit/api/FetchCommand;->callback:Lorg/eclipse/jgit/api/FetchCommand$Callback;

    return-object p0
.end method

.method public setCheckFetchedObjects(Z)Lorg/eclipse/jgit/api/FetchCommand;
    .registers 2

    .line 321
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/FetchCommand;->checkCallable()V

    .line 322
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/FetchCommand;->checkFetchedObjects:Z

    return-object p0
.end method

.method public setDryRun(Z)Lorg/eclipse/jgit/api/FetchCommand;
    .registers 2

    .line 450
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/FetchCommand;->checkCallable()V

    .line 451
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/FetchCommand;->dryRun:Z

    return-object p0
.end method

.method public setForceUpdate(Z)Lorg/eclipse/jgit/api/FetchCommand;
    .registers 2

    .line 542
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/FetchCommand;->isForceUpdate:Z

    return-object p0
.end method

.method public setInitialBranch(Ljava/lang/String;)Lorg/eclipse/jgit/api/FetchCommand;
    .registers 2

    .line 506
    iput-object p1, p0, Lorg/eclipse/jgit/api/FetchCommand;->initialBranch:Ljava/lang/String;

    return-object p0
.end method

.method public setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/api/FetchCommand;
    .registers 2

    .line 378
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/FetchCommand;->checkCallable()V

    if-nez p1, :cond_7

    .line 380
    sget-object p1, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    .line 382
    :cond_7
    iput-object p1, p0, Lorg/eclipse/jgit/api/FetchCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    return-object p0
.end method

.method public setRecurseSubmodules(Lorg/eclipse/jgit/lib/SubmoduleConfig$FetchRecurseSubmodulesMode;)Lorg/eclipse/jgit/api/FetchCommand;
    .registers 2
    .param p1    # Lorg/eclipse/jgit/lib/SubmoduleConfig$FetchRecurseSubmodulesMode;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    .line 265
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/FetchCommand;->checkCallable()V

    .line 266
    iput-object p1, p0, Lorg/eclipse/jgit/api/FetchCommand;->submoduleRecurseMode:Lorg/eclipse/jgit/lib/SubmoduleConfig$FetchRecurseSubmodulesMode;

    return-object p0
.end method

.method public setRefSpecs(Ljava/util/List;)Lorg/eclipse/jgit/api/FetchCommand;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/RefSpec;",
            ">;)",
            "Lorg/eclipse/jgit/api/FetchCommand;"
        }
    .end annotation

    .line 427
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/FetchCommand;->checkCallable()V

    .line 428
    iget-object v0, p0, Lorg/eclipse/jgit/api/FetchCommand;->refSpecs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 429
    iget-object v0, p0, Lorg/eclipse/jgit/api/FetchCommand;->refSpecs:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-object p0
.end method

.method public varargs setRefSpecs([Ljava/lang/String;)Lorg/eclipse/jgit/api/FetchCommand;
    .registers 3

    .line 405
    invoke-static {p1}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lorg/eclipse/jgit/api/FetchCommand$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/eclipse/jgit/api/FetchCommand$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p1

    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 404
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/api/FetchCommand;->setRefSpecs(Ljava/util/List;)Lorg/eclipse/jgit/api/FetchCommand;

    move-result-object p1

    return-object p1
.end method

.method public varargs setRefSpecs([Lorg/eclipse/jgit/transport/RefSpec;)Lorg/eclipse/jgit/api/FetchCommand;
    .registers 2

    .line 416
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/api/FetchCommand;->setRefSpecs(Ljava/util/List;)Lorg/eclipse/jgit/api/FetchCommand;

    move-result-object p1

    return-object p1
.end method

.method public setRemote(Ljava/lang/String;)Lorg/eclipse/jgit/api/FetchCommand;
    .registers 2

    .line 281
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/FetchCommand;->checkCallable()V

    .line 282
    iput-object p1, p0, Lorg/eclipse/jgit/api/FetchCommand;->remote:Ljava/lang/String;

    return-object p0
.end method

.method public setRemoveDeletedRefs(Z)Lorg/eclipse/jgit/api/FetchCommand;
    .registers 2

    .line 354
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/FetchCommand;->checkCallable()V

    .line 355
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/api/FetchCommand;->removeDeletedRefs:Ljava/lang/Boolean;

    return-object p0
.end method

.method public setTagOpt(Lorg/eclipse/jgit/transport/TagOpt;)Lorg/eclipse/jgit/api/FetchCommand;
    .registers 2

    .line 487
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/FetchCommand;->checkCallable()V

    .line 488
    iput-object p1, p0, Lorg/eclipse/jgit/api/FetchCommand;->tagOption:Lorg/eclipse/jgit/transport/TagOpt;

    return-object p0
.end method

.method public setThin(Z)Lorg/eclipse/jgit/api/FetchCommand;
    .registers 2

    .line 474
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/FetchCommand;->checkCallable()V

    .line 475
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/FetchCommand;->thin:Z

    return-object p0
.end method

###### Class org.eclipse.jgit.api.FetchCommand.Callback (org.eclipse.jgit.api.FetchCommand$Callback)
.class public interface abstract Lorg/eclipse/jgit/api/FetchCommand$Callback;
.super Ljava/lang/Object;
.source "FetchCommand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/FetchCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Callback"
.end annotation


# virtual methods
.method public abstract fetchingSubmodule(Ljava/lang/String;)V
.end method

###### Class org.eclipse.jgit.api.FetchCommand$$ExternalSyntheticLambda0 (org.eclipse.jgit.api.FetchCommand$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/api/FetchCommand$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    new-instance v0, Lorg/eclipse/jgit/transport/RefSpec;

    check-cast p1, Ljava/lang/String;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/transport/RefSpec;-><init>(Ljava/lang/String;)V

    return-object v0
.end method
