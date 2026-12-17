###### Class org.eclipse.jgit.storage.file.WindowCacheConfig (org.eclipse.jgit.storage.file.WindowCacheConfig)
.class public Lorg/eclipse/jgit/storage/file/WindowCacheConfig;
.super Ljava/lang/Object;
.source "WindowCacheConfig.java"


# static fields
.field public static final KB:I = 0x400

.field public static final MB:I = 0x100000


# instance fields
.field private deltaBaseCacheLimit:I

.field private exposeStats:Z

.field private packedGitLimit:J

.field private packedGitMMAP:Z

.field private packedGitOpenFiles:I

.field private packedGitWindowSize:I

.field private streamFileThreshold:I

.field private useStrongRefs:Z


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x80

    .line 56
    iput v0, p0, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->packedGitOpenFiles:I

    const-wide/32 v0, 0xa00000

    .line 57
    iput-wide v0, p0, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->packedGitLimit:J

    const/4 v0, 0x0

    .line 58
    iput-boolean v0, p0, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->useStrongRefs:Z

    const/16 v1, 0x2000

    .line 59
    iput v1, p0, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->packedGitWindowSize:I

    .line 60
    iput-boolean v0, p0, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->packedGitMMAP:Z

    const/high16 v0, 0xa00000

    .line 61
    iput v0, p0, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->deltaBaseCacheLimit:I

    const/high16 v0, 0x3200000

    .line 62
    iput v0, p0, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->streamFileThreshold:I

    const/4 v0, 0x1

    .line 63
    iput-boolean v0, p0, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->exposeStats:Z

    return-void
.end method


# virtual methods
.method public fromConfig(Lorg/eclipse/jgit/lib/Config;)Lorg/eclipse/jgit/storage/file/WindowCacheConfig;
    .registers 12

    const-string v0, "packedgitusestrongrefs"

    .line 272
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->isPackedGitUseStrongRefs()Z

    move-result v1

    const-string v2, "core"

    .line 270
    invoke-virtual {p1, v2, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->setPackedGitUseStrongRefs(Z)V

    const-string v0, "packedgitopenfiles"

    .line 274
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->getPackedGitOpenFiles()I

    move-result v1

    const/4 v3, 0x0

    .line 273
    invoke-virtual {p1, v2, v3, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getInt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->setPackedGitOpenFiles(I)V

    const-string v5, "core"

    const/4 v6, 0x0

    const-string v7, "packedgitlimit"

    .line 276
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->getPackedGitLimit()J

    move-result-wide v8

    move-object v4, p1

    .line 275
    invoke-virtual/range {v4 .. v9}, Lorg/eclipse/jgit/lib/Config;->getLong(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->setPackedGitLimit(J)V

    const-string v0, "packedgitwindowsize"

    .line 278
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->getPackedGitWindowSize()I

    move-result v1

    .line 277
    invoke-virtual {p1, v2, v3, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getInt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->setPackedGitWindowSize(I)V

    const-string v0, "packedgitmmap"

    .line 280
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->isPackedGitMMAP()Z

    move-result v1

    .line 279
    invoke-virtual {p1, v2, v3, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->setPackedGitMMAP(Z)V

    const-string v0, "deltaBaseCacheLimit"

    .line 282
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->getDeltaBaseCacheLimit()I

    move-result v1

    .line 281
    invoke-virtual {p1, v2, v3, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getInt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->setDeltaBaseCacheLimit(I)V

    .line 284
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->maxMemory()J

    move-result-wide v0

    const-string v3, "core"

    const/4 v4, 0x0

    const-string v5, "streamFileThreshold"

    .line 286
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->getStreamFileThreshold()I

    move-result v2

    int-to-long v6, v2

    move-object v2, p1

    .line 285
    invoke-virtual/range {v2 .. v7}, Lorg/eclipse/jgit/lib/Config;->getLong(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v2

    const-wide/16 v4, 0x4

    .line 287
    div-long/2addr v0, v4

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    const-wide/32 v2, 0x7fffffff

    .line 288
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int p1, v0

    .line 289
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->setStreamFileThreshold(I)V

    return-object p0
.end method

.method public getDeltaBaseCacheLimit()I
    .registers 2

    .line 188
    iget v0, p0, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->deltaBaseCacheLimit:I

    return v0
.end method

.method public getExposeStatsViaJmx()Z
    .registers 2

    .line 242
    iget-boolean v0, p0, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->exposeStats:Z

    return v0
.end method

.method public getPackedGitLimit()J
    .registers 3

    .line 95
    iget-wide v0, p0, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->packedGitLimit:J

    return-wide v0
.end method

.method public getPackedGitOpenFiles()I
    .registers 2

    .line 73
    iget v0, p0, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->packedGitOpenFiles:I

    return v0
.end method

.method public getPackedGitWindowSize()I
    .registers 2

    .line 143
    iget v0, p0, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->packedGitWindowSize:I

    return v0
.end method

.method public getStreamFileThreshold()I
    .registers 2

    .line 209
    iget v0, p0, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->streamFileThreshold:I

    return v0
.end method

.method public install()V
    .registers 1

    .line 304
    invoke-static {p0}, Lorg/eclipse/jgit/internal/storage/file/WindowCache;->reconfigure(Lorg/eclipse/jgit/storage/file/WindowCacheConfig;)V

    return-void
.end method

.method public isPackedGitMMAP()Z
    .registers 2

    .line 164
    iget-boolean v0, p0, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->packedGitMMAP:Z

    return v0
.end method

.method public isPackedGitUseStrongRefs()Z
    .registers 2

    .line 119
    iget-boolean v0, p0, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->useStrongRefs:Z

    return v0
.end method

.method public setDeltaBaseCacheLimit(I)V
    .registers 2

    .line 200
    iput p1, p0, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->deltaBaseCacheLimit:I

    return-void
.end method

.method public setExposeStatsViaJmx(Z)V
    .registers 2

    .line 255
    iput-boolean p1, p0, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->exposeStats:Z

    return-void
.end method

.method public setPackedGitLimit(J)V
    .registers 3

    .line 107
    iput-wide p1, p0, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->packedGitLimit:J

    return-void
.end method

.method public setPackedGitMMAP(Z)V
    .registers 2

    .line 176
    iput-boolean p1, p0, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->packedGitMMAP:Z

    return-void
.end method

.method public setPackedGitOpenFiles(I)V
    .registers 2

    .line 84
    iput p1, p0, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->packedGitOpenFiles:I

    return-void
.end method

.method public setPackedGitUseStrongRefs(Z)V
    .registers 2

    .line 132
    iput-boolean p1, p0, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->useStrongRefs:Z

    return-void
.end method

.method public setPackedGitWindowSize(I)V
    .registers 2

    .line 153
    iput p1, p0, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->packedGitWindowSize:I

    return-void
.end method

.method public setStreamFileThreshold(I)V
    .registers 2

    .line 222
    iput p1, p0, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->streamFileThreshold:I

    return-void
.end method
