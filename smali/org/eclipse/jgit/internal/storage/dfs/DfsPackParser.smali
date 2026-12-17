###### Class org.eclipse.jgit.internal.storage.dfs.DfsPackParser (org.eclipse.jgit.internal.storage.dfs.DfsPackParser)
.class public Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;
.super Lorg/eclipse/jgit/transport/PackParser;
.source "DfsPackParser.java"


# instance fields
.field private blockCache:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

.field private blockSize:I

.field private final crc:Ljava/util/zip/CRC32;

.field private currBuf:[B

.field private currEnd:I

.field private currPos:J

.field private def:Ljava/util/zip/Deflater;

.field private isEmptyPack:Z

.field private final objdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

.field private final objins:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;

.field private out:Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;

.field private final packDigest:Ljava/security/MessageDigest;

.field private packDsc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

.field private packEnd:J

.field private packHash:[B

.field private packIndex:Lorg/eclipse/jgit/internal/storage/file/PackIndex;

.field private packKey:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

.field private readBlock:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;

.field private readPos:J


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;Ljava/io/InputStream;)V
    .registers 4

    .line 97
    invoke-direct {p0, p1, p3}, Lorg/eclipse/jgit/transport/PackParser;-><init>(Lorg/eclipse/jgit/lib/ObjectDatabase;Ljava/io/InputStream;)V

    .line 98
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->objdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    .line 99
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->objins:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;

    .line 100
    new-instance p1, Ljava/util/zip/CRC32;

    invoke-direct {p1}, Ljava/util/zip/CRC32;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->crc:Ljava/util/zip/CRC32;

    .line 101
    invoke-static {}, Lorg/eclipse/jgit/lib/Constants;->newMessageDigest()Ljava/security/MessageDigest;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->packDigest:Ljava/security/MessageDigest;

    return-void
.end method

.method private buffer([BII)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :goto_0
    if-gtz p3, :cond_3

    return-void

    .line 263
    :cond_3
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->currBuf:[B

    array-length v0, v0

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->currEnd:I

    sub-int/2addr v0, v1

    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    if-nez v0, :cond_27

    .line 265
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->flushBlock()Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;

    move-result-object v0

    .line 266
    iget v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->blockSize:I

    new-array v1, v1, [B

    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->currBuf:[B

    const/4 v1, 0x0

    .line 267
    iput v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->currEnd:I

    .line 268
    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->currPos:J

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->size()I

    move-result v0

    int-to-long v3, v0

    add-long/2addr v1, v3

    iput-wide v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->currPos:J

    goto :goto_0

    .line 272
    :cond_27
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->currBuf:[B

    iget v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->currEnd:I

    invoke-static {p1, p2, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr p2, v0

    sub-int/2addr p3, v0

    .line 275
    iget v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->currEnd:I

    add-int/2addr v1, v0

    iput v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->currEnd:I

    .line 276
    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->packEnd:J

    int-to-long v3, v0

    add-long/2addr v1, v3

    iput-wide v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->packEnd:J

    goto :goto_0
.end method

.method private flushBlock()Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 281
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->isEmptyPack:Z

    if-nez v0, :cond_2d

    .line 284
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->out:Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->currBuf:[B

    iget v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->currEnd:I

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;->write([BII)V

    .line 287
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->currEnd:I

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->currBuf:[B

    array-length v2, v1

    if-ne v0, v2, :cond_16

    goto :goto_1c

    .line 290
    :cond_16
    new-array v2, v0, [B

    .line 291
    invoke-static {v1, v3, v2, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object v1, v2

    .line 294
    :goto_1c
    new-instance v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->packKey:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    iget-wide v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->currPos:J

    invoke-direct {v0, v2, v3, v4, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J[B)V

    .line 295
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->readBlock:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;

    .line 296
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->blockCache:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->put(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;)V

    return-object v0

    .line 282
    :cond_2d
    new-instance v0, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/storage/dfs/DfsText;->get()Lorg/eclipse/jgit/internal/storage/dfs/DfsText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsText;->willNotStoreEmptyPack:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private read(J[BII)I
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p5, :cond_4

    return v0

    :cond_4
    :goto_4
    if-gtz p5, :cond_7

    goto :goto_13

    .line 369
    :cond_7
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->out:Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;

    invoke-static {p3, p4, p5}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v1, p1, p2, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;->read(JLjava/nio/ByteBuffer;)I

    move-result v1

    if-gtz v1, :cond_18

    :goto_13
    if-eqz v0, :cond_16

    goto :goto_17

    :cond_16
    const/4 v0, -0x1

    :goto_17
    return v0

    :cond_18
    int-to-long v2, v1

    add-long/2addr p1, v2

    add-int/2addr p4, v1

    sub-int/2addr p5, v1

    add-int/2addr v0, v1

    goto :goto_4
.end method

.method private toBlockStart(J)J
    .registers 6

    .line 381
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->blockSize:I

    int-to-long v1, v0

    div-long/2addr p1, v1

    int-to-long v0, v0

    mul-long/2addr p1, v0

    return-wide p1
.end method

.method private writePackIndex()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 442
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->getSortedObjectList(Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    .line 443
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->objins:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->packDsc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->packHash:[B

    invoke-virtual {v1, v2, v3, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->writePackIndex(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;[BLjava/util/List;)Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->packIndex:Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    return-void
.end method


# virtual methods
.method protected checkCRC(I)Z
    .registers 4

    .line 387
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->crc:Ljava/util/zip/CRC32;

    invoke-virtual {v0}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v0

    long-to-int v0, v0

    if-ne p1, v0, :cond_b

    const/4 p1, 0x1

    return p1

    :cond_b
    const/4 p1, 0x0

    return p1
.end method

.method public getPackDescription()Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;
    .registers 2

    .line 172
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->packDsc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    return-object v0
.end method

.method protected onAppendBase(I[BLorg/eclipse/jgit/transport/PackedObjectInfo;)Z
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 394
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->packEnd:J

    invoke-virtual {p3, v0, v1}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->setOffset(J)V

    .line 396
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->buffer()[B

    move-result-object v0

    .line 397
    array-length v1, p2

    shl-int/lit8 p1, p1, 0x4

    and-int/lit8 v2, v1, 0xf

    or-int/2addr p1, v2

    int-to-byte p1, p1

    const/4 v2, 0x0

    .line 399
    aput-byte p1, v0, v2

    ushr-int/lit8 p1, v1, 0x4

    const/4 v1, 0x1

    move v3, v1

    :goto_17
    if-gtz p1, :cond_6c

    .line 407
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->packDigest:Ljava/security/MessageDigest;

    invoke-virtual {p1, v0, v2, v3}, Ljava/security/MessageDigest;->update([BII)V

    .line 408
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->crc:Ljava/util/zip/CRC32;

    invoke-virtual {p1}, Ljava/util/zip/CRC32;->reset()V

    .line 409
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->crc:Ljava/util/zip/CRC32;

    invoke-virtual {p1, v0, v2, v3}, Ljava/util/zip/CRC32;->update([BII)V

    .line 410
    invoke-direct {p0, v0, v2, v3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->buffer([BII)V

    .line 412
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->def:Ljava/util/zip/Deflater;

    if-nez p1, :cond_38

    .line 413
    new-instance p1, Ljava/util/zip/Deflater;

    const/4 v3, -0x1

    invoke-direct {p1, v3, v2}, Ljava/util/zip/Deflater;-><init>(IZ)V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->def:Ljava/util/zip/Deflater;

    goto :goto_3b

    .line 415
    :cond_38
    invoke-virtual {p1}, Ljava/util/zip/Deflater;->reset()V

    .line 416
    :goto_3b
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->def:Ljava/util/zip/Deflater;

    invoke-virtual {p1, p2}, Ljava/util/zip/Deflater;->setInput([B)V

    .line 417
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->def:Ljava/util/zip/Deflater;

    invoke-virtual {p1}, Ljava/util/zip/Deflater;->finish()V

    .line 419
    :goto_45
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->def:Ljava/util/zip/Deflater;

    invoke-virtual {p1}, Ljava/util/zip/Deflater;->finished()Z

    move-result p1

    if-eqz p1, :cond_58

    .line 426
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->crc:Ljava/util/zip/CRC32;

    invoke-virtual {p1}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide p1

    long-to-int p1, p1

    invoke-virtual {p3, p1}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->setCRC(I)V

    return v1

    .line 420
    :cond_58
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->def:Ljava/util/zip/Deflater;

    invoke-virtual {p1, v0}, Ljava/util/zip/Deflater;->deflate([B)I

    move-result p1

    .line 421
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->packDigest:Ljava/security/MessageDigest;

    invoke-virtual {p2, v0, v2, p1}, Ljava/security/MessageDigest;->update([BII)V

    .line 422
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->crc:Ljava/util/zip/CRC32;

    invoke-virtual {p2, v0, v2, p1}, Ljava/util/zip/CRC32;->update([BII)V

    .line 423
    invoke-direct {p0, v0, v2, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->buffer([BII)V

    goto :goto_45

    :cond_6c
    add-int/lit8 v4, v3, -0x1

    .line 402
    aget-byte v5, v0, v4

    or-int/lit8 v5, v5, -0x80

    int-to-byte v5, v5

    aput-byte v5, v0, v4

    add-int/lit8 v4, v3, 0x1

    and-int/lit8 v5, p1, 0x7f

    int-to-byte v5, v5

    .line 403
    aput-byte v5, v0, v3

    ushr-int/lit8 p1, p1, 0x7

    move v3, v4

    goto :goto_17
.end method

.method protected onBeginOfsDelta(JJJ)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 214
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->crc:Ljava/util/zip/CRC32;

    invoke-virtual {p1}, Ljava/util/zip/CRC32;->reset()V

    return-void
.end method

.method protected onBeginRefDelta(JLorg/eclipse/jgit/lib/AnyObjectId;J)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 221
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->crc:Ljava/util/zip/CRC32;

    invoke-virtual {p1}, Ljava/util/zip/CRC32;->reset()V

    return-void
.end method

.method protected onBeginWholeObject(JIJ)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 201
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->crc:Ljava/util/zip/CRC32;

    invoke-virtual {p1}, Ljava/util/zip/CRC32;->reset()V

    return-void
.end method

.method protected onEndDelta()Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 227
    new-instance v0, Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;-><init>()V

    .line 228
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->crc:Ljava/util/zip/CRC32;

    invoke-virtual {v1}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v1

    long-to-int v1, v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;->setCRC(I)V

    return-object v0
.end method

.method protected onEndThinPack()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 438
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->packDigest:Ljava/security/MessageDigest;

    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->packHash:[B

    return-void
.end method

.method protected onEndWholeObject(Lorg/eclipse/jgit/transport/PackedObjectInfo;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 207
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->crc:Ljava/util/zip/CRC32;

    invoke-virtual {v0}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v0

    long-to-int v0, v0

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->setCRC(I)V

    return-void
.end method

.method protected onInflatedObjectData(Lorg/eclipse/jgit/transport/PackedObjectInfo;I[B)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method protected onObjectData(Lorg/eclipse/jgit/transport/PackParser$Source;[BII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 250
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->crc:Ljava/util/zip/CRC32;

    invoke-virtual {p1, p2, p3, p4}, Ljava/util/zip/CRC32;->update([BII)V

    return-void
.end method

.method protected onObjectHeader(Lorg/eclipse/jgit/transport/PackParser$Source;[BII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 243
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->crc:Ljava/util/zip/CRC32;

    invoke-virtual {p1, p2, p3, p4}, Ljava/util/zip/CRC32;->update([BII)V

    return-void
.end method

.method protected onPackFooter([B)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 307
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->packHash:[B

    return-void
.end method

.method protected onPackHeader(J)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    cmp-long p1, p1, v0

    if-nez p1, :cond_10

    const/4 p1, 0x1

    .line 179
    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->isEmptyPack:Z

    const/16 p1, 0x100

    new-array p1, p1, [B

    .line 180
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->currBuf:[B

    return-void

    .line 184
    :cond_10
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->objdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    sget-object p2, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->RECEIVE:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->newPack(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->packDsc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    .line 185
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->objdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    sget-object v0, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {p2, p1, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->writeFile(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->out:Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;

    .line 186
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->packDsc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    sget-object p2, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getStreamKey(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->packKey:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    .line 188
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->out:Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;->blockSize()I

    move-result p1

    if-gtz p1, :cond_3d

    .line 190
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->blockCache:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->getBlockSize()I

    move-result p1

    goto :goto_4d

    .line 191
    :cond_3d
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->blockCache:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->getBlockSize()I

    move-result p2

    if-ge p1, p2, :cond_4d

    .line 192
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->blockCache:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->getBlockSize()I

    move-result p2

    div-int/2addr p2, p1

    mul-int/2addr p1, p2

    .line 193
    :cond_4d
    :goto_4d
    iput p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->blockSize:I

    .line 194
    new-array p1, p1, [B

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->currBuf:[B

    return-void
.end method

.method protected onStoreStream([BII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 257
    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->buffer([BII)V

    .line 258
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->packDigest:Ljava/security/MessageDigest;

    invoke-virtual {v0, p1, p2, p3}, Ljava/security/MessageDigest;->update([BII)V

    return-void
.end method

.method public parse(Lorg/eclipse/jgit/lib/ProgressMonitor;Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/internal/storage/file/PackLock;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 110
    :try_start_2
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->getInstance()Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

    move-result-object v2

    iput-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->blockCache:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

    .line 111
    invoke-super {p0, p1, p2}, Lorg/eclipse/jgit/transport/PackParser;->parse(Lorg/eclipse/jgit/lib/ProgressMonitor;Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/internal/storage/file/PackLock;

    .line 112
    iget-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->isEmptyPack:Z
    :try_end_d
    .catchall {:try_start_2 .. :try_end_d} :catchall_b2

    if-eqz p1, :cond_3c

    .line 138
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->blockCache:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

    .line 139
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->currBuf:[B

    .line 140
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->readBlock:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;

    .line 142
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->def:Ljava/util/zip/Deflater;

    if-eqz p1, :cond_1e

    .line 143
    invoke-virtual {p1}, Ljava/util/zip/Deflater;->end()V

    .line 144
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->def:Ljava/util/zip/Deflater;

    .line 147
    :cond_1e
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->out:Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;

    if-eqz p1, :cond_27

    .line 149
    :try_start_22
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;->close()V
    :try_end_25
    .catch Ljava/io/IOException; {:try_start_22 .. :try_end_25} :catch_25

    .line 153
    :catch_25
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->out:Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;

    .line 156
    :cond_27
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->packDsc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    if-eqz p1, :cond_3b

    .line 158
    :try_start_2b
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->objdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->rollbackPack(Ljava/util/Collection;)V
    :try_end_34
    .catchall {:try_start_2b .. :try_end_34} :catchall_37

    .line 160
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->packDsc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    goto :goto_3b

    :catchall_37
    move-exception p1

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->packDsc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    .line 161
    throw p1

    :cond_3b
    :goto_3b
    return-object v0

    .line 114
    :cond_3c
    :try_start_3c
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->packHash:[B

    array-length p2, p1

    const/4 v2, 0x0

    invoke-direct {p0, p1, v2, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->buffer([BII)V

    .line 115
    iget p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->currEnd:I

    if-eqz p1, :cond_4a

    .line 116
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->flushBlock()Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;

    .line 117
    :cond_4a
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->out:Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;->close()V

    .line 118
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->out:Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;

    .line 119
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->currBuf:[B

    .line 120
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->readBlock:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;

    .line 121
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->packDsc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    sget-object p2, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->addFileExt(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)V

    .line 122
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->packDsc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    sget-object p2, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    iget-wide v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->packEnd:J

    invoke-virtual {p1, p2, v3, v4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->setFileSize(Lorg/eclipse/jgit/internal/storage/pack/PackExt;J)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    .line 123
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->packDsc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    sget-object p2, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    iget v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->blockSize:I

    invoke-virtual {p1, p2, v3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->setBlockSize(Lorg/eclipse/jgit/internal/storage/pack/PackExt;I)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    .line 125
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->writePackIndex()V

    .line 126
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->objdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->packDsc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    invoke-static {p2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    invoke-virtual {p1, p2, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->commitPack(Ljava/util/Collection;Ljava/util/Collection;)V
    :try_end_7c
    .catchall {:try_start_3c .. :try_end_7c} :catchall_b2

    .line 129
    :try_start_7c
    new-instance p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->blockCache:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->packDsc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    invoke-direct {p1, p2, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;)V

    .line 130
    iget p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->blockSize:I

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->setBlockSize(I)V

    .line 131
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->packIndex:Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    if-eqz p2, :cond_91

    .line 132
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->setPackIndex(Lorg/eclipse/jgit/internal/storage/file/PackIndex;)V

    .line 134
    :cond_91
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->objdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->addPack(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;)V
    :try_end_96
    .catchall {:try_start_7c .. :try_end_96} :catchall_af

    .line 138
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->blockCache:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

    .line 139
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->currBuf:[B

    .line 140
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->readBlock:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;

    .line 142
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->def:Ljava/util/zip/Deflater;

    if-eqz p1, :cond_a5

    .line 143
    invoke-virtual {p1}, Ljava/util/zip/Deflater;->end()V

    .line 144
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->def:Ljava/util/zip/Deflater;

    .line 147
    :cond_a5
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->out:Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;

    if-eqz p1, :cond_ae

    .line 149
    :try_start_a9
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;->close()V
    :try_end_ac
    .catch Ljava/io/IOException; {:try_start_a9 .. :try_end_ac} :catch_ac

    .line 153
    :catch_ac
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->out:Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;

    :cond_ae
    return-object v0

    :catchall_af
    move-exception p1

    move v1, v2

    goto :goto_b3

    :catchall_b2
    move-exception p1

    .line 138
    :goto_b3
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->blockCache:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

    .line 139
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->currBuf:[B

    .line 140
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->readBlock:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;

    .line 142
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->def:Ljava/util/zip/Deflater;

    if-eqz p2, :cond_c2

    .line 143
    invoke-virtual {p2}, Ljava/util/zip/Deflater;->end()V

    .line 144
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->def:Ljava/util/zip/Deflater;

    .line 147
    :cond_c2
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->out:Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;

    if-eqz p2, :cond_cb

    .line 149
    :try_start_c6
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;->close()V
    :try_end_c9
    .catch Ljava/io/IOException; {:try_start_c6 .. :try_end_c9} :catch_c9

    .line 153
    :catch_c9
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->out:Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;

    :cond_cb
    if-eqz v1, :cond_e1

    .line 156
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->packDsc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    if-eqz p2, :cond_e1

    .line 158
    :try_start_d1
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->objdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    invoke-static {p2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    invoke-virtual {v1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->rollbackPack(Ljava/util/Collection;)V
    :try_end_da
    .catchall {:try_start_d1 .. :try_end_da} :catchall_dd

    .line 160
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->packDsc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    goto :goto_e1

    :catchall_dd
    move-exception p1

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->packDsc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    .line 161
    throw p1

    .line 163
    :cond_e1
    :goto_e1
    throw p1
.end method

.method protected readDatabase([BII)I
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p3, :cond_4

    const/4 p1, 0x0

    return p1

    .line 334
    :cond_4
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->currPos:J

    iget-wide v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->readPos:J

    cmp-long v4, v0, v2

    if-gtz v4, :cond_29

    sub-long/2addr v2, v0

    long-to-int v0, v2

    .line 337
    iget v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->currEnd:I

    sub-int/2addr v1, v0

    invoke-static {p3, v1}, Ljava/lang/Math;->min(II)I

    move-result p3

    if-eqz p3, :cond_23

    .line 340
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->currBuf:[B

    invoke-static {v1, v0, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 341
    iget-wide p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->readPos:J

    int-to-long v0, p3

    add-long/2addr p1, v0

    iput-wide p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->readPos:J

    return p3

    .line 339
    :cond_23
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1

    .line 345
    :cond_29
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->readBlock:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;

    if-eqz v0, :cond_35

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->packKey:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    invoke-virtual {v0, v1, v2, v3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->contains(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J)Z

    move-result v0

    if-nez v0, :cond_76

    .line 346
    :cond_35
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->readPos:J

    invoke-direct {p0, v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->toBlockStart(J)J

    move-result-wide v0

    .line 347
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->blockCache:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->packKey:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    invoke-virtual {v2, v3, v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->get(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;

    iput-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->readBlock:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;

    if-nez v2, :cond_76

    .line 349
    iget v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->blockSize:I

    int-to-long v2, v2

    iget-wide v4, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->packEnd:J

    sub-long/2addr v4, v0

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v8, v2

    .line 350
    new-array v9, v8, [B

    const/4 v6, 0x0

    move-object v2, p0

    move-wide v3, v0

    move-object v5, v9

    move v7, v8

    .line 351
    invoke-direct/range {v2 .. v7}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->read(J[BII)I

    move-result v2

    if-ne v2, v8, :cond_70

    .line 353
    new-instance v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->packKey:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    invoke-direct {v2, v3, v0, v1, v9}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J[B)V

    iput-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->readBlock:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;

    .line 354
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->blockCache:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->put(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;)V

    goto :goto_76

    .line 352
    :cond_70
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1

    .line 358
    :cond_76
    :goto_76
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->readBlock:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;

    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->readPos:J

    move-object v3, p1

    move v4, p2

    move v5, p3

    invoke-virtual/range {v0 .. v5}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->copy(J[BII)I

    move-result p1

    .line 359
    iget-wide p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->readPos:J

    int-to-long v0, p1

    add-long/2addr p2, v0

    iput-wide p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->readPos:J

    return p1
.end method

.method protected seekDatabase(Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;)Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 323
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;->getOffset()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->readPos:J

    .line 324
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->crc:Ljava/util/zip/CRC32;

    invoke-virtual {p1}, Ljava/util/zip/CRC32;->reset()V

    .line 325
    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->readObjectHeader(Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;)Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;

    move-result-object p1

    return-object p1
.end method

.method protected seekDatabase(Lorg/eclipse/jgit/transport/PackedObjectInfo;Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;)Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 314
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->getOffset()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->readPos:J

    .line 315
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->crc:Ljava/util/zip/CRC32;

    invoke-virtual {p1}, Ljava/util/zip/CRC32;->reset()V

    .line 316
    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;->readObjectHeader(Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;)Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;

    move-result-object p1

    return-object p1
.end method
