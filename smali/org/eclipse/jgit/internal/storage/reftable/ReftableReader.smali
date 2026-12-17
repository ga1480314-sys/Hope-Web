###### Class org.eclipse.jgit.internal.storage.reftable.ReftableReader (org.eclipse.jgit.internal.storage.reftable.ReftableReader)
.class public Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;
.super Lorg/eclipse/jgit/internal/storage/reftable/Reftable;
.source "ReftableReader.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$LogCursorImpl;,
        Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;,
        Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$RefCursorImpl;
    }
.end annotation


# static fields
.field static final EMPTY_LONG_LIST:Lorg/eclipse/jgit/util/LongList;


# instance fields
.field private blockSize:I

.field private indexCache:Lorg/eclipse/jgit/util/LongMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/util/LongMap<",
            "Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;",
            ">;"
        }
    .end annotation
.end field

.field private logEnd:J

.field private logIndex:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

.field private logIndexPosition:J

.field private logPosition:J

.field private maxUpdateIndex:J

.field private minUpdateIndex:J

.field private objEnd:J

.field private objIdLen:I

.field private objIndex:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

.field private objIndexPosition:J

.field private objPosition:J

.field private refEnd:J

.field private refIndex:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

.field private refIndexPosition:J

.field private final src:Lorg/eclipse/jgit/internal/storage/io/BlockSource;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 610
    new-instance v0, Lorg/eclipse/jgit/util/LongList;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/util/LongList;-><init>(I)V

    sput-object v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->EMPTY_LONG_LIST:Lorg/eclipse/jgit/util/LongList;

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/internal/storage/io/BlockSource;)V
    .registers 4

    .line 77
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/Reftable;-><init>()V

    const/4 v0, -0x1

    .line 51
    iput v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->blockSize:I

    const-wide/16 v0, -0x1

    .line 62
    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->refIndexPosition:J

    .line 63
    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->objIndexPosition:J

    .line 64
    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->logIndexPosition:J

    .line 78
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->src:Lorg/eclipse/jgit/internal/storage/io/BlockSource;

    return-void
.end method

.method static synthetic access$0(Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;JJ)Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 421
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->readBlock(JJ)Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1(Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;)J
    .registers 3

    .line 52
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->minUpdateIndex:J

    return-wide v0
.end method

.method static synthetic access$2(Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;)V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 365
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->initRefIndex()V

    return-void
.end method

.method static synthetic access$3(Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;)Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;
    .registers 1

    .line 66
    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->refIndex:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    return-object p0
.end method

.method static synthetic access$4(Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;)J
    .registers 3

    .line 55
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->refEnd:J

    return-wide v0
.end method

.method static synthetic access$5(Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;B[BLorg/eclipse/jgit/internal/storage/reftable/BlockReader;JJ)Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 210
    invoke-direct/range {p0 .. p7}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->seek(B[BLorg/eclipse/jgit/internal/storage/reftable/BlockReader;JJ)Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$6(Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;)I
    .registers 1

    .line 60
    iget p0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->objIdLen:I

    return p0
.end method

.method static synthetic access$7(Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;)Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;
    .registers 1

    .line 67
    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->objIndex:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    return-object p0
.end method

.method static synthetic access$8(Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;)J
    .registers 3

    .line 57
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->objEnd:J

    return-wide v0
.end method

.method private binarySearch(B[BJJ)Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 256
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->blockSize:I

    const/4 v1, 0x0

    if-nez v0, :cond_14

    .line 257
    invoke-direct {p0, p3, p4, p5, p6}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->readBlock(JJ)Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    move-result-object p3

    .line 258
    invoke-virtual {p3}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->type()B

    move-result p4

    if-eq p1, p4, :cond_10

    return-object v1

    .line 261
    :cond_10
    invoke-virtual {p3, p2}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->seekKey([B)I

    return-object p3

    :cond_14
    int-to-long v2, v0

    .line 265
    div-long v2, p3, v2

    long-to-int v0, v2

    .line 266
    invoke-direct {p0, p3, p4, p5, p6}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->blocksIn(JJ)I

    move-result p3

    :cond_1c
    add-int p4, v0, p3

    ushr-int/lit8 p4, p4, 0x1

    int-to-long v2, p4

    .line 270
    iget v4, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->blockSize:I

    int-to-long v4, v4

    mul-long/2addr v2, v4

    invoke-direct {p0, v2, v3, p5, p6}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->readBlock(JJ)Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    move-result-object v2

    .line 271
    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->type()B

    move-result v3

    if-eq p1, v3, :cond_30

    return-object v1

    .line 274
    :cond_30
    invoke-virtual {v2, p2}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->seekKey([B)I

    move-result v3

    if-gez v3, :cond_38

    move p3, p4

    goto :goto_3e

    :cond_38
    if-nez v3, :cond_3b

    goto :goto_40

    :cond_3b
    add-int/lit8 p4, p4, 0x1

    move v0, p4

    :goto_3e
    if-lt v0, p3, :cond_1c

    :goto_40
    return-object v2
.end method

.method private blocksIn(JJ)I
    .registers 8

    sub-long p1, p3, p1

    .line 448
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->blockSize:I

    int-to-long v1, v0

    div-long/2addr p1, v1

    long-to-int p1, p1

    int-to-long v0, v0

    .line 449
    rem-long/2addr p3, v0

    const-wide/16 v0, 0x0

    cmp-long p2, p3, v0

    if-nez p2, :cond_10

    goto :goto_12

    :cond_10
    add-int/lit8 p1, p1, 0x1

    :goto_12
    return p1
.end method

.method private initLogIndex()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 384
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->logIndexPosition:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gez v0, :cond_b

    .line 385
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->readFileFooter()V

    .line 387
    :cond_b
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->logIndex:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    if-nez v0, :cond_1b

    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->logIndexPosition:J

    cmp-long v2, v0, v2

    if-lez v2, :cond_1b

    .line 388
    invoke-direct {p0, v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->readIndex(J)Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->logIndex:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    :cond_1b
    return-void
.end method

.method private initObjIndex()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 375
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->objIndexPosition:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gez v0, :cond_b

    .line 376
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->readFileFooter()V

    .line 378
    :cond_b
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->objIndex:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    if-nez v0, :cond_1b

    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->objIndexPosition:J

    cmp-long v2, v0, v2

    if-lez v2, :cond_1b

    .line 379
    invoke-direct {p0, v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->readIndex(J)Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->objIndex:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    :cond_1b
    return-void
.end method

.method private initRefIndex()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 366
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->refIndexPosition:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gez v0, :cond_b

    .line 367
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->readFileFooter()V

    .line 369
    :cond_b
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->refIndex:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    if-nez v0, :cond_1b

    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->refIndexPosition:J

    cmp-long v2, v0, v2

    if-lez v2, :cond_1b

    .line 370
    invoke-direct {p0, v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->readIndex(J)Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->refIndex:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    :cond_1b
    return-void
.end method

.method private readBlock(JJ)Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 422
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->indexCache:Lorg/eclipse/jgit/util/LongMap;

    if-eqz v0, :cond_d

    .line 423
    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/util/LongMap;->get(J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    if-eqz v0, :cond_d

    return-object v0

    .line 429
    :cond_d
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->blockSize:I

    if-nez v0, :cond_16

    .line 431
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->readBlockLen(J)I

    move-result v0

    goto :goto_1e

    :cond_16
    int-to-long v1, v0

    add-long/2addr v1, p1

    cmp-long v1, v1, p3

    if-lez v1, :cond_1e

    sub-long/2addr p3, p1

    long-to-int v0, p3

    .line 436
    :cond_1e
    :goto_1e
    new-instance p3, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    invoke-direct {p3}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;-><init>()V

    .line 437
    iget-object p4, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->src:Lorg/eclipse/jgit/internal/storage/io/BlockSource;

    invoke-virtual {p3, p4, p1, p2, v0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->readBlock(Lorg/eclipse/jgit/internal/storage/io/BlockSource;JI)V

    .line 438
    invoke-virtual {p3}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->type()B

    move-result p4

    const/16 v0, 0x69

    if-ne p4, v0, :cond_40

    .line 439
    iget-object p4, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->indexCache:Lorg/eclipse/jgit/util/LongMap;

    if-nez p4, :cond_3b

    .line 440
    new-instance p4, Lorg/eclipse/jgit/util/LongMap;

    invoke-direct {p4}, Lorg/eclipse/jgit/util/LongMap;-><init>()V

    iput-object p4, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->indexCache:Lorg/eclipse/jgit/util/LongMap;

    .line 442
    :cond_3b
    iget-object p4, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->indexCache:Lorg/eclipse/jgit/util/LongMap;

    invoke-virtual {p4, p1, p2, p3}, Lorg/eclipse/jgit/util/LongMap;->put(JLjava/lang/Object;)Ljava/lang/Object;

    :cond_40
    return-object p3
.end method

.method private readBlockLen(J)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-nez v0, :cond_9

    const/16 v1, 0x1c

    goto :goto_a

    :cond_9
    const/4 v1, 0x4

    .line 402
    :goto_a
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->src:Lorg/eclipse/jgit/internal/storage/io/BlockSource;

    invoke-virtual {v2, p1, p2, v1}, Lorg/eclipse/jgit/internal/storage/io/BlockSource;->read(JI)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 403
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result p2

    if-lt p2, v1, :cond_48

    .line 407
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasArray()Z

    move-result p2

    if-eqz p2, :cond_27

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result p2

    if-nez p2, :cond_27

    .line 408
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    goto :goto_30

    .line 410
    :cond_27
    new-array p2, v1, [B

    .line 411
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 412
    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    move-object p1, p2

    :goto_30
    const/16 p2, 0x18

    if-nez v0, :cond_3b

    .line 414
    aget-byte v1, p1, p2

    const/16 v2, 0x52

    if-ne v1, v2, :cond_3b

    return p2

    :cond_3b
    if-nez v0, :cond_3e

    goto :goto_3f

    :cond_3e
    const/4 p2, 0x0

    .line 418
    :goto_3f
    invoke-static {p1, p2}, Lorg/eclipse/jgit/util/NB;->decodeInt32([BI)I

    move-result p1

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->decodeBlockLen(I)I

    move-result p1

    return p1

    .line 404
    :cond_48
    new-instance p1, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->invalidReftableFile:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private readFileFooter()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 292
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->src:Lorg/eclipse/jgit/internal/storage/io/BlockSource;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/io/BlockSource;->size()J

    move-result-wide v0

    const/16 v2, 0x44

    int-to-long v3, v2

    sub-long/2addr v0, v3

    invoke-direct {p0, v0, v1, v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->readHeaderOrFooter(JI)[B

    move-result-object v0

    .line 294
    new-instance v1, Ljava/util/zip/CRC32;

    invoke-direct {v1}, Ljava/util/zip/CRC32;-><init>()V

    const/4 v2, 0x0

    const/16 v5, 0x40

    .line 295
    invoke-virtual {v1, v0, v2, v5}, Ljava/util/zip/CRC32;->update([BII)V

    .line 296
    invoke-virtual {v1}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v1

    invoke-static {v0, v5}, Lorg/eclipse/jgit/util/NB;->decodeUInt32([BI)J

    move-result-wide v5

    cmp-long v1, v1, v5

    if-nez v1, :cond_b6

    const/16 v1, 0x18

    .line 300
    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/NB;->decodeInt64([BI)J

    move-result-wide v1

    iput-wide v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->refIndexPosition:J

    const/16 v1, 0x20

    .line 301
    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/NB;->decodeInt64([BI)J

    move-result-wide v1

    const/4 v5, 0x5

    ushr-long v5, v1, v5

    .line 302
    iput-wide v5, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->objPosition:J

    const-wide/16 v5, 0x1f

    and-long/2addr v1, v5

    long-to-int v1, v1

    .line 303
    iput v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->objIdLen:I

    const/16 v1, 0x28

    .line 304
    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/NB;->decodeInt64([BI)J

    move-result-wide v1

    iput-wide v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->objIndexPosition:J

    const/16 v1, 0x30

    .line 305
    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/NB;->decodeInt64([BI)J

    move-result-wide v1

    iput-wide v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->logPosition:J

    const/16 v1, 0x38

    .line 306
    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/NB;->decodeInt64([BI)J

    move-result-wide v0

    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->logIndexPosition:J

    .line 308
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->refIndexPosition:J

    const-wide/16 v5, 0x0

    cmp-long v2, v0, v5

    if-lez v2, :cond_61

    .line 309
    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->refEnd:J

    goto :goto_7c

    .line 310
    :cond_61
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->objPosition:J

    cmp-long v2, v0, v5

    if-lez v2, :cond_6a

    .line 311
    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->refEnd:J

    goto :goto_7c

    .line 312
    :cond_6a
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->logPosition:J

    cmp-long v2, v0, v5

    if-lez v2, :cond_73

    .line 313
    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->refEnd:J

    goto :goto_7c

    .line 315
    :cond_73
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->src:Lorg/eclipse/jgit/internal/storage/io/BlockSource;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/io/BlockSource;->size()J

    move-result-wide v0

    sub-long/2addr v0, v3

    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->refEnd:J

    .line 318
    :goto_7c
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->objPosition:J

    cmp-long v0, v0, v5

    if-lez v0, :cond_9d

    .line 319
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->objIndexPosition:J

    cmp-long v2, v0, v5

    if-lez v2, :cond_8b

    .line 320
    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->objEnd:J

    goto :goto_9d

    .line 321
    :cond_8b
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->logPosition:J

    cmp-long v2, v0, v5

    if-lez v2, :cond_94

    .line 322
    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->objEnd:J

    goto :goto_9d

    .line 324
    :cond_94
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->src:Lorg/eclipse/jgit/internal/storage/io/BlockSource;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/io/BlockSource;->size()J

    move-result-wide v0

    sub-long/2addr v0, v3

    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->objEnd:J

    .line 328
    :cond_9d
    :goto_9d
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->logPosition:J

    cmp-long v0, v0, v5

    if-lez v0, :cond_b5

    .line 329
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->logIndexPosition:J

    cmp-long v2, v0, v5

    if-lez v2, :cond_ac

    .line 330
    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->logEnd:J

    goto :goto_b5

    .line 332
    :cond_ac
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->src:Lorg/eclipse/jgit/internal/storage/io/BlockSource;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/io/BlockSource;->size()J

    move-result-wide v0

    sub-long/2addr v0, v3

    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->logEnd:J

    :cond_b5
    :goto_b5
    return-void

    .line 297
    :cond_b6
    new-instance v0, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->invalidReftableCRC:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private readFileHeader()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    const/16 v2, 0x18

    .line 287
    invoke-direct {p0, v0, v1, v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->readHeaderOrFooter(JI)[B

    return-void
.end method

.method private readHeaderOrFooter(JI)[B
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 338
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->src:Lorg/eclipse/jgit/internal/storage/io/BlockSource;

    invoke-virtual {v0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/io/BlockSource;->read(JI)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 339
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result p2

    if-ne p2, p3, :cond_65

    .line 343
    new-array p2, p3, [B

    .line 344
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 345
    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    const/4 p1, 0x0

    .line 346
    invoke-static {p2, p1, p3}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConstants;->isFileHeaderMagic([BII)Z

    move-result p3

    if-eqz p3, :cond_59

    const/4 p3, 0x4

    .line 350
    invoke-static {p2, p3}, Lorg/eclipse/jgit/util/NB;->decodeInt32([BI)I

    move-result p3

    ushr-int/lit8 v0, p3, 0x18

    const/4 v1, 0x1

    if-ne v1, v0, :cond_41

    .line 357
    iget p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->blockSize:I

    const/4 v0, -0x1

    if-ne p1, v0, :cond_30

    const p1, 0xffffff

    and-int/2addr p1, p3

    .line 358
    iput p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->blockSize:I

    :cond_30
    const/16 p1, 0x8

    .line 360
    invoke-static {p2, p1}, Lorg/eclipse/jgit/util/NB;->decodeInt64([BI)J

    move-result-wide v0

    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->minUpdateIndex:J

    const/16 p1, 0x10

    .line 361
    invoke-static {p2, p1}, Lorg/eclipse/jgit/util/NB;->decodeInt64([BI)J

    move-result-wide v0

    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->maxUpdateIndex:J

    return-object p2

    .line 353
    :cond_41
    new-instance p2, Ljava/io/IOException;

    .line 354
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->unsupportedReftableVersion:Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Object;

    .line 355
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v1, p1

    .line 353
    invoke-static {p3, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 347
    :cond_59
    new-instance p1, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->invalidReftableFile:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 340
    :cond_65
    new-instance p1, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->shortReadOfBlock:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private readIndex(J)Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 393
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->readBlockLen(J)I

    move-result v0

    .line 394
    new-instance v1, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    invoke-direct {v1}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;-><init>()V

    .line 395
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->src:Lorg/eclipse/jgit/internal/storage/io/BlockSource;

    invoke-virtual {v1, v2, p1, p2, v0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->readBlock(Lorg/eclipse/jgit/internal/storage/io/BlockSource;JI)V

    .line 396
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->verifyIndex()V

    return-object v1
.end method

.method private seek(B[BLorg/eclipse/jgit/internal/storage/reftable/BlockReader;JJ)Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p3, :cond_1e

    .line 216
    :cond_3
    invoke-virtual {p3, p2}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->seekKey([B)I

    move-result p1

    if-lez p1, :cond_a

    return-object v0

    .line 219
    :cond_a
    invoke-virtual {p3}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->readPositionFromIndex()J

    move-result-wide p3

    .line 220
    invoke-direct {p0, p3, p4, p6, p7}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->readBlock(JJ)Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    move-result-object p3

    .line 221
    invoke-virtual {p3}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->type()B

    move-result p1

    const/16 p4, 0x69

    if-eq p1, p4, :cond_3

    .line 222
    invoke-virtual {p3, p2}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->seekKey([B)I

    return-object p3

    :cond_1e
    const/16 p3, 0x67

    if-ne p1, p3, :cond_45

    .line 228
    invoke-direct {p0, p4, p5, p6, p7}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->readBlock(JJ)Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    move-result-object p1

    :goto_26
    if-eqz p1, :cond_44

    .line 231
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->type()B

    move-result p4

    if-eq p4, p3, :cond_2f

    goto :goto_44

    .line 235
    :cond_2f
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->seekKey([B)I

    move-result p4

    if-gtz p4, :cond_36

    return-object p1

    .line 244
    :cond_36
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->endPosition()J

    move-result-wide p4

    cmp-long p1, p4, p6

    if-ltz p1, :cond_3f

    return-object v0

    .line 248
    :cond_3f
    invoke-direct {p0, p4, p5, p6, p7}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->readBlock(JJ)Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    move-result-object p1

    goto :goto_26

    :cond_44
    :goto_44
    return-object v0

    :cond_45
    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-wide v3, p4

    move-wide v5, p6

    .line 251
    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->binarySearch(B[BJJ)Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public allLogs()Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 185
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->initLogIndex()V

    .line 186
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->logPosition:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-lez v2, :cond_25

    .line 187
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->src:Lorg/eclipse/jgit/internal/storage/io/BlockSource;

    iget-wide v3, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->logEnd:J

    invoke-virtual {v2, v0, v1, v3, v4}, Lorg/eclipse/jgit/internal/storage/io/BlockSource;->adviseSequentialRead(JJ)V

    .line 188
    new-instance v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$LogCursorImpl;

    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->logEnd:J

    const/4 v3, 0x0

    invoke-direct {v0, p0, v1, v2, v3}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$LogCursorImpl;-><init>(Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;J[B)V

    .line 189
    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->logPosition:J

    iget-wide v3, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->logEnd:J

    invoke-direct {p0, v1, v2, v3, v4}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->readBlock(JJ)Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    move-result-object v1

    iput-object v1, v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$LogCursorImpl;->block:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    return-object v0

    .line 192
    :cond_25
    new-instance v0, Lorg/eclipse/jgit/internal/storage/reftable/EmptyLogCursor;

    invoke-direct {v0}, Lorg/eclipse/jgit/internal/storage/reftable/EmptyLogCursor;-><init>()V

    return-object v0
.end method

.method public allRefs()Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 133
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->blockSize:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_8

    .line 134
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->readFileHeader()V

    .line 137
    :cond_8
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->refEnd:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_13

    .line 138
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->readFileFooter()V

    .line 140
    :cond_13
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->src:Lorg/eclipse/jgit/internal/storage/io/BlockSource;

    iget-wide v4, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->refEnd:J

    invoke-virtual {v0, v2, v3, v4, v5}, Lorg/eclipse/jgit/internal/storage/io/BlockSource;->adviseSequentialRead(JJ)V

    .line 142
    new-instance v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$RefCursorImpl;

    iget-wide v8, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->refEnd:J

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v6, v0

    move-object v7, p0

    invoke-direct/range {v6 .. v11}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$RefCursorImpl;-><init>(Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;J[BZ)V

    .line 143
    iget-wide v4, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->refEnd:J

    invoke-direct {p0, v2, v3, v4, v5}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->readBlock(JJ)Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    move-result-object v1

    iput-object v1, v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$RefCursorImpl;->block:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    return-object v0
.end method

.method public blockSize()I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 92
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->blockSize:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_8

    .line 93
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->readFileHeader()V

    .line 95
    :cond_8
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->blockSize:I

    return v0
.end method

.method public byObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 172
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->initObjIndex()V

    .line 173
    new-instance v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;

    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->refEnd:J

    invoke-direct {v0, p0, v1, v2, p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;-><init>(Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;JLorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 174
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->objIndex:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    if-eqz p1, :cond_12

    .line 175
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;->initSeek()V

    goto :goto_15

    .line 177
    :cond_12
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;->initScan()V

    :goto_15
    return-object v0
.end method

.method public close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 466
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->src:Lorg/eclipse/jgit/internal/storage/io/BlockSource;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/io/BlockSource;->close()V

    return-void
.end method

.method public hasObjectMap()Z
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 100
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->objIndexPosition:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-nez v0, :cond_b

    .line 101
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->readFileFooter()V

    .line 105
    :cond_b
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->objPosition:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_23

    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->refEnd:J

    const-wide/16 v4, 0x18

    cmp-long v0, v0, v4

    if-eqz v0, :cond_23

    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->refIndexPosition:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_23

    const/4 v0, 0x0

    return v0

    :cond_23
    const/4 v0, 0x1

    return v0
.end method

.method public maxUpdateIndex()J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 124
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->blockSize:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_8

    .line 125
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->readFileHeader()V

    .line 127
    :cond_8
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->maxUpdateIndex:J

    return-wide v0
.end method

.method public minUpdateIndex()J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 113
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->blockSize:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_8

    .line 114
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->readFileHeader()V

    .line 116
    :cond_8
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->minUpdateIndex:J

    return-wide v0
.end method

.method public seekLog(Ljava/lang/String;J)Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 199
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->initLogIndex()V

    .line 200
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->logPosition:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_2c

    .line 201
    invoke-static {p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/reftable/BlockWriter$LogEntry;->key(Ljava/lang/String;J)[B

    move-result-object v3

    .line 202
    sget-object p2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 203
    new-instance p2, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$LogCursorImpl;

    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->logEnd:J

    invoke-direct {p2, p0, v0, v1, p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$LogCursorImpl;-><init>(Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;J[B)V

    const/16 v2, 0x67

    .line 204
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->logIndex:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    iget-wide v5, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->logPosition:J

    iget-wide v7, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->logEnd:J

    move-object v1, p0

    invoke-direct/range {v1 .. v8}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->seek(B[BLorg/eclipse/jgit/internal/storage/reftable/BlockReader;JJ)Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    move-result-object p1

    iput-object p1, p2, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$LogCursorImpl;->block:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    return-object p2

    .line 207
    :cond_2c
    new-instance p1, Lorg/eclipse/jgit/internal/storage/reftable/EmptyLogCursor;

    invoke-direct {p1}, Lorg/eclipse/jgit/internal/storage/reftable/EmptyLogCursor;-><init>()V

    return-object p1
.end method

.method public seekRef(Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 150
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->initRefIndex()V

    .line 152
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 153
    new-instance v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$RefCursorImpl;

    iget-wide v3, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->refEnd:J

    const/4 v6, 0x0

    move-object v1, v0

    move-object v2, p0

    move-object v5, p1

    invoke-direct/range {v1 .. v6}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$RefCursorImpl;-><init>(Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;J[BZ)V

    const/16 v2, 0x72

    .line 154
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->refIndex:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    const-wide/16 v5, 0x0

    iget-wide v7, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->refEnd:J

    move-object v1, p0

    move-object v3, p1

    invoke-direct/range {v1 .. v8}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->seek(B[BLorg/eclipse/jgit/internal/storage/reftable/BlockReader;JJ)Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    move-result-object p1

    iput-object p1, v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$RefCursorImpl;->block:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    return-object v0
.end method

.method public seekRefsWithPrefix(Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 161
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->initRefIndex()V

    .line 163
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 164
    new-instance v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$RefCursorImpl;

    iget-wide v3, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->refEnd:J

    const/4 v6, 0x1

    move-object v1, v0

    move-object v2, p0

    move-object v5, p1

    invoke-direct/range {v1 .. v6}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$RefCursorImpl;-><init>(Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;J[BZ)V

    const/16 v2, 0x72

    .line 165
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->refIndex:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    const-wide/16 v5, 0x0

    iget-wide v7, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->refEnd:J

    move-object v1, p0

    move-object v3, p1

    invoke-direct/range {v1 .. v8}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->seek(B[BLorg/eclipse/jgit/internal/storage/reftable/BlockReader;JJ)Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    move-result-object p1

    iput-object p1, v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$RefCursorImpl;->block:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    return-object v0
.end method

.method public size()J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 460
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->src:Lorg/eclipse/jgit/internal/storage/io/BlockSource;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/io/BlockSource;->size()J

    move-result-wide v0

    return-wide v0
.end method

###### Class org.eclipse.jgit.internal.storage.reftable.ReftableReader.LogCursorImpl (org.eclipse.jgit.internal.storage.reftable.ReftableReader$LogCursorImpl)
.class Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$LogCursorImpl;
.super Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;
.source "ReftableReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LogCursorImpl"
.end annotation


# instance fields
.field block:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

.field private entry:Lorg/eclipse/jgit/lib/ReflogEntry;

.field private final match:[B

.field private refName:Ljava/lang/String;

.field private final scanEnd:J

.field final synthetic this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

.field private updateIndex:J


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;J[B)V
    .registers 5

    .line 554
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$LogCursorImpl;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;-><init>()V

    .line 555
    iput-wide p2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$LogCursorImpl;->scanEnd:J

    .line 556
    iput-object p4, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$LogCursorImpl;->match:[B

    return-void
.end method


# virtual methods
.method public close()V
    .registers 1

    return-void
.end method

.method public getRefName()Ljava/lang/String;
    .registers 2

    .line 591
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$LogCursorImpl;->refName:Ljava/lang/String;

    return-object v0
.end method

.method public getReflogEntry()Lorg/eclipse/jgit/lib/ReflogEntry;
    .registers 2

    .line 601
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$LogCursorImpl;->entry:Lorg/eclipse/jgit/lib/ReflogEntry;

    return-object v0
.end method

.method public getUpdateIndex()J
    .registers 3

    .line 596
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$LogCursorImpl;->updateIndex:J

    return-wide v0
.end method

.method public next()Z
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 562
    :goto_0
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$LogCursorImpl;->block:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    const/4 v1, 0x0

    if-eqz v0, :cond_66

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->type()B

    move-result v0

    const/16 v2, 0x67

    if-eq v0, v2, :cond_e

    goto :goto_66

    .line 564
    :cond_e
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$LogCursorImpl;->block:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->next()Z

    move-result v0

    if-nez v0, :cond_2c

    .line 565
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$LogCursorImpl;->block:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->endPosition()J

    move-result-wide v2

    .line 566
    iget-wide v4, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$LogCursorImpl;->scanEnd:J

    cmp-long v0, v2, v4

    if-ltz v0, :cond_23

    return v1

    .line 569
    :cond_23
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$LogCursorImpl;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    invoke-static {v0, v2, v3, v4, v5}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->access$0(Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;JJ)Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$LogCursorImpl;->block:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    goto :goto_0

    .line 573
    :cond_2c
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$LogCursorImpl;->block:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->parseKey()V

    .line 574
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$LogCursorImpl;->match:[B

    if-eqz v0, :cond_43

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$LogCursorImpl;->block:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    invoke-virtual {v2, v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->match([BZ)Z

    move-result v0

    if-nez v0, :cond_43

    .line 575
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$LogCursorImpl;->block:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->skipValue()V

    return v1

    .line 579
    :cond_43
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$LogCursorImpl;->block:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->name()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$LogCursorImpl;->refName:Ljava/lang/String;

    .line 580
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$LogCursorImpl;->block:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->readLogUpdateIndex()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$LogCursorImpl;->updateIndex:J

    .line 581
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$LogCursorImpl;->block:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->readLogEntry()Lorg/eclipse/jgit/lib/ReflogEntry;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$LogCursorImpl;->entry:Lorg/eclipse/jgit/lib/ReflogEntry;

    if-nez v0, :cond_64

    .line 582
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$LogCursorImpl;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    iget-boolean v0, v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->includeDeletes:Z

    if-nez v0, :cond_64

    goto :goto_0

    :cond_64
    const/4 v0, 0x1

    return v0

    :cond_66
    :goto_66
    return v1
.end method

###### Class org.eclipse.jgit.internal.storage.reftable.ReftableReader.ObjCursorImpl (org.eclipse.jgit.internal.storage.reftable.ReftableReader$ObjCursorImpl)
.class Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;
.super Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;
.source "ReftableReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ObjCursorImpl"
.end annotation


# instance fields
.field private block:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

.field private blockPos:Lorg/eclipse/jgit/util/LongList;

.field private listIdx:I

.field private final match:Lorg/eclipse/jgit/lib/ObjectId;

.field private ref:Lorg/eclipse/jgit/lib/Ref;

.field private final scanEnd:J

.field final synthetic this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;JLorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 5

    .line 622
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;-><init>()V

    .line 623
    iput-wide p2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;->scanEnd:J

    .line 624
    invoke-virtual {p4}, Lorg/eclipse/jgit/lib/AnyObjectId;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;->match:Lorg/eclipse/jgit/lib/ObjectId;

    return-void
.end method


# virtual methods
.method public close()V
    .registers 1

    return-void
.end method

.method public getRef()Lorg/eclipse/jgit/lib/Ref;
    .registers 2

    .line 712
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;->ref:Lorg/eclipse/jgit/lib/Ref;

    return-object v0
.end method

.method initScan()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 664
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    const-wide/16 v1, 0x0

    iget-wide v3, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;->scanEnd:J

    invoke-static {v0, v1, v2, v3, v4}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->access$0(Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;JJ)Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;->block:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    return-void
.end method

.method initSeek()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x14

    new-array v0, v0, [B

    .line 629
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;->match:Lorg/eclipse/jgit/lib/ObjectId;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Lorg/eclipse/jgit/lib/ObjectId;->copyRawTo([BI)V

    .line 630
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    invoke-static {v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->access$6(Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;)I

    move-result v1

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    .line 632
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    invoke-static {v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->access$7(Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;)Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    move-result-object v1

    .line 634
    :cond_1a
    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->seekKey([B)I

    move-result v3

    if-lez v3, :cond_25

    .line 635
    sget-object v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->EMPTY_LONG_LIST:Lorg/eclipse/jgit/util/LongList;

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;->blockPos:Lorg/eclipse/jgit/util/LongList;

    return-void

    .line 638
    :cond_25
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->readPositionFromIndex()J

    move-result-wide v3

    .line 639
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    invoke-static {v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->access$8(Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;)J

    move-result-wide v5

    invoke-static {v1, v3, v4, v5, v6}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->access$0(Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;JJ)Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    move-result-object v1

    .line 640
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->type()B

    move-result v3

    const/16 v4, 0x69

    if-eq v3, v4, :cond_1a

    .line 641
    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->seekKey([B)I

    .line 642
    :goto_3e
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->next()Z

    move-result v3

    if-nez v3, :cond_45

    goto :goto_5a

    .line 643
    :cond_45
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->parseKey()V

    .line 644
    invoke-virtual {v1, v0, v2}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->match([BZ)Z

    move-result v3

    if-eqz v3, :cond_81

    .line 645
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->readBlockPositionList()Lorg/eclipse/jgit/util/LongList;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;->blockPos:Lorg/eclipse/jgit/util/LongList;

    if-nez v0, :cond_5a

    .line 647
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;->initScan()V

    return-void

    .line 654
    :cond_5a
    :goto_5a
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;->blockPos:Lorg/eclipse/jgit/util/LongList;

    if-nez v0, :cond_62

    .line 655
    sget-object v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->EMPTY_LONG_LIST:Lorg/eclipse/jgit/util/LongList;

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;->blockPos:Lorg/eclipse/jgit/util/LongList;

    .line 657
    :cond_62
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;->blockPos:Lorg/eclipse/jgit/util/LongList;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/LongList;->size()I

    move-result v0

    if-lez v0, :cond_80

    .line 658
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;->blockPos:Lorg/eclipse/jgit/util/LongList;

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;->listIdx:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;->listIdx:I

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/LongList;->get(I)J

    move-result-wide v0

    .line 659
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    iget-wide v3, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;->scanEnd:J

    invoke-static {v2, v0, v1, v3, v4}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->access$0(Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;JJ)Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;->block:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    :cond_80
    return-void

    .line 652
    :cond_81
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->skipValue()V

    goto :goto_3e
.end method

.method public next()Z
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 670
    :cond_0
    :goto_0
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;->block:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    const/4 v1, 0x0

    if-eqz v0, :cond_75

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->type()B

    move-result v0

    const/16 v2, 0x72

    if-eq v0, v2, :cond_e

    goto :goto_75

    .line 672
    :cond_e
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;->block:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->next()Z

    move-result v0

    if-nez v0, :cond_46

    .line 674
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;->blockPos:Lorg/eclipse/jgit/util/LongList;

    if-eqz v0, :cond_30

    .line 675
    iget v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;->listIdx:I

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/LongList;->size()I

    move-result v0

    if-lt v2, v0, :cond_23

    return v1

    .line 678
    :cond_23
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;->blockPos:Lorg/eclipse/jgit/util/LongList;

    iget v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;->listIdx:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;->listIdx:I

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/util/LongList;->get(I)J

    move-result-wide v2

    goto :goto_36

    .line 680
    :cond_30
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;->block:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->endPosition()J

    move-result-wide v2

    .line 682
    :goto_36
    iget-wide v4, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;->scanEnd:J

    cmp-long v0, v2, v4

    if-ltz v0, :cond_3d

    return v1

    .line 685
    :cond_3d
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    invoke-static {v0, v2, v3, v4, v5}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->access$0(Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;JJ)Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;->block:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    goto :goto_0

    .line 689
    :cond_46
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;->block:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->parseKey()V

    .line 690
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;->block:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    invoke-static {v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->access$1(Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->readRef(J)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;->ref:Lorg/eclipse/jgit/lib/Ref;

    .line 691
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 692
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;->match:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 693
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    iget-boolean v0, v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->includeDeletes:Z

    if-nez v0, :cond_73

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$ObjCursorImpl;->wasDeleted()Z

    move-result v0

    if-nez v0, :cond_0

    :cond_73
    const/4 v0, 0x1

    return v0

    :cond_75
    :goto_75
    return v1
.end method

.method public seekPastPrefix(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 707
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

###### Class org.eclipse.jgit.internal.storage.reftable.ReftableReader.RefCursorImpl (org.eclipse.jgit.internal.storage.reftable.ReftableReader$RefCursorImpl)
.class Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$RefCursorImpl;
.super Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;
.source "ReftableReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RefCursorImpl"
.end annotation


# instance fields
.field block:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

.field private final match:[B

.field private final prefix:Z

.field private ref:Lorg/eclipse/jgit/lib/Ref;

.field private final scanEnd:J

.field final synthetic this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;J[BZ)V
    .registers 6

    .line 477
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$RefCursorImpl;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;-><init>()V

    .line 478
    iput-wide p2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$RefCursorImpl;->scanEnd:J

    .line 479
    iput-object p4, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$RefCursorImpl;->match:[B

    .line 480
    iput-boolean p5, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$RefCursorImpl;->prefix:Z

    return-void
.end method


# virtual methods
.method public close()V
    .registers 1

    return-void
.end method

.method public getRef()Lorg/eclipse/jgit/lib/Ref;
    .registers 2

    .line 528
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$RefCursorImpl;->ref:Lorg/eclipse/jgit/lib/Ref;

    return-object v0
.end method

.method public next()Z
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 486
    :goto_0
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$RefCursorImpl;->block:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    const/4 v1, 0x0

    if-eqz v0, :cond_62

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->type()B

    move-result v0

    const/16 v2, 0x72

    if-eq v0, v2, :cond_e

    goto :goto_62

    .line 488
    :cond_e
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$RefCursorImpl;->block:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->next()Z

    move-result v0

    if-nez v0, :cond_2c

    .line 489
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$RefCursorImpl;->block:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->endPosition()J

    move-result-wide v2

    .line 490
    iget-wide v4, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$RefCursorImpl;->scanEnd:J

    cmp-long v0, v2, v4

    if-ltz v0, :cond_23

    return v1

    .line 493
    :cond_23
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$RefCursorImpl;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    invoke-static {v0, v2, v3, v4, v5}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->access$0(Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;JJ)Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$RefCursorImpl;->block:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    goto :goto_0

    .line 497
    :cond_2c
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$RefCursorImpl;->block:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->parseKey()V

    .line 498
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$RefCursorImpl;->match:[B

    if-eqz v0, :cond_45

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$RefCursorImpl;->block:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    iget-boolean v3, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$RefCursorImpl;->prefix:Z

    invoke-virtual {v2, v0, v3}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->match([BZ)Z

    move-result v0

    if-nez v0, :cond_45

    .line 499
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$RefCursorImpl;->block:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->skipValue()V

    return v1

    .line 503
    :cond_45
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$RefCursorImpl;->block:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$RefCursorImpl;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    invoke-static {v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->access$1(Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;->readRef(J)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$RefCursorImpl;->ref:Lorg/eclipse/jgit/lib/Ref;

    .line 504
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$RefCursorImpl;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    iget-boolean v0, v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->includeDeletes:Z

    if-nez v0, :cond_60

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$RefCursorImpl;->wasDeleted()Z

    move-result v0

    if-eqz v0, :cond_60

    goto :goto_0

    :cond_60
    const/4 v0, 0x1

    return v0

    :cond_62
    :goto_62
    return v1
.end method

.method public seekPastPrefix(Ljava/lang/String;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 513
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$RefCursorImpl;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->access$2(Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;)V

    .line 514
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 515
    array-length v0, p1

    add-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 516
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    const/4 p1, -0x1

    .line 521
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 523
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$RefCursorImpl;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    const/16 v2, 0x72

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v3

    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$RefCursorImpl;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->access$3(Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;)Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    move-result-object v4

    const-wide/16 v5, 0x0

    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$RefCursorImpl;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->access$4(Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;)J

    move-result-wide v7

    invoke-static/range {v1 .. v8}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->access$5(Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;B[BLorg/eclipse/jgit/internal/storage/reftable/BlockReader;JJ)Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader$RefCursorImpl;->block:Lorg/eclipse/jgit/internal/storage/reftable/BlockReader;

    return-void
.end method
