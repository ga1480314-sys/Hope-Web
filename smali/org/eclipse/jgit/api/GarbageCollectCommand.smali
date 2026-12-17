###### Class org.eclipse.jgit.api.GarbageCollectCommand (org.eclipse.jgit.api.GarbageCollectCommand)
.class public Lorg/eclipse/jgit/api/GarbageCollectCommand;
.super Lorg/eclipse/jgit/api/GitCommand;
.source "GarbageCollectCommand.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/GitCommand<",
        "Ljava/util/Properties;",
        ">;"
    }
.end annotation


# static fields
.field public static final DEFAULT_GC_AGGRESSIVE_DEPTH:I = 0xfa

.field public static final DEFAULT_GC_AGGRESSIVE_WINDOW:I = 0xfa


# instance fields
.field private expire:Ljava/util/Date;

.field private monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

.field private pconfig:Lorg/eclipse/jgit/storage/pack/PackConfig;


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 3

    .line 72
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/GitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 73
    new-instance v0, Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/storage/pack/PackConfig;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    iput-object v0, p0, Lorg/eclipse/jgit/api/GarbageCollectCommand;->pconfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

    return-void
.end method

.method private static toProperties(Lorg/eclipse/jgit/internal/storage/file/GC$RepoStatistics;)Ljava/util/Properties;
    .registers 4

    .line 223
    new-instance v0, Ljava/util/Properties;

    invoke-direct {v0}, Ljava/util/Properties;-><init>()V

    .line 224
    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/file/GC$RepoStatistics;->numberOfLooseObjects:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "numberOfLooseObjects"

    invoke-virtual {v0, v2, v1}, Ljava/util/Properties;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 225
    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/file/GC$RepoStatistics;->numberOfLooseRefs:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "numberOfLooseRefs"

    invoke-virtual {v0, v2, v1}, Ljava/util/Properties;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 226
    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/file/GC$RepoStatistics;->numberOfPackedObjects:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "numberOfPackedObjects"

    invoke-virtual {v0, v2, v1}, Ljava/util/Properties;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 227
    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/file/GC$RepoStatistics;->numberOfPackedRefs:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "numberOfPackedRefs"

    invoke-virtual {v0, v2, v1}, Ljava/util/Properties;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 228
    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/file/GC$RepoStatistics;->numberOfPackFiles:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "numberOfPackFiles"

    invoke-virtual {v0, v2, v1}, Ljava/util/Properties;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 229
    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/file/GC$RepoStatistics;->sizeOfLooseObjects:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "sizeOfLooseObjects"

    invoke-virtual {v0, v2, v1}, Ljava/util/Properties;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 230
    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/file/GC$RepoStatistics;->sizeOfPackedObjects:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    const-string v1, "sizeOfPackedObjects"

    invoke-virtual {v0, v1, p0}, Ljava/util/Properties;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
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
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/GarbageCollectCommand;->call()Ljava/util/Properties;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/util/Properties;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 168
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/GarbageCollectCommand;->checkCallable()V

    .line 171
    :try_start_3
    iget-object v0, p0, Lorg/eclipse/jgit/api/GarbageCollectCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    instance-of v0, v0, Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    if-eqz v0, :cond_3c

    .line 172
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/GC;

    iget-object v1, p0, Lorg/eclipse/jgit/api/GarbageCollectCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    check-cast v1, Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/GC;-><init>(Lorg/eclipse/jgit/internal/storage/file/FileRepository;)V

    .line 173
    iget-object v1, p0, Lorg/eclipse/jgit/api/GarbageCollectCommand;->pconfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/GC;->setPackConfig(Lorg/eclipse/jgit/storage/pack/PackConfig;)V

    .line 174
    iget-object v1, p0, Lorg/eclipse/jgit/api/GarbageCollectCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/GC;->setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/internal/storage/file/GC;

    .line 175
    iget-object v1, p0, Lorg/eclipse/jgit/api/GarbageCollectCommand;->expire:Ljava/util/Date;

    if-eqz v1, :cond_23

    .line 176
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/GC;->setExpire(Ljava/util/Date;)V
    :try_end_23
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_23} :catch_7b

    .line 179
    :cond_23
    :try_start_23
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/GC;->gc()Ljava/util/Collection;

    .line 180
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/GC;->getStatistics()Lorg/eclipse/jgit/internal/storage/file/GC$RepoStatistics;

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/api/GarbageCollectCommand;->toProperties(Lorg/eclipse/jgit/internal/storage/file/GC$RepoStatistics;)Ljava/util/Properties;

    move-result-object v0
    :try_end_2e
    .catch Ljava/text/ParseException; {:try_start_23 .. :try_end_2e} :catch_2f
    .catch Ljava/io/IOException; {:try_start_23 .. :try_end_2e} :catch_7b

    return-object v0

    :catch_2f
    move-exception v0

    .line 182
    :try_start_30
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->gcFailed:Ljava/lang/String;

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 184
    :cond_3c
    iget-object v0, p0, Lorg/eclipse/jgit/api/GarbageCollectCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    instance-of v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;

    if-eqz v0, :cond_5b

    .line 186
    new-instance v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;

    iget-object v1, p0, Lorg/eclipse/jgit/api/GarbageCollectCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    check-cast v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;)V

    .line 187
    iget-object v1, p0, Lorg/eclipse/jgit/api/GarbageCollectCommand;->pconfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->setPackConfig(Lorg/eclipse/jgit/storage/pack/PackConfig;)Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;

    .line 188
    iget-object v1, p0, Lorg/eclipse/jgit/api/GarbageCollectCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsGarbageCollector;->pack(Lorg/eclipse/jgit/lib/ProgressMonitor;)Z

    .line 189
    new-instance v0, Ljava/util/Properties;

    invoke-direct {v0}, Ljava/util/Properties;-><init>()V

    return-object v0

    .line 191
    :cond_5b
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    .line 192
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->unsupportedGC:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    .line 193
    iget-object v3, p0, Lorg/eclipse/jgit/api/GarbageCollectCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 191
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_7b
    .catch Ljava/io/IOException; {:try_start_30 .. :try_end_7b} :catch_7b

    :catch_7b
    move-exception v0

    .line 196
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->gcFailed:Ljava/lang/String;

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public getStatistics()Ljava/util/Properties;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 210
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/api/GarbageCollectCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    instance-of v0, v0, Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    if-eqz v0, :cond_18

    .line 211
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/GC;

    iget-object v1, p0, Lorg/eclipse/jgit/api/GarbageCollectCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    check-cast v1, Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/GC;-><init>(Lorg/eclipse/jgit/internal/storage/file/FileRepository;)V

    .line 212
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/GC;->getStatistics()Lorg/eclipse/jgit/internal/storage/file/GC$RepoStatistics;

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/api/GarbageCollectCommand;->toProperties(Lorg/eclipse/jgit/internal/storage/file/GC$RepoStatistics;)Ljava/util/Properties;

    move-result-object v0

    return-object v0

    .line 214
    :cond_18
    new-instance v0, Ljava/util/Properties;

    invoke-direct {v0}, Ljava/util/Properties;-><init>()V
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_1d} :catch_1e

    return-object v0

    :catch_1e
    move-exception v0

    .line 216
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 217
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->couldNotGetRepoStatistics:Ljava/lang/String;

    .line 216
    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public setAggressive(Z)Lorg/eclipse/jgit/api/GarbageCollectCommand;
    .registers 6

    if-eqz p1, :cond_29

    .line 118
    iget-object p1, p0, Lorg/eclipse/jgit/api/GarbageCollectCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object p1

    .line 119
    iget-object v0, p0, Lorg/eclipse/jgit/api/GarbageCollectCommand;->pconfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

    const-string v1, "aggressiveWindow"

    const-string v2, "gc"

    const/16 v3, 0xfa

    invoke-virtual {p1, v2, v1, v3}, Lorg/eclipse/jgit/lib/StoredConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/storage/pack/PackConfig;->setDeltaSearchWindowSize(I)V

    .line 123
    iget-object v0, p0, Lorg/eclipse/jgit/api/GarbageCollectCommand;->pconfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

    const-string v1, "aggressiveDepth"

    invoke-virtual {p1, v2, v1, v3}, Lorg/eclipse/jgit/lib/StoredConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/storage/pack/PackConfig;->setMaxDeltaDepth(I)V

    .line 127
    iget-object p1, p0, Lorg/eclipse/jgit/api/GarbageCollectCommand;->pconfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->setReuseObjects(Z)V

    goto :goto_32

    .line 129
    :cond_29
    new-instance p1, Lorg/eclipse/jgit/storage/pack/PackConfig;

    iget-object v0, p0, Lorg/eclipse/jgit/api/GarbageCollectCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/storage/pack/PackConfig;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    iput-object p1, p0, Lorg/eclipse/jgit/api/GarbageCollectCommand;->pconfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

    :goto_32
    return-object p0
.end method

.method public setExpire(Ljava/util/Date;)Lorg/eclipse/jgit/api/GarbageCollectCommand;
    .registers 2

    .line 100
    iput-object p1, p0, Lorg/eclipse/jgit/api/GarbageCollectCommand;->expire:Ljava/util/Date;

    return-object p0
.end method

.method public setPreserveOldPacks(Z)Lorg/eclipse/jgit/api/GarbageCollectCommand;
    .registers 4

    .line 142
    iget-object v0, p0, Lorg/eclipse/jgit/api/GarbageCollectCommand;->pconfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

    if-nez v0, :cond_d

    .line 143
    new-instance v0, Lorg/eclipse/jgit/storage/pack/PackConfig;

    iget-object v1, p0, Lorg/eclipse/jgit/api/GarbageCollectCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/storage/pack/PackConfig;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    iput-object v0, p0, Lorg/eclipse/jgit/api/GarbageCollectCommand;->pconfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

    .line 145
    :cond_d
    iget-object v0, p0, Lorg/eclipse/jgit/api/GarbageCollectCommand;->pconfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/storage/pack/PackConfig;->setPreserveOldPacks(Z)V

    return-object p0
.end method

.method public setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/api/GarbageCollectCommand;
    .registers 2

    .line 84
    iput-object p1, p0, Lorg/eclipse/jgit/api/GarbageCollectCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    return-object p0
.end method

.method public setPrunePreserved(Z)Lorg/eclipse/jgit/api/GarbageCollectCommand;
    .registers 4

    .line 158
    iget-object v0, p0, Lorg/eclipse/jgit/api/GarbageCollectCommand;->pconfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

    if-nez v0, :cond_d

    .line 159
    new-instance v0, Lorg/eclipse/jgit/storage/pack/PackConfig;

    iget-object v1, p0, Lorg/eclipse/jgit/api/GarbageCollectCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/storage/pack/PackConfig;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    iput-object v0, p0, Lorg/eclipse/jgit/api/GarbageCollectCommand;->pconfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

    .line 161
    :cond_d
    iget-object v0, p0, Lorg/eclipse/jgit/api/GarbageCollectCommand;->pconfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/storage/pack/PackConfig;->setPrunePreserved(Z)V

    return-object p0
.end method
