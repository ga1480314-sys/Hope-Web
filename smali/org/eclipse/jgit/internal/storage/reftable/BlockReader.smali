###### Class org.eclipse.jgit.internal.storage.reftable.BlockReader (org.eclipse.jgit.internal.storage.reftable.BlockReader)
.class Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;
.super Ljava/lang/Object;
.source "BlockReader.java"


# instance fields
.field private blockType:B

.field private buf:[B

.field private bufLen:I

.field private endPosition:J

.field private keysEnd:I

.field private keysStart:I

.field private nameBuf:[B

.field private nameLen:I

.field private ptr:I

.field private restartCnt:I

.field private restartTbl:I

.field private valueType:I


# direct methods
.method constructor <init>()V
    .registers 2

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x100

    new-array v0, v0, [B

    .line 73
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->nameBuf:[B

    return-void
.end method

.method static decodeBlockLen(I)I
    .registers 2

    const v0, 0xffffff

    and-int/2addr p0, v0

    return p0
.end method

.method private inflateBuf(Lorg/eclipse/jgit/internal/storage/io/BlockSource;JII)J
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 319
    new-array v0, p4, [B

    .line 320
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->buf:[B

    const/4 v2, 0x0

    const/4 v3, 0x4

    invoke-static {v1, v2, v0, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 323
    invoke-static {}, Lorg/eclipse/jgit/lib/InflaterCache;->get()Ljava/util/zip/Inflater;

    move-result-object v1

    .line 325
    :try_start_d
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->buf:[B

    iget v5, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    iget v6, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->bufLen:I

    sub-int/2addr v6, v5

    invoke-virtual {v1, v4, v5, v6}, Ljava/util/zip/Inflater;->setInput([BII)V

    :goto_17
    sub-int v4, p4, v3

    .line 327
    invoke-virtual {v1, v0, v3, v4}, Ljava/util/zip/Inflater;->inflate([BII)I

    move-result v4

    add-int/2addr v3, v4

    .line 329
    invoke-virtual {v1}, Ljava/util/zip/Inflater;->finished()Z

    move-result v5

    if-eqz v5, :cond_30

    .line 330
    invoke-virtual {v1}, Ljava/util/zip/Inflater;->getBytesRead()J

    move-result-wide p1
    :try_end_28
    .catch Ljava/util/zip/DataFormatException; {:try_start_d .. :try_end_28} :catch_55
    .catchall {:try_start_d .. :try_end_28} :catchall_53

    .line 343
    invoke-static {v1}, Lorg/eclipse/jgit/lib/InflaterCache;->release(Ljava/util/zip/Inflater;)V

    .line 346
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->buf:[B

    .line 347
    iput p4, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->bufLen:I

    return-wide p1

    :cond_30
    if-gtz v4, :cond_4b

    .line 332
    :try_start_32
    invoke-virtual {v1}, Ljava/util/zip/Inflater;->needsInput()Z

    move-result v5

    if-eqz v5, :cond_4b

    const-wide/16 v4, 0x4

    add-long/2addr v4, p2

    .line 333
    invoke-virtual {v1}, Ljava/util/zip/Inflater;->getBytesRead()J

    move-result-wide v6

    add-long/2addr v4, v6

    .line 334
    invoke-direct {p0, p1, v4, v5, p5}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->readBlockIntoBuf(Lorg/eclipse/jgit/internal/storage/io/BlockSource;JI)V

    .line 335
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->buf:[B

    iget v5, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->bufLen:I

    invoke-virtual {v1, v4, v2, v5}, Ljava/util/zip/Inflater;->setInput([BII)V

    goto :goto_17

    :cond_4b
    if-lez v4, :cond_4e

    goto :goto_17

    .line 337
    :cond_4e
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->invalidBlock()Ljava/io/IOException;

    move-result-object p1

    throw p1
    :try_end_53
    .catch Ljava/util/zip/DataFormatException; {:try_start_32 .. :try_end_53} :catch_55
    .catchall {:try_start_32 .. :try_end_53} :catchall_53

    :catchall_53
    move-exception p1

    goto :goto_5b

    :catch_55
    move-exception p1

    .line 341
    :try_start_56
    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->invalidBlock(Ljava/lang/Throwable;)Ljava/io/IOException;

    move-result-object p1

    throw p1
    :try_end_5b
    .catchall {:try_start_56 .. :try_end_5b} :catchall_53

    .line 343
    :goto_5b
    invoke-static {v1}, Lorg/eclipse/jgit/lib/InflaterCache;->release(Ljava/util/zip/Inflater;)V

    .line 344
    throw p1
.end method

.method private static invalidBlock()Ljava/io/IOException;
    .registers 1

    const/4 v0, 0x0

    .line 548
    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->invalidBlock(Ljava/lang/Throwable;)Ljava/io/IOException;

    move-result-object v0

    return-object v0
.end method

.method private static invalidBlock(Ljava/lang/Throwable;)Ljava/io/IOException;
    .registers 3

    .line 552
    new-instance v0, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->invalidReftableBlock:Ljava/lang/String;

    invoke-direct {v0, v1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v0
.end method

.method private static newRef(Ljava/lang/String;J)Lorg/eclipse/jgit/lib/Ref;
    .registers 10

    .line 544
    new-instance v6, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;

    sget-object v1, Lorg/eclipse/jgit/lib/Ref$Storage;->NEW:Lorg/eclipse/jgit/lib/Ref$Storage;

    const/4 v3, 0x0

    move-object v0, v6

    move-object v2, p0

    move-wide v4, p1

    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;J)V

    return-object v6
.end method

.method private parseBlockStart(Lorg/eclipse/jgit/internal/storage/io/BlockSource;JI)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 278
    iput v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    const-wide/16 v1, 0x0

    cmp-long v1, p2, v1

    if-nez v1, :cond_16

    .line 280
    iget v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->bufLen:I

    const/16 v2, 0x18

    if-ne v1, v2, :cond_13

    .line 281
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->setupEmptyFileBlock()V

    return-void

    :cond_13
    add-int/2addr v0, v2

    .line 284
    iput v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    .line 287
    :cond_16
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->buf:[B

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/NB;->decodeInt32([BI)I

    move-result v0

    .line 288
    iget v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    add-int/lit8 v1, v1, 0x4

    iput v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    ushr-int/lit8 v1, v0, 0x18

    int-to-byte v1, v1

    .line 290
    iput-byte v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->blockType:B

    .line 291
    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->decodeBlockLen(I)I

    move-result v6

    .line 292
    iget-byte v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->blockType:B

    const/16 v1, 0x67

    if-ne v0, v1, :cond_42

    move-object v2, p0

    move-object v3, p1

    move-wide v4, p2

    move v7, p4

    .line 294
    invoke-direct/range {v2 .. v7}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->inflateBuf(Lorg/eclipse/jgit/internal/storage/io/BlockSource;JII)J

    move-result-wide v0

    const-wide/16 v2, 0x4

    add-long/2addr p2, v2

    add-long/2addr p2, v0

    .line 295
    iput-wide p2, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->endPosition:J

    goto :goto_4e

    .line 296
    :cond_42
    iget p4, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->bufLen:I

    if-ge p4, v6, :cond_4a

    .line 297
    invoke-direct {p0, p1, p2, p3, v6}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->readBlockIntoBuf(Lorg/eclipse/jgit/internal/storage/io/BlockSource;JI)V

    goto :goto_4e

    :cond_4a
    if-le p4, v6, :cond_4e

    .line 299
    iput v6, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->bufLen:I

    .line 302
    :cond_4e
    :goto_4e
    iget-byte p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->blockType:B

    const/16 p2, 0x52

    if-eq p1, p2, :cond_70

    .line 303
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->buf:[B

    iget p2, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->bufLen:I

    add-int/lit8 p2, p2, -0x2

    invoke-static {p1, p2}, Lorg/eclipse/jgit/util/NB;->decodeUInt16([BI)I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->restartCnt:I

    .line 304
    iget p2, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->bufLen:I

    mul-int/lit8 p1, p1, 0x3

    add-int/lit8 p1, p1, 0x2

    sub-int/2addr p2, p1

    iput p2, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->restartTbl:I

    .line 305
    iget p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->keysStart:I

    .line 306
    iput p2, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->keysEnd:I

    goto :goto_76

    .line 308
    :cond_70
    iget p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->keysStart:I

    .line 309
    iput p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->keysEnd:I

    :goto_76
    return-void
.end method

.method private readBlockIntoBuf(Lorg/eclipse/jgit/internal/storage/io/BlockSource;JI)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 261
    invoke-virtual {p1, p2, p3, p4}, Lorg/eclipse/jgit/internal/storage/io/BlockSource;->read(JI)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 262
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result p4

    iput p4, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->bufLen:I

    if-lez p4, :cond_34

    .line 266
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasArray()Z

    move-result p4

    if-eqz p4, :cond_1f

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result p4

    if-nez p4, :cond_1f

    .line 267
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->buf:[B

    goto :goto_2d

    .line 269
    :cond_1f
    iget p4, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->bufLen:I

    new-array p4, p4, [B

    iput-object p4, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->buf:[B

    .line 270
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 271
    iget-object p4, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->buf:[B

    invoke-virtual {p1, p4}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 273
    :goto_2d
    iget p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->bufLen:I

    int-to-long v0, p1

    add-long/2addr p2, v0

    iput-wide p2, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->endPosition:J

    return-void

    .line 264
    :cond_34
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->invalidBlock()Ljava/io/IOException;

    move-result-object p1

    throw p1
.end method

.method private readInt16()S
    .registers 3

    .line 514
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->buf:[B

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/NB;->decodeUInt16([BI)I

    move-result v0

    int-to-short v0, v0

    .line 515
    iget v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    add-int/lit8 v1, v1, 0x2

    iput v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    return v0
.end method

.method private readPersonIdent()Lorg/eclipse/jgit/lib/PersonIdent;
    .registers 8

    .line 246
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->readValueString()Ljava/lang/String;

    move-result-object v1

    .line 247
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->readValueString()Ljava/lang/String;

    move-result-object v2

    .line 248
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->readVarint64()J

    move-result-wide v3

    const-wide/16 v5, 0x3e8

    mul-long/2addr v3, v5

    .line 249
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->readInt16()S

    move-result v5

    .line 250
    new-instance v6, Lorg/eclipse/jgit/lib/PersonIdent;

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/lib/PersonIdent;-><init>(Ljava/lang/String;Ljava/lang/String;JI)V

    return-object v6
.end method

.method private readValueId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 3

    .line 232
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->buf:[B

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    invoke-static {v0, v1}, Lorg/eclipse/jgit/lib/ObjectId;->fromRaw([BI)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    .line 233
    iget v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    add-int/lit8 v1, v1, 0x14

    iput v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    return-object v0
.end method

.method private readValueString()Ljava/lang/String;
    .registers 5

    .line 238
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->readVarint32()I

    move-result v0

    .line 239
    iget v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    add-int/2addr v1, v0

    .line 240
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->buf:[B

    iget v3, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    invoke-static {v0, v2, v3, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->decode(Ljava/nio/charset/Charset;[BII)Ljava/lang/String;

    move-result-object v0

    .line 241
    iput v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    return-object v0
.end method

.method private readVarint32()I
    .registers 5

    .line 520
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->buf:[B

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    aget-byte v0, v0, v1

    and-int/lit8 v1, v0, 0x7f

    :goto_c
    and-int/lit16 v0, v0, 0x80

    if-nez v0, :cond_11

    return v1

    .line 523
    :cond_11
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->buf:[B

    iget v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    aget-byte v0, v0, v2

    add-int/lit8 v1, v1, 0x1

    shl-int/lit8 v1, v1, 0x7

    and-int/lit8 v2, v0, 0x7f

    or-int/2addr v1, v2

    goto :goto_c
.end method

.method private readVarint64()J
    .registers 6

    .line 532
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->buf:[B

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    aget-byte v0, v0, v1

    and-int/lit8 v1, v0, 0x7f

    int-to-long v1, v1

    :goto_d
    and-int/lit16 v0, v0, 0x80

    if-nez v0, :cond_12

    return-wide v1

    .line 535
    :cond_12
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->buf:[B

    iget v3, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    aget-byte v0, v0, v3

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    const/4 v3, 0x7

    shl-long/2addr v1, v3

    and-int/lit8 v3, v0, 0x7f

    int-to-long v3, v3

    or-long/2addr v1, v3

    goto :goto_d
.end method

.method private scanToKey([BIII)I
    .registers 12

    const/4 v0, -0x1

    if-gez p4, :cond_1a

    if-nez p3, :cond_a

    .line 433
    iget p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->keysStart:I

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    return v0

    .line 436
    :cond_a
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->buf:[B

    iget p4, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->restartTbl:I

    add-int/lit8 p3, p3, -0x1

    mul-int/lit8 p3, p3, 0x3

    add-int/2addr p4, p3

    invoke-static {p2, p4}, Lorg/eclipse/jgit/util/NB;->decodeUInt24([BI)I

    move-result p2

    iput p2, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    goto :goto_1c

    .line 438
    :cond_1a
    iput p2, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    .line 443
    :cond_1c
    :goto_1c
    iget p2, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    .line 444
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->parseKey()V

    const/4 v2, 0x0

    .line 445
    array-length v3, p1

    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->nameBuf:[B

    const/4 v5, 0x0

    iget v6, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->nameLen:I

    move-object v1, p1

    invoke-static/range {v1 .. v6}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->compare([BII[BII)I

    move-result p3

    if-gtz p3, :cond_3a

    .line 449
    iput p2, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    if-gez p3, :cond_38

    .line 450
    iget p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->keysStart:I

    if-ne p2, p1, :cond_38

    goto :goto_39

    :cond_38
    const/4 v0, 0x0

    :goto_39
    return v0

    .line 452
    :cond_3a
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->skipValue()V

    .line 453
    iget p2, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    iget p4, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->keysEnd:I

    if-lt p2, p4, :cond_1c

    return p3
.end method

.method private setupEmptyFileBlock()V
    .registers 2

    const/16 v0, 0x52

    .line 353
    iput-byte v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->blockType:B

    const/16 v0, 0x18

    .line 354
    iput v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    const/4 v0, 0x0

    .line 355
    iput v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->restartCnt:I

    .line 356
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->bufLen:I

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->restartTbl:I

    .line 357
    iput v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->keysStart:I

    .line 358
    iput v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->keysEnd:I

    return-void
.end method

.method private skipString()V
    .registers 3

    .line 509
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->readVarint32()I

    move-result v0

    .line 510
    iget v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    add-int/2addr v1, v0

    iput v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    return-void
.end method


# virtual methods
.method endPosition()J
    .registers 3

    .line 82
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->endPosition:J

    return-wide v0
.end method

.method match([BZ)Z
    .registers 11

    .line 113
    iget v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->nameLen:I

    .line 114
    iget-byte v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->blockType:B

    const/16 v3, 0x67

    if-ne v2, v3, :cond_a

    add-int/lit8 v1, v1, -0x9

    :cond_a
    move v5, v1

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz p2, :cond_21

    .line 118
    array-length v1, p1

    if-lt v5, v1, :cond_20

    const/4 v1, 0x0

    .line 120
    array-length v2, p1

    .line 121
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->nameBuf:[B

    const/4 v4, 0x0

    array-length v5, p1

    move-object v0, p1

    .line 119
    invoke-static/range {v0 .. v5}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->compare([BII[BII)I

    move-result v0

    if-nez v0, :cond_20

    return v6

    :cond_20
    return v7

    :cond_21
    const/4 v1, 0x0

    .line 123
    array-length v2, p1

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->nameBuf:[B

    const/4 v4, 0x0

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->compare([BII[BII)I

    move-result v0

    if-nez v0, :cond_2e

    return v6

    :cond_2e
    return v7
.end method

.method name()Ljava/lang/String;
    .registers 5

    .line 103
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->nameLen:I

    .line 104
    iget-byte v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->blockType:B

    const/16 v2, 0x67

    if-ne v1, v2, :cond_a

    add-int/lit8 v0, v0, -0x9

    .line 107
    :cond_a
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->nameBuf:[B

    const/4 v3, 0x0

    invoke-static {v1, v2, v3, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->decode(Ljava/nio/charset/Charset;[BII)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method next()Z
    .registers 3

    .line 86
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->keysEnd:I

    if-ge v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method parseKey()V
    .registers 7

    .line 90
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->readVarint32()I

    move-result v0

    .line 91
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->readVarint32()I

    move-result v1

    iput v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->valueType:I

    ushr-int/lit8 v1, v1, 0x3

    add-int v2, v0, v1

    .line 93
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->nameBuf:[B

    array-length v4, v3

    if-le v2, v4, :cond_22

    .line 94
    array-length v3, v3

    mul-int/lit8 v3, v3, 0x2

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 95
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->nameBuf:[B

    invoke-static {v4, v3}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v3

    iput-object v3, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->nameBuf:[B

    .line 97
    :cond_22
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->buf:[B

    iget v4, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->nameBuf:[B

    invoke-static {v3, v4, v5, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 98
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    add-int/2addr v0, v1

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    .line 99
    iput v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->nameLen:I

    return-void
.end method

.method readBlock(Lorg/eclipse/jgit/internal/storage/io/BlockSource;JI)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 255
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->readBlockIntoBuf(Lorg/eclipse/jgit/internal/storage/io/BlockSource;JI)V

    .line 256
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->parseBlockStart(Lorg/eclipse/jgit/internal/storage/io/BlockSource;JI)V

    return-void
.end method

.method readBlockPositionList()Lorg/eclipse/jgit/util/LongList;
    .registers 8
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 171
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->valueType:I

    and-int/lit8 v0, v0, 0x7

    if-nez v0, :cond_e

    .line 173
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->readVarint32()I

    move-result v0

    if-nez v0, :cond_e

    const/4 v0, 0x0

    return-object v0

    .line 179
    :cond_e
    new-instance v1, Lorg/eclipse/jgit/util/LongList;

    invoke-direct {v1, v0}, Lorg/eclipse/jgit/util/LongList;-><init>(I)V

    .line 180
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->readVarint64()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lorg/eclipse/jgit/util/LongList;->add(J)V

    const/4 v2, 0x1

    :goto_1b
    if-lt v2, v0, :cond_1e

    return-object v1

    :cond_1e
    add-int/lit8 v3, v2, -0x1

    .line 182
    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/util/LongList;->get(I)J

    move-result-wide v3

    .line 183
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->readVarint64()J

    move-result-wide v5

    add-long/2addr v3, v5

    invoke-virtual {v1, v3, v4}, Lorg/eclipse/jgit/util/LongList;->add(J)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1b
.end method

.method readLogEntry()Lorg/eclipse/jgit/lib/ReflogEntry;
    .registers 8
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 194
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->valueType:I

    and-int/lit8 v0, v0, 0x7

    if-nez v0, :cond_8

    const/4 v0, 0x0

    return-object v0

    .line 198
    :cond_8
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->readValueId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    .line 199
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->readValueId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    .line 200
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->readPersonIdent()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v5

    .line 201
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->readValueString()Ljava/lang/String;

    move-result-object v6

    .line 203
    new-instance v0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader$1;

    move-object v1, v0

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader$1;-><init>(Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/PersonIdent;Ljava/lang/String;)V

    return-object v0
.end method

.method readLogUpdateIndex()J
    .registers 3

    .line 189
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->nameBuf:[B

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->nameLen:I

    add-int/lit8 v1, v1, -0x8

    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/NB;->decodeUInt64([BI)J

    move-result-wide v0

    invoke-static {v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConstants;->reverseUpdateIndex(J)J

    move-result-wide v0

    return-wide v0
.end method

.method readPositionFromIndex()J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 127
    iget-byte v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->blockType:B

    const/16 v1, 0x69

    if-ne v0, v1, :cond_19

    .line 131
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->readVarint32()I

    .line 132
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->readVarint32()I

    move-result v0

    ushr-int/lit8 v0, v0, 0x3

    .line 133
    iget v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    add-int/2addr v1, v0

    iput v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    .line 134
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->readVarint64()J

    move-result-wide v0

    return-wide v0

    .line 128
    :cond_19
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->invalidBlock()Ljava/io/IOException;

    move-result-object v0

    throw v0
.end method

.method readRef(J)Lorg/eclipse/jgit/lib/Ref;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 142
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->readUpdateIndexDelta()J

    move-result-wide v0

    add-long/2addr p1, v0

    .line 143
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->nameBuf:[B

    const/4 v2, 0x0

    iget v3, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->nameLen:I

    invoke-static {v0, v1, v2, v3}, Lorg/eclipse/jgit/util/RawParseUtils;->decode(Ljava/nio/charset/Charset;[BII)Ljava/lang/String;

    move-result-object v4

    .line 144
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->valueType:I

    and-int/lit8 v0, v0, 0x7

    if-eqz v0, :cond_52

    const/4 v1, 0x1

    if-eq v0, v1, :cond_44

    const/4 v1, 0x2

    if-eq v0, v1, :cond_32

    const/4 v1, 0x3

    if-ne v0, v1, :cond_2d

    .line 160
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->readValueString()Ljava/lang/String;

    move-result-object v0

    .line 161
    new-instance v1, Lorg/eclipse/jgit/lib/SymbolicRef;

    invoke-static {v0, p1, p2}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->newRef(Ljava/lang/String;J)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    invoke-direct {v1, v4, v0, p1, p2}, Lorg/eclipse/jgit/lib/SymbolicRef;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/lib/Ref;J)V

    return-object v1

    .line 165
    :cond_2d
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->invalidBlock()Ljava/io/IOException;

    move-result-object p1

    throw p1

    .line 153
    :cond_32
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->readValueId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    .line 154
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->readValueId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v6

    .line 155
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledTag;

    sget-object v3, Lorg/eclipse/jgit/lib/Ref$Storage;->PACKED:Lorg/eclipse/jgit/lib/Ref$Storage;

    move-object v2, v0

    move-wide v7, p1

    invoke-direct/range {v2 .. v8}, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledTag;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;J)V

    return-object v0

    .line 149
    :cond_44
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledNonTag;

    sget-object v3, Lorg/eclipse/jgit/lib/Ref$Storage;->PACKED:Lorg/eclipse/jgit/lib/Ref$Storage;

    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->readValueId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    move-object v2, v0

    move-wide v6, p1

    invoke-direct/range {v2 .. v7}, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledNonTag;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;J)V

    return-object v0

    .line 146
    :cond_52
    invoke-static {v4, p1, p2}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->newRef(Ljava/lang/String;J)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    return-object p1
.end method

.method readUpdateIndexDelta()J
    .registers 3

    .line 138
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->readVarint64()J

    move-result-wide v0

    return-wide v0
.end method

.method seekKey([B)I
    .registers 14

    .line 390
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->restartCnt:I

    const/4 v1, 0x0

    move v2, v1

    :cond_4
    add-int v3, v2, v0

    ushr-int/lit8 v3, v3, 0x1

    .line 393
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->buf:[B

    iget v5, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->restartTbl:I

    mul-int/lit8 v6, v3, 0x3

    add-int/2addr v5, v6

    invoke-static {v4, v5}, Lorg/eclipse/jgit/util/NB;->decodeUInt24([BI)I

    move-result v4

    add-int/lit8 v5, v4, 0x1

    .line 394
    iput v5, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    .line 395
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->readVarint32()I

    move-result v5

    ushr-int/lit8 v11, v5, 0x3

    const/4 v7, 0x0

    .line 396
    array-length v8, p1

    iget-object v9, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->buf:[B

    iget v10, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    move-object v6, p1

    invoke-static/range {v6 .. v11}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter;->compare([BII[BII)I

    move-result v5

    if-gez v5, :cond_2c

    move v0, v3

    goto :goto_33

    :cond_2c
    if-nez v5, :cond_31

    .line 400
    iput v4, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    return v1

    :cond_31
    add-int/lit8 v2, v3, 0x1

    :goto_33
    if-lt v2, v0, :cond_4

    .line 406
    invoke-direct {p0, p1, v4, v2, v5}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->scanToKey([BIII)I

    move-result p1

    return p1
.end method

.method skipValue()V
    .registers 5

    .line 458
    iget-byte v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->blockType:B

    const/16 v1, 0x67

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eq v0, v1, :cond_4e

    const/16 v1, 0x69

    if-eq v0, v1, :cond_4a

    const/16 v1, 0x6f

    if-eq v0, v1, :cond_36

    const/16 v1, 0x72

    if-ne v0, v1, :cond_71

    .line 460
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->readVarint64()J

    .line 461
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->valueType:I

    and-int/lit8 v0, v0, 0x7

    if-eqz v0, :cond_35

    if-eq v0, v3, :cond_2f

    if-eq v0, v2, :cond_28

    const/4 v1, 0x3

    if-ne v0, v1, :cond_71

    .line 471
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->skipString()V

    return-void

    .line 468
    :cond_28
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    add-int/lit8 v0, v0, 0x28

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    return-void

    .line 465
    :cond_2f
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    add-int/lit8 v0, v0, 0x14

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    :cond_35
    return-void

    .line 477
    :cond_36
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->valueType:I

    and-int/lit8 v0, v0, 0x7

    if-nez v0, :cond_40

    .line 479
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->readVarint32()I

    move-result v0

    :cond_40
    :goto_40
    add-int/lit8 v1, v0, -0x1

    if-gtz v0, :cond_45

    return-void

    .line 482
    :cond_45
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->readVarint32()I

    move v0, v1

    goto :goto_40

    .line 488
    :cond_4a
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->readVarint32()I

    return-void

    .line 492
    :cond_4e
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->valueType:I

    and-int/lit8 v1, v0, 0x7

    if-nez v1, :cond_55

    return-void

    :cond_55
    and-int/lit8 v0, v0, 0x7

    if-ne v0, v3, :cond_71

    .line 495
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    add-int/lit8 v0, v0, 0x28

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    .line 496
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->skipString()V

    .line 497
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->skipString()V

    .line 498
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->readVarint64()J

    .line 499
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    add-int/2addr v0, v2

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->ptr:I

    .line 500
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->skipString()V

    return-void

    .line 505
    :cond_71
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method type()B
    .registers 2

    .line 78
    iget-byte v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->blockType:B

    return v0
.end method

.method verifyIndex()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 362
    iget-byte v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->blockType:B

    const/16 v1, 0x69

    if-ne v0, v1, :cond_7

    return-void

    .line 363
    :cond_7
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->invalidBlock()Ljava/io/IOException;

    move-result-object v0

    throw v0
.end method

###### Class org.eclipse.jgit.internal.storage.reftable.BlockReader.AnonymousClass1 (org.eclipse.jgit.internal.storage.reftable.BlockReader$1)
.class Lorg/eclipse/jgit/internal/storage/reftable/BlockReader$1;
.super Ljava/lang/Object;
.source "BlockReader.java"

# interfaces
.implements Lorg/eclipse/jgit/lib/ReflogEntry;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->readLogEntry()Lorg/eclipse/jgit/lib/ReflogEntry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

.field private final synthetic val$msg:Ljava/lang/String;

.field private final synthetic val$newId:Lorg/eclipse/jgit/lib/ObjectId;

.field private final synthetic val$oldId:Lorg/eclipse/jgit/lib/ObjectId;

.field private final synthetic val$who:Lorg/eclipse/jgit/lib/PersonIdent;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/PersonIdent;Ljava/lang/String;)V
    .registers 6

    .line 203
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader$1;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader$1;->val$oldId:Lorg/eclipse/jgit/lib/ObjectId;

    iput-object p3, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader$1;->val$newId:Lorg/eclipse/jgit/lib/ObjectId;

    iput-object p4, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader$1;->val$who:Lorg/eclipse/jgit/lib/PersonIdent;

    iput-object p5, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader$1;->val$msg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getComment()Ljava/lang/String;
    .registers 2

    .line 221
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader$1;->val$msg:Ljava/lang/String;

    return-object v0
.end method

.method public getNewId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 211
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader$1;->val$newId:Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method

.method public getOldId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 206
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader$1;->val$oldId:Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method

.method public getWho()Lorg/eclipse/jgit/lib/PersonIdent;
    .registers 2

    .line 216
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader$1;->val$who:Lorg/eclipse/jgit/lib/PersonIdent;

    return-object v0
.end method

.method public parseCheckout()Lorg/eclipse/jgit/lib/CheckoutEntry;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method
