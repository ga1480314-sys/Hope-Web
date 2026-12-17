###### Class org.eclipse.jgit.internal.storage.dfs.BlockBasedFile (org.eclipse.jgit.internal.storage.dfs.BlockBasedFile)
.class abstract Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;
.super Ljava/lang/Object;
.source "BlockBasedFile.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile$LazyChannel;
    }
.end annotation


# instance fields
.field volatile blockSize:I

.field final cache:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

.field final desc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

.field final ext:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

.field volatile invalid:Z

.field protected volatile invalidatingCause:Ljava/lang/Exception;

.field final key:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

.field volatile length:J


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)V
    .registers 4

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;->cache:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

    .line 58
    invoke-virtual {p2, p3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getStreamKey(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;->key:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    .line 59
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;->desc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    .line 60
    iput-object p3, p0, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;->ext:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    return-void
.end method

.method static elapsedMicros(J)J
    .registers 4

    .line 175
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    sub-long/2addr v0, p0

    const-wide/16 p0, 0x3e8

    div-long/2addr v0, p0

    return-wide v0
.end method

.method static read(Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;Ljava/nio/ByteBuffer;)I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 169
    :cond_0
    invoke-interface {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;->read(Ljava/nio/ByteBuffer;)I

    move-result v0

    if-lez v0, :cond_c

    .line 170
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v0

    if-nez v0, :cond_0

    .line 171
    :cond_c
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result p0

    return p0
.end method


# virtual methods
.method alignToBlock(J)J
    .registers 5

    .line 80
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;->blockSize:I

    if-nez v0, :cond_a

    .line 82
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;->cache:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->getBlockSize()I

    move-result v0

    :cond_a
    int-to-long v0, v0

    .line 83
    div-long/2addr p1, v0

    mul-long/2addr p1, v0

    return-wide p1
.end method

.method blockSize(Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;)I
    .registers 3

    .line 89
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;->blockSize:I

    if-nez v0, :cond_25

    .line 91
    invoke-interface {p1}, Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;->blockSize()I

    move-result p1

    if-gtz p1, :cond_11

    .line 93
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;->cache:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->getBlockSize()I

    move-result p1

    goto :goto_22

    .line 94
    :cond_11
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;->cache:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->getBlockSize()I

    move-result v0

    if-ge p1, v0, :cond_22

    .line 95
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;->cache:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->getBlockSize()I

    move-result v0

    div-int/2addr v0, p1

    mul-int/2addr v0, p1

    goto :goto_23

    :cond_22
    :goto_22
    move v0, p1

    .line 96
    :goto_23
    iput v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;->blockSize:I

    :cond_25
    return v0
.end method

.method getFileName()Ljava/lang/String;
    .registers 3

    .line 64
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;->desc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;->ext:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getFileName(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method getOrLoadBlock(JLorg/eclipse/jgit/internal/storage/dfs/DfsReader;)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 102
    :try_start_1
    new-instance v7, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile$LazyChannel;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;->desc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;->ext:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-direct {v7, p3, v1, v2}, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile$LazyChannel;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)V
    :try_end_a
    .catchall {:try_start_1 .. :try_end_a} :catchall_1e

    .line 103
    :try_start_a
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;->cache:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

    move-object v2, p0

    move-wide v3, p1

    move-object v5, p3

    move-object v6, v7

    invoke-virtual/range {v1 .. v6}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->getOrLoad(Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;JLorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$ReadableChannelSupplier;)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;

    move-result-object p1
    :try_end_14
    .catchall {:try_start_a .. :try_end_14} :catchall_18

    .line 104
    :try_start_14
    invoke-virtual {v7}, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile$LazyChannel;->close()V

    return-object p1

    :catchall_18
    move-exception p1

    move-object v0, p1

    invoke-virtual {v7}, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile$LazyChannel;->close()V

    throw v0
    :try_end_1e
    .catchall {:try_start_14 .. :try_end_1e} :catchall_1e

    :catchall_1e
    move-exception p1

    if-eqz v0, :cond_27

    if-eq v0, p1, :cond_26

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_26
    move-object p1, v0

    :cond_27
    throw p1
.end method

.method invalid()Z
    .registers 2

    .line 68
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;->invalid:Z

    return v0
.end method

.method readOneBlock(JLorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;
    .registers 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p3

    move-object/from16 v0, p4

    .line 109
    iget-boolean v3, v1, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;->invalid:Z

    if-nez v3, :cond_f5

    .line 113
    iget-object v3, v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    iget-wide v4, v3, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->readBlock:J

    const-wide/16 v6, 0x1

    add-long/2addr v4, v6

    iput-wide v4, v3, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->readBlock:J

    .line 114
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    .line 116
    :try_start_17
    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;->blockSize(Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;)I

    move-result v5

    int-to-long v6, v5

    .line 117
    div-long v8, p1, v6

    mul-long/2addr v8, v6

    .line 123
    iget-wide v10, v1, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;->length:J

    const-wide/16 v12, 0x0

    cmp-long v14, v10, v12

    if-gez v14, :cond_31

    .line 125
    invoke-interface/range {p4 .. p4}, Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;->size()J

    move-result-wide v10

    cmp-long v14, v12, v10

    if-gtz v14, :cond_31

    .line 127
    iput-wide v10, v1, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;->length:J

    :cond_31
    cmp-long v14, v12, v10

    if-gtz v14, :cond_3d

    add-long/2addr v6, v8

    cmp-long v6, v10, v6

    if-gez v6, :cond_3d

    sub-long v5, v10, v8

    long-to-int v5, v5

    :cond_3d
    const/4 v13, 0x0

    if-lez v5, :cond_b1

    .line 137
    new-array v6, v5, [B

    .line 138
    invoke-interface {v0, v8, v9}, Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;->position(J)V

    .line 139
    invoke-static {v6, v13, v5}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object v7

    invoke-static {v0, v7}, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;->read(Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;Ljava/nio/ByteBuffer;)I

    move-result v7

    .line 140
    iget-object v15, v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    iget-wide v12, v15, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->readBlockBytes:J
    :try_end_51
    .catchall {:try_start_17 .. :try_end_51} :catchall_e6

    move-wide/from16 v16, v3

    int-to-long v3, v7

    add-long/2addr v12, v3

    :try_start_55
    iput-wide v12, v15, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->readBlockBytes:J

    if-eq v7, v5, :cond_92

    if-lez v14, :cond_63

    .line 151
    new-array v0, v7, [B

    const/4 v3, 0x0

    .line 152
    invoke-static {v6, v3, v0, v3, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object v6, v0

    goto :goto_9e

    .line 143
    :cond_63
    new-instance v0, Ljava/io/EOFException;

    .line 144
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/dfs/DfsText;->get()Lorg/eclipse/jgit/internal/storage/dfs/DfsText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/storage/dfs/DfsText;->shortReadOfBlock:Ljava/lang/String;

    const/4 v4, 0x4

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    const/4 v8, 0x0

    aput-object v6, v4, v8

    .line 145
    invoke-virtual/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;->getFileName()Ljava/lang/String;

    move-result-object v6

    const/4 v8, 0x1

    aput-object v6, v4, v8

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x2

    aput-object v5, v4, v6

    .line 146
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x3

    aput-object v5, v4, v6

    .line 143
    invoke-static {v3, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_92
    const-wide/16 v3, 0x0

    cmp-long v3, v10, v3

    if-gez v3, :cond_9e

    .line 157
    invoke-interface/range {p4 .. p4}, Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;->size()J

    move-result-wide v3

    iput-wide v3, v1, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;->length:J

    .line 160
    :cond_9e
    :goto_9e
    new-instance v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;

    iget-object v3, v1, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;->key:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    invoke-direct {v0, v3, v8, v9, v6}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J[B)V
    :try_end_a5
    .catchall {:try_start_55 .. :try_end_a5} :catchall_e4

    .line 162
    iget-object v2, v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    iget-wide v3, v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->readBlockMicros:J

    invoke-static/range {v16 .. v17}, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;->elapsedMicros(J)J

    move-result-wide v5

    add-long/2addr v3, v5

    iput-wide v3, v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->readBlockMicros:J

    return-object v0

    :cond_b1
    move-wide/from16 v16, v3

    .line 133
    :try_start_b3
    new-instance v0, Ljava/io/EOFException;

    .line 134
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/dfs/DfsText;->get()Lorg/eclipse/jgit/internal/storage/dfs/DfsText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/storage/dfs/DfsText;->shortReadOfBlock:Ljava/lang/String;

    const/4 v4, 0x4

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v4, v6

    .line 135
    invoke-virtual/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;->getFileName()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x1

    aput-object v5, v4, v6

    const-wide/16 v5, 0x0

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    const/4 v8, 0x2

    aput-object v7, v4, v8

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    const/4 v6, 0x3

    aput-object v5, v4, v6

    .line 133
    invoke-static {v3, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_e4
    .catchall {:try_start_b3 .. :try_end_e4} :catchall_e4

    :catchall_e4
    move-exception v0

    goto :goto_e9

    :catchall_e6
    move-exception v0

    move-wide/from16 v16, v3

    .line 162
    :goto_e9
    iget-object v2, v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    iget-wide v3, v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->readBlockMicros:J

    invoke-static/range {v16 .. v17}, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;->elapsedMicros(J)J

    move-result-wide v5

    add-long/2addr v3, v5

    iput-wide v3, v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->readBlockMicros:J

    .line 163
    throw v0

    .line 110
    :cond_f5
    new-instance v0, Lorg/eclipse/jgit/errors/PackInvalidException;

    invoke-virtual/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;->getFileName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, v1, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;->invalidatingCause:Ljava/lang/Exception;

    invoke-direct {v0, v2, v3}, Lorg/eclipse/jgit/errors/PackInvalidException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method setBlockSize(I)V
    .registers 2

    .line 76
    iput p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;->blockSize:I

    return-void
.end method

.method setInvalid()V
    .registers 2

    const/4 v0, 0x1

    .line 72
    iput-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;->invalid:Z

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.BlockBasedFile.LazyChannel (org.eclipse.jgit.internal.storage.dfs.BlockBasedFile$LazyChannel)
.class Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile$LazyChannel;
.super Ljava/lang/Object;
.source "BlockBasedFile.java"

# interfaces
.implements Ljava/lang/AutoCloseable;
.implements Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache$ReadableChannelSupplier;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "LazyChannel"
.end annotation


# instance fields
.field private final ctx:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

.field private final desc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

.field private final ext:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

.field private rc:Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)V
    .registers 4

    .line 189
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 190
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile$LazyChannel;->ctx:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    .line 191
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile$LazyChannel;->desc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    .line 192
    iput-object p3, p0, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile$LazyChannel;->ext:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    return-void
.end method


# virtual methods
.method public close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 205
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile$LazyChannel;->rc:Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;

    if-eqz v0, :cond_7

    .line 206
    invoke-interface {v0}, Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;->close()V

    :cond_7
    return-void
.end method

.method public get()Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 197
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile$LazyChannel;->rc:Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;

    if-nez v0, :cond_12

    .line 198
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile$LazyChannel;->ctx:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->db:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile$LazyChannel;->desc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile$LazyChannel;->ext:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->openFile(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile$LazyChannel;->rc:Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;

    .line 200
    :cond_12
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile$LazyChannel;->rc:Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;

    return-object v0
.end method
