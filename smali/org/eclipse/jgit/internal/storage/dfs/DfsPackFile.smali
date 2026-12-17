###### Class org.eclipse.jgit.internal.storage.dfs.DfsPackFile (org.eclipse.jgit.internal.storage.dfs.DfsPackFile)
.class public final Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;
.super Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;
.source "DfsPackFile.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$Delta;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final REC_SIZE:I = 0x1c

.field private static final REF_POSITION:J


# instance fields
.field private volatile bitmapIndex:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;

.field private volatile corruptObjects:Lorg/eclipse/jgit/util/LongList;

.field private volatile index:Lorg/eclipse/jgit/internal/storage/file/PackIndex;

.field private final initLock:Ljava/lang/Object;

.field private volatile reverseIndex:Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;)V
    .registers 5

    .line 96
    sget-object v0, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)V

    .line 67
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->initLock:Ljava/lang/Object;

    .line 98
    sget-object p1, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getBlockSize(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)I

    move-result p1

    if-lez p1, :cond_17

    .line 100
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->setBlockSize(I)V

    .line 103
    :cond_17
    sget-object p1, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getFileSize(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)J

    move-result-wide p1

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-lez v0, :cond_24

    goto :goto_26

    :cond_24
    const-wide/16 p1, -0x1

    .line 104
    :goto_26
    iput-wide p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->length:J

    return-void
.end method

.method private copyPackBypassCache(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;)J
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 382
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->newCopyBuffer(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 384
    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->length:J

    const-wide/16 v3, 0x20

    sub-long/2addr v1, v3

    const-wide/16 v3, 0xc

    const/4 v5, 0x0

    move v6, v5

    :goto_d
    const-wide/16 v7, 0x0

    cmp-long v7, v7, v1

    if-ltz v7, :cond_14

    return-wide v3

    .line 387
    :cond_14
    iget-object v7, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->cache:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

    iget-object v8, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->key:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    invoke-virtual {p0, v3, v4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->alignToBlock(J)J

    move-result-wide v9

    invoke-virtual {v7, v8, v9, v10}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->get(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;

    const/4 v8, 0x1

    if-eqz v7, :cond_4b

    .line 389
    iget-wide v9, v7, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->start:J

    sub-long v9, v3, v9

    long-to-int v6, v9

    .line 390
    invoke-virtual {v7}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->size()I

    move-result v9

    if-le v9, v6, :cond_46

    .line 393
    invoke-virtual {v7}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->size()I

    move-result v9

    sub-int/2addr v9, v6

    int-to-long v9, v9

    invoke-static {v9, v10, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v9

    long-to-int v6, v9

    .line 394
    invoke-virtual {v7, p1, v3, v4, v6}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->write(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;JI)V

    int-to-long v6, v6

    add-long/2addr v3, v6

    sub-long/2addr v1, v6

    .line 397
    invoke-interface {p2, v3, v4}, Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;->position(J)V

    :goto_44
    move v6, v8

    goto :goto_d

    .line 391
    :cond_46
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->packfileIsTruncated()Ljava/io/IOException;

    move-result-object p1

    throw p1

    :cond_4b
    if-eqz v6, :cond_4f

    move v6, v5

    goto :goto_51

    :cond_4f
    const/16 v6, 0xc

    .line 404
    :goto_51
    invoke-virtual {v0, v5}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 405
    invoke-static {p2, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->read(Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;Ljava/nio/ByteBuffer;)I

    move-result v7

    if-le v7, v6, :cond_6c

    sub-int/2addr v7, v6

    int-to-long v9, v7

    .line 409
    invoke-static {v9, v10, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v9

    long-to-int v7, v9

    .line 410
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v9

    invoke-virtual {p1, v9, v6, v7}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->write([BII)V

    int-to-long v6, v7

    add-long/2addr v3, v6

    sub-long/2addr v1, v6

    goto :goto_44

    .line 407
    :cond_6c
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->packfileIsTruncated()Ljava/io/IOException;

    move-result-object p1

    throw p1
.end method

.method private copyPackThroughCache(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;)V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 366
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->length:J

    const-wide/16 v2, 0x20

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xc

    move-wide v8, v2

    :goto_8
    const-wide/16 v2, 0x0

    cmp-long v2, v2, v0

    if-ltz v2, :cond_f

    return-void

    .line 368
    :cond_f
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->cache:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

    new-instance v7, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$$ExternalSyntheticLambda0;

    invoke-direct {v7, p3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$$ExternalSyntheticLambda0;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;)V

    move-object v3, p0

    move-wide v4, v8

    move-object v6, p2

    invoke-virtual/range {v2 .. v7}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->getOrLoad(Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;JLorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$ReadableChannelSupplier;)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;

    move-result-object v2

    .line 369
    iget-wide v3, v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->start:J

    sub-long v3, v8, v3

    long-to-int v3, v3

    .line 370
    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->size()I

    move-result v4

    if-le v4, v3, :cond_3a

    .line 373
    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->size()I

    move-result v4

    sub-int/2addr v4, v3

    int-to-long v3, v4

    invoke-static {v3, v4, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    long-to-int v3, v3

    .line 374
    invoke-virtual {v2, p1, v8, v9, v3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->write(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;JI)V

    int-to-long v2, v3

    add-long/2addr v8, v2

    sub-long/2addr v0, v2

    goto :goto_8

    .line 371
    :cond_3a
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->packfileIsTruncated()Ljava/io/IOException;

    move-result-object p1

    throw p1
.end method

.method private decompress(JILorg/eclipse/jgit/internal/storage/dfs/DfsReader;)[B
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/util/zip/DataFormatException;
        }
    .end annotation

    .line 324
    :try_start_0
    new-array v6, p3, [B
    :try_end_2
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_2} :catch_28

    const/4 v5, 0x0

    move-object v0, p4

    move-object v1, p0

    move-wide v2, p1

    move-object v4, v6

    .line 336
    invoke-virtual/range {v0 .. v5}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->inflate(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;J[BZ)I

    move-result p4

    if-ne p4, p3, :cond_e

    return-object v6

    .line 337
    :cond_e
    new-instance p3, Ljava/io/EOFException;

    .line 338
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p4

    iget-object p4, p4, Lorg/eclipse/jgit/internal/JGitText;->shortCompressedStreamAt:Ljava/lang/String;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 339
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    aput-object p1, v0, v1

    .line 337
    invoke-static {p4, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, p1}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw p3

    :catch_28
    const/4 p1, 0x0

    return-object p1
.end method

.method private findDeltaBase(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/lib/ObjectId;)J
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/MissingObjectException;
        }
    .end annotation

    .line 791
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->idx(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object p1

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->findOffset(Lorg/eclipse/jgit/lib/AnyObjectId;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-ltz p1, :cond_f

    return-wide v0

    .line 793
    :cond_f
    new-instance p1, Lorg/eclipse/jgit/errors/MissingObjectException;

    .line 794
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->missingDeltaBase:Ljava/lang/String;

    .line 793
    invoke-direct {p1, p2, v0}, Lorg/eclipse/jgit/errors/MissingObjectException;-><init>(Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V

    throw p1
.end method

.method private idx(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)Lorg/eclipse/jgit/internal/storage/file/PackIndex;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 148
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->index:Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    if-eqz v0, :cond_7

    .line 149
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->index:Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    return-object p1

    .line 152
    :cond_7
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->invalid:Z

    if-nez v0, :cond_67

    .line 156
    invoke-static {}, Lorg/eclipse/jgit/lib/Repository;->getGlobalListenerList()Lorg/eclipse/jgit/events/ListenerList;

    move-result-object v0

    .line 157
    new-instance v1, Lorg/eclipse/jgit/internal/storage/dfs/BeforeDfsPackIndexLoadedEvent;

    invoke-direct {v1, p0}, Lorg/eclipse/jgit/internal/storage/dfs/BeforeDfsPackIndexLoadedEvent;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;)V

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/events/ListenerList;->dispatch(Lorg/eclipse/jgit/events/RepositoryEvent;)V

    .line 159
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->initLock:Ljava/lang/Object;

    monitor-enter v0

    .line 160
    :try_start_1a
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->index:Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    if-eqz v1, :cond_22

    .line 161
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->index:Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    monitor-exit v0
    :try_end_21
    .catchall {:try_start_1a .. :try_end_21} :catchall_64

    return-object p1

    :cond_22
    const/4 v1, 0x1

    .line 165
    :try_start_23
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->desc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    sget-object v3, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getStreamKey(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    move-result-object v2

    .line 166
    new-instance v3, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v3, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 167
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->cache:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

    .line 170
    new-instance v5, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$$ExternalSyntheticLambda3;

    invoke-direct {v5, p0, v3, p1, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$$ExternalSyntheticLambda3;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;Ljava/util/concurrent/atomic/AtomicBoolean;Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;)V

    const-wide/16 v6, 0x0

    .line 167
    invoke-virtual {v4, v2, v6, v7, v5}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->getOrLoadRef(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;JLorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$RefLoader;)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;

    move-result-object v2

    .line 174
    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    if-eqz v3, :cond_4c

    .line 175
    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    iget-wide v3, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->idxCacheHit:J

    const-wide/16 v5, 0x1

    add-long/2addr v3, v5

    iput-wide v3, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->idxCacheHit:J

    .line 177
    :cond_4c
    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    .line 178
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->index:Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    if-nez v2, :cond_5a

    if-eqz p1, :cond_5a

    .line 179
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->index:Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    .line 181
    :cond_5a
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->index:Lorg/eclipse/jgit/internal/storage/file/PackIndex;
    :try_end_5c
    .catch Ljava/io/IOException; {:try_start_23 .. :try_end_5c} :catch_5e
    .catchall {:try_start_23 .. :try_end_5c} :catchall_64

    :try_start_5c
    monitor-exit v0

    return-object p1

    :catch_5e
    move-exception p1

    .line 183
    iput-boolean v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->invalid:Z

    .line 184
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->invalidatingCause:Ljava/lang/Exception;

    .line 185
    throw p1

    :catchall_64
    move-exception p1

    .line 159
    monitor-exit v0
    :try_end_66
    .catchall {:try_start_5c .. :try_end_66} :catchall_64

    throw p1

    .line 153
    :cond_67
    new-instance p1, Lorg/eclipse/jgit/errors/PackInvalidException;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->getFileName()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->invalidatingCause:Ljava/lang/Exception;

    invoke-direct {p1, v0, v1}, Lorg/eclipse/jgit/errors/PackInvalidException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method

.method static synthetic lambda$3(Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;)Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-object p0
.end method

.method private loadBitmapIndex(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;Lorg/eclipse/jgit/internal/storage/file/PackIndex;Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;
    .registers 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;",
            "Lorg/eclipse/jgit/internal/storage/file/PackIndex;",
            "Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;",
            ")",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref<",
            "Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    .line 1074
    iget-object v0, v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    iget-wide v3, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->readBitmap:J

    const-wide/16 v5, 0x1

    add-long/2addr v3, v5

    iput-wide v3, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->readBitmap:J

    .line 1075
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    const/4 v5, 0x0

    .line 1076
    :try_start_12
    iget-object v0, v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->db:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    iget-object v6, v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->desc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    sget-object v7, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->BITMAP_INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v0, v6, v7}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->openFile(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;

    move-result-object v6
    :try_end_1c
    .catchall {:try_start_12 .. :try_end_1c} :catchall_85

    .line 1080
    :try_start_1c
    invoke-static {v6}, Ljava/nio/channels/Channels;->newInputStream(Ljava/nio/channels/ReadableByteChannel;)Ljava/io/InputStream;

    move-result-object v0

    .line 1082
    invoke-interface {v6}, Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;->blockSize()I

    move-result v7

    const/16 v8, 0x2000

    if-lez v7, :cond_2d

    if-ge v7, v8, :cond_2d

    .line 1084
    div-int/2addr v8, v7

    mul-int/2addr v7, v8

    goto :goto_30

    :cond_2d
    if-gtz v7, :cond_30

    move v7, v8

    .line 1088
    :cond_30
    :goto_30
    new-instance v8, Ljava/io/BufferedInputStream;

    invoke-direct {v8, v0, v7}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    move-object/from16 v0, p3

    move-object/from16 v7, p4

    .line 1089
    invoke-static {v8, v0, v7}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;->read(Ljava/io/InputStream;Lorg/eclipse/jgit/internal/storage/file/PackIndex;Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;)Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;

    move-result-object v15
    :try_end_3d
    .catchall {:try_start_1c .. :try_end_3d} :catchall_65

    .line 1091
    :try_start_3d
    invoke-interface {v6}, Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;->position()J

    move-result-wide v13

    .line 1092
    iget-object v0, v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    iget-wide v7, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->readBitmapIdxBytes:J

    add-long/2addr v7, v13

    iput-wide v7, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->readBitmapIdxBytes:J

    .line 1093
    iget-object v0, v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    iget-wide v7, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->readBitmapIdxMicros:J

    invoke-static {v3, v4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->elapsedMicros(J)J

    move-result-wide v2

    add-long/2addr v7, v2

    iput-wide v7, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->readBitmapIdxMicros:J

    .line 1095
    iput-object v15, v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->bitmapIndex:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;

    .line 1096
    new-instance v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;

    const-wide/16 v11, 0x0

    move-object v9, v0

    move-object/from16 v10, p2

    invoke-direct/range {v9 .. v15}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;JJLjava/lang/Object;)V
    :try_end_5f
    .catchall {:try_start_3d .. :try_end_5f} :catchall_7d

    if-eqz v6, :cond_64

    .line 1098
    :try_start_61
    invoke-interface {v6}, Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;->close()V
    :try_end_64
    .catchall {:try_start_61 .. :try_end_64} :catchall_85

    :cond_64
    return-object v0

    :catchall_65
    move-exception v0

    .line 1091
    :try_start_66
    invoke-interface {v6}, Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;->position()J

    move-result-wide v7

    .line 1092
    iget-object v5, v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    iget-wide v9, v5, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->readBitmapIdxBytes:J

    add-long/2addr v9, v7

    iput-wide v9, v5, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->readBitmapIdxBytes:J

    .line 1093
    iget-object v2, v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    iget-wide v7, v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->readBitmapIdxMicros:J

    invoke-static {v3, v4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->elapsedMicros(J)J

    move-result-wide v3

    add-long/2addr v7, v3

    iput-wide v7, v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->readBitmapIdxMicros:J

    .line 1094
    throw v0
    :try_end_7d
    .catchall {:try_start_66 .. :try_end_7d} :catchall_7d

    :catchall_7d
    move-exception v0

    move-object v5, v0

    if-eqz v6, :cond_84

    .line 1098
    :try_start_81
    invoke-interface {v6}, Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;->close()V

    :cond_84
    throw v5
    :try_end_85
    .catchall {:try_start_81 .. :try_end_85} :catchall_85

    :catchall_85
    move-exception v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v5, :cond_90

    if-eq v5, v0, :cond_91

    :try_start_8c
    invoke-virtual {v5, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_91

    :cond_90
    move-object v5, v0

    :cond_91
    :goto_91
    throw v5
    :try_end_92
    .catch Ljava/io/EOFException; {:try_start_8c .. :try_end_92} :catch_af
    .catch Ljava/io/IOException; {:try_start_8c .. :try_end_92} :catch_92

    :catch_92
    move-exception v0

    .line 1103
    new-instance v4, Ljava/io/IOException;

    .line 1104
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/dfs/DfsText;->get()Lorg/eclipse/jgit/internal/storage/dfs/DfsText;

    move-result-object v5

    iget-object v5, v5, Lorg/eclipse/jgit/internal/storage/dfs/DfsText;->cannotReadIndex:Ljava/lang/String;

    new-array v3, v3, [Ljava/lang/Object;

    .line 1105
    iget-object v6, v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->desc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    sget-object v7, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->BITMAP_INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v6, v7}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getFileName(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v3, v2

    .line 1103
    invoke-static {v5, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v4, v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v4

    :catch_af
    move-exception v0

    .line 1099
    new-instance v4, Ljava/io/IOException;

    .line 1100
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/dfs/DfsText;->get()Lorg/eclipse/jgit/internal/storage/dfs/DfsText;

    move-result-object v5

    iget-object v5, v5, Lorg/eclipse/jgit/internal/storage/dfs/DfsText;->shortReadOfIndex:Ljava/lang/String;

    new-array v3, v3, [Ljava/lang/Object;

    .line 1101
    iget-object v6, v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->desc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    sget-object v7, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->BITMAP_INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v6, v7}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getFileName(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v3, v2

    .line 1099
    invoke-static {v5, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v4, v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v4
.end method

.method private loadPackIndex(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;
    .registers 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;",
            ")",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref<",
            "Lorg/eclipse/jgit/internal/storage/file/PackIndex;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const/4 v3, 0x0

    const/4 v4, 0x1

    .line 1022
    :try_start_6
    iget-object v0, v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    iget-wide v5, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->readIdx:J

    const-wide/16 v7, 0x1

    add-long/2addr v5, v7

    iput-wide v5, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->readIdx:J

    .line 1023
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5
    :try_end_13
    .catch Ljava/io/EOFException; {:try_start_6 .. :try_end_13} :catch_a9
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_13} :catch_8c

    const/4 v7, 0x0

    .line 1024
    :try_start_14
    iget-object v0, v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->db:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    iget-object v8, v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->desc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    sget-object v9, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v0, v8, v9}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->openFile(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;

    move-result-object v8
    :try_end_1e
    .catchall {:try_start_14 .. :try_end_1e} :catchall_74

    .line 1025
    :try_start_1e
    invoke-static {v8}, Ljava/nio/channels/Channels;->newInputStream(Ljava/nio/channels/ReadableByteChannel;)Ljava/io/InputStream;

    move-result-object v0

    .line 1027
    invoke-interface {v8}, Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;->blockSize()I

    move-result v9

    const/16 v10, 0x2000

    if-lez v9, :cond_2f

    if-ge v9, v10, :cond_2f

    .line 1029
    div-int/2addr v10, v9

    mul-int/2addr v9, v10

    goto :goto_32

    :cond_2f
    if-gtz v9, :cond_32

    move v9, v10

    .line 1033
    :cond_32
    :goto_32
    new-instance v10, Ljava/io/BufferedInputStream;

    invoke-direct {v10, v0, v9}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    invoke-static {v10}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->read(Ljava/io/InputStream;)Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object v0

    .line 1034
    iget-object v9, v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    iget-wide v10, v9, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->readIdxBytes:J

    invoke-interface {v8}, Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;->position()J

    move-result-wide v12

    add-long/2addr v10, v12

    iput-wide v10, v9, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->readIdxBytes:J

    .line 1035
    iput-object v0, v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->index:Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    .line 1036
    new-instance v9, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;

    const-wide/16 v13, 0x0

    .line 1039
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->getObjectCount()J

    move-result-wide v10

    const-wide/16 v15, 0x1c

    mul-long/2addr v15, v10

    move-object v11, v9

    move-object/from16 v12, p2

    move-object/from16 v17, v0

    .line 1036
    invoke-direct/range {v11 .. v17}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;JJLjava/lang/Object;)V
    :try_end_5b
    .catchall {:try_start_1e .. :try_end_5b} :catchall_6c

    if-eqz v8, :cond_60

    .line 1041
    :try_start_5d
    invoke-interface {v8}, Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;->close()V
    :try_end_60
    .catchall {:try_start_5d .. :try_end_60} :catchall_74

    .line 1042
    :cond_60
    :try_start_60
    iget-object v0, v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    iget-wide v7, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->readIdxMicros:J

    invoke-static {v5, v6}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->elapsedMicros(J)J

    move-result-wide v5

    add-long/2addr v7, v5

    iput-wide v7, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->readIdxMicros:J
    :try_end_6b
    .catch Ljava/io/EOFException; {:try_start_60 .. :try_end_6b} :catch_a9
    .catch Ljava/io/IOException; {:try_start_60 .. :try_end_6b} :catch_8c

    return-object v9

    :catchall_6c
    move-exception v0

    move-object v7, v0

    if-eqz v8, :cond_73

    .line 1041
    :try_start_70
    invoke-interface {v8}, Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;->close()V

    :cond_73
    throw v7
    :try_end_74
    .catchall {:try_start_70 .. :try_end_74} :catchall_74

    :catchall_74
    move-exception v0

    if-eqz v7, :cond_7d

    if-eq v7, v0, :cond_7e

    :try_start_79
    invoke-virtual {v7, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_7e

    :cond_7d
    move-object v7, v0

    :cond_7e
    :goto_7e
    throw v7
    :try_end_7f
    .catchall {:try_start_79 .. :try_end_7f} :catchall_7f

    :catchall_7f
    move-exception v0

    .line 1042
    :try_start_80
    iget-object v2, v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    iget-wide v7, v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->readIdxMicros:J

    invoke-static {v5, v6}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->elapsedMicros(J)J

    move-result-wide v5

    add-long/2addr v7, v5

    iput-wide v7, v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->readIdxMicros:J

    .line 1043
    throw v0
    :try_end_8c
    .catch Ljava/io/EOFException; {:try_start_80 .. :try_end_8c} :catch_a9
    .catch Ljava/io/IOException; {:try_start_80 .. :try_end_8c} :catch_8c

    :catch_8c
    move-exception v0

    .line 1049
    new-instance v2, Ljava/io/IOException;

    .line 1050
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/dfs/DfsText;->get()Lorg/eclipse/jgit/internal/storage/dfs/DfsText;

    move-result-object v5

    iget-object v5, v5, Lorg/eclipse/jgit/internal/storage/dfs/DfsText;->cannotReadIndex:Ljava/lang/String;

    new-array v4, v4, [Ljava/lang/Object;

    .line 1051
    iget-object v6, v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->desc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    sget-object v7, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v6, v7}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getFileName(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v3

    .line 1049
    invoke-static {v5, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    :catch_a9
    move-exception v0

    .line 1045
    new-instance v2, Ljava/io/IOException;

    .line 1046
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/dfs/DfsText;->get()Lorg/eclipse/jgit/internal/storage/dfs/DfsText;

    move-result-object v5

    iget-object v5, v5, Lorg/eclipse/jgit/internal/storage/dfs/DfsText;->shortReadOfIndex:Ljava/lang/String;

    new-array v4, v4, [Ljava/lang/Object;

    .line 1047
    iget-object v6, v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->desc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    sget-object v7, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v6, v7}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getFileName(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v3

    .line 1045
    invoke-static {v5, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
.end method

.method private loadReverseIdx(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;Lorg/eclipse/jgit/internal/storage/file/PackIndex;)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;",
            "Lorg/eclipse/jgit/internal/storage/file/PackIndex;",
            ")",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref<",
            "Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;",
            ">;"
        }
    .end annotation

    .line 1057
    iget-object v0, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    iget-wide v1, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->readReverseIdx:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->readReverseIdx:J

    .line 1058
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    .line 1059
    new-instance v8, Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;

    invoke-direct {v8, p3}, Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;-><init>(Lorg/eclipse/jgit/internal/storage/file/PackIndex;)V

    .line 1060
    iput-object v8, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->reverseIndex:Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;

    .line 1061
    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    iget-wide v2, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->readReverseIdxMicros:J

    invoke-static {v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->elapsedMicros(J)J

    move-result-wide v0

    add-long/2addr v2, v0

    iput-wide v2, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->readReverseIdxMicros:J

    .line 1062
    new-instance p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;

    const-wide/16 v4, 0x0

    .line 1065
    invoke-virtual {p3}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->getObjectCount()J

    move-result-wide v0

    const-wide/16 v2, 0x8

    mul-long v6, v0, v2

    move-object v2, p1

    move-object v3, p2

    .line 1062
    invoke-direct/range {v2 .. v8}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;JJLjava/lang/Object;)V

    return-object p1
.end method

.method private newCopyBuffer(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;)Ljava/nio/ByteBuffer;
    .registers 4

    .line 419
    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->blockSize(Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;)I

    move-result p2

    .line 420
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->getCopyBuffer()[B

    move-result-object p1

    .line 421
    array-length v0, p1

    if-le p2, v0, :cond_d

    .line 422
    new-array p1, p2, [B

    :cond_d
    const/4 v0, 0x0

    .line 424
    invoke-static {p1, v0, p2}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object p1

    return-object p1
.end method

.method private packfileIsTruncated()Ljava/io/IOException;
    .registers 6

    const/4 v0, 0x1

    .line 623
    iput-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->invalid:Z

    .line 624
    new-instance v1, Ljava/io/IOException;

    .line 625
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->packfileIsTruncated:Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->getFileName()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v0, v3

    .line 624
    invoke-static {v2, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 626
    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->invalidatingCause:Ljava/lang/Exception;

    return-object v1
.end method

.method private readFully(J[BIILorg/eclipse/jgit/internal/storage/dfs/DfsReader;)V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :goto_0
    if-gtz p5, :cond_3

    return-void

    :cond_3
    move-object v0, p6

    move-object v1, p0

    move-wide v2, p1

    move-object v4, p3

    move v5, p4

    move v6, p5

    .line 633
    invoke-virtual/range {v0 .. v6}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->copy(Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;J[BII)I

    move-result v0

    if-eqz v0, :cond_14

    int-to-long v1, v0

    add-long/2addr p1, v1

    add-int/2addr p4, v0

    sub-int/2addr p5, v0

    goto :goto_0

    .line 635
    :cond_14
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1
.end method

.method private setCorrupt(J)V
    .registers 5

    .line 1004
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->corruptObjects:Lorg/eclipse/jgit/util/LongList;

    if-nez v0, :cond_17

    .line 1006
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->initLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1007
    :try_start_7
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->corruptObjects:Lorg/eclipse/jgit/util/LongList;

    if-nez v0, :cond_12

    .line 1009
    new-instance v0, Lorg/eclipse/jgit/util/LongList;

    invoke-direct {v0}, Lorg/eclipse/jgit/util/LongList;-><init>()V

    .line 1010
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->corruptObjects:Lorg/eclipse/jgit/util/LongList;

    .line 1006
    :cond_12
    monitor-exit v1

    goto :goto_17

    :catchall_14
    move-exception p1

    monitor-exit v1
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_14

    throw p1

    .line 1014
    :cond_17
    :goto_17
    monitor-enter v0

    .line 1015
    :try_start_18
    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/util/LongList;->add(J)V

    .line 1014
    monitor-exit v0

    return-void

    :catchall_1d
    move-exception p1

    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_18 .. :try_end_1f} :catchall_1d

    throw p1
.end method


# virtual methods
.method copyAsIs(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;ZLorg/eclipse/jgit/internal/storage/dfs/DfsReader;)V
    .registers 39
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/StoredObjectRepresentationNotAvailableException;
        }
    .end annotation

    move-object/from16 v8, p0

    move-object/from16 v0, p1

    move-object/from16 v9, p2

    move-object/from16 v10, p4

    const/4 v1, 0x0

    if-eqz p3, :cond_12

    .line 430
    new-instance v2, Ljava/util/zip/CRC32;

    invoke-direct {v2}, Ljava/util/zip/CRC32;-><init>()V

    move-object v11, v2

    goto :goto_13

    :cond_12
    move-object v11, v1

    :goto_13
    if-eqz p3, :cond_1a

    .line 431
    new-instance v1, Ljava/util/zip/CRC32;

    invoke-direct {v1}, Ljava/util/zip/CRC32;-><init>()V

    :cond_1a
    move-object v12, v1

    .line 432
    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->getCopyBuffer()[B

    move-result-object v13

    .line 437
    :try_start_1f
    iget-wide v2, v9, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;->offset:J

    const/4 v5, 0x0

    const/16 v6, 0x14

    move-object/from16 v1, p0

    move-object v4, v13

    move-object/from16 v7, p4

    invoke-direct/range {v1 .. v7}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->readFully(J[BIILorg/eclipse/jgit/internal/storage/dfs/DfsReader;)V
    :try_end_2c
    .catch Ljava/io/IOException; {:try_start_1f .. :try_end_2c} :catch_328

    const/4 v14, 0x0

    .line 442
    aget-byte v1, v13, v14

    and-int/lit16 v1, v1, 0xff

    shr-int/lit8 v2, v1, 0x4

    const/4 v3, 0x7

    and-int/2addr v2, v3

    and-int/lit8 v4, v1, 0xf

    int-to-long v4, v4

    const/4 v6, 0x4

    move-wide/from16 v32, v4

    move v4, v6

    move-wide/from16 v6, v32

    const/4 v5, 0x1

    :goto_3f
    and-int/lit16 v1, v1, 0x80

    if-nez v1, :cond_30b

    const/4 v1, 0x6

    if-ne v2, v1, :cond_5e

    :goto_46
    add-int/lit8 v1, v5, 0x1

    .line 455
    aget-byte v2, v13, v5

    and-int/lit16 v2, v2, 0xff

    and-int/lit16 v2, v2, 0x80

    if-nez v2, :cond_5c

    if-eqz p3, :cond_58

    .line 459
    invoke-virtual {v11, v13, v14, v1}, Ljava/util/zip/CRC32;->update([BII)V

    .line 460
    invoke-virtual {v12, v13, v14, v1}, Ljava/util/zip/CRC32;->update([BII)V

    :cond_58
    move v5, v1

    move-wide/from16 v18, v6

    goto :goto_99

    :cond_5c
    move v5, v1

    goto :goto_46

    :cond_5e
    if-ne v2, v3, :cond_8d

    if-eqz p3, :cond_68

    .line 465
    invoke-virtual {v11, v13, v14, v5}, Ljava/util/zip/CRC32;->update([BII)V

    .line 466
    invoke-virtual {v12, v13, v14, v5}, Ljava/util/zip/CRC32;->update([BII)V

    .line 469
    :cond_68
    iget-wide v1, v9, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;->offset:J

    int-to-long v3, v5

    add-long v2, v1, v3

    const/16 v16, 0x0

    const/16 v17, 0x14

    move-object/from16 v1, p0

    move-object v4, v13

    move v15, v5

    move/from16 v5, v16

    move-wide/from16 v18, v6

    move/from16 v6, v17

    move-object/from16 v7, p4

    invoke-direct/range {v1 .. v7}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->readFully(J[BIILorg/eclipse/jgit/internal/storage/dfs/DfsReader;)V

    if-eqz p3, :cond_8a

    const/16 v1, 0x14

    .line 472
    invoke-virtual {v11, v13, v14, v1}, Ljava/util/zip/CRC32;->update([BII)V

    .line 473
    invoke-virtual {v12, v13, v14, v1}, Ljava/util/zip/CRC32;->update([BII)V

    :cond_8a
    add-int/lit8 v5, v15, 0x14

    goto :goto_99

    :cond_8d
    move v15, v5

    move-wide/from16 v18, v6

    if-eqz p3, :cond_98

    .line 478
    invoke-virtual {v11, v13, v14, v15}, Ljava/util/zip/CRC32;->update([BII)V

    .line 479
    invoke-virtual {v12, v13, v14, v15}, Ljava/util/zip/CRC32;->update([BII)V

    :cond_98
    move v5, v15

    .line 482
    :goto_99
    iget-wide v1, v9, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;->offset:J

    int-to-long v3, v5

    add-long v5, v1, v3

    .line 483
    iget-wide v3, v9, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;->length:J

    move-object/from16 v1, p4

    move-object/from16 v2, p0

    move-wide/from16 v16, v3

    move-wide v3, v5

    move-wide v14, v5

    move-wide/from16 v5, v16

    .line 491
    :try_start_aa
    invoke-virtual/range {v1 .. v6}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->quickCopy(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;JJ)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;

    move-result-object v7
    :try_end_ae
    .catch Ljava/util/zip/DataFormatException; {:try_start_aa .. :try_end_ae} :catch_2da
    .catch Ljava/io/IOException; {:try_start_aa .. :try_end_ae} :catch_2d2

    const-wide/16 v26, 0x0

    if-eqz p3, :cond_14d

    .line 493
    :try_start_b2
    invoke-direct {v8, v10}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->idx(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->hasCRC32Support()Z

    move-result v1

    if-eqz v1, :cond_14d

    .line 497
    invoke-direct {v8, v10}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->idx(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object v1

    invoke-virtual {v1, v9}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->findCRC32(Lorg/eclipse/jgit/lib/AnyObjectId;)J

    move-result-wide v20
    :try_end_c4
    .catch Ljava/util/zip/DataFormatException; {:try_start_b2 .. :try_end_c4} :catch_148
    .catch Ljava/io/IOException; {:try_start_b2 .. :try_end_c4} :catch_143

    if-eqz v7, :cond_cd

    move-wide/from16 v5, v16

    long-to-int v1, v5

    .line 499
    :try_start_c9
    invoke-virtual {v7, v11, v14, v15, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->crc32(Ljava/util/zip/CRC32;JI)V

    goto :goto_d6

    :cond_cd
    move-wide/from16 v5, v16

    move-wide v2, v5

    move-wide/from16 v16, v14

    :goto_d2
    cmp-long v1, v2, v26

    if-gtz v1, :cond_114

    .line 511
    :goto_d6
    invoke-virtual {v11}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v1

    cmp-long v1, v1, v20

    if-nez v1, :cond_ec

    move-wide/from16 v28, v5

    move-object v10, v7

    move-object v8, v9

    move-wide/from16 v24, v14

    :goto_e4
    move-wide/from16 v32, v20

    move-object/from16 v20, v12

    move-wide/from16 v11, v32

    goto/16 :goto_21c

    .line 512
    :cond_ec
    iget-wide v0, v9, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;->offset:J

    invoke-direct {v8, v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->setCorrupt(J)V

    .line 513
    new-instance v0, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 514
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->objectAtHasBadZlibStream:Ljava/lang/String;

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Object;

    .line 515
    iget-wide v4, v9, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;->offset:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/4 v4, 0x0

    aput-object v2, v3, v4

    invoke-virtual/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->getFileName()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x1

    aput-object v2, v3, v4

    .line 513
    invoke-static {v1, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_114
    .catch Ljava/util/zip/DataFormatException; {:try_start_c9 .. :try_end_114} :catch_2da
    .catch Ljava/io/IOException; {:try_start_c9 .. :try_end_114} :catch_2d2

    .line 504
    :cond_114
    :try_start_114
    array-length v1, v13

    move-wide/from16 v22, v5

    int-to-long v4, v1

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int v6, v4

    const/4 v5, 0x0

    move-object/from16 v1, p0

    move-wide/from16 v24, v2

    move-wide/from16 v2, v16

    move-object v4, v13

    move-wide/from16 v8, v22

    move/from16 v22, v6

    move-object v10, v7

    move-object/from16 v7, p4

    .line 505
    invoke-direct/range {v1 .. v7}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->readFully(J[BIILorg/eclipse/jgit/internal/storage/dfs/DfsReader;)V

    move/from16 v1, v22

    const/4 v2, 0x0

    .line 506
    invoke-virtual {v11, v13, v2, v1}, Ljava/util/zip/CRC32;->update([BII)V

    int-to-long v1, v1

    add-long v16, v16, v1

    sub-long v2, v24, v1

    move-wide v5, v8

    move-object v7, v10

    move-object/from16 v8, p0

    move-object/from16 v9, p2

    move-object/from16 v10, p4

    goto :goto_d2

    :catch_143
    move-exception v0

    :goto_144
    move-object/from16 v8, p2

    goto/16 :goto_2d4

    :catch_148
    move-exception v0

    :goto_149
    move-object/from16 v8, p2

    goto/16 :goto_2dc

    :cond_14d
    move-object v10, v7

    move-wide/from16 v8, v16

    if-eqz p3, :cond_211

    .line 523
    invoke-virtual/range {p4 .. p4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->inflater()Ljava/util/zip/Inflater;

    move-result-object v7

    const/16 v6, 0x400

    new-array v5, v6, [B

    if-eqz v10, :cond_16b

    long-to-int v1, v8

    move-object/from16 v20, v10

    move-object/from16 v21, v7

    move-object/from16 v22, v5

    move-wide/from16 v23, v14

    move/from16 v25, v1

    .line 526
    invoke-virtual/range {v20 .. v25}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->check(Ljava/util/zip/Inflater;[BJI)V
    :try_end_16a
    .catch Ljava/util/zip/DataFormatException; {:try_start_114 .. :try_end_16a} :catch_148
    .catch Ljava/io/IOException; {:try_start_114 .. :try_end_16a} :catch_143

    goto :goto_172

    :cond_16b
    move-wide v2, v8

    move-wide/from16 v16, v14

    :goto_16e
    cmp-long v1, v2, v26

    if-gtz v1, :cond_1c3

    .line 542
    :goto_172
    :try_start_172
    invoke-virtual {v7}, Ljava/util/zip/Inflater;->finished()Z

    move-result v1
    :try_end_176
    .catch Ljava/util/zip/DataFormatException; {:try_start_172 .. :try_end_176} :catch_1bf
    .catch Ljava/io/IOException; {:try_start_172 .. :try_end_176} :catch_1bb

    if-eqz v1, :cond_18c

    :try_start_178
    invoke-virtual {v7}, Ljava/util/zip/Inflater;->getBytesRead()J

    move-result-wide v1

    cmp-long v1, v1, v8

    if-nez v1, :cond_18c

    .line 548
    invoke-virtual {v11}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v20
    :try_end_184
    .catch Ljava/util/zip/DataFormatException; {:try_start_178 .. :try_end_184} :catch_148
    .catch Ljava/io/IOException; {:try_start_178 .. :try_end_184} :catch_143

    move-wide/from16 v28, v8

    move-wide/from16 v24, v14

    move-object/from16 v8, p2

    goto/16 :goto_e4

    :cond_18c
    move-object/from16 v8, p2

    .line 543
    :try_start_18e
    iget-wide v0, v8, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;->offset:J
    :try_end_190
    .catch Ljava/util/zip/DataFormatException; {:try_start_18e .. :try_end_190} :catch_1b6
    .catch Ljava/io/IOException; {:try_start_18e .. :try_end_190} :catch_1b1

    move-object/from16 v9, p0

    :try_start_192
    invoke-direct {v9, v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->setCorrupt(J)V

    .line 544
    new-instance v0, Ljava/io/EOFException;

    .line 545
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->shortCompressedStreamAt:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    .line 546
    iget-wide v4, v8, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;->offset:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/4 v4, 0x0

    aput-object v2, v3, v4

    .line 544
    invoke-static {v1, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_1b1
    move-exception v0

    move-object/from16 v9, p0

    goto/16 :goto_2d4

    :catch_1b6
    move-exception v0

    move-object/from16 v9, p0

    goto/16 :goto_2dc

    :catch_1bb
    move-exception v0

    move-object/from16 v9, p0

    goto :goto_144

    :catch_1bf
    move-exception v0

    move-object/from16 v9, p0

    goto :goto_149

    :cond_1c3
    move-wide/from16 v28, v8

    move-object/from16 v9, p0

    move-object/from16 v8, p2

    .line 531
    array-length v1, v13

    move-object/from16 v21, v7

    int-to-long v6, v1

    invoke-static {v2, v3, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    long-to-int v7, v6

    const/4 v6, 0x0

    move-object/from16 v1, p0

    move-wide/from16 v22, v2

    move-wide/from16 v2, v16

    move-object v4, v13

    move-object v9, v5

    move v5, v6

    move v6, v7

    move-object/from16 v20, v12

    move-wide/from16 v24, v14

    move-object/from16 v12, v21

    move v14, v7

    move-object/from16 v7, p4

    .line 532
    invoke-direct/range {v1 .. v7}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->readFully(J[BIILorg/eclipse/jgit/internal/storage/dfs/DfsReader;)V

    const/4 v1, 0x0

    .line 533
    invoke-virtual {v11, v13, v1, v14}, Ljava/util/zip/CRC32;->update([BII)V

    .line 534
    invoke-virtual {v12, v13, v1, v14}, Ljava/util/zip/Inflater;->setInput([BII)V

    :goto_1f0
    const/16 v2, 0x400

    .line 535
    invoke-virtual {v12, v9, v1, v2}, Ljava/util/zip/Inflater;->inflate([BII)I

    move-result v3
    :try_end_1f6
    .catch Ljava/util/zip/DataFormatException; {:try_start_192 .. :try_end_1f6} :catch_20e
    .catch Ljava/io/IOException; {:try_start_192 .. :try_end_1f6} :catch_20b

    if-gtz v3, :cond_209

    int-to-long v3, v14

    add-long v16, v16, v3

    sub-long v3, v22, v3

    move v6, v2

    move-wide v2, v3

    move-object v5, v9

    move-object v7, v12

    move-object/from16 v12, v20

    move-wide/from16 v14, v24

    move-wide/from16 v8, v28

    goto/16 :goto_16e

    :cond_209
    const/4 v1, 0x0

    goto :goto_1f0

    :catch_20b
    move-exception v0

    goto/16 :goto_2d4

    :catch_20e
    move-exception v0

    goto/16 :goto_2dc

    :cond_211
    move-wide/from16 v28, v8

    move-object/from16 v20, v12

    move-wide/from16 v24, v14

    move-object/from16 v8, p2

    const-wide/16 v1, -0x1

    move-wide v11, v1

    :goto_21c
    if-eqz v10, :cond_22d

    move-wide/from16 v14, v18

    .line 573
    invoke-virtual {v0, v8, v14, v15}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->writeHeader(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;J)V

    move-wide/from16 v6, v28

    long-to-int v1, v6

    move-wide/from16 v2, v24

    .line 574
    invoke-virtual {v10, v0, v2, v3, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->write(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;JI)V

    goto/16 :goto_2a9

    :cond_22d
    move-wide/from16 v14, v18

    move-wide/from16 v2, v24

    move-wide/from16 v6, v28

    .line 576
    array-length v1, v13

    int-to-long v4, v1

    cmp-long v1, v6, v4

    if-gtz v1, :cond_271

    if-nez p3, :cond_264

    move-wide v11, v2

    move-wide v9, v6

    :goto_23d
    cmp-long v1, v9, v26

    if-gtz v1, :cond_242

    goto :goto_264

    .line 584
    :cond_242
    array-length v1, v13

    int-to-long v1, v1

    invoke-static {v9, v10, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int v5, v1

    const/16 v16, 0x0

    move-object/from16 v1, p0

    move-wide v2, v11

    move-object v4, v13

    move/from16 p3, v5

    move/from16 v5, v16

    move-wide/from16 v30, v6

    move/from16 v6, p3

    move-object/from16 v7, p4

    .line 585
    invoke-direct/range {v1 .. v7}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->readFully(J[BIILorg/eclipse/jgit/internal/storage/dfs/DfsReader;)V

    move/from16 v1, p3

    int-to-long v1, v1

    add-long/2addr v11, v1

    sub-long/2addr v9, v1

    move-wide/from16 v6, v30

    goto :goto_23d

    :cond_264
    :goto_264
    move-wide/from16 v30, v6

    .line 590
    invoke-virtual {v0, v8, v14, v15}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->writeHeader(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;J)V

    move-wide/from16 v4, v30

    long-to-int v1, v4

    const/4 v2, 0x0

    .line 591
    invoke-virtual {v0, v13, v2, v1}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->write([BII)V

    goto :goto_2a9

    :cond_271
    move-wide v4, v6

    .line 597
    invoke-virtual {v0, v8, v14, v15}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->writeHeader(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;J)V

    move-wide v14, v2

    move-wide v9, v4

    :goto_277
    cmp-long v1, v9, v26

    if-gtz v1, :cond_2aa

    if-eqz p3, :cond_2a9

    .line 613
    invoke-virtual/range {v20 .. v20}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v0

    cmp-long v0, v0, v11

    if-nez v0, :cond_286

    goto :goto_2a9

    .line 614
    :cond_286
    new-instance v0, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 615
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->objectAtHasBadZlibStream:Ljava/lang/String;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    .line 616
    iget-wide v3, v8, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;->offset:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->getFileName()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    aput-object v3, v2, v4

    .line 614
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2a9
    :goto_2a9
    return-void

    .line 601
    :cond_2aa
    array-length v1, v13

    int-to-long v1, v1

    invoke-static {v9, v10, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int v7, v1

    const/4 v5, 0x0

    move-object/from16 v1, p0

    move-wide v2, v14

    move-object v4, v13

    move v6, v7

    move-wide/from16 v16, v11

    move v11, v7

    move-object/from16 v7, p4

    .line 602
    invoke-direct/range {v1 .. v7}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->readFully(J[BIILorg/eclipse/jgit/internal/storage/dfs/DfsReader;)V

    move-object/from16 v1, v20

    const/4 v2, 0x0

    if-eqz p3, :cond_2c7

    .line 605
    invoke-virtual {v1, v13, v2, v11}, Ljava/util/zip/CRC32;->update([BII)V

    .line 607
    :cond_2c7
    invoke-virtual {v0, v13, v2, v11}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->write([BII)V

    int-to-long v2, v11

    add-long/2addr v14, v2

    sub-long/2addr v9, v2

    move-object/from16 v20, v1

    move-wide/from16 v11, v16

    goto :goto_277

    :catch_2d2
    move-exception v0

    move-object v8, v9

    .line 565
    :goto_2d4
    new-instance v1, Lorg/eclipse/jgit/errors/StoredObjectRepresentationNotAvailableException;

    invoke-direct {v1, v8, v0}, Lorg/eclipse/jgit/errors/StoredObjectRepresentationNotAvailableException;-><init>(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;Ljava/lang/Throwable;)V

    throw v1

    :catch_2da
    move-exception v0

    move-object v8, v9

    .line 553
    :goto_2dc
    iget-wide v1, v8, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;->offset:J

    move-object/from16 v5, p0

    invoke-direct {v5, v1, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->setCorrupt(J)V

    .line 555
    new-instance v1, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 557
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->objectAtHasBadZlibStream:Ljava/lang/String;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    .line 558
    iget-wide v6, v8, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;->offset:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    const/4 v6, 0x0

    aput-object v4, v3, v6

    invoke-virtual/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->getFileName()Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x1

    aput-object v4, v3, v7

    .line 556
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 555
    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 561
    new-instance v0, Lorg/eclipse/jgit/errors/StoredObjectRepresentationNotAvailableException;

    invoke-direct {v0, v8, v1}, Lorg/eclipse/jgit/errors/StoredObjectRepresentationNotAvailableException;-><init>(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;Ljava/lang/Throwable;)V

    throw v0

    :cond_30b
    move v15, v5

    move-object v5, v8

    move-object v8, v9

    move-object v1, v12

    move-wide v9, v6

    move v6, v14

    const/4 v7, 0x1

    add-int/lit8 v12, v15, 0x1

    .line 448
    aget-byte v14, v13, v15

    and-int/lit16 v14, v14, 0xff

    and-int/lit8 v15, v14, 0x7f

    int-to-long v6, v15

    shl-long/2addr v6, v4

    add-long/2addr v6, v9

    add-int/2addr v4, v3

    move-object/from16 v10, p4

    move-object v9, v8

    move-object v8, v5

    move v5, v12

    move-object v12, v1

    move v1, v14

    const/4 v14, 0x0

    goto/16 :goto_3f

    :catch_328
    move-exception v0

    move-object v5, v8

    move-object v8, v9

    .line 439
    new-instance v1, Lorg/eclipse/jgit/errors/StoredObjectRepresentationNotAvailableException;

    invoke-direct {v1, v8, v0}, Lorg/eclipse/jgit/errors/StoredObjectRepresentationNotAvailableException;-><init>(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;Ljava/lang/Throwable;)V

    throw v1
.end method

.method copyPackAsIs(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 346
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->length:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-nez v0, :cond_10

    const-wide/16 v0, 0x0

    .line 347
    invoke-virtual {p2, p0, v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->pin(Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;J)V

    .line 348
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->unpin()V

    :cond_10
    const/4 v0, 0x0

    .line 350
    :try_start_11
    iget-object v1, p2, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->db:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->desc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    sget-object v3, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v1, v2, v3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->openFile(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;

    move-result-object v1
    :try_end_1b
    .catchall {:try_start_11 .. :try_end_1b} :catchall_47

    .line 351
    :try_start_1b
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->getOptions()Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;->getStreamPackBufferSize()I

    move-result v2

    if-lez v2, :cond_28

    .line 353
    invoke-interface {v1, v2}, Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;->setReadAheadBytes(I)V

    .line 355
    :cond_28
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->cache:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

    iget-wide v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->length:J

    invoke-virtual {v2, v3, v4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->shouldCopyThroughCache(J)Z

    move-result v2

    if-eqz v2, :cond_36

    .line 356
    invoke-direct {p0, p1, p2, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->copyPackThroughCache(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;)V

    goto :goto_39

    .line 358
    :cond_36
    invoke-direct {p0, p1, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->copyPackBypassCache(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;)J
    :try_end_39
    .catchall {:try_start_1b .. :try_end_39} :catchall_3f

    :goto_39
    if-eqz v1, :cond_3e

    .line 360
    :try_start_3b
    invoke-interface {v1}, Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;->close()V

    :cond_3e
    return-void

    :catchall_3f
    move-exception p1

    move-object v0, p1

    if-eqz v1, :cond_46

    invoke-interface {v1}, Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;->close()V

    :cond_46
    throw v0
    :try_end_47
    .catchall {:try_start_3b .. :try_end_47} :catchall_47

    :catchall_47
    move-exception p1

    if-eqz v0, :cond_50

    if-eq v0, p1, :cond_4f

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4f
    move-object p1, v0

    :cond_50
    throw p1
.end method

.method findOffset(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/lib/AnyObjectId;)J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 298
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->idx(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object p1

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->findOffset(Lorg/eclipse/jgit/lib/AnyObjectId;)J

    move-result-wide p1

    return-wide p1
.end method

.method get(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 293
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->idx(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object v0

    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->findOffset(Lorg/eclipse/jgit/lib/AnyObjectId;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p2, v2, v0

    if-gez p2, :cond_19

    .line 294
    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->isCorrupt(J)Z

    move-result p2

    if-nez p2, :cond_19

    invoke-virtual {p0, p1, v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->load(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;J)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object p1

    goto :goto_1a

    :cond_19
    const/4 p1, 0x0

    :goto_1a
    return-object p1
.end method

.method getBitmapIndex(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 195
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->invalid:Z

    if-nez v0, :cond_73

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->isGarbage()Z

    move-result v0

    if-nez v0, :cond_73

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->desc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    sget-object v1, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->BITMAP_INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->hasFileExt(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Z

    move-result v0

    if-nez v0, :cond_15

    goto :goto_73

    .line 199
    :cond_15
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->bitmapIndex:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;

    if-eqz v0, :cond_1c

    .line 200
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->bitmapIndex:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;

    return-object p1

    .line 203
    :cond_1c
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->initLock:Ljava/lang/Object;

    monitor-enter v0

    .line 204
    :try_start_1f
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->bitmapIndex:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;

    if-eqz v1, :cond_27

    .line 205
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->bitmapIndex:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;

    monitor-exit v0

    return-object p1

    .line 208
    :cond_27
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->idx(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object v6

    .line 209
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->getReverseIdx(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;

    move-result-object v7

    .line 210
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->desc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    sget-object v2, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->BITMAP_INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getStreamKey(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    move-result-object v8

    .line 211
    new-instance v9, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-direct {v9, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 212
    iget-object v10, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->cache:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

    .line 215
    new-instance v11, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$$ExternalSyntheticLambda2;

    move-object v1, v11

    move-object v2, p0

    move-object v3, v9

    move-object v4, p1

    move-object v5, v8

    invoke-direct/range {v1 .. v7}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$$ExternalSyntheticLambda2;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;Ljava/util/concurrent/atomic/AtomicBoolean;Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;Lorg/eclipse/jgit/internal/storage/file/PackIndex;Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;)V

    const-wide/16 v1, 0x0

    .line 212
    invoke-virtual {v10, v8, v1, v2, v11}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->getOrLoadRef(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;JLorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$RefLoader;)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;

    move-result-object v1

    .line 219
    invoke-virtual {v9}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-eqz v2, :cond_5e

    .line 220
    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    iget-wide v2, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->bitmapCacheHit:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    iput-wide v2, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->bitmapCacheHit:J

    .line 222
    :cond_5e
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;

    .line 223
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->bitmapIndex:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;

    if-nez v1, :cond_6c

    if-eqz p1, :cond_6c

    .line 224
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->bitmapIndex:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;

    .line 226
    :cond_6c
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->bitmapIndex:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;

    monitor-exit v0

    return-object p1

    :catchall_70
    move-exception p1

    .line 203
    monitor-exit v0
    :try_end_72
    .catchall {:try_start_1f .. :try_end_72} :catchall_70

    throw p1

    :cond_73
    :goto_73
    const/4 p1, 0x0

    return-object p1
.end method

.method getDeltaHeader(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;J)[B
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/util/zip/DataFormatException;
        }
    .end annotation

    const/16 v0, 0x20

    new-array v0, v0, [B

    const/4 v6, 0x1

    move-object v1, p1

    move-object v2, p0

    move-wide v3, p2

    move-object v5, v0

    .line 832
    invoke-virtual/range {v1 .. v6}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->inflate(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;J[BZ)I

    return-object v0
.end method

.method getObjectCount(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)J
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 317
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->idx(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->getObjectCount()J

    move-result-wide v0

    return-wide v0
.end method

.method getObjectSize(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;J)J
    .registers 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p1

    .line 891
    iget-object v8, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->tempId:[B

    const/4 v5, 0x0

    const/16 v6, 0x14

    move-object/from16 v1, p0

    move-wide/from16 v2, p2

    move-object v4, v8

    move-object/from16 v7, p1

    .line 892
    invoke-direct/range {v1 .. v7}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->readFully(J[BIILorg/eclipse/jgit/internal/storage/dfs/DfsReader;)V

    const/4 v1, 0x0

    .line 893
    aget-byte v2, v8, v1

    and-int/lit16 v2, v2, 0xff

    shr-int/lit8 v3, v2, 0x4

    const/4 v4, 0x7

    and-int/2addr v3, v4

    and-int/lit8 v5, v2, 0xf

    int-to-long v5, v5

    const/4 v7, 0x4

    const/4 v9, 0x1

    move v11, v7

    move v10, v9

    :goto_21
    and-int/lit16 v2, v2, 0x80

    if-nez v2, :cond_9a

    if-eq v3, v9, :cond_97

    const/4 v2, 0x2

    if-eq v3, v2, :cond_97

    const/4 v11, 0x3

    if-eq v3, v11, :cond_97

    if-eq v3, v7, :cond_97

    const/4 v5, 0x6

    if-eq v3, v5, :cond_55

    if-ne v3, v4, :cond_3d

    int-to-long v3, v10

    add-long v3, p2, v3

    const-wide/16 v5, 0x14

    add-long/2addr v3, v5

    :goto_3a
    move-object/from16 v12, p0

    goto :goto_63

    .line 925
    :cond_3d
    new-instance v0, Ljava/io/IOException;

    .line 926
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->unknownObjectType:Ljava/lang/String;

    new-array v4, v9, [Ljava/lang/Object;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v4, v1

    .line 925
    invoke-static {v2, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_55
    add-int/lit8 v3, v10, 0x1

    .line 913
    aget-byte v4, v8, v10

    and-int/lit16 v4, v4, 0xff

    :goto_5b
    and-int/lit16 v4, v4, 0x80

    if-nez v4, :cond_8b

    int-to-long v3, v3

    add-long v3, p2, v3

    goto :goto_3a

    .line 930
    :goto_63
    :try_start_63
    invoke-virtual {v12, v0, v3, v4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->getDeltaHeader(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;J)[B

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/pack/BinaryDelta;->getResultSize([B)J

    move-result-wide v0
    :try_end_6b
    .catch Ljava/util/zip/DataFormatException; {:try_start_63 .. :try_end_6b} :catch_6c

    return-wide v0

    :catch_6c
    move-exception v0

    .line 932
    new-instance v3, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 934
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->objectAtHasBadZlibStream:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static/range {p2 .. p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    aput-object v5, v2, v1

    .line 935
    invoke-virtual/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->getFileName()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v2, v9

    .line 933
    invoke-static {v4, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 932
    invoke-direct {v3, v1, v0}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3

    :cond_8b
    move-object/from16 v12, p0

    add-int/lit8 v4, v3, 0x1

    .line 915
    aget-byte v3, v8, v3

    and-int/lit16 v3, v3, 0xff

    move v15, v4

    move v4, v3

    move v3, v15

    goto :goto_5b

    :cond_97
    move-object/from16 v12, p0

    return-wide v5

    :cond_9a
    move-object/from16 v12, p0

    add-int/lit8 v2, v10, 0x1

    .line 899
    aget-byte v10, v8, v10

    and-int/lit16 v10, v10, 0xff

    and-int/lit8 v13, v10, 0x7f

    int-to-long v13, v13

    shl-long/2addr v13, v11

    add-long/2addr v5, v13

    add-int/2addr v11, v4

    move v15, v10

    move v10, v2

    move v2, v15

    goto/16 :goto_21
.end method

.method getObjectSize(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/lib/AnyObjectId;)J
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 885
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->idx(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object v0

    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->findOffset(Lorg/eclipse/jgit/lib/AnyObjectId;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p2, v2, v0

    if-gez p2, :cond_13

    .line 886
    invoke-virtual {p0, p1, v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->getObjectSize(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;J)J

    move-result-wide p1

    goto :goto_15

    :cond_13
    const-wide/16 p1, -0x1

    :goto_15
    return-wide p1
.end method

.method getObjectType(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;J)I
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 837
    iget-object v7, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->tempId:[B

    :goto_2
    const/4 v4, 0x0

    const/16 v5, 0x14

    move-object v0, p0

    move-wide v1, p2

    move-object v3, v7

    move-object v6, p1

    .line 839
    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->readFully(J[BIILorg/eclipse/jgit/internal/storage/dfs/DfsReader;)V

    const/4 v0, 0x0

    .line 840
    aget-byte v1, v7, v0

    and-int/lit16 v1, v1, 0xff

    shr-int/lit8 v2, v1, 0x4

    const/4 v3, 0x7

    and-int/2addr v2, v3

    const/4 v4, 0x1

    if-eq v2, v4, :cond_8c

    const/4 v5, 0x2

    if-eq v2, v5, :cond_8c

    const/4 v5, 0x3

    if-eq v2, v5, :cond_8c

    const/4 v5, 0x4

    if-eq v2, v5, :cond_8c

    const/4 v5, 0x6

    if-eq v2, v5, :cond_5f

    if-ne v2, v3, :cond_47

    :goto_26
    and-int/lit16 v0, v1, 0x80

    if-nez v0, :cond_3f

    int-to-long v0, v4

    add-long v1, p2, v0

    const/4 v4, 0x0

    const/16 v5, 0x14

    move-object v0, p0

    move-object v3, v7

    move-object v6, p1

    .line 872
    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->readFully(J[BIILorg/eclipse/jgit/internal/storage/dfs/DfsReader;)V

    .line 873
    invoke-static {v7}, Lorg/eclipse/jgit/lib/ObjectId;->fromRaw([B)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->findDeltaBase(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/lib/ObjectId;)J

    move-result-wide p2

    goto :goto_2

    :cond_3f
    add-int/lit8 v0, v4, 0x1

    .line 870
    aget-byte v1, v7, v4

    and-int/lit16 v1, v1, 0xff

    move v4, v0

    goto :goto_26

    .line 878
    :cond_47
    new-instance p1, Ljava/io/IOException;

    .line 879
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->unknownObjectType:Ljava/lang/String;

    new-array p3, v4, [Ljava/lang/Object;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, p3, v0

    .line 878
    invoke-static {p2, p3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_5f
    :goto_5f
    and-int/lit16 v0, v1, 0x80

    if-nez v0, :cond_84

    add-int/lit8 v0, v4, 0x1

    .line 855
    aget-byte v1, v7, v4

    and-int/lit16 v1, v1, 0xff

    and-int/lit8 v2, v1, 0x7f

    int-to-long v4, v2

    :goto_6c
    and-int/lit16 v1, v1, 0x80

    if-nez v1, :cond_72

    sub-long/2addr p2, v4

    goto :goto_2

    :cond_72
    const-wide/16 v1, 0x1

    add-long/2addr v4, v1

    add-int/lit8 v1, v0, 0x1

    .line 859
    aget-byte v0, v7, v0

    and-int/lit16 v0, v0, 0xff

    shl-long/2addr v4, v3

    and-int/lit8 v2, v0, 0x7f

    int-to-long v8, v2

    add-long/2addr v4, v8

    move v10, v1

    move v1, v0

    move v0, v10

    goto :goto_6c

    :cond_84
    add-int/lit8 v0, v4, 0x1

    .line 853
    aget-byte v1, v7, v4

    and-int/lit16 v1, v1, 0xff

    move v4, v0

    goto :goto_5f

    :cond_8c
    return v2
.end method

.method public getPackDescription()Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;
    .registers 2

    .line 113
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->desc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    return-object v0
.end method

.method public getPackIndex(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)Lorg/eclipse/jgit/internal/storage/file/PackIndex;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 144
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->idx(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object p1

    return-object p1
.end method

.method getReverseIdx(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 231
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->reverseIndex:Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;

    if-eqz v0, :cond_7

    .line 232
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->reverseIndex:Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;

    return-object p1

    .line 235
    :cond_7
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->initLock:Ljava/lang/Object;

    monitor-enter v0

    .line 236
    :try_start_a
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->reverseIndex:Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;

    if-eqz v1, :cond_12

    .line 237
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->reverseIndex:Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;

    monitor-exit v0

    return-object p1

    .line 240
    :cond_12
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->idx(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object v6

    .line 241
    new-instance v7, Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey$ForReverseIndex;

    .line 242
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->desc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    sget-object v2, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getStreamKey(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    move-result-object v1

    .line 241
    invoke-direct {v7, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey$ForReverseIndex;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;)V

    .line 243
    new-instance v8, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-direct {v8, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 244
    iget-object v9, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->cache:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

    .line 247
    new-instance v10, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$$ExternalSyntheticLambda1;

    move-object v1, v10

    move-object v2, p0

    move-object v3, v8

    move-object v4, p1

    move-object v5, v7

    invoke-direct/range {v1 .. v6}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$$ExternalSyntheticLambda1;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;Ljava/util/concurrent/atomic/AtomicBoolean;Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;Lorg/eclipse/jgit/internal/storage/file/PackIndex;)V

    const-wide/16 v1, 0x0

    .line 244
    invoke-virtual {v9, v7, v1, v2, v10}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->getOrLoadRef(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;JLorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$RefLoader;)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;

    move-result-object v1

    .line 251
    invoke-virtual {v8}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-eqz v2, :cond_4a

    .line 252
    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    iget-wide v2, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->ridxCacheHit:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    iput-wide v2, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->ridxCacheHit:J

    .line 254
    :cond_4a
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;

    .line 255
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->reverseIndex:Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;

    if-nez v1, :cond_58

    if-eqz p1, :cond_58

    .line 256
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->reverseIndex:Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;

    .line 258
    :cond_58
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->reverseIndex:Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;

    monitor-exit v0

    return-object p1

    :catchall_5c
    move-exception p1

    .line 235
    monitor-exit v0
    :try_end_5e
    .catchall {:try_start_a .. :try_end_5e} :catchall_5c

    throw p1
.end method

.method public hasObject(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 275
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->idx(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object p1

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->findOffset(Lorg/eclipse/jgit/lib/AnyObjectId;)J

    move-result-wide p1

    const-wide/16 v0, 0x0

    cmp-long v0, v0, p1

    if-gez v0, :cond_16

    .line 276
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->isCorrupt(J)Z

    move-result p1

    if-nez p1, :cond_16

    const/4 p1, 0x1

    return p1

    :cond_16
    const/4 p1, 0x0

    return p1
.end method

.method isCorrupt(J)Z
    .registers 4

    .line 994
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->corruptObjects:Lorg/eclipse/jgit/util/LongList;

    if-nez v0, :cond_6

    const/4 p1, 0x0

    return p1

    .line 998
    :cond_6
    monitor-enter v0

    .line 999
    :try_start_7
    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/util/LongList;->contains(J)Z

    move-result p1

    monitor-exit v0

    return p1

    :catchall_d
    move-exception p1

    .line 998
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_7 .. :try_end_f} :catchall_d

    throw p1
.end method

.method final isGarbage()Z
    .registers 3

    .line 191
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->desc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getPackSource()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    move-result-object v0

    sget-object v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->UNREACHABLE_GARBAGE:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    if-ne v0, v1, :cond_c

    const/4 v0, 0x1

    return v0

    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method public isIndexLoaded()Z
    .registers 2

    .line 122
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->index:Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method synthetic lambda$0$org-eclipse-jgit-internal-storage-dfs-DfsPackFile(Ljava/util/concurrent/atomic/AtomicBoolean;Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 171
    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 172
    invoke-direct {p0, p2, p3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->loadPackIndex(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$1$org-eclipse-jgit-internal-storage-dfs-DfsPackFile(Ljava/util/concurrent/atomic/AtomicBoolean;Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;Lorg/eclipse/jgit/internal/storage/file/PackIndex;Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 216
    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 217
    invoke-direct {p0, p2, p3, p4, p5}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->loadBitmapIndex(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;Lorg/eclipse/jgit/internal/storage/file/PackIndex;Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$2$org-eclipse-jgit-internal-storage-dfs-DfsPackFile(Ljava/util/concurrent/atomic/AtomicBoolean;Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;Lorg/eclipse/jgit/internal/storage/file/PackIndex;)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 248
    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 249
    invoke-direct {p0, p2, p3, p4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->loadReverseIdx(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;Lorg/eclipse/jgit/internal/storage/file/PackIndex;)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;

    move-result-object p1

    return-object p1
.end method

.method load(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;J)Lorg/eclipse/jgit/lib/ObjectLoader;
    .registers 29
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v10, p0

    move-object/from16 v0, p1

    const/4 v11, 0x2

    const/4 v12, 0x0

    const/4 v13, 0x1

    .line 646
    :try_start_7
    iget-object v8, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->tempId:[B
    :try_end_9
    .catch Ljava/util/zip/DataFormatException; {:try_start_7 .. :try_end_9} :catch_199

    move-wide/from16 v22, p2

    const/4 v15, 0x0

    :goto_c
    const/4 v5, 0x0

    const/16 v6, 0x14

    move-object/from16 v1, p0

    move-wide/from16 v2, v22

    move-object v4, v8

    move-object/from16 v7, p1

    .line 653
    :try_start_16
    invoke-direct/range {v1 .. v7}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->readFully(J[BIILorg/eclipse/jgit/internal/storage/dfs/DfsReader;)V

    .line 654
    aget-byte v1, v8, v12

    and-int/lit16 v1, v1, 0xff

    shr-int/lit8 v2, v1, 0x4

    const/4 v3, 0x7

    and-int/2addr v2, v3

    and-int/lit8 v4, v1, 0xf

    int-to-long v4, v4

    const/4 v6, 0x4

    move v7, v6

    move v14, v13

    :goto_27
    and-int/lit16 v1, v1, 0x80

    if-nez v1, :cond_181

    if-eq v2, v13, :cond_ea

    if-eq v2, v11, :cond_ea

    const/4 v1, 0x3

    if-eq v2, v1, :cond_ea

    if-eq v2, v6, :cond_ea

    const/4 v1, 0x6

    const/16 v24, -0x1

    if-eq v2, v1, :cond_95

    if-ne v2, v3, :cond_7c

    int-to-long v1, v14

    add-long v2, v22, v1

    const/4 v6, 0x0

    const/16 v7, 0x14

    move-object/from16 v1, p0

    move-wide v11, v4

    move-object v4, v8

    move v5, v6

    move v6, v7

    move-object/from16 v7, p1

    .line 712
    invoke-direct/range {v1 .. v7}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->readFully(J[BIILorg/eclipse/jgit/internal/storage/dfs/DfsReader;)V

    .line 713
    invoke-static {v8}, Lorg/eclipse/jgit/lib/ObjectId;->fromRaw([B)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-direct {v10, v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->findDeltaBase(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/lib/ObjectId;)J

    move-result-wide v1

    .line 714
    new-instance v3, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$Delta;

    long-to-int v4, v11

    add-int/lit8 v19, v14, 0x14

    move-object v14, v3

    move-wide/from16 v16, v22

    move/from16 v18, v4

    move-wide/from16 v20, v1

    invoke-direct/range {v14 .. v21}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$Delta;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$Delta;JIIJ)V

    .line 715
    iget v4, v3, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$Delta;->deltaSize:I

    int-to-long v4, v4

    cmp-long v4, v11, v4

    if-eqz v4, :cond_6b

    goto :goto_bb

    .line 719
    :cond_6b
    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->getDeltaBaseCache()Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;

    move-result-object v4

    iget-object v5, v10, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->key:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    invoke-virtual {v4, v5, v1, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;->get(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J)Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;

    move-result-object v4

    if-eqz v4, :cond_d4

    .line 721
    iget v2, v4, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;->type:I

    .line 722
    iget-object v9, v4, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;->data:[B

    goto :goto_d1

    .line 731
    :cond_7c
    new-instance v0, Ljava/io/IOException;

    .line 732
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->unknownObjectType:Ljava/lang/String;

    new-array v3, v13, [Ljava/lang/Object;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v4, 0x0

    aput-object v2, v3, v4

    .line 731
    invoke-static {v1, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_95
    move-wide v11, v4

    add-int/lit8 v1, v14, 0x1

    .line 686
    aget-byte v2, v8, v14

    and-int/lit16 v2, v2, 0xff

    and-int/lit8 v4, v2, 0x7f

    int-to-long v4, v4

    :goto_9f
    move/from16 v19, v1

    and-int/lit16 v1, v2, 0x80

    if-nez v1, :cond_db

    sub-long v1, v22, v4

    .line 695
    new-instance v3, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$Delta;

    long-to-int v4, v11

    move-object v14, v3

    move-wide/from16 v16, v22

    move/from16 v18, v4

    move-wide/from16 v20, v1

    invoke-direct/range {v14 .. v21}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$Delta;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$Delta;JIIJ)V

    .line 696
    iget v4, v3, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$Delta;->deltaSize:I

    int-to-long v4, v4

    cmp-long v4, v11, v4

    if-eqz v4, :cond_c1

    :goto_bb
    move-object v15, v3

    move/from16 v2, v24

    const/4 v4, 0x0

    const/4 v9, 0x0

    goto :goto_f6

    .line 700
    :cond_c1
    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->getDeltaBaseCache()Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;

    move-result-object v4

    iget-object v5, v10, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->key:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    invoke-virtual {v4, v5, v1, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;->get(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J)Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;

    move-result-object v4

    if-eqz v4, :cond_d4

    .line 702
    iget v2, v4, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;->type:I

    .line 703
    iget-object v9, v4, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;->data:[B

    :goto_d1
    move-object v15, v3

    move v4, v13

    goto :goto_f6

    :cond_d4
    move-wide/from16 v22, v1

    move-object v15, v3

    const/4 v11, 0x2

    const/4 v12, 0x0

    goto/16 :goto_c

    :cond_db
    const-wide/16 v1, 0x1

    add-long/2addr v4, v1

    add-int/lit8 v1, v19, 0x1

    .line 690
    aget-byte v2, v8, v19

    and-int/lit16 v2, v2, 0xff

    shl-long/2addr v4, v3

    and-int/lit8 v6, v2, 0x7f

    int-to-long v6, v6

    add-long/2addr v4, v6

    goto :goto_9f

    :cond_ea
    move-wide v11, v4

    if-eqz v15, :cond_159

    int-to-long v3, v14

    add-long v3, v22, v3

    long-to-int v1, v11

    .line 671
    invoke-direct {v10, v3, v4, v1, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->decompress(JILorg/eclipse/jgit/internal/storage/dfs/DfsReader;)[B

    move-result-object v9

    const/4 v4, 0x0

    :goto_f6
    if-eqz v9, :cond_153

    move v1, v4

    :goto_f9
    if-eqz v1, :cond_fd

    const/4 v1, 0x0

    goto :goto_10e

    .line 747
    :cond_fd
    iget-object v3, v15, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$Delta;->next:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$Delta;

    if-nez v3, :cond_10e

    .line 748
    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->getDeltaBaseCache()Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;

    move-result-object v3

    iget-object v4, v10, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->key:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    iget-wide v5, v15, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$Delta;->basePos:J

    move v7, v2

    move-object v8, v9

    invoke-virtual/range {v3 .. v8}, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;->put(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;JI[B)V

    .line 751
    :cond_10e
    :goto_10e
    iget-wide v3, v15, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$Delta;->deltaPos:J
    :try_end_110
    .catch Ljava/util/zip/DataFormatException; {:try_start_16 .. :try_end_110} :catch_197

    .line 753
    :try_start_110
    iget v5, v15, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$Delta;->hdrLen:I

    int-to-long v5, v5

    add-long/2addr v5, v3

    iget v7, v15, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$Delta;->deltaSize:I

    invoke-direct {v10, v5, v6, v7, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->decompress(JILorg/eclipse/jgit/internal/storage/dfs/DfsReader;)[B

    move-result-object v5

    if-eqz v5, :cond_149

    .line 759
    invoke-static {v5}, Lorg/eclipse/jgit/internal/storage/pack/BinaryDelta;->getResultSize([B)J

    move-result-wide v6
    :try_end_120
    .catch Ljava/util/zip/DataFormatException; {:try_start_110 .. :try_end_120} :catch_14f

    const-wide/32 v11, 0x7fffffff

    cmp-long v8, v11, v6

    if-lez v8, :cond_143

    long-to-int v6, v6

    .line 766
    :try_start_128
    new-array v6, v6, [B
    :try_end_12a
    .catch Ljava/lang/OutOfMemoryError; {:try_start_128 .. :try_end_12a} :catch_13b
    .catch Ljava/util/zip/DataFormatException; {:try_start_128 .. :try_end_12a} :catch_14f

    .line 773
    :try_start_12a
    invoke-static {v9, v5, v6}, Lorg/eclipse/jgit/internal/storage/pack/BinaryDelta;->apply([B[B[B)[B

    .line 775
    iget-object v15, v15, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$Delta;->next:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$Delta;

    if-nez v15, :cond_137

    .line 778
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectLoader$SmallObject;

    invoke-direct {v0, v2, v6}, Lorg/eclipse/jgit/lib/ObjectLoader$SmallObject;-><init>(I[B)V

    return-object v0

    :cond_137
    move-wide/from16 v22, v3

    move-object v9, v6

    goto :goto_f9

    :catch_13b
    move-exception v0

    move-object v1, v0

    .line 770
    new-instance v0, Lorg/eclipse/jgit/errors/LargeObjectException$OutOfMemory;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/errors/LargeObjectException$OutOfMemory;-><init>(Ljava/lang/OutOfMemoryError;)V

    throw v0

    .line 761
    :cond_143
    new-instance v0, Lorg/eclipse/jgit/errors/LargeObjectException$ExceedsByteArrayLimit;

    invoke-direct {v0}, Lorg/eclipse/jgit/errors/LargeObjectException$ExceedsByteArrayLimit;-><init>()V

    throw v0

    .line 756
    :cond_149
    new-instance v0, Lorg/eclipse/jgit/errors/LargeObjectException;

    invoke-direct {v0}, Lorg/eclipse/jgit/errors/LargeObjectException;-><init>()V

    throw v0
    :try_end_14f
    .catch Ljava/util/zip/DataFormatException; {:try_start_12a .. :try_end_14f} :catch_14f

    :catch_14f
    move-exception v0

    move-wide/from16 v22, v3

    goto :goto_19c

    .line 740
    :cond_153
    :try_start_153
    new-instance v0, Lorg/eclipse/jgit/errors/LargeObjectException;

    invoke-direct {v0}, Lorg/eclipse/jgit/errors/LargeObjectException;-><init>()V

    throw v0

    .line 676
    :cond_159
    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->getStreamFileThreshold()I

    move-result v1

    int-to-long v3, v1

    cmp-long v1, v11, v3

    if-gez v1, :cond_172

    int-to-long v3, v14

    add-long v3, v22, v3

    long-to-int v1, v11

    .line 677
    invoke-direct {v10, v3, v4, v1, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->decompress(JILorg/eclipse/jgit/internal/storage/dfs/DfsReader;)[B

    move-result-object v1

    if-eqz v1, :cond_172

    .line 679
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectLoader$SmallObject;

    invoke-direct {v0, v2, v1}, Lorg/eclipse/jgit/lib/ObjectLoader$SmallObject;-><init>(I[B)V

    return-object v0

    .line 682
    :cond_172
    new-instance v15, Lorg/eclipse/jgit/internal/storage/dfs/LargePackedWholeObject;

    iget-object v9, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->db:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    move-object v1, v15

    move-wide v3, v11

    move-wide/from16 v5, v22

    move v7, v14

    move-object/from16 v8, p0

    invoke-direct/range {v1 .. v9}, Lorg/eclipse/jgit/internal/storage/dfs/LargePackedWholeObject;-><init>(IJJILorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;)V

    return-object v15

    :cond_181
    move-wide v11, v4

    add-int/lit8 v1, v14, 0x1

    .line 660
    aget-byte v4, v8, v14
    :try_end_186
    .catch Ljava/util/zip/DataFormatException; {:try_start_153 .. :try_end_186} :catch_197

    and-int/lit16 v4, v4, 0xff

    and-int/lit8 v5, v4, 0x7f

    int-to-long v9, v5

    shl-long/2addr v9, v7

    add-long/2addr v9, v11

    add-int/2addr v7, v3

    move v14, v1

    move v1, v4

    move-wide v4, v9

    const/4 v11, 0x2

    const/4 v12, 0x0

    move-object/from16 v10, p0

    goto/16 :goto_27

    :catch_197
    move-exception v0

    goto :goto_19c

    :catch_199
    move-exception v0

    move-wide/from16 v22, p2

    .line 781
    :goto_19c
    new-instance v1, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 783
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->objectAtHasBadZlibStream:Ljava/lang/String;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static/range {v22 .. v23}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    .line 784
    invoke-virtual/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->getFileName()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v13

    .line 782
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 781
    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method representation(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectRepresentation;JLorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;)V
    .registers 26
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p1

    move-wide/from16 v8, p2

    move-object/from16 v10, p5

    .line 943
    iput-wide v8, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectRepresentation;->offset:J

    move-object/from16 v11, p4

    .line 944
    iget-object v12, v11, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->tempId:[B

    const/4 v5, 0x0

    const/16 v6, 0x14

    move-object/from16 v1, p0

    move-wide/from16 v2, p2

    move-object v4, v12

    move-object/from16 v7, p4

    .line 945
    invoke-direct/range {v1 .. v7}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->readFully(J[BIILorg/eclipse/jgit/internal/storage/dfs/DfsReader;)V

    const/4 v13, 0x0

    .line 946
    aget-byte v1, v12, v13

    and-int/lit16 v1, v1, 0xff

    shr-int/lit8 v2, v1, 0x4

    const/4 v3, 0x7

    and-int/2addr v2, v3

    const/4 v4, 0x1

    move v5, v4

    :goto_24
    and-int/lit16 v1, v1, 0x80

    if-nez v1, :cond_b8

    move-object/from16 v14, p0

    .line 953
    iget-wide v6, v14, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->length:J

    const-wide/16 v15, 0x14

    sub-long/2addr v6, v15

    invoke-virtual {v10, v8, v9, v6, v7}, Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;->findNextOffset(JJ)J

    move-result-wide v6

    sub-long v17, v6, v8

    if-eq v2, v4, :cond_ad

    const/4 v1, 0x2

    if-eq v2, v1, :cond_ad

    const/4 v1, 0x3

    if-eq v2, v1, :cond_ad

    const/4 v1, 0x4

    if-eq v2, v1, :cond_ad

    const/4 v1, 0x6

    if-eq v2, v1, :cond_7c

    if-ne v2, v3, :cond_64

    int-to-long v6, v5

    add-long v2, v8, v6

    const/4 v5, 0x0

    const/16 v8, 0x14

    move-object/from16 v1, p0

    move-object v4, v12

    move-wide v9, v6

    move v6, v8

    move-object/from16 v7, p4

    .line 980
    invoke-direct/range {v1 .. v7}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->readFully(J[BIILorg/eclipse/jgit/internal/storage/dfs/DfsReader;)V

    .line 981
    iput v13, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectRepresentation;->format:I

    .line 982
    invoke-static {v12}, Lorg/eclipse/jgit/lib/ObjectId;->fromRaw([B)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    iput-object v1, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectRepresentation;->baseId:Lorg/eclipse/jgit/lib/ObjectId;

    sub-long v17, v17, v9

    sub-long v1, v17, v15

    .line 983
    iput-wide v1, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectRepresentation;->length:J

    return-void

    .line 988
    :cond_64
    new-instance v0, Ljava/io/IOException;

    .line 989
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->unknownObjectType:Ljava/lang/String;

    new-array v3, v4, [Ljava/lang/Object;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v3, v13

    .line 988
    invoke-static {v1, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_7c
    add-int/lit8 v1, v5, 0x1

    .line 965
    aget-byte v2, v12, v5

    and-int/lit16 v2, v2, 0xff

    and-int/lit8 v4, v2, 0x7f

    int-to-long v4, v4

    :goto_85
    and-int/lit16 v2, v2, 0x80

    if-nez v2, :cond_99

    .line 973
    iput v13, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectRepresentation;->format:I

    sub-long v2, v8, v4

    .line 974
    invoke-virtual {v10, v2, v3}, Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;->findObject(J)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    iput-object v2, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectRepresentation;->baseId:Lorg/eclipse/jgit/lib/ObjectId;

    int-to-long v1, v1

    sub-long v1, v17, v1

    .line 975
    iput-wide v1, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectRepresentation;->length:J

    return-void

    :cond_99
    const-wide/16 v6, 0x1

    add-long/2addr v4, v6

    add-int/lit8 v2, v1, 0x1

    .line 969
    aget-byte v1, v12, v1

    and-int/lit16 v1, v1, 0xff

    shl-long/2addr v4, v3

    and-int/lit8 v6, v1, 0x7f

    int-to-long v6, v6

    add-long/2addr v4, v6

    move/from16 v19, v2

    move v2, v1

    move/from16 v1, v19

    goto :goto_85

    .line 959
    :cond_ad
    iput v4, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectRepresentation;->format:I

    const/4 v1, 0x0

    .line 960
    iput-object v1, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectRepresentation;->baseId:Lorg/eclipse/jgit/lib/ObjectId;

    int-to-long v1, v5

    sub-long v1, v17, v1

    .line 961
    iput-wide v1, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectRepresentation;->length:J

    return-void

    :cond_b8
    move-object/from16 v14, p0

    add-int/lit8 v1, v5, 0x1

    .line 950
    aget-byte v5, v12, v5

    and-int/lit16 v5, v5, 0xff

    move/from16 v19, v5

    move v5, v1

    move/from16 v1, v19

    goto/16 :goto_24
.end method

.method resolve(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Ljava/util/Set;Lorg/eclipse/jgit/lib/AbbreviatedObjectId;I)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Lorg/eclipse/jgit/lib/AbbreviatedObjectId;",
            "I)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 303
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->idx(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object p1

    invoke-virtual {p1, p2, p3, p4}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->resolve(Ljava/util/Set;Lorg/eclipse/jgit/lib/AbbreviatedObjectId;I)V

    return-void
.end method

.method setPackIndex(Lorg/eclipse/jgit/internal/storage/file/PackIndex;)V
    .registers 7

    .line 126
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->getObjectCount()J

    move-result-wide v0

    const/16 v2, 0x1c

    int-to-long v2, v2

    mul-long/2addr v0, v2

    .line 129
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->cache:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->desc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    sget-object v4, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getStreamKey(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    move-result-object v3

    invoke-virtual {v2, v3, v0, v1, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->putRef(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;JLjava/lang/Object;)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;

    .line 130
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->index:Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.DfsPackFile.Delta (org.eclipse.jgit.internal.storage.dfs.DfsPackFile$Delta)
.class Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$Delta;
.super Ljava/lang/Object;
.source "DfsPackFile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Delta"
.end annotation


# instance fields
.field final basePos:J

.field final deltaPos:J

.field final deltaSize:I

.field final hdrLen:I

.field final next:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$Delta;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$Delta;JIIJ)V
    .registers 8

    .line 815
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 816
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$Delta;->next:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$Delta;

    .line 817
    iput-wide p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$Delta;->deltaPos:J

    .line 818
    iput p4, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$Delta;->deltaSize:I

    .line 819
    iput p5, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$Delta;->hdrLen:I

    .line 820
    iput-wide p6, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$Delta;->basePos:J

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.DfsPackFile$$ExternalSyntheticLambda0 (org.eclipse.jgit.internal.storage.dfs.DfsPackFile$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$ReadableChannelSupplier;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$$ExternalSyntheticLambda0;->f$0:Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;

    return-void
.end method


# virtual methods
.method public final get()Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;
    .registers 2

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$$ExternalSyntheticLambda0;->f$0:Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->lambda$3(Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;)Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.DfsPackFile$$ExternalSyntheticLambda1 (org.eclipse.jgit.internal.storage.dfs.DfsPackFile$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$RefLoader;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

.field public final synthetic f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final synthetic f$2:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

.field public final synthetic f$3:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

.field public final synthetic f$4:Lorg/eclipse/jgit/internal/storage/file/PackIndex;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;Ljava/util/concurrent/atomic/AtomicBoolean;Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;Lorg/eclipse/jgit/internal/storage/file/PackIndex;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$$ExternalSyntheticLambda1;->f$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$$ExternalSyntheticLambda1;->f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$$ExternalSyntheticLambda1;->f$2:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    iput-object p4, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$$ExternalSyntheticLambda1;->f$3:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    iput-object p5, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$$ExternalSyntheticLambda1;->f$4:Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    return-void
.end method


# virtual methods
.method public final load()Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;
    .registers 6

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$$ExternalSyntheticLambda1;->f$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$$ExternalSyntheticLambda1;->f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$$ExternalSyntheticLambda1;->f$2:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$$ExternalSyntheticLambda1;->f$3:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$$ExternalSyntheticLambda1;->f$4:Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    invoke-virtual {v0, v1, v2, v3, v4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->lambda$2$org-eclipse-jgit-internal-storage-dfs-DfsPackFile(Ljava/util/concurrent/atomic/AtomicBoolean;Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;Lorg/eclipse/jgit/internal/storage/file/PackIndex;)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.DfsPackFile$$ExternalSyntheticLambda2 (org.eclipse.jgit.internal.storage.dfs.DfsPackFile$$ExternalSyntheticLambda2)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$RefLoader;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

.field public final synthetic f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final synthetic f$2:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

.field public final synthetic f$3:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

.field public final synthetic f$4:Lorg/eclipse/jgit/internal/storage/file/PackIndex;

.field public final synthetic f$5:Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;Ljava/util/concurrent/atomic/AtomicBoolean;Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;Lorg/eclipse/jgit/internal/storage/file/PackIndex;Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$$ExternalSyntheticLambda2;->f$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$$ExternalSyntheticLambda2;->f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$$ExternalSyntheticLambda2;->f$2:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    iput-object p4, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$$ExternalSyntheticLambda2;->f$3:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    iput-object p5, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$$ExternalSyntheticLambda2;->f$4:Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    iput-object p6, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$$ExternalSyntheticLambda2;->f$5:Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;

    return-void
.end method


# virtual methods
.method public final load()Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;
    .registers 7

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$$ExternalSyntheticLambda2;->f$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$$ExternalSyntheticLambda2;->f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$$ExternalSyntheticLambda2;->f$2:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$$ExternalSyntheticLambda2;->f$3:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$$ExternalSyntheticLambda2;->f$4:Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$$ExternalSyntheticLambda2;->f$5:Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;

    invoke-virtual/range {v0 .. v5}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->lambda$1$org-eclipse-jgit-internal-storage-dfs-DfsPackFile(Ljava/util/concurrent/atomic/AtomicBoolean;Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;Lorg/eclipse/jgit/internal/storage/file/PackIndex;Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.DfsPackFile$$ExternalSyntheticLambda3 (org.eclipse.jgit.internal.storage.dfs.DfsPackFile$$ExternalSyntheticLambda3)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$RefLoader;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

.field public final synthetic f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final synthetic f$2:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

.field public final synthetic f$3:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;Ljava/util/concurrent/atomic/AtomicBoolean;Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$$ExternalSyntheticLambda3;->f$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$$ExternalSyntheticLambda3;->f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$$ExternalSyntheticLambda3;->f$2:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    iput-object p4, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$$ExternalSyntheticLambda3;->f$3:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    return-void
.end method


# virtual methods
.method public final load()Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;
    .registers 5

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$$ExternalSyntheticLambda3;->f$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$$ExternalSyntheticLambda3;->f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$$ExternalSyntheticLambda3;->f$2:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile$$ExternalSyntheticLambda3;->f$3:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    invoke-virtual {v0, v1, v2, v3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->lambda$0$org-eclipse-jgit-internal-storage-dfs-DfsPackFile(Ljava/util/concurrent/atomic/AtomicBoolean;Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$Ref;

    move-result-object v0

    return-object v0
.end method
