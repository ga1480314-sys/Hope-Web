###### Class org.eclipse.jgit.internal.storage.file.PackInserter (org.eclipse.jgit.internal.storage.file.PackInserter)
.class public Lorg/eclipse/jgit/internal/storage/file/PackInserter;
.super Lorg/eclipse/jgit/lib/ObjectInserter;
.source "PackInserter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;,
        Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;
    }
.end annotation


# static fields
.field private static final INDEX_VERSION:I = 0x2


# instance fields
.field private cachedInflater:Ljava/util/zip/Inflater;

.field private checkExisting:Z

.field private compression:I

.field private final db:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

.field private objectList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/PackedObjectInfo;",
            ">;"
        }
    .end annotation
.end field

.field private objectMap:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/lib/ObjectIdOwnerMap<",
            "Lorg/eclipse/jgit/transport/PackedObjectInfo;",
            ">;"
        }
    .end annotation
.end field

.field private packOut:Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;

.field private pconfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

.field private rollback:Z

.field private tmpPack:Ljava/io/File;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;)V
    .registers 3

    .line 122
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/ObjectInserter;-><init>()V

    const/4 v0, 0x1

    .line 113
    iput-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->checkExisting:Z

    const/16 v0, 0x9

    .line 115
    iput v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->compression:I

    .line 123
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->db:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    .line 124
    new-instance v0, Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->getConfig()Lorg/eclipse/jgit/lib/Config;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/storage/pack/PackConfig;-><init>(Lorg/eclipse/jgit/lib/Config;)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->pconfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

    return-void
.end method

.method static synthetic access$0(Lorg/eclipse/jgit/internal/storage/file/PackInserter;)I
    .registers 1

    .line 115
    iget p0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->compression:I

    return p0
.end method

.method static synthetic access$1(Lorg/eclipse/jgit/internal/storage/file/PackInserter;)Ljava/util/List;
    .registers 1

    .line 110
    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->objectList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$2([BI)I
    .registers 2

    .line 239
    invoke-static {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->writePackHeader([BI)I

    move-result p0

    return p0
.end method

.method static synthetic access$3(Lorg/eclipse/jgit/internal/storage/file/PackInserter;)[B
    .registers 1

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->buffer()[B

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$4(Lorg/eclipse/jgit/internal/storage/file/PackInserter;)Lorg/eclipse/jgit/util/sha1/SHA1;
    .registers 1

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->digest()Lorg/eclipse/jgit/util/sha1/SHA1;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$5(Lorg/eclipse/jgit/internal/storage/file/PackInserter;)Ljava/util/zip/Inflater;
    .registers 1

    .line 384
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->inflater()Ljava/util/zip/Inflater;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$6(Lorg/eclipse/jgit/internal/storage/file/PackInserter;)Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;
    .registers 1

    .line 117
    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->packOut:Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;

    return-object p0
.end method

.method static synthetic access$7(Lorg/eclipse/jgit/internal/storage/file/PackInserter;)Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;
    .registers 1

    .line 108
    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->db:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    return-object p0
.end method

.method static synthetic access$8(Lorg/eclipse/jgit/internal/storage/file/PackInserter;)Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;
    .registers 1

    .line 111
    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->objectMap:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    return-object p0
.end method

.method static synthetic access$9(Lorg/eclipse/jgit/internal/storage/file/PackInserter;)Ljava/io/File;
    .registers 1

    .line 116
    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->tmpPack:Ljava/io/File;

    return-object p0
.end method

.method private beginObject(IJ)J
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 203
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->packOut:Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;

    if-nez v0, :cond_7

    .line 204
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->beginPack()V

    .line 206
    :cond_7
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->packOut:Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->getOffset()J

    move-result-wide v0

    .line 207
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->packOut:Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;

    invoke-virtual {v2, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->beginObject(IJ)V

    return-wide v0
.end method

.method private beginPack()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 228
    new-instance v0, Lorg/eclipse/jgit/util/BlockList;

    invoke-direct {v0}, Lorg/eclipse/jgit/util/BlockList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->objectList:Ljava/util/List;

    .line 229
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->objectMap:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    const/4 v0, 0x1

    .line 231
    iput-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->rollback:Z

    .line 232
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->db:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->getDirectory()Ljava/io/File;

    move-result-object v1

    const-string v2, "insert_"

    const-string v3, ".pack"

    invoke-static {v2, v3, v1}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->tmpPack:Ljava/io/File;

    .line 233
    new-instance v1, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->tmpPack:Ljava/io/File;

    invoke-direct {v1, p0, v2}, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;-><init>(Lorg/eclipse/jgit/internal/storage/file/PackInserter;Ljava/io/File;)V

    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->packOut:Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;

    .line 236
    iget-object v2, v1, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->hdrBuf:[B

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->packOut:Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;

    iget-object v3, v3, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->hdrBuf:[B

    invoke-static {v3, v0}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->writePackHeader([BI)I

    move-result v0

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3, v0}, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->write([BII)V

    return-void
.end method

.method private clear()V
    .registers 2

    const/4 v0, 0x0

    .line 378
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->objectList:Ljava/util/List;

    .line 379
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->objectMap:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    .line 380
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->tmpPack:Ljava/io/File;

    .line 381
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->packOut:Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;

    return-void
.end method

.method private computeName(Ljava/util/List;)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/PackedObjectInfo;",
            ">;)",
            "Lorg/eclipse/jgit/lib/ObjectId;"
        }
    .end annotation

    .line 334
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->digest()Lorg/eclipse/jgit/util/sha1/SHA1;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/sha1/SHA1;->reset()Lorg/eclipse/jgit/util/sha1/SHA1;

    move-result-object v0

    .line 335
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->buffer()[B

    move-result-object v1

    .line 336
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_10
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1f

    .line 340
    invoke-virtual {v0}, Lorg/eclipse/jgit/util/sha1/SHA1;->digest()[B

    move-result-object p1

    invoke-static {p1}, Lorg/eclipse/jgit/lib/ObjectId;->fromRaw([B)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1

    .line 336
    :cond_1f
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/transport/PackedObjectInfo;

    const/4 v3, 0x0

    .line 337
    invoke-virtual {v2, v1, v3}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->copyRawTo([BI)V

    const/16 v2, 0x14

    .line 338
    invoke-virtual {v0, v1, v3, v2}, Lorg/eclipse/jgit/util/sha1/SHA1;->update([BII)V

    goto :goto_10
.end method

.method private endObject(Lorg/eclipse/jgit/lib/ObjectId;J)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 5

    .line 212
    new-instance v0, Lorg/eclipse/jgit/transport/PackedObjectInfo;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/transport/PackedObjectInfo;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 213
    invoke-virtual {v0, p2, p3}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->setOffset(J)V

    .line 214
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->packOut:Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;

    iget-object p2, p2, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->crc32:Ljava/util/zip/CRC32;

    invoke-virtual {p2}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide p2

    long-to-int p2, p2

    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->setCRC(I)V

    .line 215
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->objectList:Ljava/util/List;

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 216
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->objectMap:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-virtual {p2, v0}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->addIfAbsent(Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;)Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    return-object p1
.end method

.method private static idxFor(Ljava/io/File;)Ljava/io/File;
    .registers 6

    .line 221
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    .line 222
    new-instance v1, Ljava/io/File;

    .line 223
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    .line 224
    new-instance v2, Ljava/lang/StringBuilder;

    const/16 v3, 0x2e

    invoke-virtual {v0, v3}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, ".idx"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 222
    invoke-direct {v1, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v1
.end method

.method private inflater()Ljava/util/zip/Inflater;
    .registers 2

    .line 385
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->cachedInflater:Ljava/util/zip/Inflater;

    if-nez v0, :cond_b

    .line 386
    invoke-static {}, Lorg/eclipse/jgit/lib/InflaterCache;->get()Ljava/util/zip/Inflater;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->cachedInflater:Ljava/util/zip/Inflater;

    goto :goto_e

    .line 388
    :cond_b
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->reset()V

    .line 390
    :goto_e
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->cachedInflater:Ljava/util/zip/Inflater;

    return-object v0
.end method

.method private static writePackHeader([BI)I
    .registers 5

    .line 240
    sget-object v0, Lorg/eclipse/jgit/lib/Constants;->PACK_SIGNATURE:[B

    const/4 v1, 0x0

    const/4 v2, 0x4

    invoke-static {v0, v1, p0, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 v0, 0x2

    .line 241
    invoke-static {p0, v2, v0}, Lorg/eclipse/jgit/util/NB;->encodeInt32([BII)V

    const/16 v0, 0x8

    .line 242
    invoke-static {p0, v0, p1}, Lorg/eclipse/jgit/util/NB;->encodeInt32([BII)V

    const/16 p0, 0xc

    return p0
.end method

.method private static writePackIndex(Ljava/io/File;[BLjava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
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

    const/4 v0, 0x0

    .line 327
    :try_start_1
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_18

    const/4 p0, 0x2

    .line 328
    :try_start_7
    invoke-static {v1, p0}, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;->createVersion(Ljava/io/OutputStream;I)Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;

    move-result-object p0

    .line 329
    invoke-virtual {p0, p2, p1}, Lorg/eclipse/jgit/internal/storage/file/PackIndexWriter;->write(Ljava/util/List;[B)V
    :try_end_e
    .catchall {:try_start_7 .. :try_end_e} :catchall_12

    .line 330
    :try_start_e
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    return-void

    :catchall_12
    move-exception p0

    move-object v0, p0

    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    throw v0
    :try_end_18
    .catchall {:try_start_e .. :try_end_18} :catchall_18

    :catchall_18
    move-exception p0

    if-eqz v0, :cond_21

    if-eq v0, p0, :cond_20

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_20
    move-object p0, v0

    :cond_21
    throw p0
.end method


# virtual methods
.method public checkExisting(Z)V
    .registers 2

    .line 136
    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->checkExisting:Z

    return-void
.end method

.method public close()V
    .registers 4

    const/4 v0, 0x0

    .line 347
    :try_start_1
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->packOut:Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_2e

    if-eqz v1, :cond_8

    .line 349
    :try_start_5
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_8} :catch_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_2e

    .line 354
    :catch_8
    :cond_8
    :try_start_8
    iget-boolean v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->rollback:Z

    if-eqz v1, :cond_1f

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->tmpPack:Ljava/io/File;
    :try_end_e
    .catchall {:try_start_8 .. :try_end_e} :catchall_2e

    if-eqz v1, :cond_1f

    .line 356
    :try_start_10
    invoke-static {v1}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;)V
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_13} :catch_13
    .catchall {:try_start_10 .. :try_end_13} :catchall_2e

    .line 361
    :catch_13
    :try_start_13
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->tmpPack:Ljava/io/File;

    invoke-static {v1}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->idxFor(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;)V
    :try_end_1c
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_1c} :catch_1c
    .catchall {:try_start_13 .. :try_end_1c} :catchall_2e

    :catch_1c
    const/4 v1, 0x0

    .line 365
    :try_start_1d
    iput-boolean v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->rollback:Z
    :try_end_1f
    .catchall {:try_start_1d .. :try_end_1f} :catchall_2e

    .line 368
    :cond_1f
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->clear()V

    .line 370
    :try_start_22
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->cachedInflater:Ljava/util/zip/Inflater;

    invoke-static {v1}, Lorg/eclipse/jgit/lib/InflaterCache;->release(Ljava/util/zip/Inflater;)V
    :try_end_27
    .catchall {:try_start_22 .. :try_end_27} :catchall_2a

    .line 372
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->cachedInflater:Ljava/util/zip/Inflater;

    return-void

    :catchall_2a
    move-exception v1

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->cachedInflater:Ljava/util/zip/Inflater;

    .line 373
    throw v1

    :catchall_2e
    move-exception v1

    .line 368
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->clear()V

    .line 370
    :try_start_32
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->cachedInflater:Ljava/util/zip/Inflater;

    invoke-static {v2}, Lorg/eclipse/jgit/lib/InflaterCache;->release(Ljava/util/zip/Inflater;)V
    :try_end_37
    .catchall {:try_start_32 .. :try_end_37} :catchall_3a

    .line 372
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->cachedInflater:Ljava/util/zip/Inflater;

    .line 374
    throw v1

    :catchall_3a
    move-exception v1

    .line 372
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->cachedInflater:Ljava/util/zip/Inflater;

    .line 373
    throw v1
.end method

.method public flush()V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 261
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->tmpPack:Ljava/io/File;

    if-nez v0, :cond_5

    return-void

    .line 265
    :cond_5
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->packOut:Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;

    if-eqz v0, :cond_da

    const/4 v1, 0x0

    .line 271
    :try_start_a
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->finishPack()[B

    move-result-object v0
    :try_end_e
    .catchall {:try_start_a .. :try_end_e} :catchall_d6

    .line 273
    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->packOut:Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;

    .line 276
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->objectList:Ljava/util/List;

    invoke-static {v1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 277
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->tmpPack:Ljava/io/File;

    invoke-static {v1}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->idxFor(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    .line 278
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->objectList:Ljava/util/List;

    invoke-static {v1, v0, v2}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->writePackIndex(Ljava/io/File;[BLjava/util/List;)V

    .line 280
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/PackFile;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->db:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->getPackDirectory()Ljava/io/File;

    move-result-object v2

    .line 281
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->objectList:Ljava/util/List;

    invoke-direct {p0, v3}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->computeName(Ljava/util/List;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    sget-object v4, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    .line 280
    invoke-direct {v0, v2, v3, v4}, Lorg/eclipse/jgit/internal/storage/file/PackFile;-><init>(Ljava/io/File;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)V

    .line 282
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->db:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->closeAllPackHandles(Ljava/io/File;)V

    .line 283
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->tmpPack:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->setReadOnly()Z

    .line 284
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->tmpPack:Ljava/io/File;

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/nio/file/CopyOption;

    sget-object v5, Ljava/nio/file/StandardCopyOption;->ATOMIC_MOVE:Ljava/nio/file/StandardCopyOption;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-static {v2, v0, v4}, Lorg/eclipse/jgit/util/FileUtils;->rename(Ljava/io/File;Ljava/io/File;[Ljava/nio/file/CopyOption;)V

    .line 286
    sget-object v2, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->create(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/file/PackFile;

    move-result-object v2

    .line 287
    invoke-virtual {v1}, Ljava/io/File;->setReadOnly()Z

    :try_start_53
    new-array v4, v3, [Ljava/nio/file/CopyOption;

    .line 289
    sget-object v5, Ljava/nio/file/StandardCopyOption;->ATOMIC_MOVE:Ljava/nio/file/StandardCopyOption;

    aput-object v5, v4, v6

    invoke-static {v1, v2, v4}, Lorg/eclipse/jgit/util/FileUtils;->rename(Ljava/io/File;Ljava/io/File;[Ljava/nio/file/CopyOption;)V
    :try_end_5c
    .catch Ljava/io/IOException; {:try_start_53 .. :try_end_5c} :catch_92

    .line 306
    :try_start_5c
    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->save(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    move-result-object v1

    .line 307
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->pconfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->size()J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Lorg/eclipse/jgit/storage/pack/PackConfig;->doWaitPreventRacyPack(J)Z

    move-result v2

    if-eqz v2, :cond_6f

    .line 308
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->waitUntilNotRacy()V
    :try_end_6f
    .catch Ljava/lang/InterruptedException; {:try_start_5c .. :try_end_6f} :catch_70

    :cond_6f
    move v3, v6

    .line 314
    :catch_70
    :try_start_70
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->db:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->openPack(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/file/Pack;

    .line 315
    iput-boolean v6, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->rollback:Z
    :try_end_77
    .catchall {:try_start_70 .. :try_end_77} :catchall_84

    .line 317
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->clear()V

    if-eqz v3, :cond_83

    .line 320
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :cond_83
    return-void

    :catchall_84
    move-exception v0

    .line 317
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->clear()V

    if-eqz v3, :cond_91

    .line 320
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    .line 322
    :cond_91
    throw v0

    :catch_92
    move-exception v0

    .line 291
    new-instance v4, Ljava/io/File;

    .line 292
    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getParentFile()Ljava/io/File;

    move-result-object v5

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v8, ".new"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 291
    invoke-direct {v4, v5, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :try_start_b3
    new-array v5, v3, [Ljava/nio/file/CopyOption;

    .line 294
    sget-object v7, Ljava/nio/file/StandardCopyOption;->ATOMIC_MOVE:Ljava/nio/file/StandardCopyOption;

    aput-object v7, v5, v6

    invoke-static {v1, v4, v5}, Lorg/eclipse/jgit/util/FileUtils;->rename(Ljava/io/File;Ljava/io/File;[Ljava/nio/file/CopyOption;)V
    :try_end_bc
    .catch Ljava/io/IOException; {:try_start_b3 .. :try_end_bc} :catch_be

    move-object v1, v4

    goto :goto_bf

    :catch_be
    move-exception v0

    .line 299
    :goto_bf
    new-instance v4, Ljava/io/IOException;

    .line 300
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v5

    iget-object v5, v5, Lorg/eclipse/jgit/internal/JGitText;->panicCantRenameIndexFile:Ljava/lang/String;

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v1, v7, v6

    aput-object v2, v7, v3

    .line 299
    invoke-static {v5, v7}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v4, v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v4

    :catchall_d6
    move-exception v0

    .line 273
    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->packOut:Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;

    .line 274
    throw v0

    .line 266
    :cond_da
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0
.end method

.method getBufferSize()I
    .registers 2

    .line 150
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->buffer()[B

    move-result-object v0

    array-length v0, v0

    return v0
.end method

.method public insert(IJLjava/io/InputStream;)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 176
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->buffer()[B

    move-result-object v0

    .line 177
    array-length v1, v0

    int-to-long v1, v1

    cmp-long v1, p2, v1

    const/4 v2, 0x0

    if-gtz v1, :cond_14

    long-to-int p2, p2

    .line 178
    invoke-static {p4, v0, v2, p2}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/InputStream;[BII)V

    .line 179
    invoke-virtual {p0, p1, v0, v2, p2}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->insert(I[BII)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1

    .line 182
    :cond_14
    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->beginObject(IJ)J

    move-result-wide v3

    .line 183
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->digest()Lorg/eclipse/jgit/util/sha1/SHA1;

    move-result-object v1

    .line 184
    invoke-static {p1}, Lorg/eclipse/jgit/lib/Constants;->encodedTypeString(I)[B

    move-result-object p1

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/util/sha1/SHA1;->update([B)V

    const/16 p1, 0x20

    .line 185
    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/util/sha1/SHA1;->update(B)V

    .line 186
    invoke-static {p2, p3}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(J)[B

    move-result-object p1

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/util/sha1/SHA1;->update([B)V

    .line 187
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/util/sha1/SHA1;->update(B)V

    :goto_32
    const-wide/16 v5, 0x0

    cmp-long p1, v5, p2

    if-ltz p1, :cond_48

    .line 198
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->packOut:Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;

    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->compress:Ljava/util/zip/DeflaterOutputStream;

    invoke-virtual {p1}, Ljava/util/zip/DeflaterOutputStream;->finish()V

    .line 199
    invoke-virtual {v1}, Lorg/eclipse/jgit/util/sha1/SHA1;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    invoke-direct {p0, p1, v3, v4}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->endObject(Lorg/eclipse/jgit/lib/ObjectId;J)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1

    .line 190
    :cond_48
    array-length p1, v0

    int-to-long v5, p1

    invoke-static {v5, v6, p2, p3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    long-to-int p1, v5

    invoke-virtual {p4, v0, v2, p1}, Ljava/io/InputStream;->read([BII)I

    move-result p1

    if-lez p1, :cond_62

    .line 194
    invoke-virtual {v1, v0, v2, p1}, Lorg/eclipse/jgit/util/sha1/SHA1;->update([BII)V

    .line 195
    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->packOut:Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;

    iget-object v5, v5, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->compress:Ljava/util/zip/DeflaterOutputStream;

    invoke-virtual {v5, v0, v2, p1}, Ljava/util/zip/DeflaterOutputStream;->write([BII)V

    int-to-long v5, p1

    sub-long/2addr p2, v5

    goto :goto_32

    .line 192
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

    .line 157
    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->idFor(I[BII)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    .line 158
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->objectMap:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    if-eqz v1, :cond_f

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->contains(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v1

    if-eqz v1, :cond_f

    return-object v0

    .line 162
    :cond_f
    iget-boolean v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->checkExisting:Z

    if-eqz v1, :cond_1c

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->db:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->hasPackedObject(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v1

    if-eqz v1, :cond_1c

    return-object v0

    :cond_1c
    int-to-long v1, p4

    .line 166
    invoke-direct {p0, p1, v1, v2}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->beginObject(IJ)J

    move-result-wide v1

    .line 167
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->packOut:Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;

    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->compress:Ljava/util/zip/DeflaterOutputStream;

    invoke-virtual {p1, p2, p3, p4}, Ljava/util/zip/DeflaterOutputStream;->write([BII)V

    .line 168
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->packOut:Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;

    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->compress:Ljava/util/zip/DeflaterOutputStream;

    invoke-virtual {p1}, Ljava/util/zip/DeflaterOutputStream;->finish()V

    .line 169
    invoke-direct {p0, v0, v1, v2}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->endObject(Lorg/eclipse/jgit/lib/ObjectId;J)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1
.end method

.method public newPackParser(Ljava/io/InputStream;)Lorg/eclipse/jgit/transport/PackParser;
    .registers 2

    .line 249
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public newReader()Lorg/eclipse/jgit/lib/ObjectReader;
    .registers 3

    .line 255
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;-><init>(Lorg/eclipse/jgit/internal/storage/file/PackInserter;Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;)V

    return-object v0
.end method

.method public setCompressionLevel(I)V
    .registers 2

    .line 146
    iput p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->compression:I

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.file.PackInserter.PackStream (org.eclipse.jgit.internal.storage.file.PackInserter$PackStream)
.class Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;
.super Ljava/io/OutputStream;
.source "PackInserter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/PackInserter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PackStream"
.end annotation


# instance fields
.field private atEnd:Z

.field final compress:Ljava/util/zip/DeflaterOutputStream;

.field final crc32:Ljava/util/zip/CRC32;

.field private final deflater:Ljava/util/zip/Deflater;

.field private final file:Ljava/io/RandomAccessFile;

.field final hdrBuf:[B

.field private final out:Lorg/eclipse/jgit/util/io/CountingOutputStream;

.field final synthetic this$0:Lorg/eclipse/jgit/internal/storage/file/PackInserter;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/PackInserter;Ljava/io/File;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 418
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->this$0:Lorg/eclipse/jgit/internal/storage/file/PackInserter;

    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    .line 419
    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v1, "rw"

    invoke-direct {v0, p2, v1}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->file:Ljava/io/RandomAccessFile;

    .line 420
    new-instance p2, Lorg/eclipse/jgit/util/io/CountingOutputStream;

    new-instance v1, Ljava/io/FileOutputStream;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->getFD()Ljava/io/FileDescriptor;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/FileDescriptor;)V

    invoke-direct {p2, v1}, Lorg/eclipse/jgit/util/io/CountingOutputStream;-><init>(Ljava/io/OutputStream;)V

    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->out:Lorg/eclipse/jgit/util/io/CountingOutputStream;

    .line 421
    new-instance p2, Ljava/util/zip/Deflater;

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->access$0(Lorg/eclipse/jgit/internal/storage/file/PackInserter;)I

    move-result p1

    invoke-direct {p2, p1}, Ljava/util/zip/Deflater;-><init>(I)V

    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->deflater:Ljava/util/zip/Deflater;

    .line 422
    new-instance p1, Ljava/util/zip/DeflaterOutputStream;

    const/16 v0, 0x2000

    invoke-direct {p1, p0, p2, v0}, Ljava/util/zip/DeflaterOutputStream;-><init>(Ljava/io/OutputStream;Ljava/util/zip/Deflater;I)V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->compress:Ljava/util/zip/DeflaterOutputStream;

    const/16 p1, 0x20

    new-array p1, p1, [B

    .line 423
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->hdrBuf:[B

    .line 424
    new-instance p1, Ljava/util/zip/CRC32;

    invoke-direct {p1}, Ljava/util/zip/CRC32;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->crc32:Ljava/util/zip/CRC32;

    const/4 p1, 0x1

    .line 425
    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->atEnd:Z

    return-void
.end method

.method static synthetic access$0(Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;)Ljava/io/RandomAccessFile;
    .registers 1

    .line 412
    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->file:Ljava/io/RandomAccessFile;

    return-object p0
.end method

.method static synthetic access$1(Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;Z)V
    .registers 2

    .line 416
    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->atEnd:Z

    return-void
.end method

.method private encodeTypeSize(IJ)I
    .registers 20

    move-object/from16 v0, p0

    const/4 v1, 0x4

    ushr-long v2, p2, v1

    .line 450
    iget-object v4, v0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->hdrBuf:[B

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

    .line 455
    iget-object v4, v0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->hdrBuf:[B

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

.method private setInput(JLjava/util/zip/Inflater;[B)I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 542
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->file:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v0

    cmp-long v0, v0, p1

    if-eqz v0, :cond_d

    .line 543
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->seek(J)V

    .line 545
    :cond_d
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->file:Ljava/io/RandomAccessFile;

    invoke-virtual {p1, p4}, Ljava/io/RandomAccessFile;->read([B)I

    move-result p1

    if-ltz p1, :cond_1a

    const/4 p2, 0x0

    .line 549
    invoke-virtual {p3, p4, p2, p1}, Ljava/util/zip/Inflater;->setInput([BII)V

    return p1

    .line 547
    :cond_1a
    new-instance p1, Ljava/io/EOFException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->unexpectedEofInPack:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method beginObject(IJ)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 443
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->crc32:Ljava/util/zip/CRC32;

    invoke-virtual {v0}, Ljava/util/zip/CRC32;->reset()V

    .line 444
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->deflater:Ljava/util/zip/Deflater;

    invoke-virtual {v0}, Ljava/util/zip/Deflater;->reset()V

    .line 445
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->hdrBuf:[B

    const/4 v1, 0x0

    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->encodeTypeSize(IJ)I

    move-result p1

    invoke-virtual {p0, v0, v1, p1}, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->write([BII)V

    return-void
.end method

.method public close()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 507
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->deflater:Ljava/util/zip/Deflater;

    invoke-virtual {v0}, Ljava/util/zip/Deflater;->end()V

    .line 509
    :try_start_5
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->out:Lorg/eclipse/jgit/util/io/CountingOutputStream;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/io/CountingOutputStream;->close()V
    :try_end_a
    .catchall {:try_start_5 .. :try_end_a} :catchall_10

    .line 511
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->file:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

    return-void

    :catchall_10
    move-exception v0

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->file:Ljava/io/RandomAccessFile;

    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    .line 512
    throw v0
.end method

.method finishPack()[B
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 484
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->file:Ljava/io/RandomAccessFile;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 485
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->out:Lorg/eclipse/jgit/util/io/CountingOutputStream;

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->hdrBuf:[B

    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->this$0:Lorg/eclipse/jgit/internal/storage/file/PackInserter;

    invoke-static {v4}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->access$1(Lorg/eclipse/jgit/internal/storage/file/PackInserter;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-static {v3, v4}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->access$2([BI)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v0, v3, v5, v4}, Lorg/eclipse/jgit/util/io/CountingOutputStream;->write([BII)V

    .line 487
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->this$0:Lorg/eclipse/jgit/internal/storage/file/PackInserter;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->access$3(Lorg/eclipse/jgit/internal/storage/file/PackInserter;)[B

    move-result-object v0

    .line 488
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->this$0:Lorg/eclipse/jgit/internal/storage/file/PackInserter;

    invoke-static {v3}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->access$4(Lorg/eclipse/jgit/internal/storage/file/PackInserter;)Lorg/eclipse/jgit/util/sha1/SHA1;

    move-result-object v3

    invoke-virtual {v3}, Lorg/eclipse/jgit/util/sha1/SHA1;->reset()Lorg/eclipse/jgit/util/sha1/SHA1;

    move-result-object v3

    .line 489
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->file:Ljava/io/RandomAccessFile;

    invoke-virtual {v4, v1, v2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 491
    :goto_32
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->file:Ljava/io/RandomAccessFile;

    invoke-virtual {v1, v0}, Ljava/io/RandomAccessFile;->read([B)I

    move-result v1

    if-gez v1, :cond_48

    .line 497
    invoke-virtual {v3}, Lorg/eclipse/jgit/util/sha1/SHA1;->digest()[B

    move-result-object v0

    .line 498
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->out:Lorg/eclipse/jgit/util/io/CountingOutputStream;

    array-length v2, v0

    invoke-virtual {v1, v0, v5, v2}, Lorg/eclipse/jgit/util/io/CountingOutputStream;->write([BII)V
    :try_end_44
    .catchall {:try_start_0 .. :try_end_44} :catchall_4c

    .line 501
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->close()V

    return-object v0

    .line 495
    :cond_48
    :try_start_48
    invoke-virtual {v3, v0, v5, v1}, Lorg/eclipse/jgit/util/sha1/SHA1;->update([BII)V
    :try_end_4b
    .catchall {:try_start_48 .. :try_end_4b} :catchall_4c

    goto :goto_32

    :catchall_4c
    move-exception v0

    .line 501
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->close()V

    .line 502
    throw v0
.end method

.method getOffset()J
    .registers 3

    .line 434
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->out:Lorg/eclipse/jgit/util/io/CountingOutputStream;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/io/CountingOutputStream;->getCount()J

    move-result-wide v0

    return-wide v0
.end method

.method inflate(JI)[B
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/util/zip/DataFormatException;
        }
    .end annotation

    .line 518
    :try_start_0
    new-array v0, p3, [B
    :try_end_2
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_2} :catch_39

    .line 523
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->this$0:Lorg/eclipse/jgit/internal/storage/file/PackInserter;

    invoke-static {v1}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->access$3(Lorg/eclipse/jgit/internal/storage/file/PackInserter;)[B

    move-result-object v1

    .line 524
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->this$0:Lorg/eclipse/jgit/internal/storage/file/PackInserter;

    invoke-static {v2}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->access$5(Lorg/eclipse/jgit/internal/storage/file/PackInserter;)Ljava/util/zip/Inflater;

    move-result-object v2

    .line 525
    invoke-direct {p0, p1, p2, v2, v1}, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->setInput(JLjava/util/zip/Inflater;[B)I

    move-result v3

    int-to-long v3, v3

    add-long/2addr p1, v3

    const/4 v3, 0x0

    :goto_15
    sub-int v4, p3, v3

    .line 527
    invoke-virtual {v2, v0, v3, v4}, Ljava/util/zip/Inflater;->inflate([BII)I

    move-result v4

    add-int/2addr v3, v4

    .line 529
    invoke-virtual {v2}, Ljava/util/zip/Inflater;->finished()Z

    move-result v5

    if-eqz v5, :cond_23

    return-object v0

    .line 532
    :cond_23
    invoke-virtual {v2}, Ljava/util/zip/Inflater;->needsInput()Z

    move-result v5

    if-eqz v5, :cond_30

    .line 533
    invoke-direct {p0, p1, p2, v2, v1}, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->setInput(JLjava/util/zip/Inflater;[B)I

    move-result v4

    int-to-long v4, v4

    add-long/2addr p1, v4

    goto :goto_15

    :cond_30
    if-eqz v4, :cond_33

    goto :goto_15

    .line 535
    :cond_33
    new-instance p1, Ljava/util/zip/DataFormatException;

    invoke-direct {p1}, Ljava/util/zip/DataFormatException;-><init>()V

    throw p1

    :catch_39
    const/4 p1, 0x0

    return-object p1
.end method

.method seek(J)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 438
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->file:Ljava/io/RandomAccessFile;

    invoke-virtual {v0, p1, p2}, Ljava/io/RandomAccessFile;->seek(J)V

    const/4 p1, 0x0

    .line 439
    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->atEnd:Z

    return-void
.end method

.method public write(I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 463
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->hdrBuf:[B

    int-to-byte p1, p1

    const/4 v1, 0x0

    aput-byte p1, v0, v1

    const/4 p1, 0x1

    .line 464
    invoke-virtual {p0, v0, v1, p1}, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->write([BII)V

    return-void
.end method

.method public write([BII)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 469
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->crc32:Ljava/util/zip/CRC32;

    invoke-virtual {v0, p1, p2, p3}, Ljava/util/zip/CRC32;->update([BII)V

    .line 470
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->atEnd:Z

    if-nez v0, :cond_15

    .line 471
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->file:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/io/RandomAccessFile;->seek(J)V

    const/4 v0, 0x1

    .line 472
    iput-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->atEnd:Z

    .line 474
    :cond_15
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->out:Lorg/eclipse/jgit/util/io/CountingOutputStream;

    invoke-virtual {v0, p1, p2, p3}, Lorg/eclipse/jgit/util/io/CountingOutputStream;->write([BII)V

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.file.PackInserter.Reader (org.eclipse.jgit.internal.storage.file.PackInserter$Reader)
.class Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;
.super Lorg/eclipse/jgit/lib/ObjectReader;
.source "PackInserter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/PackInserter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Reader"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader$StreamLoader;
    }
.end annotation


# instance fields
.field private final ctx:Lorg/eclipse/jgit/lib/ObjectReader;

.field final synthetic this$0:Lorg/eclipse/jgit/internal/storage/file/PackInserter;


# direct methods
.method private constructor <init>(Lorg/eclipse/jgit/internal/storage/file/PackInserter;)V
    .registers 2

    .line 557
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;->this$0:Lorg/eclipse/jgit/internal/storage/file/PackInserter;

    invoke-direct {p0}, Lorg/eclipse/jgit/lib/ObjectReader;-><init>()V

    .line 558
    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->access$7(Lorg/eclipse/jgit/internal/storage/file/PackInserter;)Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->newReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;->ctx:Lorg/eclipse/jgit/lib/ObjectReader;

    .line 559
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectReader;->getStreamFileThreshold()I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;->setStreamFileThreshold(I)V

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/internal/storage/file/PackInserter;Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;)V
    .registers 3

    .line 557
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;-><init>(Lorg/eclipse/jgit/internal/storage/file/PackInserter;)V

    return-void
.end method

.method static synthetic access$1(Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;)Lorg/eclipse/jgit/internal/storage/file/PackInserter;
    .registers 1

    .line 554
    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;->this$0:Lorg/eclipse/jgit/internal/storage/file/PackInserter;

    return-object p0
.end method

.method private inflate(Lorg/eclipse/jgit/transport/PackedObjectInfo;JI)[B
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    .line 645
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;->this$0:Lorg/eclipse/jgit/internal/storage/file/PackInserter;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->access$6(Lorg/eclipse/jgit/internal/storage/file/PackInserter;)Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;

    move-result-object v0

    invoke-virtual {v0, p2, p3, p4}, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->inflate(JI)[B

    move-result-object p1
    :try_end_a
    .catch Ljava/util/zip/DataFormatException; {:try_start_0 .. :try_end_a} :catch_b

    return-object p1

    :catch_b
    move-exception p2

    .line 647
    new-instance p3, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 649
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p4

    iget-object p4, p4, Lorg/eclipse/jgit/internal/JGitText;->objectAtHasBadZlibStream:Ljava/lang/String;

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    .line 650
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->getOffset()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 651
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;->this$0:Lorg/eclipse/jgit/internal/storage/file/PackInserter;

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->access$9(Lorg/eclipse/jgit/internal/storage/file/PackInserter;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x1

    aput-object p1, v0, v1

    .line 648
    invoke-static {p4, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 647
    invoke-direct {p3, p1, p2}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p3
.end method


# virtual methods
.method public close()V
    .registers 2

    .line 663
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;->ctx:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V

    return-void
.end method

.method public getCreatedFromInserter()Lorg/eclipse/jgit/lib/ObjectInserter;
    .registers 2

    .line 569
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;->this$0:Lorg/eclipse/jgit/internal/storage/file/PackInserter;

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

    .line 658
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;->ctx:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectReader;->getShallowCommits()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public newReader()Lorg/eclipse/jgit/lib/ObjectReader;
    .registers 2

    .line 564
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;->this$0:Lorg/eclipse/jgit/internal/storage/file/PackInserter;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->access$7(Lorg/eclipse/jgit/internal/storage/file/PackInserter;)Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->newReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v0

    return-object v0
.end method

.method public open(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/ObjectLoader;
    .registers 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    move-object v7, p0

    move-object/from16 v0, p1

    move/from16 v1, p2

    .line 594
    iget-object v2, v7, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;->this$0:Lorg/eclipse/jgit/internal/storage/file/PackInserter;

    invoke-static {v2}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->access$8(Lorg/eclipse/jgit/internal/storage/file/PackInserter;)Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    move-result-object v2

    if-nez v2, :cond_14

    .line 595
    iget-object v2, v7, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;->ctx:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {v2, v0, v1}, Lorg/eclipse/jgit/lib/ObjectReader;->open(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v0

    return-object v0

    .line 598
    :cond_14
    iget-object v2, v7, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;->this$0:Lorg/eclipse/jgit/internal/storage/file/PackInserter;

    invoke-static {v2}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->access$8(Lorg/eclipse/jgit/internal/storage/file/PackInserter;)Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    move-result-object v2

    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->get(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/transport/PackedObjectInfo;

    if-nez v2, :cond_29

    .line 600
    iget-object v2, v7, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;->ctx:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {v2, v0, v1}, Lorg/eclipse/jgit/lib/ObjectReader;->open(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v0

    return-object v0

    .line 603
    :cond_29
    iget-object v3, v7, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;->this$0:Lorg/eclipse/jgit/internal/storage/file/PackInserter;

    invoke-static {v3}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->access$3(Lorg/eclipse/jgit/internal/storage/file/PackInserter;)[B

    move-result-object v3

    .line 604
    iget-object v4, v7, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;->this$0:Lorg/eclipse/jgit/internal/storage/file/PackInserter;

    invoke-static {v4}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->access$6(Lorg/eclipse/jgit/internal/storage/file/PackInserter;)Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;

    move-result-object v4

    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->getOffset()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->seek(J)V

    .line 605
    iget-object v4, v7, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;->this$0:Lorg/eclipse/jgit/internal/storage/file/PackInserter;

    invoke-static {v4}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->access$6(Lorg/eclipse/jgit/internal/storage/file/PackInserter;)Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;

    move-result-object v4

    invoke-static {v4}, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->access$0(Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;)Ljava/io/RandomAccessFile;

    move-result-object v4

    const/16 v5, 0x14

    const/4 v6, 0x0

    invoke-virtual {v4, v3, v6, v5}, Ljava/io/RandomAccessFile;->read([BII)I

    move-result v4

    if-lez v4, :cond_d6

    .line 610
    aget-byte v5, v3, v6

    and-int/lit16 v5, v5, 0xff

    shr-int/lit8 v8, v5, 0x4

    const/4 v9, 0x7

    and-int/2addr v8, v9

    const/4 v10, 0x6

    const/4 v11, 0x1

    if-eq v8, v10, :cond_be

    if-eq v8, v9, :cond_be

    const/4 v6, -0x1

    if-eq v1, v6, :cond_6d

    if-ne v8, v1, :cond_63

    goto :goto_6d

    .line 617
    :cond_63
    new-instance v2, Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;

    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-direct {v2, v0, v1}, Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;-><init>(Lorg/eclipse/jgit/lib/ObjectId;I)V

    throw v2

    :cond_6d
    :goto_6d
    and-int/lit8 v0, v5, 0xf

    int-to-long v0, v0

    const/4 v6, 0x4

    move-wide v13, v0

    move v0, v5

    move v1, v6

    move-wide v5, v13

    :goto_75
    and-int/lit16 v0, v0, 0x80

    if-nez v0, :cond_a1

    .line 632
    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->getOffset()J

    move-result-wide v0

    int-to-long v3, v11

    add-long v9, v0, v3

    .line 633
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;->getStreamFileThreshold()I

    move-result v0

    int-to-long v0, v0

    cmp-long v0, v5, v0

    if-gez v0, :cond_96

    long-to-int v0, v5

    .line 634
    invoke-direct {p0, v2, v9, v10, v0}, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;->inflate(Lorg/eclipse/jgit/transport/PackedObjectInfo;JI)[B

    move-result-object v0

    if-eqz v0, :cond_96

    .line 636
    new-instance v1, Lorg/eclipse/jgit/lib/ObjectLoader$SmallObject;

    invoke-direct {v1, v8, v0}, Lorg/eclipse/jgit/lib/ObjectLoader$SmallObject;-><init>(I[B)V

    return-object v1

    .line 639
    :cond_96
    new-instance v11, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader$StreamLoader;

    move-object v0, v11

    move-object v1, p0

    move v2, v8

    move-wide v3, v5

    move-wide v5, v9

    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader$StreamLoader;-><init>(Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;IJJ)V

    return-object v11

    :cond_a1
    if-ge v11, v4, :cond_b2

    add-int/lit8 v0, v11, 0x1

    .line 627
    aget-byte v10, v3, v11

    and-int/lit16 v10, v10, 0xff

    and-int/lit8 v11, v10, 0x7f

    int-to-long v11, v11

    shl-long/2addr v11, v1

    add-long/2addr v5, v11

    add-int/2addr v1, v9

    move v11, v0

    move v0, v10

    goto :goto_75

    .line 625
    :cond_b2
    new-instance v0, Ljava/io/EOFException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->unexpectedEofInPack:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 613
    :cond_be
    new-instance v0, Ljava/io/IOException;

    .line 614
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->cannotReadBackDelta:Ljava/lang/String;

    new-array v2, v11, [Ljava/lang/Object;

    invoke-static {v8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v6

    .line 613
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 607
    :cond_d6
    new-instance v0, Ljava/io/EOFException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->unexpectedEofInPack:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v0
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

    .line 575
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;->ctx:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/ObjectReader;->resolve(Lorg/eclipse/jgit/lib/AbbreviatedObjectId;)Ljava/util/Collection;

    move-result-object v0

    .line 576
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;->this$0:Lorg/eclipse/jgit/internal/storage/file/PackInserter;

    invoke-static {v1}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->access$1(Lorg/eclipse/jgit/internal/storage/file/PackInserter;)Ljava/util/List;

    move-result-object v1

    if-nez v1, :cond_f

    return-object v0

    .line 580
    :cond_f
    new-instance v1, Ljava/util/HashSet;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v2

    add-int/lit8 v2, v2, 0x2

    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(I)V

    .line 581
    invoke-interface {v1, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 582
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;->this$0:Lorg/eclipse/jgit/internal/storage/file/PackInserter;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->access$1(Lorg/eclipse/jgit/internal/storage/file/PackInserter;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_27
    :goto_27
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_2e

    return-object v1

    :cond_2e
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/transport/PackedObjectInfo;

    .line 583
    invoke-virtual {p1, v2}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->prefixCompare(Lorg/eclipse/jgit/lib/AnyObjectId;)I

    move-result v3

    if-nez v3, :cond_27

    .line 584
    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/PackedObjectInfo;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_27
.end method

###### Class org.eclipse.jgit.internal.storage.file.PackInserter.Reader.StreamLoader (org.eclipse.jgit.internal.storage.file.PackInserter$Reader$StreamLoader)
.class Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader$StreamLoader;
.super Lorg/eclipse/jgit/lib/ObjectLoader;
.source "PackInserter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "StreamLoader"
.end annotation


# instance fields
.field private final pos:J

.field private final size:J

.field final synthetic this$1:Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;

.field private final type:I


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;IJJ)V
    .registers 7

    .line 671
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader$StreamLoader;->this$1:Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;

    invoke-direct {p0}, Lorg/eclipse/jgit/lib/ObjectLoader;-><init>()V

    .line 672
    iput p2, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader$StreamLoader;->type:I

    .line 673
    iput-wide p3, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader$StreamLoader;->size:J

    .line 674
    iput-wide p5, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader$StreamLoader;->pos:J

    return-void
.end method

.method static synthetic access$0(Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader$StreamLoader;)Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;
    .registers 1

    .line 666
    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader$StreamLoader;->this$1:Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;

    return-object p0
.end method


# virtual methods
.method public getCachedBytes()[B
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/LargeObjectException;
        }
    .end annotation

    .line 733
    new-instance v0, Lorg/eclipse/jgit/errors/LargeObjectException$ExceedsLimit;

    .line 734
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader$StreamLoader;->this$1:Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;->getStreamFileThreshold()I

    move-result v1

    int-to-long v1, v1

    iget-wide v3, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader$StreamLoader;->size:J

    .line 733
    invoke-direct {v0, v1, v2, v3, v4}, Lorg/eclipse/jgit/errors/LargeObjectException$ExceedsLimit;-><init>(JJ)V

    throw v0
.end method

.method public getSize()J
    .registers 3

    .line 728
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader$StreamLoader;->size:J

    return-wide v0
.end method

.method public getType()I
    .registers 2

    .line 723
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader$StreamLoader;->type:I

    return v0
.end method

.method public openStream()Lorg/eclipse/jgit/lib/ObjectStream;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 680
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader$StreamLoader;->this$1:Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;->access$1(Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;)Lorg/eclipse/jgit/internal/storage/file/PackInserter;

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->access$3(Lorg/eclipse/jgit/internal/storage/file/PackInserter;)[B

    move-result-object v0

    array-length v0, v0

    .line 681
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader$StreamLoader;->this$1:Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;

    invoke-static {v1}, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;->access$1(Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;)Lorg/eclipse/jgit/internal/storage/file/PackInserter;

    move-result-object v1

    invoke-static {v1}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->access$6(Lorg/eclipse/jgit/internal/storage/file/PackInserter;)Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;

    move-result-object v1

    iget-wide v2, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader$StreamLoader;->pos:J

    invoke-virtual {v1, v2, v3}, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->seek(J)V

    .line 683
    new-instance v1, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader$StreamLoader$1;

    .line 684
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader$StreamLoader;->this$1:Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;

    invoke-static {v2}, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;->access$1(Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;)Lorg/eclipse/jgit/internal/storage/file/PackInserter;

    move-result-object v2

    invoke-static {v2}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->access$6(Lorg/eclipse/jgit/internal/storage/file/PackInserter;)Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;

    move-result-object v2

    invoke-static {v2}, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->access$0(Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;)Ljava/io/RandomAccessFile;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v2

    invoke-static {v2}, Ljava/nio/channels/Channels;->newInputStream(Ljava/nio/channels/ReadableByteChannel;)Ljava/io/InputStream;

    move-result-object v2

    .line 683
    invoke-direct {v1, p0, v2}, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader$StreamLoader$1;-><init>(Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader$StreamLoader;Ljava/io/InputStream;)V

    .line 715
    new-instance v2, Lorg/eclipse/jgit/lib/ObjectStream$Filter;

    .line 716
    iget v3, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader$StreamLoader;->type:I

    iget-wide v4, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader$StreamLoader;->size:J

    .line 717
    new-instance v6, Ljava/io/BufferedInputStream;

    .line 718
    new-instance v7, Ljava/util/zip/InflaterInputStream;

    iget-object v8, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader$StreamLoader;->this$1:Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;

    invoke-static {v8}, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;->access$1(Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;)Lorg/eclipse/jgit/internal/storage/file/PackInserter;

    move-result-object v8

    invoke-static {v8}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->access$5(Lorg/eclipse/jgit/internal/storage/file/PackInserter;)Ljava/util/zip/Inflater;

    move-result-object v8

    invoke-direct {v7, v1, v8, v0}, Ljava/util/zip/InflaterInputStream;-><init>(Ljava/io/InputStream;Ljava/util/zip/Inflater;I)V

    .line 717
    invoke-direct {v6, v7, v0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    .line 715
    invoke-direct {v2, v3, v4, v5, v6}, Lorg/eclipse/jgit/lib/ObjectStream$Filter;-><init>(IJLjava/io/InputStream;)V

    return-object v2
.end method

###### Class org.eclipse.jgit.internal.storage.file.PackInserter.Reader.StreamLoader.AnonymousClass1 (org.eclipse.jgit.internal.storage.file.PackInserter$Reader$StreamLoader$1)
.class Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader$StreamLoader$1;
.super Ljava/io/FilterInputStream;
.source "PackInserter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader$StreamLoader;->openStream()Lorg/eclipse/jgit/lib/ObjectStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader$StreamLoader;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader$StreamLoader;Ljava/io/InputStream;)V
    .registers 3

    .line 683
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader$StreamLoader$1;->this$2:Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader$StreamLoader;

    invoke-direct {p0, p2}, Ljava/io/FilterInputStream;-><init>(Ljava/io/InputStream;)V

    return-void
.end method


# virtual methods
.method public close()V
    .registers 1

    return-void
.end method

.method public read()I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 693
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader$StreamLoader$1;->this$2:Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader$StreamLoader;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader$StreamLoader;->access$0(Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader$StreamLoader;)Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;->access$1(Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;)Lorg/eclipse/jgit/internal/storage/file/PackInserter;

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->access$6(Lorg/eclipse/jgit/internal/storage/file/PackInserter;)Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->access$1(Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;Z)V

    .line 694
    invoke-super {p0}, Ljava/io/FilterInputStream;->read()I

    move-result v0

    return v0
.end method

.method public read([B)I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 699
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader$StreamLoader$1;->this$2:Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader$StreamLoader;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader$StreamLoader;->access$0(Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader$StreamLoader;)Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;->access$1(Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;)Lorg/eclipse/jgit/internal/storage/file/PackInserter;

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->access$6(Lorg/eclipse/jgit/internal/storage/file/PackInserter;)Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->access$1(Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;Z)V

    .line 700
    invoke-super {p0, p1}, Ljava/io/FilterInputStream;->read([B)I

    move-result p1

    return p1
.end method

.method public read([BII)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 705
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader$StreamLoader$1;->this$2:Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader$StreamLoader;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader$StreamLoader;->access$0(Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader$StreamLoader;)Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;->access$1(Lorg/eclipse/jgit/internal/storage/file/PackInserter$Reader;)Lorg/eclipse/jgit/internal/storage/file/PackInserter;

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;->access$6(Lorg/eclipse/jgit/internal/storage/file/PackInserter;)Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;->access$1(Lorg/eclipse/jgit/internal/storage/file/PackInserter$PackStream;Z)V

    .line 706
    invoke-super {p0, p1, p2, p3}, Ljava/io/FilterInputStream;->read([BII)I

    move-result p1

    return p1
.end method
