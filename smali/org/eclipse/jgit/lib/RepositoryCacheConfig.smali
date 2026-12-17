###### Class org.eclipse.jgit.lib.RepositoryCacheConfig (org.eclipse.jgit.lib.RepositoryCacheConfig)
.class public Lorg/eclipse/jgit/lib/RepositoryCacheConfig;
.super Ljava/lang/Object;
.source "RepositoryCacheConfig.java"


# static fields
.field public static final AUTO_CLEANUP_DELAY:J = -0x1L

.field public static final NO_CLEANUP:J


# instance fields
.field private cleanupDelayMillis:J

.field private expireAfterMillis:J


# direct methods
.method public constructor <init>()V
    .registers 4

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    sget-object v0, Ljava/util/concurrent/TimeUnit;->HOURS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    iput-wide v0, p0, Lorg/eclipse/jgit/lib/RepositoryCacheConfig;->expireAfterMillis:J

    const-wide/16 v0, -0x1

    .line 43
    iput-wide v0, p0, Lorg/eclipse/jgit/lib/RepositoryCacheConfig;->cleanupDelayMillis:J

    return-void
.end method


# virtual methods
.method public fromConfig(Lorg/eclipse/jgit/lib/Config;)Lorg/eclipse/jgit/lib/RepositoryCacheConfig;
    .registers 11

    const-string v1, "core"

    const/4 v2, 0x0

    const-string v3, "repositoryCacheExpireAfter"

    .line 119
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/RepositoryCacheConfig;->getExpireAfter()J

    move-result-wide v4

    sget-object v6, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    move-object v0, p1

    .line 118
    invoke-virtual/range {v0 .. v6}, Lorg/eclipse/jgit/lib/Config;->getTimeUnit(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/util/concurrent/TimeUnit;)J

    move-result-wide v0

    .line 117
    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/lib/RepositoryCacheConfig;->setExpireAfter(J)V

    const-string v3, "core"

    const/4 v4, 0x0

    const-string v5, "repositoryCacheCleanupDelay"

    const-wide/16 v6, -0x1

    .line 122
    sget-object v8, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    move-object v2, p1

    .line 121
    invoke-virtual/range {v2 .. v8}, Lorg/eclipse/jgit/lib/Config;->getTimeUnit(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/util/concurrent/TimeUnit;)J

    move-result-wide v0

    .line 120
    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/lib/RepositoryCacheConfig;->setCleanupDelay(J)V

    return-object p0
.end method

.method public getCleanupDelay()J
    .registers 6

    .line 79
    iget-wide v0, p0, Lorg/eclipse/jgit/lib/RepositoryCacheConfig;->cleanupDelayMillis:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gez v2, :cond_17

    .line 80
    iget-wide v0, p0, Lorg/eclipse/jgit/lib/RepositoryCacheConfig;->expireAfterMillis:J

    const-wide/16 v2, 0xa

    div-long/2addr v0, v2

    .line 81
    sget-object v4, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v4, v2, v3}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v2

    .line 80
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    :cond_17
    return-wide v0
.end method

.method public getExpireAfter()J
    .registers 3

    .line 55
    iget-wide v0, p0, Lorg/eclipse/jgit/lib/RepositoryCacheConfig;->expireAfterMillis:J

    return-wide v0
.end method

.method public install()V
    .registers 1

    .line 132
    invoke-static {p0}, Lorg/eclipse/jgit/lib/RepositoryCache;->reconfigure(Lorg/eclipse/jgit/lib/RepositoryCacheConfig;)V

    return-void
.end method

.method public setCleanupDelay(J)V
    .registers 3

    .line 103
    iput-wide p1, p0, Lorg/eclipse/jgit/lib/RepositoryCacheConfig;->cleanupDelayMillis:J

    return-void
.end method

.method public setExpireAfter(J)V
    .registers 3

    .line 67
    iput-wide p1, p0, Lorg/eclipse/jgit/lib/RepositoryCacheConfig;->expireAfterMillis:J

    return-void
.end method
