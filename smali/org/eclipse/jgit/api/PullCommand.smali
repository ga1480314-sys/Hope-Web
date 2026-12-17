###### Class org.eclipse.jgit.api.PullCommand (org.eclipse.jgit.api.PullCommand)
.class public Lorg/eclipse/jgit/api/PullCommand;
.super Lorg/eclipse/jgit/api/TransportCommand;
.source "PullCommand.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/TransportCommand<",
        "Lorg/eclipse/jgit/api/PullCommand;",
        "Lorg/eclipse/jgit/api/PullResult;",
        ">;"
    }
.end annotation


# static fields
.field private static final DOT:Ljava/lang/String; = "."


# instance fields
.field private contentStrategy:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

.field private fastForwardMode:Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

.field private monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

.field private pullRebaseMode:Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;

.field private remote:Ljava/lang/String;

.field private remoteBranchName:Ljava/lang/String;

.field private strategy:Lorg/eclipse/jgit/merge/MergeStrategy;

.field private submoduleRecurseMode:Lorg/eclipse/jgit/lib/SubmoduleConfig$FetchRecurseSubmodulesMode;

.field private tagOption:Lorg/eclipse/jgit/transport/TagOpt;


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 3

    .line 88
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/TransportCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 63
    sget-object p1, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    iput-object p1, p0, Lorg/eclipse/jgit/api/PullCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    const/4 p1, 0x0

    .line 65
    iput-object p1, p0, Lorg/eclipse/jgit/api/PullCommand;->pullRebaseMode:Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;

    .line 71
    sget-object v0, Lorg/eclipse/jgit/merge/MergeStrategy;->RECURSIVE:Lorg/eclipse/jgit/merge/ThreeWayMergeStrategy;

    iput-object v0, p0, Lorg/eclipse/jgit/api/PullCommand;->strategy:Lorg/eclipse/jgit/merge/MergeStrategy;

    .line 79
    iput-object p1, p0, Lorg/eclipse/jgit/api/PullCommand;->submoduleRecurseMode:Lorg/eclipse/jgit/lib/SubmoduleConfig$FetchRecurseSubmodulesMode;

    return-void
.end method

.method private getFastForwardMode()Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;
    .registers 8

    .line 546
    iget-object v0, p0, Lorg/eclipse/jgit/api/PullCommand;->fastForwardMode:Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

    if-eqz v0, :cond_5

    return-object v0

    .line 549
    :cond_5
    iget-object v0, p0, Lorg/eclipse/jgit/api/PullCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v1

    .line 550
    invoke-static {}, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;->values()[Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;

    move-result-object v2

    const-string v3, "pull"

    const/4 v4, 0x0

    const-string v5, "ff"

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v6}, Lorg/eclipse/jgit/lib/Config;->getEnum([Ljava/lang/Enum;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Enum;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;

    if-eqz v0, :cond_22

    .line 553
    invoke-static {v0}, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;->valueOf(Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;)Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

    move-result-object v0

    goto :goto_23

    :cond_22
    const/4 v0, 0x0

    :goto_23
    return-object v0
.end method

.method public static getRebaseMode(Ljava/lang/String;Lorg/eclipse/jgit/lib/Config;)Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;
    .registers 8

    .line 534
    invoke-static {}, Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;->values()[Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;

    move-result-object v1

    const-string v2, "branch"

    const-string v4, "rebase"

    const/4 v5, 0x0

    move-object v0, p1

    move-object v3, p0

    invoke-virtual/range {v0 .. v5}, Lorg/eclipse/jgit/lib/Config;->getEnum([Ljava/lang/Enum;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Enum;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;

    if-nez p0, :cond_25

    .line 538
    invoke-static {}, Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;->values()[Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;

    move-result-object v1

    const-string v2, "pull"

    const/4 v3, 0x0

    const-string v4, "rebase"

    .line 540
    sget-object v5, Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;->NONE:Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;

    move-object v0, p1

    .line 538
    invoke-virtual/range {v0 .. v5}, Lorg/eclipse/jgit/lib/Config;->getEnum([Ljava/lang/Enum;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Enum;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;

    :cond_25
    return-object p0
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
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/PullCommand;->call()Lorg/eclipse/jgit/api/PullResult;

    move-result-object v0

    return-object v0
.end method

.method public call()Lorg/eclipse/jgit/api/PullResult;
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;,
            Lorg/eclipse/jgit/api/errors/WrongRepositoryStateException;,
            Lorg/eclipse/jgit/api/errors/InvalidConfigurationException;,
            Lorg/eclipse/jgit/api/errors/InvalidRemoteException;,
            Lorg/eclipse/jgit/api/errors/CanceledException;,
            Lorg/eclipse/jgit/api/errors/RefNotFoundException;,
            Lorg/eclipse/jgit/api/errors/RefNotAdvertisedException;,
            Lorg/eclipse/jgit/api/errors/NoHeadException;,
            Lorg/eclipse/jgit/api/errors/TransportException;
        }
    .end annotation

    .line 187
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/PullCommand;->checkCallable()V

    .line 189
    iget-object v0, p0, Lorg/eclipse/jgit/api/PullCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->pullTaskName:Ljava/lang/String;

    const/4 v2, 0x2

    invoke-interface {v0, v1, v2}, Lorg/eclipse/jgit/lib/ProgressMonitor;->beginTask(Ljava/lang/String;I)V

    .line 190
    iget-object v0, p0, Lorg/eclipse/jgit/api/PullCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v0

    .line 194
    :try_start_15
    iget-object v1, p0, Lorg/eclipse/jgit/api/PullCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->getFullBranch()Ljava/lang/String;

    move-result-object v1
    :try_end_1b
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_1b} :catch_304

    const-string v3, "refs/heads/"

    const/4 v4, 0x0

    if-eqz v1, :cond_2d

    .line 196
    :try_start_20
    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2d

    const/16 v5, 0xb

    .line 197
    invoke-virtual {v1, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1
    :try_end_2c
    .catch Ljava/io/IOException; {:try_start_20 .. :try_end_2c} :catch_304

    goto :goto_2e

    :cond_2d
    move-object v1, v4

    .line 204
    :goto_2e
    iget-object v5, p0, Lorg/eclipse/jgit/api/PullCommand;->remoteBranchName:Ljava/lang/String;

    const-string v6, "branch"

    if-nez v5, :cond_3e

    if-eqz v1, :cond_3e

    const-string v5, "merge"

    .line 207
    invoke-virtual {v0, v6, v1, v5}, Lorg/eclipse/jgit/lib/Config;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lorg/eclipse/jgit/api/PullCommand;->remoteBranchName:Ljava/lang/String;

    .line 211
    :cond_3e
    iget-object v5, p0, Lorg/eclipse/jgit/api/PullCommand;->remoteBranchName:Ljava/lang/String;

    if-nez v5, :cond_44

    .line 212
    iput-object v1, p0, Lorg/eclipse/jgit/api/PullCommand;->remoteBranchName:Ljava/lang/String;

    .line 214
    :cond_44
    iget-object v5, p0, Lorg/eclipse/jgit/api/PullCommand;->remoteBranchName:Ljava/lang/String;

    if-eqz v5, :cond_2f8

    .line 219
    iget-object v5, p0, Lorg/eclipse/jgit/api/PullCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v5}, Lorg/eclipse/jgit/lib/Repository;->getRepositoryState()Lorg/eclipse/jgit/lib/RepositoryState;

    move-result-object v5

    sget-object v7, Lorg/eclipse/jgit/lib/RepositoryState;->SAFE:Lorg/eclipse/jgit/lib/RepositoryState;

    invoke-virtual {v5, v7}, Lorg/eclipse/jgit/lib/RepositoryState;->equals(Ljava/lang/Object;)Z

    move-result v5

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-eqz v5, :cond_2da

    .line 224
    iget-object v5, p0, Lorg/eclipse/jgit/api/PullCommand;->remote:Ljava/lang/String;

    const-string v9, "remote"

    if-nez v5, :cond_66

    if-eqz v1, :cond_66

    .line 227
    invoke-virtual {v0, v6, v1, v9}, Lorg/eclipse/jgit/lib/Config;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lorg/eclipse/jgit/api/PullCommand;->remote:Ljava/lang/String;

    .line 231
    :cond_66
    iget-object v5, p0, Lorg/eclipse/jgit/api/PullCommand;->remote:Ljava/lang/String;

    if-nez v5, :cond_6e

    const-string v5, "origin"

    .line 233
    iput-object v5, p0, Lorg/eclipse/jgit/api/PullCommand;->remote:Ljava/lang/String;

    .line 237
    :cond_6e
    iget-object v5, p0, Lorg/eclipse/jgit/api/PullCommand;->pullRebaseMode:Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;

    if-nez v5, :cond_7a

    if-eqz v1, :cond_7a

    .line 238
    invoke-static {v1, v0}, Lorg/eclipse/jgit/api/PullCommand;->getRebaseMode(Ljava/lang/String;Lorg/eclipse/jgit/lib/Config;)Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;

    move-result-object v1

    iput-object v1, p0, Lorg/eclipse/jgit/api/PullCommand;->pullRebaseMode:Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;

    .line 242
    :cond_7a
    iget-object v1, p0, Lorg/eclipse/jgit/api/PullCommand;->remote:Ljava/lang/String;

    const-string v5, "."

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    xor-int/2addr v1, v8

    if-eqz v1, :cond_103

    .line 247
    iget-object v5, p0, Lorg/eclipse/jgit/api/PullCommand;->remote:Ljava/lang/String;

    const-string v6, "url"

    .line 246
    invoke-virtual {v0, v9, v5, v6}, Lorg/eclipse/jgit/lib/Config;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_d8

    .line 256
    iget-object v5, p0, Lorg/eclipse/jgit/api/PullCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {v5}, Lorg/eclipse/jgit/lib/ProgressMonitor;->isCancelled()Z

    move-result v5

    if-nez v5, :cond_be

    .line 261
    new-instance v5, Lorg/eclipse/jgit/api/FetchCommand;

    iget-object v6, p0, Lorg/eclipse/jgit/api/PullCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v5, v6}, Lorg/eclipse/jgit/api/FetchCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    iget-object v6, p0, Lorg/eclipse/jgit/api/PullCommand;->remote:Ljava/lang/String;

    invoke-virtual {v5, v6}, Lorg/eclipse/jgit/api/FetchCommand;->setRemote(Ljava/lang/String;)Lorg/eclipse/jgit/api/FetchCommand;

    move-result-object v5

    .line 262
    iget-object v6, p0, Lorg/eclipse/jgit/api/PullCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-virtual {v5, v6}, Lorg/eclipse/jgit/api/FetchCommand;->setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/api/FetchCommand;

    move-result-object v5

    iget-object v6, p0, Lorg/eclipse/jgit/api/PullCommand;->tagOption:Lorg/eclipse/jgit/transport/TagOpt;

    invoke-virtual {v5, v6}, Lorg/eclipse/jgit/api/FetchCommand;->setTagOpt(Lorg/eclipse/jgit/transport/TagOpt;)Lorg/eclipse/jgit/api/FetchCommand;

    move-result-object v5

    .line 263
    iget-object v6, p0, Lorg/eclipse/jgit/api/PullCommand;->submoduleRecurseMode:Lorg/eclipse/jgit/lib/SubmoduleConfig$FetchRecurseSubmodulesMode;

    invoke-virtual {v5, v6}, Lorg/eclipse/jgit/api/FetchCommand;->setRecurseSubmodules(Lorg/eclipse/jgit/lib/SubmoduleConfig$FetchRecurseSubmodulesMode;)Lorg/eclipse/jgit/api/FetchCommand;

    move-result-object v5

    .line 264
    invoke-virtual {p0, v5}, Lorg/eclipse/jgit/api/PullCommand;->configure(Lorg/eclipse/jgit/api/TransportCommand;)Lorg/eclipse/jgit/api/GitCommand;

    .line 266
    invoke-virtual {v5}, Lorg/eclipse/jgit/api/FetchCommand;->call()Lorg/eclipse/jgit/transport/FetchResult;

    move-result-object v5

    goto :goto_10a

    .line 257
    :cond_be
    new-instance v0, Lorg/eclipse/jgit/api/errors/CanceledException;

    .line 258
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->operationCanceled:Ljava/lang/String;

    new-array v2, v8, [Ljava/lang/Object;

    .line 259
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->pullTaskName:Ljava/lang/String;

    aput-object v3, v2, v7

    .line 257
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/CanceledException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 250
    :cond_d8
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "remote."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 251
    iget-object v1, p0, Lorg/eclipse/jgit/api/PullCommand;->remote:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".url"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 250
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 252
    new-instance v1, Lorg/eclipse/jgit/api/errors/InvalidConfigurationException;

    .line 253
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->missingConfigurationForKey:Ljava/lang/String;

    new-array v3, v8, [Ljava/lang/Object;

    aput-object v0, v3, v7

    .line 252
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lorg/eclipse/jgit/api/errors/InvalidConfigurationException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 269
    :cond_103
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->localRepository:Ljava/lang/String;

    move-object v5, v4

    .line 273
    :goto_10a
    iget-object v6, p0, Lorg/eclipse/jgit/api/PullCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {v6, v8}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    .line 275
    iget-object v6, p0, Lorg/eclipse/jgit/api/PullCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {v6}, Lorg/eclipse/jgit/lib/ProgressMonitor;->isCancelled()Z

    move-result v6

    if-nez v6, :cond_2c0

    if-eqz v1, :cond_159

    if-eqz v5, :cond_137

    .line 286
    iget-object v1, p0, Lorg/eclipse/jgit/api/PullCommand;->remoteBranchName:Ljava/lang/String;

    invoke-virtual {v5, v1}, Lorg/eclipse/jgit/transport/FetchResult;->getAdvertisedRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v1

    if-nez v1, :cond_138

    .line 288
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 289
    iget-object v3, p0, Lorg/eclipse/jgit/api/PullCommand;->remoteBranchName:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 288
    invoke-virtual {v5, v1}, Lorg/eclipse/jgit/transport/FetchResult;->getAdvertisedRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v1

    goto :goto_138

    :cond_137
    move-object v1, v4

    :cond_138
    :goto_138
    if-eqz v1, :cond_13f

    .line 297
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    goto :goto_163

    .line 293
    :cond_13f
    new-instance v0, Lorg/eclipse/jgit/api/errors/RefNotAdvertisedException;

    .line 294
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->couldNotGetAdvertisedRef:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v3, p0, Lorg/eclipse/jgit/api/PullCommand;->remote:Ljava/lang/String;

    aput-object v3, v2, v7

    .line 295
    iget-object v3, p0, Lorg/eclipse/jgit/api/PullCommand;->remoteBranchName:Ljava/lang/String;

    aput-object v3, v2, v8

    .line 293
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/RefNotAdvertisedException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 300
    :cond_159
    :try_start_159
    iget-object v1, p0, Lorg/eclipse/jgit/api/PullCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    iget-object v3, p0, Lorg/eclipse/jgit/api/PullCommand;->remoteBranchName:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/lib/Repository;->resolve(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1
    :try_end_161
    .catch Ljava/io/IOException; {:try_start_159 .. :try_end_161} :catch_2b3

    if-eqz v1, :cond_29d

    .line 313
    :goto_163
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->upstreamBranchName:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    .line 314
    iget-object v6, p0, Lorg/eclipse/jgit/api/PullCommand;->remoteBranchName:Ljava/lang/String;

    invoke-static {v6}, Lorg/eclipse/jgit/lib/Repository;->shortenRefName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v2, v7

    aput-object v0, v2, v8

    .line 312
    invoke-static {v3, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 317
    iget-object v2, p0, Lorg/eclipse/jgit/api/PullCommand;->pullRebaseMode:Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;

    sget-object v3, Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;->NONE:Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;

    if-eq v2, v3, :cond_262

    .line 319
    :try_start_17f
    iget-object v2, p0, Lorg/eclipse/jgit/api/PullCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    const-string v3, "HEAD"

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/lib/Repository;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v2

    if-eqz v2, :cond_247

    .line 324
    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3
    :try_end_18d
    .catch Lorg/eclipse/jgit/api/errors/NoHeadException; {:try_start_17f .. :try_end_18d} :catch_260
    .catch Ljava/io/IOException; {:try_start_17f .. :try_end_18d} :catch_253

    if-nez v3, :cond_209

    .line 327
    :try_start_18f
    new-instance v0, Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v3, p0, Lorg/eclipse/jgit/api/PullCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v3}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_196
    .catchall {:try_start_18f .. :try_end_196} :catchall_1ff

    .line 329
    :try_start_196
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v3

    .line 330
    new-instance v6, Lorg/eclipse/jgit/dircache/DirCacheCheckout;

    iget-object v9, p0, Lorg/eclipse/jgit/api/PullCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    .line 331
    iget-object v10, p0, Lorg/eclipse/jgit/api/PullCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v10}, Lorg/eclipse/jgit/lib/Repository;->lockDirCache()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v10

    invoke-virtual {v3}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v11

    .line 330
    invoke-direct {v6, v9, v10, v11}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/dircache/DirCache;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 332
    invoke-virtual {v6, v8}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->setFailOnConflict(Z)V

    .line 333
    iget-object v8, p0, Lorg/eclipse/jgit/api/PullCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-virtual {v6, v8}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 334
    invoke-virtual {v6}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->checkout()Z

    .line 335
    iget-object v6, p0, Lorg/eclipse/jgit/api/PullCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    .line 336
    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->getTarget()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v2

    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Lorg/eclipse/jgit/lib/Repository;->updateRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefUpdate;

    move-result-object v2

    .line 337
    invoke-virtual {v2, v1}, Lorg/eclipse/jgit/lib/RefUpdate;->setNewObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 338
    invoke-virtual {v2, v4}, Lorg/eclipse/jgit/lib/RefUpdate;->setExpectedOldObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    const-string v1, "initial pull"

    .line 339
    invoke-virtual {v2, v1, v7}, Lorg/eclipse/jgit/lib/RefUpdate;->setRefLogMessage(Ljava/lang/String;Z)V

    .line 340
    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/RefUpdate;->update()Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object v1

    sget-object v2, Lorg/eclipse/jgit/lib/RefUpdate$Result;->NEW:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    if-ne v1, v2, :cond_1ed

    .line 344
    iget-object v1, p0, Lorg/eclipse/jgit/api/PullCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {v1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    .line 345
    new-instance v1, Lorg/eclipse/jgit/api/PullResult;

    iget-object v2, p0, Lorg/eclipse/jgit/api/PullCommand;->remote:Ljava/lang/String;

    .line 347
    sget-object v6, Lorg/eclipse/jgit/api/RebaseResult$Status;->FAST_FORWARD:Lorg/eclipse/jgit/api/RebaseResult$Status;

    .line 346
    invoke-static {v6, v3}, Lorg/eclipse/jgit/api/RebaseResult;->result(Lorg/eclipse/jgit/api/RebaseResult$Status;Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/api/RebaseResult;

    move-result-object v3

    .line 345
    invoke-direct {v1, v5, v2, v3}, Lorg/eclipse/jgit/api/PullResult;-><init>(Lorg/eclipse/jgit/transport/FetchResult;Ljava/lang/String;Lorg/eclipse/jgit/api/RebaseResult;)V
    :try_end_1e9
    .catchall {:try_start_196 .. :try_end_1e9} :catchall_1f9

    .line 349
    :try_start_1e9
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_1ec
    .catchall {:try_start_1e9 .. :try_end_1ec} :catchall_1ff

    return-object v1

    .line 341
    :cond_1ed
    :try_start_1ed
    new-instance v1, Lorg/eclipse/jgit/api/errors/NoHeadException;

    .line 342
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->commitOnRepoWithoutHEADCurrentlyNotSupported:Ljava/lang/String;

    .line 341
    invoke-direct {v1, v2}, Lorg/eclipse/jgit/api/errors/NoHeadException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_1f9
    .catchall {:try_start_1ed .. :try_end_1f9} :catchall_1f9

    :catchall_1f9
    move-exception v1

    move-object v4, v1

    .line 349
    :try_start_1fb
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v4
    :try_end_1ff
    .catchall {:try_start_1fb .. :try_end_1ff} :catchall_1ff

    :catchall_1ff
    move-exception v0

    if-eqz v4, :cond_208

    if-eq v4, v0, :cond_207

    :try_start_204
    invoke-virtual {v4, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_207
    move-object v0, v4

    :cond_208
    throw v0
    :try_end_209
    .catch Lorg/eclipse/jgit/api/errors/NoHeadException; {:try_start_204 .. :try_end_209} :catch_260
    .catch Ljava/io/IOException; {:try_start_204 .. :try_end_209} :catch_253

    .line 357
    :cond_209
    new-instance v2, Lorg/eclipse/jgit/api/RebaseCommand;

    iget-object v3, p0, Lorg/eclipse/jgit/api/PullCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v2, v3}, Lorg/eclipse/jgit/api/RebaseCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 358
    invoke-virtual {v2, v1}, Lorg/eclipse/jgit/api/RebaseCommand;->setUpstream(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/api/RebaseCommand;

    move-result-object v1

    .line 359
    iget-object v2, p0, Lorg/eclipse/jgit/api/PullCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/api/RebaseCommand;->setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/api/RebaseCommand;

    move-result-object v1

    .line 360
    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/api/RebaseCommand;->setUpstreamName(Ljava/lang/String;)Lorg/eclipse/jgit/api/RebaseCommand;

    move-result-object v0

    .line 361
    sget-object v1, Lorg/eclipse/jgit/api/RebaseCommand$Operation;->BEGIN:Lorg/eclipse/jgit/api/RebaseCommand$Operation;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/api/RebaseCommand;->setOperation(Lorg/eclipse/jgit/api/RebaseCommand$Operation;)Lorg/eclipse/jgit/api/RebaseCommand;

    move-result-object v0

    .line 362
    iget-object v1, p0, Lorg/eclipse/jgit/api/PullCommand;->strategy:Lorg/eclipse/jgit/merge/MergeStrategy;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/api/RebaseCommand;->setStrategy(Lorg/eclipse/jgit/merge/MergeStrategy;)Lorg/eclipse/jgit/api/RebaseCommand;

    move-result-object v0

    .line 363
    iget-object v1, p0, Lorg/eclipse/jgit/api/PullCommand;->contentStrategy:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/api/RebaseCommand;->setContentMergeStrategy(Lorg/eclipse/jgit/merge/ContentMergeStrategy;)Lorg/eclipse/jgit/api/RebaseCommand;

    move-result-object v0

    .line 365
    iget-object v1, p0, Lorg/eclipse/jgit/api/PullCommand;->pullRebaseMode:Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;

    sget-object v2, Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;->PRESERVE:Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;

    if-ne v1, v2, :cond_237

    move v7, v8

    .line 364
    :cond_237
    invoke-virtual {v0, v7}, Lorg/eclipse/jgit/api/RebaseCommand;->setPreserveMerges(Z)Lorg/eclipse/jgit/api/RebaseCommand;

    move-result-object v0

    .line 366
    invoke-virtual {v0}, Lorg/eclipse/jgit/api/RebaseCommand;->call()Lorg/eclipse/jgit/api/RebaseResult;

    move-result-object v0

    .line 367
    new-instance v1, Lorg/eclipse/jgit/api/PullResult;

    iget-object v2, p0, Lorg/eclipse/jgit/api/PullCommand;->remote:Ljava/lang/String;

    invoke-direct {v1, v5, v2, v0}, Lorg/eclipse/jgit/api/PullResult;-><init>(Lorg/eclipse/jgit/transport/FetchResult;Ljava/lang/String;Lorg/eclipse/jgit/api/RebaseResult;)V

    goto :goto_297

    .line 321
    :cond_247
    :try_start_247
    new-instance v0, Lorg/eclipse/jgit/api/errors/NoHeadException;

    .line 322
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->commitOnRepoWithoutHEADCurrentlyNotSupported:Ljava/lang/String;

    .line 321
    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/NoHeadException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_253
    .catch Lorg/eclipse/jgit/api/errors/NoHeadException; {:try_start_247 .. :try_end_253} :catch_260
    .catch Ljava/io/IOException; {:try_start_247 .. :try_end_253} :catch_253

    :catch_253
    move-exception v0

    .line 354
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 355
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->exceptionCaughtDuringExecutionOfPullCommand:Ljava/lang/String;

    .line 354
    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catch_260
    move-exception v0

    .line 352
    throw v0

    .line 369
    :cond_262
    new-instance v2, Lorg/eclipse/jgit/api/MergeCommand;

    iget-object v3, p0, Lorg/eclipse/jgit/api/PullCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v2, v3}, Lorg/eclipse/jgit/api/MergeCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 370
    invoke-virtual {v2, v0, v1}, Lorg/eclipse/jgit/api/MergeCommand;->include(Ljava/lang/String;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/api/MergeCommand;

    move-result-object v0

    .line 371
    iget-object v1, p0, Lorg/eclipse/jgit/api/PullCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/api/MergeCommand;->setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/api/MergeCommand;

    move-result-object v0

    .line 372
    iget-object v1, p0, Lorg/eclipse/jgit/api/PullCommand;->strategy:Lorg/eclipse/jgit/merge/MergeStrategy;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/api/MergeCommand;->setStrategy(Lorg/eclipse/jgit/merge/MergeStrategy;)Lorg/eclipse/jgit/api/MergeCommand;

    move-result-object v0

    .line 373
    iget-object v1, p0, Lorg/eclipse/jgit/api/PullCommand;->contentStrategy:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/api/MergeCommand;->setContentMergeStrategy(Lorg/eclipse/jgit/merge/ContentMergeStrategy;)Lorg/eclipse/jgit/api/MergeCommand;

    move-result-object v0

    .line 374
    invoke-direct {p0}, Lorg/eclipse/jgit/api/PullCommand;->getFastForwardMode()Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/api/MergeCommand;->setFastForward(Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;)Lorg/eclipse/jgit/api/MergeCommand;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/api/MergeCommand;->call()Lorg/eclipse/jgit/api/MergeResult;

    move-result-object v0

    .line 375
    iget-object v1, p0, Lorg/eclipse/jgit/api/PullCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {v1, v8}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    .line 376
    new-instance v1, Lorg/eclipse/jgit/api/PullResult;

    iget-object v2, p0, Lorg/eclipse/jgit/api/PullCommand;->remote:Ljava/lang/String;

    invoke-direct {v1, v5, v2, v0}, Lorg/eclipse/jgit/api/PullResult;-><init>(Lorg/eclipse/jgit/transport/FetchResult;Ljava/lang/String;Lorg/eclipse/jgit/api/MergeResult;)V

    .line 378
    :goto_297
    iget-object v0, p0, Lorg/eclipse/jgit/api/PullCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    return-object v1

    .line 302
    :cond_29d
    :try_start_29d
    new-instance v0, Lorg/eclipse/jgit/api/errors/RefNotFoundException;

    .line 303
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->refNotResolved:Ljava/lang/String;

    new-array v2, v8, [Ljava/lang/Object;

    iget-object v3, p0, Lorg/eclipse/jgit/api/PullCommand;->remoteBranchName:Ljava/lang/String;

    aput-object v3, v2, v7

    .line 302
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/RefNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2b3
    .catch Ljava/io/IOException; {:try_start_29d .. :try_end_2b3} :catch_2b3

    :catch_2b3
    move-exception v0

    .line 306
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 307
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->exceptionCaughtDuringExecutionOfPullCommand:Ljava/lang/String;

    .line 306
    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 276
    :cond_2c0
    new-instance v0, Lorg/eclipse/jgit/api/errors/CanceledException;

    .line 277
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->operationCanceled:Ljava/lang/String;

    new-array v2, v8, [Ljava/lang/Object;

    .line 278
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->pullTaskName:Ljava/lang/String;

    aput-object v3, v2, v7

    .line 276
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/CanceledException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 220
    :cond_2da
    new-instance v0, Lorg/eclipse/jgit/api/errors/WrongRepositoryStateException;

    .line 221
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->cannotPullOnARepoWithState:Ljava/lang/String;

    new-array v2, v8, [Ljava/lang/Object;

    iget-object v3, p0, Lorg/eclipse/jgit/api/PullCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    .line 222
    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/Repository;->getRepositoryState()Lorg/eclipse/jgit/lib/RepositoryState;

    move-result-object v3

    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/RepositoryState;->name()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v7

    .line 220
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/WrongRepositoryStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 215
    :cond_2f8
    new-instance v0, Lorg/eclipse/jgit/api/errors/NoHeadException;

    .line 216
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->cannotCheckoutFromUnbornBranch:Ljava/lang/String;

    .line 215
    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/NoHeadException;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_304
    move-exception v0

    .line 200
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 201
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->exceptionCaughtDuringExecutionOfPullCommand:Ljava/lang/String;

    .line 200
    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public getRemote()Ljava/lang/String;
    .registers 2

    .line 424
    iget-object v0, p0, Lorg/eclipse/jgit/api/PullCommand;->remote:Ljava/lang/String;

    return-object v0
.end method

.method public getRemoteBranchName()Ljava/lang/String;
    .registers 2

    .line 435
    iget-object v0, p0, Lorg/eclipse/jgit/api/PullCommand;->remoteBranchName:Ljava/lang/String;

    return-object v0
.end method

.method public setContentMergeStrategy(Lorg/eclipse/jgit/merge/ContentMergeStrategy;)Lorg/eclipse/jgit/api/PullCommand;
    .registers 2

    .line 462
    iput-object p1, p0, Lorg/eclipse/jgit/api/PullCommand;->contentStrategy:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    return-object p0
.end method

.method public setFastForward(Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;)Lorg/eclipse/jgit/api/PullCommand;
    .registers 2
    .param p1    # Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    .line 496
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/PullCommand;->checkCallable()V

    .line 497
    iput-object p1, p0, Lorg/eclipse/jgit/api/PullCommand;->fastForwardMode:Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

    return-object p0
.end method

.method public setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/api/PullCommand;
    .registers 2

    if-nez p1, :cond_4

    .line 100
    sget-object p1, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    .line 102
    :cond_4
    iput-object p1, p0, Lorg/eclipse/jgit/api/PullCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    return-object p0
.end method

.method public setRebase(Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;)Lorg/eclipse/jgit/api/PullCommand;
    .registers 2

    .line 167
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/PullCommand;->checkCallable()V

    .line 168
    iput-object p1, p0, Lorg/eclipse/jgit/api/PullCommand;->pullRebaseMode:Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;

    return-object p0
.end method

.method public setRebase(Z)Lorg/eclipse/jgit/api/PullCommand;
    .registers 2

    .line 126
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/PullCommand;->checkCallable()V

    if-eqz p1, :cond_8

    .line 127
    sget-object p1, Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;->REBASE:Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;

    goto :goto_a

    .line 128
    :cond_8
    sget-object p1, Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;->NONE:Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;

    .line 127
    :goto_a
    iput-object p1, p0, Lorg/eclipse/jgit/api/PullCommand;->pullRebaseMode:Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;

    return-object p0
.end method

.method public setRecurseSubmodules(Lorg/eclipse/jgit/lib/SubmoduleConfig$FetchRecurseSubmodulesMode;)Lorg/eclipse/jgit/api/PullCommand;
    .registers 2
    .param p1    # Lorg/eclipse/jgit/lib/SubmoduleConfig$FetchRecurseSubmodulesMode;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    .line 514
    iput-object p1, p0, Lorg/eclipse/jgit/api/PullCommand;->submoduleRecurseMode:Lorg/eclipse/jgit/lib/SubmoduleConfig$FetchRecurseSubmodulesMode;

    return-object p0
.end method

.method public setRemote(Ljava/lang/String;)Lorg/eclipse/jgit/api/PullCommand;
    .registers 2

    .line 395
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/PullCommand;->checkCallable()V

    .line 396
    iput-object p1, p0, Lorg/eclipse/jgit/api/PullCommand;->remote:Ljava/lang/String;

    return-object p0
.end method

.method public setRemoteBranchName(Ljava/lang/String;)Lorg/eclipse/jgit/api/PullCommand;
    .registers 2

    .line 412
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/PullCommand;->checkCallable()V

    .line 413
    iput-object p1, p0, Lorg/eclipse/jgit/api/PullCommand;->remoteBranchName:Ljava/lang/String;

    return-object p0
.end method

.method public setStrategy(Lorg/eclipse/jgit/merge/MergeStrategy;)Lorg/eclipse/jgit/api/PullCommand;
    .registers 2

    .line 447
    iput-object p1, p0, Lorg/eclipse/jgit/api/PullCommand;->strategy:Lorg/eclipse/jgit/merge/MergeStrategy;

    return-object p0
.end method

.method public setTagOpt(Lorg/eclipse/jgit/transport/TagOpt;)Lorg/eclipse/jgit/api/PullCommand;
    .registers 2

    .line 475
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/PullCommand;->checkCallable()V

    .line 476
    iput-object p1, p0, Lorg/eclipse/jgit/api/PullCommand;->tagOption:Lorg/eclipse/jgit/transport/TagOpt;

    return-object p0
.end method
