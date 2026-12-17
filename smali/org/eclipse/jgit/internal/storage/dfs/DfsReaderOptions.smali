###### Class org.eclipse.jgit.internal.storage.dfs.DfsReaderOptions (org.eclipse.jgit.internal.storage.dfs.DfsReaderOptions)
.class public Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;
.super Ljava/lang/Object;
.source "DfsReaderOptions.java"


# static fields
.field public static final KiB:I = 0x400

.field public static final MiB:I = 0x100000


# instance fields
.field private deltaBaseCacheLimit:I

.field private streamFileThreshold:I

.field private streamPackBufferSize:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0xa00000

    .line 41
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;->setDeltaBaseCacheLimit(I)Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;

    const/high16 v0, 0x3200000

    .line 42
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;->setStreamFileThreshold(I)Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;

    return-void
.end method


# virtual methods
.method public fromConfig(Lorg/eclipse/jgit/lib/Config;)Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;
    .registers 12

    const-string v0, "deltaBaseCacheLimit"

    .line 130
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;->getDeltaBaseCacheLimit()I

    move-result v1

    const-string v2, "core"

    const-string v3, "dfs"

    .line 126
    invoke-virtual {p1, v2, v3, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getInt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;->setDeltaBaseCacheLimit(I)Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;

    .line 132
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->maxMemory()J

    move-result-wide v0

    const-string v5, "core"

    const-string v6, "dfs"

    const-string v7, "streamFileThreshold"

    .line 137
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;->getStreamFileThreshold()I

    move-result v4

    int-to-long v8, v4

    move-object v4, p1

    .line 133
    invoke-virtual/range {v4 .. v9}, Lorg/eclipse/jgit/lib/Config;->getLong(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v4

    const-wide/16 v6, 0x4

    .line 138
    div-long/2addr v0, v6

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    const-wide/32 v4, 0x7fffffff

    .line 139
    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    .line 140
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;->setStreamFileThreshold(I)Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;

    const-string v0, "streamBuffer"

    .line 146
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;->getStreamPackBufferSize()I

    move-result v1

    .line 142
    invoke-virtual {p1, v2, v3, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getInt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;->setStreamPackBufferSize(I)Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;

    return-object p0
.end method

.method public getDeltaBaseCacheLimit()I
    .registers 2

    .line 51
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;->deltaBaseCacheLimit:I

    return v0
.end method

.method public getStreamFileThreshold()I
    .registers 2

    .line 72
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;->streamFileThreshold:I

    return v0
.end method

.method public getStreamPackBufferSize()I
    .registers 2

    .line 98
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;->streamPackBufferSize:I

    return v0
.end method

.method public setDeltaBaseCacheLimit(I)Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;
    .registers 3

    const/4 v0, 0x0

    .line 62
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;->deltaBaseCacheLimit:I

    return-object p0
.end method

.method public setStreamFileThreshold(I)Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;
    .registers 3

    const/4 v0, 0x0

    .line 86
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;->streamFileThreshold:I

    return-object p0
.end method

.method public setStreamPackBufferSize(I)Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;
    .registers 3

    const/4 v0, 0x0

    .line 111
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;->streamPackBufferSize:I

    return-object p0
.end method
