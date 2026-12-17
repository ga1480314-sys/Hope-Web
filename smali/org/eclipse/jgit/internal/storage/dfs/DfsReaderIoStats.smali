###### Class org.eclipse.jgit.internal.storage.dfs.DfsReaderIoStats (org.eclipse.jgit.internal.storage.dfs.DfsReaderIoStats)
.class public Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats;
.super Ljava/lang/Object;
.source "DfsReaderIoStats.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;
    }
.end annotation


# instance fields
.field private final stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;)V
    .registers 2

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 86
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    return-void
.end method


# virtual methods
.method public getBitmapIndexCacheHits()J
    .registers 3

    .line 122
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->bitmapCacheHit:J

    return-wide v0
.end method

.method public getBlockCacheHits()J
    .registers 3

    .line 203
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->blockCacheHit:J

    return-wide v0
.end method

.method public getInflatedBytes()J
    .registers 3

    .line 241
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->inflatedBytes:J

    return-wide v0
.end method

.method public getInflationMicros()J
    .registers 3

    .line 250
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->inflationMicros:J

    return-wide v0
.end method

.method public getPackIndexCacheHits()J
    .registers 3

    .line 104
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->idxCacheHit:J

    return-wide v0
.end method

.method public getReadBitmapIndexBytes()J
    .registers 3

    .line 185
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->readBitmapIdxBytes:J

    return-wide v0
.end method

.method public getReadBitmapIndexCount()J
    .registers 3

    .line 149
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->readBitmap:J

    return-wide v0
.end method

.method public getReadBitmapIndexMicros()J
    .registers 3

    .line 194
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->readBitmapIdxMicros:J

    return-wide v0
.end method

.method public getReadBlocksBytes()J
    .registers 3

    .line 223
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->readBlockBytes:J

    return-wide v0
.end method

.method public getReadBlocksCount()J
    .registers 3

    .line 213
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->readBlock:J

    return-wide v0
.end method

.method public getReadBlocksMicros()J
    .registers 3

    .line 232
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->readBlockMicros:J

    return-wide v0
.end method

.method public getReadIndexBytes()J
    .registers 3

    .line 158
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->readIdxBytes:J

    return-wide v0
.end method

.method public getReadIndexMicros()J
    .registers 3

    .line 167
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->readIdxMicros:J

    return-wide v0
.end method

.method public getReadPackIndexCount()J
    .registers 3

    .line 131
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->readIdx:J

    return-wide v0
.end method

.method public getReadReverseIndexCount()J
    .registers 3

    .line 140
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->readReverseIdx:J

    return-wide v0
.end method

.method public getReadReverseIndexMicros()J
    .registers 3

    .line 176
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->readReverseIdxMicros:J

    return-wide v0
.end method

.method public getReverseIndexCacheHits()J
    .registers 3

    .line 113
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->ridxCacheHit:J

    return-wide v0
.end method

.method public getScanPacks()J
    .registers 3

    .line 95
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    iget-wide v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->scanPacks:J

    return-wide v0
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.DfsReaderIoStats.Accumulator (org.eclipse.jgit.internal.storage.dfs.DfsReaderIoStats$Accumulator)
.class public Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;
.super Ljava/lang/Object;
.source "DfsReaderIoStats.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Accumulator"
.end annotation


# instance fields
.field bitmapCacheHit:J

.field blockCacheHit:J

.field idxCacheHit:J

.field inflatedBytes:J

.field inflationMicros:J

.field readBitmap:J

.field readBitmapIdxBytes:J

.field readBitmapIdxMicros:J

.field readBlock:J

.field readBlockBytes:J

.field readBlockMicros:J

.field readIdx:J

.field readIdxBytes:J

.field readIdxMicros:J

.field readReverseIdx:J

.field readReverseIdxMicros:J

.field ridxCacheHit:J

.field scanPacks:J


# direct methods
.method constructor <init>()V
    .registers 1

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
