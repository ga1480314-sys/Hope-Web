###### Class org.eclipse.jgit.internal.fsck.FsckPackParser (org.eclipse.jgit.internal.fsck.FsckPackParser)
.class public Lorg/eclipse/jgit/internal/fsck/FsckPackParser;
.super Lorg/eclipse/jgit/transport/PackParser;
.source "FsckPackParser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/fsck/FsckPackParser$ObjFromPack;
    }
.end annotation


# instance fields
.field private blockSize:I

.field private final channel:Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;

.field private final corruptObjects:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/internal/fsck/FsckError$CorruptObject;",
            ">;"
        }
    .end annotation
.end field

.field private final crc:Ljava/util/zip/CRC32;

.field private expectedObjectCount:J

.field private offset:J


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/ObjectDatabase;Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;)V
    .registers 5

    .line 62
    invoke-static {p2}, Ljava/nio/channels/Channels;->newInputStream(Ljava/nio/channels/ReadableByteChannel;)Ljava/io/InputStream;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/transport/PackParser;-><init>(Lorg/eclipse/jgit/lib/ObjectDatabase;Ljava/io/InputStream;)V

    .line 45
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;->corruptObjects:Ljava/util/Set;

    const-wide/16 v0, -0x1

    .line 47
    iput-wide v0, p0, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;->expectedObjectCount:J

    .line 63
    iput-object p2, p0, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;->channel:Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;

    const/4 p1, 0x0

    .line 64
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;->setCheckObjectCollisions(Z)V

    .line 65
    new-instance p1, Ljava/util/zip/CRC32;

    invoke-direct {p1}, Ljava/util/zip/CRC32;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;->crc:Ljava/util/zip/CRC32;

    .line 66
    invoke-interface {p2}, Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;->blockSize()I

    move-result p1

    if-lez p1, :cond_2a

    invoke-interface {p2}, Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;->blockSize()I

    move-result p1

    goto :goto_2c

    :cond_2a
    const/high16 p1, 0x10000

    :goto_2c
    iput p1, p0, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;->blockSize:I

    return-void
.end method

.method private readFromChannel(J)[B
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 216
    iget-object v0, p0, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;->channel:Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;

    iget v1, p0, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;->blockSize:I

    int-to-long v1, v1

    mul-long/2addr p1, v1

    invoke-interface {v0, p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;->position(J)V

    .line 217
    iget p1, p0, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;->blockSize:I

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    const/4 p2, 0x0

    .line 219
    :goto_10
    iget v0, p0, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;->blockSize:I

    if-lt p2, v0, :cond_19

    .line 229
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    return-object p1

    .line 220
    :cond_19
    iget-object v0, p0, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;->channel:Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;

    invoke-interface {v0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;->read(Ljava/nio/ByteBuffer;)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_2f

    if-nez p2, :cond_26

    const/4 p1, 0x0

    return-object p1

    .line 225
    :cond_26
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    invoke-static {p1, p2}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p1

    return-object p1

    :cond_2f
    add-int/2addr p2, v0

    goto :goto_10
.end method


# virtual methods
.method protected checkCRC(I)Z
    .registers 4

    .line 235
    iget-object v0, p0, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;->crc:Ljava/util/zip/CRC32;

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

.method public getCorruptObjects()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/internal/fsck/FsckError$CorruptObject;",
            ">;"
        }
    .end annotation

    .line 253
    iget-object v0, p0, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;->corruptObjects:Ljava/util/Set;

    return-object v0
.end method

.method protected onAppendBase(I[BLorg/eclipse/jgit/transport/PackedObjectInfo;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 p1, 0x0

    return p1
.end method

.method protected onBeginOfsDelta(JJJ)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 112
    iget-object p1, p0, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;->crc:Ljava/util/zip/CRC32;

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

    .line 119
    iget-object p1, p0, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;->crc:Ljava/util/zip/CRC32;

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

    .line 85
    iget-object p1, p0, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;->crc:Ljava/util/zip/CRC32;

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

    .line 125
    new-instance v0, Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;-><init>()V

    .line 126
    iget-object v1, p0, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;->crc:Ljava/util/zip/CRC32;

    invoke-virtual {v1}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v1

    long-to-int v1, v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;->setCRC(I)V

    return-object v0
.end method

.method protected onEndThinPack()V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method protected onEndWholeObject(Lorg/eclipse/jgit/transport/PackedObjectInfo;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 105
    iget-object v0, p0, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;->crc:Ljava/util/zip/CRC32;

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

    .line 99
    iget-object p1, p0, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;->crc:Ljava/util/zip/CRC32;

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

    .line 92
    iget-object p1, p0, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;->crc:Ljava/util/zip/CRC32;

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

    return-void
.end method

.method protected onPackHeader(J)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 72
    iget-wide p1, p0, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;->expectedObjectCount:J

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_b

    .line 77
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;->setExpectedObjectCount(J)V

    :cond_b
    return-void
.end method

.method protected onStoreStream([BII)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public overwriteObjectCount(J)V
    .registers 3

    .line 319
    iput-wide p1, p0, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;->expectedObjectCount:J

    return-void
.end method

.method read(J[BII)I
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 201
    iget v0, p0, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;->blockSize:I

    int-to-long v0, v0

    div-long v0, p1, v0

    .line 202
    invoke-direct {p0, v0, v1}, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;->readFromChannel(J)[B

    move-result-object v2

    const/4 v3, -0x1

    if-nez v2, :cond_d

    return v3

    .line 206
    :cond_d
    iget v4, p0, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;->blockSize:I

    int-to-long v4, v4

    mul-long/2addr v0, v4

    sub-long/2addr p1, v0

    long-to-int p1, p1

    .line 207
    array-length p2, v2

    sub-int/2addr p2, p1

    invoke-static {p5, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    const/4 p5, 0x1

    if-ge p2, p5, :cond_1d

    return v3

    .line 211
    :cond_1d
    invoke-static {v2, p1, p3, p4, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return p2
.end method

.method protected readDatabase([BII)I
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 192
    iget-wide v1, p0, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;->offset:J

    move-object v0, p0

    move-object v3, p1

    move v4, p2

    move v5, p3

    invoke-virtual/range {v0 .. v5}, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;->read(J[BII)I

    move-result p1

    if-lez p1, :cond_12

    .line 194
    iget-wide p2, p0, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;->offset:J

    int-to-long v0, p1

    add-long/2addr p2, v0

    iput-wide p2, p0, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;->offset:J

    :cond_12
    return p1
.end method

.method protected seekDatabase(Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;)Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 182
    iget-object v0, p0, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;->crc:Ljava/util/zip/CRC32;

    invoke-virtual {v0}, Ljava/util/zip/CRC32;->reset()V

    .line 183
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/PackParser$UnresolvedDelta;->getOffset()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;->offset:J

    .line 184
    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;->readObjectHeader(Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;)Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;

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

    .line 173
    iget-object v0, p0, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;->crc:Ljava/util/zip/CRC32;

    invoke-virtual {v0}, Ljava/util/zip/CRC32;->reset()V

    .line 174
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->getOffset()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;->offset:J

    .line 175
    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;->readObjectHeader(Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;)Lorg/eclipse/jgit/transport/PackParser$ObjectTypeAndSize;

    move-result-object p1

    return-object p1
.end method

.method public verifyIndex(Lorg/eclipse/jgit/internal/storage/file/PackIndex;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptPackIndexException;
        }
    .end annotation

    .line 266
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    .line 267
    :goto_7
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;->getObjectCount()I

    move-result v3

    const/4 v4, 0x1

    if-lt v2, v3, :cond_44

    .line 302
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_12
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_19

    return-void

    :cond_19
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;

    .line 303
    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    invoke-virtual {v0, v3}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->contains(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v3

    if-eqz v3, :cond_2a

    goto :goto_12

    .line 304
    :cond_2a
    new-instance p1, Lorg/eclipse/jgit/errors/CorruptPackIndexException;

    .line 305
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->unknownObjectInIndex:Ljava/lang/String;

    new-array v3, v4, [Ljava/lang/Object;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;->name()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v3, v1

    .line 304
    invoke-static {v0, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 306
    sget-object v1, Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;->UNKNOWN_OBJ:Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;

    .line 304
    invoke-direct {p1, v0, v1}, Lorg/eclipse/jgit/errors/CorruptPackIndexException;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;)V

    throw p1

    .line 268
    :cond_44
    invoke-virtual {p0, v2}, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;->getObject(I)Lorg/eclipse/jgit/transport/PackedObjectInfo;

    move-result-object v3

    .line 269
    new-instance v5, Lorg/eclipse/jgit/internal/fsck/FsckPackParser$ObjFromPack;

    invoke-direct {v5, v3}, Lorg/eclipse/jgit/internal/fsck/FsckPackParser$ObjFromPack;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    invoke-virtual {v0, v5}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->add(Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;)V

    .line 271
    invoke-virtual {p1, v3}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->findOffset(Lorg/eclipse/jgit/lib/AnyObjectId;)J

    move-result-wide v5

    const-wide/16 v7, -0x1

    cmp-long v7, v5, v7

    if-eqz v7, :cond_ca

    .line 278
    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->getOffset()J

    move-result-wide v7

    cmp-long v5, v5, v7

    if-nez v5, :cond_b0

    .line 285
    :try_start_62
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->hasCRC32Support()Z

    move-result v5

    if-eqz v5, :cond_8e

    .line 286
    invoke-virtual {p1, v3}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->findCRC32(Lorg/eclipse/jgit/lib/AnyObjectId;)J

    move-result-wide v5

    long-to-int v5, v5

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->getCRC()I

    move-result v6

    if-ne v5, v6, :cond_74

    goto :goto_8e

    .line 287
    :cond_74
    new-instance p1, Lorg/eclipse/jgit/errors/CorruptPackIndexException;

    .line 288
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->mismatchCRC:Ljava/lang/String;

    new-array v2, v4, [Ljava/lang/Object;

    .line 289
    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->getName()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v2, v1

    .line 288
    invoke-static {v0, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 290
    sget-object v2, Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;->MISMATCH_CRC:Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;

    .line 287
    invoke-direct {p1, v0, v2}, Lorg/eclipse/jgit/errors/CorruptPackIndexException;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;)V

    throw p1
    :try_end_8e
    .catch Lorg/eclipse/jgit/errors/MissingObjectException; {:try_start_62 .. :try_end_8e} :catch_92

    :cond_8e
    :goto_8e
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_7

    :catch_92
    move-exception p1

    .line 293
    new-instance v0, Lorg/eclipse/jgit/errors/CorruptPackIndexException;

    .line 294
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->missingCRC:Ljava/lang/String;

    new-array v4, v4, [Ljava/lang/Object;

    .line 295
    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->getName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v4, v1

    .line 294
    invoke-static {v2, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 296
    sget-object v2, Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;->MISSING_CRC:Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;

    .line 293
    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/errors/CorruptPackIndexException;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;)V

    .line 297
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/errors/CorruptPackIndexException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 298
    throw v0

    .line 279
    :cond_b0
    new-instance p1, Lorg/eclipse/jgit/errors/CorruptPackIndexException;

    .line 280
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->mismatchOffset:Ljava/lang/String;

    new-array v2, v4, [Ljava/lang/Object;

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->getName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v1

    invoke-static {v0, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 281
    sget-object v1, Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;->MISMATCH_OFFSET:Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;

    .line 279
    invoke-direct {p1, v0, v1}, Lorg/eclipse/jgit/errors/CorruptPackIndexException;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;)V

    throw p1

    .line 273
    :cond_ca
    new-instance p1, Lorg/eclipse/jgit/errors/CorruptPackIndexException;

    .line 274
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->missingObject:Ljava/lang/String;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    .line 275
    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->getType()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v2, v1

    .line 276
    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->getName()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v2, v4

    .line 274
    invoke-static {v0, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 277
    sget-object v1, Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;->MISSING_OBJ:Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;

    .line 273
    invoke-direct {p1, v0, v1}, Lorg/eclipse/jgit/errors/CorruptPackIndexException;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/errors/CorruptPackIndexException$ErrorType;)V

    throw p1
.end method

.method protected verifySafeObject(Lorg/eclipse/jgit/lib/AnyObjectId;I[B)V
    .registers 6

    .line 142
    :try_start_0
    invoke-super {p0, p1, p2, p3}, Lorg/eclipse/jgit/transport/PackParser;->verifySafeObject(Lorg/eclipse/jgit/lib/AnyObjectId;I[B)V
    :try_end_3
    .catch Lorg/eclipse/jgit/errors/CorruptObjectException; {:try_start_0 .. :try_end_3} :catch_4

    goto :goto_17

    :catch_4
    move-exception p3

    .line 144
    iget-object v0, p0, Lorg/eclipse/jgit/internal/fsck/FsckPackParser;->corruptObjects:Ljava/util/Set;

    .line 145
    new-instance v1, Lorg/eclipse/jgit/internal/fsck/FsckError$CorruptObject;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    invoke-virtual {p3}, Lorg/eclipse/jgit/errors/CorruptObjectException;->getErrorType()Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    move-result-object p3

    invoke-direct {v1, p1, p2, p3}, Lorg/eclipse/jgit/internal/fsck/FsckError$CorruptObject;-><init>(Lorg/eclipse/jgit/lib/ObjectId;ILorg/eclipse/jgit/lib/ObjectChecker$ErrorType;)V

    .line 144
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :goto_17
    return-void
.end method

###### Class org.eclipse.jgit.internal.fsck.FsckPackParser.ObjFromPack (org.eclipse.jgit.internal.fsck.FsckPackParser$ObjFromPack)
.class Lorg/eclipse/jgit/internal/fsck/FsckPackParser$ObjFromPack;
.super Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;
.source "FsckPackParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/fsck/FsckPackParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ObjFromPack"
.end annotation


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 2

    .line 324
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    return-void
.end method
