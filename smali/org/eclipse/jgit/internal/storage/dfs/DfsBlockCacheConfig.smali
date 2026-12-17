###### Class org.eclipse.jgit.internal.storage.dfs.DfsBlockCacheConfig (org.eclipse.jgit.internal.storage.dfs.DfsBlockCacheConfig)
.class public Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;
.super Ljava/lang/Object;
.source "DfsBlockCacheConfig.java"


# static fields
.field public static final KB:I = 0x400

.field public static final MB:I = 0x100000


# instance fields
.field private blockLimit:J

.field private blockSize:I

.field private concurrencyLevel:I

.field private refLock:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private streamRatio:D


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/32 v0, 0x2000000

    .line 48
    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;->setBlockLimit(J)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;

    const/high16 v0, 0x10000

    .line 49
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;->setBlockSize(I)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;

    const-wide v0, 0x3fd3333333333333L    # 0.3

    .line 50
    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;->setStreamRatio(D)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;

    const/16 v0, 0x20

    .line 51
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;->setConcurrencyLevel(I)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;

    return-void
.end method


# virtual methods
.method public fromConfig(Lorg/eclipse/jgit/lib/Config;)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;
    .registers 14

    const-string v1, "core"

    const-string v2, "dfs"

    const-string v3, "blockLimit"

    .line 205
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;->getBlockLimit()J

    move-result-wide v4

    move-object v0, p1

    .line 201
    invoke-virtual/range {v0 .. v5}, Lorg/eclipse/jgit/lib/Config;->getLong(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v0

    const-string v2, "blockSize"

    .line 210
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;->getBlockSize()I

    move-result v3

    const-string v4, "core"

    const-string v5, "dfs"

    .line 206
    invoke-virtual {p1, v4, v5, v2, v3}, Lorg/eclipse/jgit/lib/Config;->getInt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v2

    int-to-long v6, v2

    .line 211
    rem-long v8, v0, v6

    const-wide/16 v10, 0x0

    cmp-long v3, v8, v10

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x2

    if-nez v3, :cond_6a

    .line 218
    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;->setBlockLimit(J)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;

    .line 219
    invoke-virtual {p0, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;->setBlockSize(I)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;

    const-string v0, "concurrencyLevel"

    .line 225
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;->getConcurrencyLevel()I

    move-result v1

    .line 221
    invoke-virtual {p1, v4, v5, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getInt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;->setConcurrencyLevel(I)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;

    const-string v0, "streamRatio"

    .line 227
    invoke-virtual {p1, v4, v5, v0}, Lorg/eclipse/jgit/lib/Config;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_69

    .line 233
    :try_start_44
    invoke-static {p1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v1

    invoke-virtual {p0, v1, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;->setStreamRatio(D)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;
    :try_end_4b
    .catch Ljava/lang/NumberFormatException; {:try_start_44 .. :try_end_4b} :catch_4c

    goto :goto_69

    :catch_4c
    move-exception v1

    .line 235
    new-instance v2, Ljava/lang/IllegalArgumentException;

    .line 236
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->enumValueNotSupported3:Ljava/lang/String;

    const/4 v6, 0x4

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v4, v6, v9

    aput-object v5, v6, v8

    aput-object v0, v6, v10

    const/4 v0, 0x3

    aput-object p1, v6, v0

    .line 235
    invoke-static {v3, v6}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    :cond_69
    :goto_69
    return-object p0

    .line 212
    :cond_6a
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 213
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->blockLimitNotMultipleOfBlockSize:Ljava/lang/String;

    new-array v3, v10, [Ljava/lang/Object;

    .line 214
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    aput-object v0, v3, v9

    .line 215
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    aput-object v0, v3, v8

    .line 212
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getBlockLimit()J
    .registers 3

    .line 62
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;->blockLimit:J

    return-wide v0
.end method

.method public getBlockSize()I
    .registers 2

    .line 97
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;->blockSize:I

    return v0
.end method

.method public getConcurrencyLevel()I
    .registers 2

    .line 125
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;->concurrencyLevel:I

    return v0
.end method

.method public getRefLockWaitTimeConsumer()Ljava/util/function/Consumer;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 172
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;->refLock:Ljava/util/function/Consumer;

    return-object v0
.end method

.method public getStreamRatio()D
    .registers 3

    .line 151
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;->streamRatio:D

    return-wide v0
.end method

.method public setBlockLimit(J)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;
    .registers 7

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-lez v0, :cond_9

    .line 85
    iput-wide p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;->blockLimit:J

    return-object p0

    .line 81
    :cond_9
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 82
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->blockLimitNotPositive:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    .line 83
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    aput-object p1, v2, v3

    .line 81
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setBlockSize(I)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;
    .registers 3

    const/16 v0, 0x200

    .line 109
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    add-int/lit8 v0, p1, -0x1

    and-int/2addr v0, p1

    if-nez v0, :cond_e

    .line 114
    iput p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;->blockSize:I

    return-object p0

    .line 111
    :cond_e
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 112
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->blockSizeNotPowerOf2:Ljava/lang/String;

    .line 111
    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setConcurrencyLevel(I)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;
    .registers 2

    .line 138
    iput p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;->concurrencyLevel:I

    return-object p0
.end method

.method public setRefLockWaitTimeConsumer(Ljava/util/function/Consumer;)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Long;",
            ">;)",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;"
        }
    .end annotation

    .line 183
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;->refLock:Ljava/util/function/Consumer;

    return-object p0
.end method

.method public setStreamRatio(D)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;
    .registers 5

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    .line 162
    invoke-static {p1, p2, v0, v1}, Ljava/lang/Math;->min(DD)D

    move-result-wide p1

    const-wide/16 v0, 0x0

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->max(DD)D

    move-result-wide p1

    iput-wide p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCacheConfig;->streamRatio:D

    return-object p0
.end method
