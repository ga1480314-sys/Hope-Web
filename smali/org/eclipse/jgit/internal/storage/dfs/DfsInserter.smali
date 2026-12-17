###### Class org.eclipse.jgit.internal.storage.dfs.DfsInserter (org.eclipse.jgit.internal.storage.dfs.DfsInserter)
.class public Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;
.super Lorg/eclipse/jgit/lib/ObjectInserter;
.source "DfsInserter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;,
        Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$ReadBackStream;,
        Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$Reader;,
        Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$StreamLoader;
    }
.end annotation


# static fields
.field private static final INDEX_VERSION:I = 0x2


# instance fields
.field cache:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

.field private checkExisting:Z

.field compression:I

.field final db:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

.field objectList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/PackedObjectInfo;",
            ">;"
        }
    .end annotation
.end field

.field objectMap:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/lib/ObjectIdOwnerMap<",
            "Lorg/eclipse/jgit/transport/PackedObjectInfo;",
            ">;"
        }
    .end annotation
.end field

.field packDsc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

.field packKey:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

.field packOut:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;

.field private rollback:Z


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;)V
    .registers 3

    .line 89
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/ObjectInserter;-><init>()V

    const/16 v0, 0x9

    .line 71
    iput v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->compression:I

    const/4 v0, 0x1

    .line 81
    iput-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->checkExisting:Z

    .line 90
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->db:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    return-void
.end method

.method static synthetic access$1(Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;)[B
    .registers 1

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->buffer()[B

    move-result-object p0

    return-object p0
.end method

.method private beginObject(IJ)J
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 240
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->packOut:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;

    if-nez v0, :cond_7

    .line 241
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->beginPack()V

    .line 242
    :cond_7
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->packOut:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->getCount()J

    move-result-wide v0

    .line 243
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->packOut:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;

    invoke-virtual {v2, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->beginObject(IJ)V

    return-wide v0
.end method

.method private beginPack()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 257
    new-instance v0, Lorg/eclipse/jgit/util/BlockList;

    invoke-direct {v0}, Lorg/eclipse/jgit/util/BlockList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->objectList:Ljava/util/List;

    .line 258
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->objectMap:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    .line 259
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->getInstance()Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->cache:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

    const/4 v0, 0x1

    .line 261
    iput-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->rollback:Z

    .line 262
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->db:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    sget-object v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->INSERT:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->newPack(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    move-result-object v1

    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->packDsc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    .line 263
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->db:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    sget-object v3, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v2, v1, v3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->writeFile(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;

    move-result-object v1

    .line 264
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->packDsc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    sget-object v3, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;->blockSize()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->setBlockSize(Lorg/eclipse/jgit/internal/storage/pack/PackExt;I)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    .line 265
    new-instance v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;

    invoke-direct {v2, p0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;)V

    iput-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->packOut:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;

    .line 266
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->packDsc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    sget-object v2, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getStreamKey(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    move-result-object v1

    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->packKey:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    .line 269
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->packOut:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;

    iget-object v1, v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->hdrBuf:[B

    .line 270
    sget-object v2, Lorg/eclipse/jgit/lib/Constants;->PACK_SIGNATURE:[B

    const/4 v3, 0x0

    const/4 v4, 0x4

    invoke-static {v2, v3, v1, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 v2, 0x2

    .line 271
    invoke-static {v1, v4, v2}, Lorg/eclipse/jgit/util/NB;->encodeInt32([BII)V

    const/16 v2, 0x8

    .line 272
    invoke-static {v1, v2, v0}, Lorg/eclipse/jgit/util/NB;->encodeInt32([BII)V

    .line 273
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->packOut:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;

    const/16 v2, 0xc

    invoke-virtual {v0, v1, v3, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->write([BII)V

    return-void
.end method

.method private clear()V
    .registers 2

    const/4 v0, 0x0

    .line 233
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->objectList:Ljava/util/List;

    .line 234
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->objectMap:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    .line 235
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->packKey:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    .line 236
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->packDsc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    return-void
.end method

.method private endObject(Lorg/eclipse/jgit/lib/ObjectId;J)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 5

    .line 248
    new-instance v0, Lorg/eclipse/jgit/transport/PackedObjectInfo;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/transport/PackedObjectInfo;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 249
    invoke-virtual {v0, p2, p3}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->setOffset(J)V

    .line 250
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->packOut:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;

    iget-object p2, p2, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->crc32:Ljava/util/zip/CRC32;

    invoke-virtual {p2}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide p2

    long-to-int p2, p2

    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->setCRC(I)V

    .line 251
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->objectList:Ljava/util/List;

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 252
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->objectMap:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-virtual {p2, v0}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->addIfAbsent(Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;)Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    return-object p1
.end method

.method private static index(Ljava/io/OutputStream;[BLjava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/OutputStream;",
            "[B",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/PackedObjectInfo;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x2

    .line 317
    invoke-static {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;->createVersion(Ljava/io/OutputStream;I)Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;

    move-result-object p0

    invoke-virtual {p0, p2, p1}, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;->write(Ljava/util/List;[B)V

    return-void
.end method

.method private insertBuffer(J)[B
    .registers 6

    .line 168
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->buffer()[B

    move-result-object v0

    .line 169
    array-length v1, v0

    int-to-long v1, v1

    cmp-long v1, p1, v1

    if-gtz v1, :cond_b

    return-object v0

    .line 171
    :cond_b
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->db:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->getReaderOptions()Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;->getStreamFileThreshold()I

    move-result v1

    int-to-long v1, v1

    cmp-long v1, p1, v1

    if-gez v1, :cond_1e

    long-to-int p1, p1

    .line 173
    :try_start_1b
    new-array p1, p1, [B
    :try_end_1d
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1b .. :try_end_1d} :catch_1e

    return-object p1

    :catch_1e
    :cond_1e
    return-object v0
.end method

.method private maybeGetTemporaryBuffer(Ljava/util/List;)Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/PackedObjectInfo;",
            ">;)",
            "Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;"
        }
    .end annotation

    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 283
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const v0, 0xe290

    if-gt p1, v0, :cond_11

    .line 284
    new-instance p1, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;

    const/high16 v0, 0x200000

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;-><init>(I)V

    return-object p1

    :cond_11
    const/4 p1, 0x0

    return-object p1
.end method

.method private sortObjectsById()V
    .registers 2

    .line 277
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->objectList:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method public checkExisting(Z)V
    .registers 2

    .line 102
    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->checkExisting:Z

    return-void
.end method

.method public close()V
    .registers 5

    .line 212
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->packOut:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    .line 214
    :try_start_5
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_8} :catch_d
    .catchall {:try_start_5 .. :try_end_8} :catchall_9

    goto :goto_d

    :catchall_9
    move-exception v0

    .line 218
    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->packOut:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;

    .line 219
    throw v0

    .line 218
    :catch_d
    :goto_d
    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->packOut:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;

    .line 221
    :cond_f
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->rollback:Z

    if-eqz v0, :cond_2c

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->packDsc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    if-eqz v0, :cond_2c

    const/4 v2, 0x0

    .line 223
    :try_start_18
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->db:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v3, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->rollbackPack(Ljava/util/Collection;)V
    :try_end_21
    .catchall {:try_start_18 .. :try_end_21} :catchall_26

    .line 225
    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->packDsc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    .line 226
    iput-boolean v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->rollback:Z

    goto :goto_2c

    :catchall_26
    move-exception v0

    .line 225
    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->packDsc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    .line 226
    iput-boolean v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->rollback:Z

    .line 227
    throw v0

    .line 229
    :cond_2c
    :goto_2c
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->clear()V

    return-void
.end method

.method public flush()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 184
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->packDsc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    if-nez v0, :cond_5

    return-void

    .line 187
    :cond_5
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->packOut:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;

    if-eqz v0, :cond_59

    .line 190
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->writePackFooter()[B

    move-result-object v0

    .line 191
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->packDsc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    sget-object v2, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->addFileExt(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)V

    .line 192
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->packDsc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    sget-object v2, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->packOut:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;

    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->getCount()J

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->setFileSize(Lorg/eclipse/jgit/internal/storage/pack/PackExt;J)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    .line 193
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->packOut:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->close()V

    const/4 v1, 0x0

    .line 194
    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->packOut:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;

    .line 196
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->sortObjectsById()V

    .line 198
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->packDsc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->objectList:Ljava/util/List;

    invoke-virtual {p0, v2, v0, v3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->writePackIndex(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;[BLjava/util/List;)Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object v0

    .line 199
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->db:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->packDsc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    invoke-static {v3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->commitPack(Ljava/util/Collection;Ljava/util/Collection;)V

    const/4 v1, 0x0

    .line 200
    iput-boolean v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->rollback:Z

    .line 202
    new-instance v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->cache:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->packDsc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    invoke-direct {v1, v2, v3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;)V

    if-eqz v0, :cond_50

    .line 204
    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->setPackIndex(Lorg/eclipse/jgit/internal/storage/file/PackIndex;)V

    .line 205
    :cond_50
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->db:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->addPack(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;)V

    .line 206
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->clear()V

    return-void

    .line 188
    :cond_59
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0
.end method

.method public insert(IJLjava/io/InputStream;)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 142
    invoke-direct {p0, p2, p3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->insertBuffer(J)[B

    move-result-object v0

    .line 143
    array-length v1, v0

    int-to-long v1, v1

    cmp-long v1, p2, v1

    const/4 v2, 0x0

    if-gtz v1, :cond_14

    long-to-int p2, p2

    .line 144
    invoke-static {p4, v0, v2, p2}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/InputStream;[BII)V

    .line 145
    invoke-virtual {p0, p1, v0, v2, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->insert(I[BII)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1

    .line 148
    :cond_14
    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->beginObject(IJ)J

    move-result-wide v3

    .line 149
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->digest()Lorg/eclipse/jgit/util/sha1/SHA1;

    move-result-object v1

    .line 150
    invoke-static {p1}, Lorg/eclipse/jgit/lib/Constants;->encodedTypeString(I)[B

    move-result-object p1

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/util/sha1/SHA1;->update([B)V

    const/16 p1, 0x20

    .line 151
    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/util/sha1/SHA1;->update(B)V

    .line 152
    invoke-static {p2, p3}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(J)[B

    move-result-object p1

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/util/sha1/SHA1;->update([B)V

    .line 153
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/util/sha1/SHA1;->update(B)V

    :goto_32
    const-wide/16 v5, 0x0

    cmp-long p1, v5, p2

    if-ltz p1, :cond_48

    .line 163
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->packOut:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;

    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->compress:Ljava/util/zip/DeflaterOutputStream;

    invoke-virtual {p1}, Ljava/util/zip/DeflaterOutputStream;->finish()V

    .line 164
    invoke-virtual {v1}, Lorg/eclipse/jgit/util/sha1/SHA1;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    invoke-direct {p0, p1, v3, v4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->endObject(Lorg/eclipse/jgit/lib/ObjectId;J)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1

    .line 156
    :cond_48
    array-length p1, v0

    int-to-long v5, p1

    invoke-static {v5, v6, p2, p3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    long-to-int p1, v5

    invoke-virtual {p4, v0, v2, p1}, Ljava/io/InputStream;->read([BII)I

    move-result p1

    if-lez p1, :cond_62

    .line 159
    invoke-virtual {v1, v0, v2, p1}, Lorg/eclipse/jgit/util/sha1/SHA1;->update([BII)V

    .line 160
    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->packOut:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;

    iget-object v5, v5, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->compress:Ljava/util/zip/DeflaterOutputStream;

    invoke-virtual {v5, v0, v2, p1}, Ljava/util/zip/DeflaterOutputStream;->write([BII)V

    int-to-long v5, p1

    sub-long/2addr p2, v5

    goto :goto_32

    .line 158
    :cond_62
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1
.end method

.method public insert(I[BII)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 125
    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->idFor(I[BII)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    .line 126
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->objectMap:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    if-eqz v1, :cond_f

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->contains(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v1

    if-eqz v1, :cond_f

    return-object v0

    .line 129
    :cond_f
    iget-boolean v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->checkExisting:Z

    if-eqz v1, :cond_1d

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->db:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    const/4 v2, 0x1

    invoke-virtual {v1, v0, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->has(Lorg/eclipse/jgit/lib/AnyObjectId;Z)Z

    move-result v1

    if-eqz v1, :cond_1d

    return-object v0

    :cond_1d
    int-to-long v1, p4

    .line 132
    invoke-direct {p0, p1, v1, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->beginObject(IJ)J

    move-result-wide v1

    .line 133
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->packOut:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;

    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->compress:Ljava/util/zip/DeflaterOutputStream;

    invoke-virtual {p1, p2, p3, p4}, Ljava/util/zip/DeflaterOutputStream;->write([BII)V

    .line 134
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->packOut:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;

    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->compress:Ljava/util/zip/DeflaterOutputStream;

    invoke-virtual {p1}, Ljava/util/zip/DeflaterOutputStream;->finish()V

    .line 135
    invoke-direct {p0, v0, v1, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->endObject(Lorg/eclipse/jgit/lib/ObjectId;J)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1
.end method

.method public newPackParser(Ljava/io/InputStream;)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 112
    new-instance v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->db:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    invoke-direct {v0, v1, p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;Ljava/io/InputStream;)V

    return-object v0
.end method

.method public bridge synthetic newPackParser(Ljava/io/InputStream;)Lorg/eclipse/jgit/transport/PackParser;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->newPackParser(Ljava/io/InputStream;)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackParser;

    move-result-object p1

    return-object p1
.end method

.method public newReader()Lorg/eclipse/jgit/lib/ObjectReader;
    .registers 3

    .line 118
    new-instance v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$Reader;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$Reader;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$Reader;)V

    return-object v0
.end method

.method setCompressionLevel(I)V
    .registers 2

    .line 106
    iput p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->compression:I

    return-void
.end method

.method writePackIndex(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;[BLjava/util/List;)Lorg/eclipse/jgit/internal/storage/file/PackIndex;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;",
            "[B",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/PackedObjectInfo;",
            ">;)",
            "Lorg/eclipse/jgit/internal/storage/file/PackIndex;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x2

    .line 291
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->setIndexVersion(I)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    .line 292
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v0

    int-to-long v0, v0

    invoke-virtual {p1, v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->setObjectCount(J)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    const/4 v0, 0x0

    .line 298
    :try_start_d
    invoke-direct {p0, p3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->maybeGetTemporaryBuffer(Ljava/util/List;)Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;

    move-result-object v1
    :try_end_11
    .catchall {:try_start_d .. :try_end_11} :catchall_7e

    .line 299
    :try_start_11
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->db:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    sget-object v3, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v2, p1, v3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->writeFile(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;

    move-result-object v2
    :try_end_19
    .catchall {:try_start_11 .. :try_end_19} :catchall_6e

    .line 300
    :try_start_19
    new-instance v3, Lorg/eclipse/jgit/util/io/CountingOutputStream;

    invoke-direct {v3, v2}, Lorg/eclipse/jgit/util/io/CountingOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_1e
    .catchall {:try_start_19 .. :try_end_1e} :catchall_5e

    if-eqz v1, :cond_2f

    .line 302
    :try_start_20
    invoke-static {v1, p2, p3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->index(Ljava/io/OutputStream;[BLjava/util/List;)V

    .line 303
    invoke-virtual {v1}, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;->openInputStream()Ljava/io/InputStream;

    move-result-object p2

    invoke-static {p2}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->read(Ljava/io/InputStream;)Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object p2

    .line 304
    invoke-virtual {v1, v3, v0}, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;->writeTo(Ljava/io/OutputStream;Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    goto :goto_33

    .line 306
    :cond_2f
    invoke-static {v3, p2, p3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->index(Ljava/io/OutputStream;[BLjava/util/List;)V

    move-object p2, v0

    .line 308
    :goto_33
    sget-object p3, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {p1, p3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->addFileExt(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)V

    .line 309
    sget-object p3, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;->blockSize()I

    move-result v4

    invoke-virtual {p1, p3, v4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->setBlockSize(Lorg/eclipse/jgit/internal/storage/pack/PackExt;I)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    .line 310
    sget-object p3, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v3}, Lorg/eclipse/jgit/util/io/CountingOutputStream;->getCount()J

    move-result-wide v4

    invoke-virtual {p1, p3, v4, v5}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->setFileSize(Lorg/eclipse/jgit/internal/storage/pack/PackExt;J)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;
    :try_end_4a
    .catchall {:try_start_20 .. :try_end_4a} :catchall_58

    .line 311
    :try_start_4a
    invoke-virtual {v3}, Lorg/eclipse/jgit/util/io/CountingOutputStream;->close()V
    :try_end_4d
    .catchall {:try_start_4a .. :try_end_4d} :catchall_5e

    if-eqz v2, :cond_52

    :try_start_4f
    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;->close()V
    :try_end_52
    .catchall {:try_start_4f .. :try_end_52} :catchall_6e

    :cond_52
    if-eqz v1, :cond_57

    :try_start_54
    invoke-virtual {v1}, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;->close()V
    :try_end_57
    .catchall {:try_start_54 .. :try_end_57} :catchall_7e

    :cond_57
    return-object p2

    :catchall_58
    move-exception p1

    move-object v0, p1

    :try_start_5a
    invoke-virtual {v3}, Lorg/eclipse/jgit/util/io/CountingOutputStream;->close()V

    throw v0
    :try_end_5e
    .catchall {:try_start_5a .. :try_end_5e} :catchall_5e

    :catchall_5e
    move-exception p1

    if-nez v0, :cond_63

    move-object v0, p1

    goto :goto_68

    :cond_63
    if-eq v0, p1, :cond_68

    :try_start_65
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_68
    :goto_68
    if-eqz v2, :cond_6d

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;->close()V

    :cond_6d
    throw v0
    :try_end_6e
    .catchall {:try_start_65 .. :try_end_6e} :catchall_6e

    :catchall_6e
    move-exception p1

    if-nez v0, :cond_73

    move-object v0, p1

    goto :goto_78

    :cond_73
    if-eq v0, p1, :cond_78

    :try_start_75
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_78
    :goto_78
    if-eqz v1, :cond_7d

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;->close()V

    :cond_7d
    throw v0
    :try_end_7e
    .catchall {:try_start_75 .. :try_end_7e} :catchall_7e

    :catchall_7e
    move-exception p1

    if-eqz v0, :cond_87

    if-eq v0, p1, :cond_86

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_86
    move-object p1, v0

    :cond_87
    throw p1
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.DfsInserter.PackStream (org.eclipse.jgit.internal.storage.dfs.DfsInserter$PackStream)
.class Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;
.super Ljava/io/OutputStream;
.source "DfsInserter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PackStream"
.end annotation


# instance fields
.field private final blockSize:I

.field final compress:Ljava/util/zip/DeflaterOutputStream;

.field final crc32:Ljava/util/zip/CRC32;

.field private currBuf:[B

.field private currPos:J

.field private currPtr:I

.field private final deflater:Ljava/util/zip/Deflater;

.field final hdrBuf:[B

.field private final md:Ljava/security/MessageDigest;

.field private final out:Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;

.field final synthetic this$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;)V
    .registers 6

    .line 334
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->this$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;

    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    .line 335
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->out:Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;

    const/16 v0, 0x20

    new-array v0, v0, [B

    .line 337
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->hdrBuf:[B

    .line 338
    invoke-static {}, Lorg/eclipse/jgit/lib/Constants;->newMessageDigest()Ljava/security/MessageDigest;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->md:Ljava/security/MessageDigest;

    .line 339
    new-instance v0, Ljava/util/zip/CRC32;

    invoke-direct {v0}, Ljava/util/zip/CRC32;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->crc32:Ljava/util/zip/CRC32;

    .line 340
    new-instance v0, Ljava/util/zip/Deflater;

    iget v1, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->compression:I

    invoke-direct {v0, v1}, Ljava/util/zip/Deflater;-><init>(I)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->deflater:Ljava/util/zip/Deflater;

    .line 341
    new-instance v1, Ljava/util/zip/DeflaterOutputStream;

    const/16 v2, 0x2000

    invoke-direct {v1, p0, v0, v2}, Ljava/util/zip/DeflaterOutputStream;-><init>(Ljava/io/OutputStream;Ljava/util/zip/Deflater;I)V

    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->compress:Ljava/util/zip/DeflaterOutputStream;

    .line 343
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;->blockSize()I

    move-result p2

    if-gtz p2, :cond_39

    .line 345
    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->cache:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->getBlockSize()I

    move-result p2

    goto :goto_49

    .line 346
    :cond_39
    iget-object v0, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->cache:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->getBlockSize()I

    move-result v0

    if-ge p2, v0, :cond_49

    .line 347
    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->cache:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->getBlockSize()I

    move-result p1

    div-int/2addr p1, p2

    mul-int/2addr p2, p1

    .line 348
    :cond_49
    :goto_49
    iput p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->blockSize:I

    .line 349
    new-array p1, p2, [B

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->currBuf:[B

    return-void
.end method

.method private copyOf([BII)[B
    .registers 6

    .line 421
    new-array v0, p3, [B

    const/4 v1, 0x0

    .line 422
    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0
.end method

.method private encodeTypeSize(IJ)I
    .registers 20

    move-object/from16 v0, p0

    const/4 v1, 0x4

    ushr-long v2, p2, v1

    .line 364
    iget-object v4, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->hdrBuf:[B

    const-wide/16 v5, 0x0

    cmp-long v7, v2, v5

    const/16 v8, 0x80

    const/4 v9, 0x0

    if-lez v7, :cond_12

    move v7, v8

    goto :goto_13

    :cond_12
    move v7, v9

    :goto_13
    shl-int/lit8 v1, p1, 0x4

    or-int/2addr v1, v7

    int-to-long v10, v1

    const-wide/16 v12, 0xf

    and-long v12, p2, v12

    or-long/2addr v10, v12

    long-to-int v1, v10

    int-to-byte v1, v1

    aput-byte v1, v4, v9

    const/4 v1, 0x1

    :goto_21
    cmp-long v4, v2, v5

    if-gtz v4, :cond_26

    return v1

    :cond_26
    const/4 v4, 0x7

    ushr-long v10, v2, v4

    .line 369
    iget-object v4, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->hdrBuf:[B

    add-int/lit8 v7, v1, 0x1

    cmp-long v12, v10, v5

    if-lez v12, :cond_33

    move v12, v8

    goto :goto_34

    :cond_33
    move v12, v9

    :goto_34
    int-to-long v12, v12

    const-wide/16 v14, 0x7f

    and-long/2addr v2, v14

    or-long/2addr v2, v12

    long-to-int v2, v2

    int-to-byte v2, v2

    aput-byte v2, v4, v1

    move v1, v7

    move-wide v2, v10

    goto :goto_21
.end method

.method private flushBlock()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 406
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->out:Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->currBuf:[B

    iget v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->currPtr:I

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;->write([BII)V

    .line 409
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->currPtr:I

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->currBuf:[B

    array-length v2, v1

    if-ne v0, v2, :cond_12

    goto :goto_16

    .line 412
    :cond_12
    invoke-direct {p0, v1, v3, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->copyOf([BII)[B

    move-result-object v1

    .line 413
    :goto_16
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->this$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->cache:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

    new-instance v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;

    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->this$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;

    iget-object v4, v4, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->packKey:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    iget-wide v5, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->currPos:J

    invoke-direct {v2, v4, v5, v6, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J[B)V

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->put(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;)V

    .line 415
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->currPos:J

    iget v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->currPtr:I

    int-to-long v4, v2

    add-long/2addr v0, v4

    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->currPos:J

    .line 416
    iput v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->currPtr:I

    const/4 v0, 0x0

    .line 417
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->currBuf:[B

    return-void
.end method

.method private getOrLoadBlock(J)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 488
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->toBlockStart(J)J

    move-result-wide p1

    .line 489
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->this$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->cache:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->this$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;

    iget-object v1, v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->packKey:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    invoke-virtual {v0, v1, p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->get(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;

    if-eqz v0, :cond_15

    return-object v0

    .line 493
    :cond_15
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->blockSize:I

    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 494
    :goto_1a
    iget v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->blockSize:I

    if-lt v1, v2, :cond_2f

    .line 500
    new-instance v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->this$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;

    iget-object v2, v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->packKey:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    invoke-direct {v1, v2, p1, p2, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J[B)V

    .line 501
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->this$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;

    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->cache:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->put(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;)V

    return-object v1

    .line 495
    :cond_2f
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->out:Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;

    int-to-long v4, v1

    add-long/2addr v4, p1

    sub-int/2addr v2, v1

    invoke-static {v0, v1, v2}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v3, v4, v5, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;->read(JLjava/nio/ByteBuffer;)I

    move-result v2

    if-lez v2, :cond_40

    add-int/2addr v1, v2

    goto :goto_1a

    .line 497
    :cond_40
    new-instance p1, Ljava/io/EOFException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->unexpectedEofInPack:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private setInput(JLjava/util/zip/Inflater;)I
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/util/zip/DataFormatException;
        }
    .end annotation

    .line 476
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->currPos:J

    cmp-long v2, p1, v0

    if-gez v2, :cond_f

    .line 477
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->getOrLoadBlock(J)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->setInput(JLjava/util/zip/Inflater;)I

    move-result p1

    return p1

    .line 478
    :cond_f
    iget v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->currPtr:I

    int-to-long v3, v2

    add-long/2addr v3, v0

    cmp-long v3, p1, v3

    if-gez v3, :cond_20

    sub-long/2addr p1, v0

    long-to-int p1, p1

    sub-int/2addr v2, p1

    .line 481
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->currBuf:[B

    invoke-virtual {p3, p2, p1, v2}, Ljava/util/zip/Inflater;->setInput([BII)V

    return v2

    .line 484
    :cond_20
    new-instance p1, Ljava/io/EOFException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->unexpectedEofInPack:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private toBlockStart(J)J
    .registers 6

    .line 506
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->blockSize:I

    int-to-long v1, v0

    div-long/2addr p1, v1

    int-to-long v0, v0

    mul-long/2addr p1, v0

    return-wide p1
.end method

.method private writeNoHash([BII)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :goto_0
    if-gtz p3, :cond_3

    return-void

    .line 391
    :cond_3
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->currBuf:[B

    array-length v0, v0

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->currPtr:I

    sub-int/2addr v0, v1

    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    if-nez v0, :cond_19

    .line 393
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->flushBlock()V

    .line 394
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->blockSize:I

    new-array v0, v0, [B

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->currBuf:[B

    goto :goto_0

    .line 398
    :cond_19
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->currBuf:[B

    iget v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->currPtr:I

    invoke-static {p1, p2, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr p2, v0

    sub-int/2addr p3, v0

    .line 401
    iget v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->currPtr:I

    add-int/2addr v1, v0

    iput v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->currPtr:I

    goto :goto_0
.end method


# virtual methods
.method beginObject(IJ)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 357
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->crc32:Ljava/util/zip/CRC32;

    invoke-virtual {v0}, Ljava/util/zip/CRC32;->reset()V

    .line 358
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->deflater:Ljava/util/zip/Deflater;

    invoke-virtual {v0}, Ljava/util/zip/Deflater;->reset()V

    .line 359
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->hdrBuf:[B

    const/4 v1, 0x0

    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->encodeTypeSize(IJ)I

    move-result p1

    invoke-virtual {p0, v0, v1, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->write([BII)V

    return-void
.end method

.method public close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 511
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->deflater:Ljava/util/zip/Deflater;

    invoke-virtual {v0}, Ljava/util/zip/Deflater;->end()V

    .line 512
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->out:Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;->close()V

    return-void
.end method

.method getCount()J
    .registers 5

    .line 353
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->currPos:J

    iget v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->currPtr:I

    int-to-long v2, v2

    add-long/2addr v0, v2

    return-wide v0
.end method

.method inflate(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;JI)[B
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/util/zip/DataFormatException;
        }
    .end annotation

    .line 455
    :try_start_0
    new-array v0, p4, [B
    :try_end_2
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_2} :catch_31

    .line 460
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->inflater()Ljava/util/zip/Inflater;

    move-result-object p1

    .line 461
    invoke-direct {p0, p2, p3, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->setInput(JLjava/util/zip/Inflater;)I

    move-result v1

    int-to-long v1, v1

    add-long/2addr p2, v1

    const/4 v1, 0x0

    :goto_d
    sub-int v2, p4, v1

    .line 463
    invoke-virtual {p1, v0, v1, v2}, Ljava/util/zip/Inflater;->inflate([BII)I

    move-result v2

    add-int/2addr v1, v2

    .line 465
    invoke-virtual {p1}, Ljava/util/zip/Inflater;->finished()Z

    move-result v3

    if-eqz v3, :cond_1b

    return-object v0

    .line 467
    :cond_1b
    invoke-virtual {p1}, Ljava/util/zip/Inflater;->needsInput()Z

    move-result v3

    if-eqz v3, :cond_28

    .line 468
    invoke-direct {p0, p2, p3, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->setInput(JLjava/util/zip/Inflater;)I

    move-result v2

    int-to-long v2, v2

    add-long/2addr p2, v2

    goto :goto_d

    :cond_28
    if-eqz v2, :cond_2b

    goto :goto_d

    .line 470
    :cond_2b
    new-instance p1, Ljava/util/zip/DataFormatException;

    invoke-direct {p1}, Ljava/util/zip/DataFormatException;-><init>()V

    throw p1

    :catch_31
    const/4 p1, 0x0

    return-object p1
.end method

.method read(J[BII)I
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 436
    :goto_1
    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->currPos:J

    cmp-long v3, p1, v1

    if-gez v3, :cond_1c

    if-lt v0, p5, :cond_a

    goto :goto_1c

    .line 437
    :cond_a
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->getOrLoadBlock(J)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;

    move-result-object v1

    add-int v5, p4, v0

    sub-int v6, p5, v0

    move-wide v2, p1

    move-object v4, p3

    .line 438
    invoke-virtual/range {v1 .. v6}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->copy(J[BII)I

    move-result v1

    int-to-long v2, v1

    add-long/2addr p1, v2

    add-int/2addr v0, v1

    goto :goto_1

    :cond_1c
    :goto_1c
    cmp-long v3, v1, p1

    if-gtz v3, :cond_33

    if-ge v0, p5, :cond_33

    sub-long/2addr p1, v1

    long-to-int p1, p1

    .line 444
    iget p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->currPtr:I

    sub-int/2addr p2, p1

    sub-int/2addr p5, v0

    invoke-static {p2, p5}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 445
    iget-object p5, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->currBuf:[B

    add-int/2addr p4, v0

    invoke-static {p5, p1, p3, p4, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v0, p2

    :cond_33
    return v0
.end method

.method public write(I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 377
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->hdrBuf:[B

    int-to-byte p1, p1

    const/4 v1, 0x0

    aput-byte p1, v0, v1

    const/4 p1, 0x1

    .line 378
    invoke-virtual {p0, v0, v1, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->write([BII)V

    return-void
.end method

.method public write([BII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 383
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->crc32:Ljava/util/zip/CRC32;

    invoke-virtual {v0, p1, p2, p3}, Ljava/util/zip/CRC32;->update([BII)V

    .line 384
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->md:Ljava/security/MessageDigest;

    invoke-virtual {v0, p1, p2, p3}, Ljava/security/MessageDigest;->update([BII)V

    .line 385
    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->writeNoHash([BII)V

    return-void
.end method

.method writePackFooter()[B
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 427
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->md:Ljava/security/MessageDigest;

    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    const/4 v1, 0x0

    .line 428
    array-length v2, v0

    invoke-direct {p0, v0, v1, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->writeNoHash([BII)V

    .line 429
    iget v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->currPtr:I

    if-eqz v1, :cond_12

    .line 430
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->flushBlock()V

    :cond_12
    return-object v0
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.DfsInserter.ReadBackStream (org.eclipse.jgit.internal.storage.dfs.DfsInserter$ReadBackStream)
.class final Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$ReadBackStream;
.super Ljava/io/InputStream;
.source "DfsInserter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ReadBackStream"
.end annotation


# instance fields
.field private pos:J

.field final synthetic this$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;J)V
    .registers 4

    .line 689
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$ReadBackStream;->this$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;

    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 690
    iput-wide p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$ReadBackStream;->pos:J

    return-void
.end method


# virtual methods
.method public read()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    new-array v1, v0, [B

    .line 696
    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$ReadBackStream;->read([B)I

    move-result v2

    if-ne v2, v0, :cond_f

    const/4 v0, 0x0

    aget-byte v0, v1, v0

    and-int/lit16 v0, v0, 0xff

    goto :goto_10

    :cond_f
    const/4 v0, -0x1

    :goto_10
    return v0
.end method

.method public read([BII)I
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 702
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$ReadBackStream;->this$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;

    iget-object v1, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->packOut:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;

    iget-wide v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$ReadBackStream;->pos:J

    move-object v4, p1

    move v5, p2

    move v6, p3

    invoke-virtual/range {v1 .. v6}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->read(J[BII)I

    move-result p1

    if-lez p1, :cond_15

    .line 704
    iget-wide p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$ReadBackStream;->pos:J

    int-to-long v0, p1

    add-long/2addr p2, v0

    iput-wide p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$ReadBackStream;->pos:J

    :cond_15
    return p1
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.DfsInserter.Reader (org.eclipse.jgit.internal.storage.dfs.DfsInserter$Reader)
.class Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$Reader;
.super Lorg/eclipse/jgit/lib/ObjectReader;
.source "DfsInserter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Reader"
.end annotation


# instance fields
.field private final ctx:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

.field final synthetic this$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;


# direct methods
.method private constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;)V
    .registers 2

    .line 516
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$Reader;->this$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;

    invoke-direct {p0}, Lorg/eclipse/jgit/lib/ObjectReader;-><init>()V

    .line 517
    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->db:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->newReader()Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$Reader;->ctx:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$Reader;)V
    .registers 3

    .line 516
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$Reader;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;)V

    return-void
.end method

.method private inflate(Lorg/eclipse/jgit/transport/PackedObjectInfo;JI)[B
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    .line 587
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$Reader;->this$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->packOut:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$Reader;->ctx:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    invoke-virtual {v0, v1, p2, p3, p4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->inflate(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;JI)[B

    move-result-object p1
    :try_end_a
    .catch Ljava/util/zip/DataFormatException; {:try_start_0 .. :try_end_a} :catch_b

    return-object p1

    :catch_b
    move-exception p2

    .line 589
    new-instance p3, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 591
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p4

    iget-object p4, p4, Lorg/eclipse/jgit/internal/JGitText;->objectAtHasBadZlibStream:Ljava/lang/String;

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    .line 592
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->getOffset()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 593
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$Reader;->this$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;

    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->packDsc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    sget-object v1, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getFileName(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x1

    aput-object p1, v0, v1

    .line 590
    invoke-static {p4, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 589
    invoke-direct {p3, p1, p2}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p3
.end method


# virtual methods
.method public close()V
    .registers 2

    .line 616
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$Reader;->ctx:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->close()V

    return-void
.end method

.method public getCreatedFromInserter()Lorg/eclipse/jgit/lib/ObjectInserter;
    .registers 2

    .line 611
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$Reader;->this$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;

    return-object v0
.end method

.method public getShallowCommits()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 606
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$Reader;->ctx:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->getShallowCommits()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public has(Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 600
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$Reader;->this$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->objectMap:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    if-eqz v0, :cond_10

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$Reader;->this$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->objectMap:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->contains(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v0

    if-nez v0, :cond_1a

    .line 601
    :cond_10
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$Reader;->ctx:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->has(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1

    if-nez p1, :cond_1a

    const/4 p1, 0x0

    return p1

    :cond_1a
    const/4 p1, 0x1

    return p1
.end method

.method public newReader()Lorg/eclipse/jgit/lib/ObjectReader;
    .registers 2

    .line 521
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$Reader;->this$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->db:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->newReader()Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    move-result-object v0

    return-object v0
.end method

.method public open(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/ObjectLoader;
    .registers 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    .line 543
    iget-object v3, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$Reader;->this$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;

    iget-object v3, v3, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->objectMap:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    if-nez v3, :cond_13

    .line 544
    iget-object v3, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$Reader;->ctx:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    invoke-virtual {v3, v1, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->open(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v1

    return-object v1

    .line 546
    :cond_13
    iget-object v3, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$Reader;->this$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;

    iget-object v3, v3, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->objectMap:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-virtual {v3, v1}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->get(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/transport/PackedObjectInfo;

    if-nez v3, :cond_26

    .line 548
    iget-object v3, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$Reader;->ctx:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    invoke-virtual {v3, v1, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->open(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v1

    return-object v1

    .line 550
    :cond_26
    iget-object v4, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$Reader;->this$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;

    invoke-static {v4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->access$1(Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;)[B

    move-result-object v4

    .line 551
    iget-object v5, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$Reader;->this$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;

    iget-object v5, v5, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->packOut:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->getOffset()J

    move-result-wide v6

    const/4 v9, 0x0

    const/16 v10, 0x14

    move-object v8, v4

    invoke-virtual/range {v5 .. v10}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$PackStream;->read(J[BII)I

    move-result v5

    if-lez v5, :cond_ce

    const/4 v6, 0x0

    .line 555
    aget-byte v7, v4, v6

    and-int/lit16 v7, v7, 0xff

    shr-int/lit8 v8, v7, 0x4

    const/4 v9, 0x7

    and-int/lit8 v13, v8, 0x7

    const/4 v8, 0x6

    const/4 v10, 0x1

    if-eq v13, v8, :cond_b6

    if-eq v13, v9, :cond_b6

    const/4 v6, -0x1

    if-eq v2, v6, :cond_5e

    if-ne v13, v2, :cond_54

    goto :goto_5e

    .line 561
    :cond_54
    new-instance v3, Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;

    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-direct {v3, v1, v2}, Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;-><init>(Lorg/eclipse/jgit/lib/ObjectId;I)V

    throw v3

    :cond_5e
    :goto_5e
    and-int/lit8 v1, v7, 0xf

    int-to-long v1, v1

    const/4 v6, 0x4

    move-wide v14, v1

    :goto_63
    and-int/lit16 v1, v7, 0x80

    if-nez v1, :cond_9a

    .line 575
    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->getOffset()J

    move-result-wide v1

    int-to-long v4, v10

    add-long/2addr v1, v4

    .line 576
    iget-object v4, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$Reader;->ctx:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->getStreamFileThreshold()I

    move-result v4

    int-to-long v4, v4

    cmp-long v4, v14, v4

    if-gez v4, :cond_85

    long-to-int v4, v14

    .line 577
    invoke-direct {v0, v3, v1, v2, v4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$Reader;->inflate(Lorg/eclipse/jgit/transport/PackedObjectInfo;JI)[B

    move-result-object v4

    if-eqz v4, :cond_85

    .line 579
    new-instance v1, Lorg/eclipse/jgit/lib/ObjectLoader$SmallObject;

    invoke-direct {v1, v13, v4}, Lorg/eclipse/jgit/lib/ObjectLoader$SmallObject;-><init>(I[B)V

    return-object v1

    .line 581
    :cond_85
    new-instance v4, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$StreamLoader;

    iget-object v11, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$Reader;->this$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v12

    iget-object v3, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$Reader;->this$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;

    iget-object v3, v3, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->packKey:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    move-object v10, v4

    move-object/from16 v16, v3

    move-wide/from16 v17, v1

    invoke-direct/range {v10 .. v18}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$StreamLoader;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;Lorg/eclipse/jgit/lib/ObjectId;IJLorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J)V

    return-object v4

    :cond_9a
    if-ge v10, v5, :cond_aa

    add-int/lit8 v1, v10, 0x1

    .line 570
    aget-byte v2, v4, v10

    and-int/lit16 v7, v2, 0xff

    and-int/lit8 v2, v7, 0x7f

    int-to-long v10, v2

    shl-long/2addr v10, v6

    add-long/2addr v14, v10

    add-int/2addr v6, v9

    move v10, v1

    goto :goto_63

    .line 569
    :cond_aa
    new-instance v1, Ljava/io/EOFException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->unexpectedEofInPack:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 558
    :cond_b6
    new-instance v1, Ljava/io/IOException;

    .line 559
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->cannotReadBackDelta:Ljava/lang/String;

    new-array v3, v10, [Ljava/lang/Object;

    invoke-static {v13}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v6

    .line 558
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 553
    :cond_ce
    new-instance v1, Ljava/io/EOFException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->unexpectedEofInPack:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public resolve(Lorg/eclipse/jgit/lib/AbbreviatedObjectId;)Ljava/util/Collection;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/AbbreviatedObjectId;",
            ")",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 527
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$Reader;->ctx:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->resolve(Lorg/eclipse/jgit/lib/AbbreviatedObjectId;)Ljava/util/Collection;

    move-result-object v0

    .line 528
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$Reader;->this$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;

    iget-object v1, v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->objectList:Ljava/util/List;

    if-nez v1, :cond_d

    return-object v0

    .line 531
    :cond_d
    new-instance v1, Ljava/util/HashSet;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v2

    add-int/lit8 v2, v2, 0x2

    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(I)V

    .line 532
    invoke-interface {v1, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 533
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$Reader;->this$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->objectList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_23
    :goto_23
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_2a

    return-object v1

    :cond_2a
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/transport/PackedObjectInfo;

    .line 534
    invoke-virtual {p1, v2}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->prefixCompare(Lorg/eclipse/jgit/lib/AnyObjectId;)I

    move-result v3

    if-nez v3, :cond_23

    .line 535
    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_23
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.DfsInserter.StreamLoader (org.eclipse.jgit.internal.storage.dfs.DfsInserter$StreamLoader)
.class Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$StreamLoader;
.super Lorg/eclipse/jgit/lib/ObjectLoader;
.source "DfsInserter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "StreamLoader"
.end annotation


# instance fields
.field private final id:Lorg/eclipse/jgit/lib/ObjectId;

.field private final pos:J

.field private final size:J

.field private final srcPack:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

.field final synthetic this$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;

.field private final type:I


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;Lorg/eclipse/jgit/lib/ObjectId;IJLorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J)V
    .registers 9

    .line 629
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$StreamLoader;->this$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;

    .line 628
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/ObjectLoader;-><init>()V

    .line 630
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$StreamLoader;->id:Lorg/eclipse/jgit/lib/ObjectId;

    .line 631
    iput p3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$StreamLoader;->type:I

    .line 632
    iput-wide p4, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$StreamLoader;->size:J

    .line 633
    iput-object p6, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$StreamLoader;->srcPack:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    .line 634
    iput-wide p7, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$StreamLoader;->pos:J

    return-void
.end method


# virtual methods
.method public getCachedBytes()[B
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/LargeObjectException;
        }
    .end annotation

    .line 681
    new-instance v0, Lorg/eclipse/jgit/errors/LargeObjectException$ExceedsLimit;

    .line 682
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$StreamLoader;->this$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;

    iget-object v1, v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->db:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->getReaderOptions()Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;->getStreamFileThreshold()I

    move-result v1

    int-to-long v1, v1

    iget-wide v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$StreamLoader;->size:J

    .line 681
    invoke-direct {v0, v1, v2, v3, v4}, Lorg/eclipse/jgit/errors/LargeObjectException$ExceedsLimit;-><init>(JJ)V

    throw v0
.end method

.method public getSize()J
    .registers 3

    .line 671
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$StreamLoader;->size:J

    return-wide v0
.end method

.method public getType()I
    .registers 2

    .line 666
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$StreamLoader;->type:I

    return v0
.end method

.method public isLarge()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public openStream()Lorg/eclipse/jgit/lib/ObjectStream;
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 640
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$StreamLoader;->this$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->db:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->newReader()Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    move-result-object v7

    .line 641
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$StreamLoader;->srcPack:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$StreamLoader;->this$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;

    iget-object v1, v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;->packKey:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    if-eq v0, v1, :cond_25

    .line 645
    :try_start_10
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$StreamLoader;->id:Lorg/eclipse/jgit/lib/ObjectId;

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$StreamLoader;->type:I

    invoke-virtual {v7, v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->open(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectLoader;->openStream()Lorg/eclipse/jgit/lib/ObjectStream;

    move-result-object v0
    :try_end_1c
    .catchall {:try_start_10 .. :try_end_1c} :catchall_20

    .line 647
    invoke-virtual {v7}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->close()V

    return-object v0

    :catchall_20
    move-exception v0

    invoke-virtual {v7}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->close()V

    .line 648
    throw v0

    .line 652
    :cond_25
    invoke-virtual {v7}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->inflater()Ljava/util/zip/Inflater;

    move-result-object v0

    .line 653
    new-instance v8, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$StreamLoader$1;

    iget v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$StreamLoader;->type:I

    .line 654
    iget-wide v4, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$StreamLoader;->size:J

    new-instance v6, Ljava/io/BufferedInputStream;

    new-instance v1, Ljava/util/zip/InflaterInputStream;

    .line 655
    new-instance v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$ReadBackStream;

    iget-object v9, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$StreamLoader;->this$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;

    iget-wide v10, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$StreamLoader;->pos:J

    invoke-direct {v2, v9, v10, v11}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$ReadBackStream;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;J)V

    const/16 v9, 0x2000

    invoke-direct {v1, v2, v0, v9}, Ljava/util/zip/InflaterInputStream;-><init>(Ljava/io/InputStream;Ljava/util/zip/Inflater;I)V

    invoke-direct {v6, v1, v9}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    move-object v1, v8

    move-object v2, p0

    .line 653
    invoke-direct/range {v1 .. v7}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$StreamLoader$1;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$StreamLoader;IJLjava/io/InputStream;Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)V

    return-object v8
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.DfsInserter.StreamLoader.AnonymousClass1 (org.eclipse.jgit.internal.storage.dfs.DfsInserter$StreamLoader$1)
.class Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$StreamLoader$1;
.super Lorg/eclipse/jgit/lib/ObjectStream$Filter;
.source "DfsInserter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$StreamLoader;->openStream()Lorg/eclipse/jgit/lib/ObjectStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$StreamLoader;

.field private final synthetic val$ctx:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$StreamLoader;IJLjava/io/InputStream;Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)V
    .registers 7

    .line 653
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$StreamLoader$1;->this$1:Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$StreamLoader;

    iput-object p6, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$StreamLoader$1;->val$ctx:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    invoke-direct {p0, p2, p3, p4, p5}, Lorg/eclipse/jgit/lib/ObjectStream$Filter;-><init>(IJLjava/io/InputStream;)V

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

    .line 658
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter$StreamLoader$1;->val$ctx:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->close()V

    .line 659
    invoke-super {p0}, Lorg/eclipse/jgit/lib/ObjectStream$Filter;->close()V

    return-void
.end method
