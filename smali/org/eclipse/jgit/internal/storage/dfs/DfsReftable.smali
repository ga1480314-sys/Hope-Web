###### Class org.eclipse.jgit.internal.storage.dfs.DfsReftable (org.eclipse.jgit.internal.storage.dfs.DfsReftable)
.class public Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;
.super Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;
.source "DfsReftable.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource;
    }
.end annotation


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;)V
    .registers 5

    .line 44
    sget-object v0, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->REFTABLE:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)V

    .line 46
    sget-object p1, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->REFTABLE:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getBlockSize(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)I

    move-result p1

    if-lez p1, :cond_10

    .line 48
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;->setBlockSize(I)V

    .line 51
    :cond_10
    sget-object p1, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->REFTABLE:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getFileSize(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)J

    move-result-wide p1

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-lez v0, :cond_1d

    goto :goto_1f

    :cond_1d
    const-wide/16 p1, -0x1

    .line 52
    :goto_1f
    iput-wide p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;->length:J

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;)V
    .registers 3

    .line 32
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->getInstance()Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;)V

    return-void
.end method


# virtual methods
.method public getPackDescription()Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;
    .registers 2

    .line 61
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;->desc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    return-object v0
.end method

.method public open(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 76
    new-instance v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    new-instance v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;->cache:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

    invoke-direct {v1, p0, v2, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)V

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;-><init>(Lorg/eclipse/jgit/internal/storage/io/BlockSource;)V

    return-object v0
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.DfsReftable.CacheSource (org.eclipse.jgit.internal.storage.dfs.DfsReftable$CacheSource)
.class final Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource;
.super Lorg/eclipse/jgit/internal/storage/io/BlockSource;
.source "DfsReftable.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CacheSource"
.end annotation


# instance fields
.field private final cache:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

.field private ch:Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;

.field private final ctx:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

.field private final file:Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;

.field private readAhead:I


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)V
    .registers 4

    .line 86
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/io/BlockSource;-><init>()V

    .line 87
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource;->file:Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;

    .line 88
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource;->cache:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

    .line 89
    iput-object p3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource;->ctx:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    return-void
.end method

.method private notInCache(J)Z
    .registers 6

    .line 110
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource;->cache:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource;->file:Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;

    iget-object v1, v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;->key:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource;->file:Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;

    invoke-virtual {v2, p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;->alignToBlock(J)J

    move-result-wide p1

    invoke-virtual {v0, v1, p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->get(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_14

    const/4 p1, 0x1

    return p1

    :cond_14
    const/4 p1, 0x0

    return p1
.end method

.method private open()Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 132
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource;->ch:Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;

    if-nez v0, :cond_16

    .line 133
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource;->ctx:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->db:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource;->file:Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;

    iget-object v1, v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;->desc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource;->file:Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;

    iget-object v2, v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;->ext:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->openFile(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource;->ch:Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;

    .line 135
    :cond_16
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource;->ch:Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;

    return-object v0
.end method


# virtual methods
.method public adviseSequentialRead(JJ)V
    .registers 7

    .line 125
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource;->ctx:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->getOptions()Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;->getStreamPackBufferSize()I

    move-result v0

    if-lez v0, :cond_15

    int-to-long v0, v0

    sub-long/2addr p3, p1

    .line 127
    invoke-static {v0, v1, p3, p4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p1

    long-to-int p1, p1

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource;->readAhead:I

    :cond_15
    return-void
.end method

.method public close()V
    .registers 3

    .line 140
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource;->ch:Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;

    if-eqz v0, :cond_f

    const/4 v1, 0x0

    .line 142
    :try_start_5
    invoke-interface {v0}, Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_8} :catch_d
    .catchall {:try_start_5 .. :try_end_8} :catchall_9

    goto :goto_d

    :catchall_9
    move-exception v0

    .line 146
    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource;->ch:Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;

    .line 147
    throw v0

    .line 146
    :catch_d
    :goto_d
    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource;->ch:Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;

    :cond_f
    return-void
.end method

.method synthetic lambda$0$org-eclipse-jgit-internal-storage-dfs-DfsReftable$CacheSource()Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 98
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource;->open()Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;

    move-result-object v0

    return-object v0
.end method

.method public read(JI)Ljava/nio/ByteBuffer;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 94
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource;->ch:Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;

    if-nez v0, :cond_17

    iget v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource;->readAhead:I

    if-lez v0, :cond_17

    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource;->notInCache(J)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 95
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource;->open()Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;

    move-result-object v0

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource;->readAhead:I

    invoke-interface {v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;->setReadAheadBytes(I)V

    .line 98
    :cond_17
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource;->cache:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource;->file:Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;

    iget-object v6, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource;->ctx:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    new-instance v7, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource$$ExternalSyntheticLambda0;

    invoke-direct {v7, p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource$$ExternalSyntheticLambda0;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource;)V

    move-wide v4, p1

    invoke-virtual/range {v2 .. v7}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->getOrLoad(Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;JLorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$ReadableChannelSupplier;)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;

    move-result-object v0

    .line 99
    iget-wide v1, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->start:J

    cmp-long v1, v1, p1

    if-nez v1, :cond_38

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->size()I

    move-result v1

    if-lt v1, p3, :cond_38

    .line 100
    invoke-virtual {v0, p3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->zeroCopyByteBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    return-object p1

    .line 103
    :cond_38
    new-array v4, p3, [B

    .line 104
    invoke-static {v4}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v7

    .line 105
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource;->ctx:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource;->file:Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;

    const/4 v5, 0x0

    move-wide v2, p1

    move v6, p3

    invoke-virtual/range {v0 .. v6}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->copy(Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;J[BII)I

    move-result p1

    invoke-virtual {v7, p1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    return-object v7
.end method

.method public size()J
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 115
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource;->file:Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;

    iget-wide v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;->length:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gez v2, :cond_16

    .line 117
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource;->open()Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;

    move-result-object v0

    invoke-interface {v0}, Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;->size()J

    move-result-wide v0

    .line 118
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource;->file:Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;

    iput-wide v0, v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;->length:J

    :cond_16
    return-wide v0
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.DfsReftable$CacheSource$$ExternalSyntheticLambda0 (org.eclipse.jgit.internal.storage.dfs.DfsReftable$CacheSource$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$ReadableChannelSupplier;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource$$ExternalSyntheticLambda0;->f$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource;

    return-void
.end method


# virtual methods
.method public final get()Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;
    .registers 2

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource$$ExternalSyntheticLambda0;->f$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable$CacheSource;->lambda$0$org-eclipse-jgit-internal-storage-dfs-DfsReftable$CacheSource()Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;

    move-result-object v0

    return-object v0
.end method
