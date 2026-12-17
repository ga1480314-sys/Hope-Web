###### Class org.eclipse.jgit.diff.SimilarityIndex (org.eclipse.jgit.diff.SimilarityIndex)
.class public Lorg/eclipse/jgit/diff/SimilarityIndex;
.super Ljava/lang/Object;
.source "SimilarityIndex.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/diff/SimilarityIndex$TableFullException;
    }
.end annotation


# static fields
.field private static final KEY_SHIFT:I = 0x20

.field private static final MAX_COUNT:J = 0xffffffffL

.field public static final TABLE_FULL_OUT_OF_MEMORY:Lorg/eclipse/jgit/diff/SimilarityIndex$TableFullException;


# instance fields
.field private hashedCnt:J

.field private idGrowAt:I

.field private idHash:[J

.field private idHashBits:I

.field private idSize:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 40
    new-instance v0, Lorg/eclipse/jgit/diff/SimilarityIndex$TableFullException;

    invoke-direct {v0}, Lorg/eclipse/jgit/diff/SimilarityIndex$TableFullException;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/diff/SimilarityIndex;->TABLE_FULL_OUT_OF_MEMORY:Lorg/eclipse/jgit/diff/SimilarityIndex$TableFullException;

    return-void
.end method

.method constructor <init>()V
    .registers 3

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x8

    .line 100
    iput v0, p0, Lorg/eclipse/jgit/diff/SimilarityIndex;->idHashBits:I

    const/4 v1, 0x1

    shl-int/2addr v1, v0

    .line 101
    new-array v1, v1, [J

    iput-object v1, p0, Lorg/eclipse/jgit/diff/SimilarityIndex;->idHash:[J

    .line 102
    invoke-static {v0}, Lorg/eclipse/jgit/diff/SimilarityIndex;->growAt(I)I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/diff/SimilarityIndex;->idGrowAt:I

    return-void
.end method

.method private static common(Lorg/eclipse/jgit/diff/SimilarityIndex;Lorg/eclipse/jgit/diff/SimilarityIndex;)J
    .registers 4

    const/4 v0, 0x0

    .line 239
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/diff/SimilarityIndex;->packedIndex(I)I

    move-result v1

    .line 240
    invoke-direct {p1, v0}, Lorg/eclipse/jgit/diff/SimilarityIndex;->packedIndex(I)I

    move-result v0

    .line 241
    iget-object p0, p0, Lorg/eclipse/jgit/diff/SimilarityIndex;->idHash:[J

    .line 242
    iget-object p1, p1, Lorg/eclipse/jgit/diff/SimilarityIndex;->idHash:[J

    .line 243
    invoke-static {p0, v1, p1, v0}, Lorg/eclipse/jgit/diff/SimilarityIndex;->common([JI[JI)J

    move-result-wide p0

    return-wide p0
.end method

.method private static common([JI[JI)J
    .registers 11

    .line 248
    array-length v0, p0

    const-wide/16 v1, 0x0

    if-eq p1, v0, :cond_5d

    array-length v0, p2

    if-ne p3, v0, :cond_9

    goto :goto_5d

    .line 252
    :cond_9
    aget-wide v3, p0, p1

    invoke-static {v3, v4}, Lorg/eclipse/jgit/diff/SimilarityIndex;->keyOf(J)I

    move-result v0

    .line 253
    aget-wide v3, p2, p3

    invoke-static {v3, v4}, Lorg/eclipse/jgit/diff/SimilarityIndex;->keyOf(J)I

    move-result v3

    :goto_15
    if-ne v0, v3, :cond_41

    .line 257
    aget-wide v3, p0, p1

    invoke-static {v3, v4}, Lorg/eclipse/jgit/diff/SimilarityIndex;->countOf(J)J

    move-result-wide v3

    .line 258
    aget-wide v5, p2, p3

    invoke-static {v5, v6}, Lorg/eclipse/jgit/diff/SimilarityIndex;->countOf(J)J

    move-result-wide v5

    .line 257
    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    add-long/2addr v1, v3

    add-int/lit8 p1, p1, 0x1

    .line 260
    array-length v0, p0

    if-ne p1, v0, :cond_2e

    goto :goto_55

    .line 262
    :cond_2e
    aget-wide v3, p0, p1

    invoke-static {v3, v4}, Lorg/eclipse/jgit/diff/SimilarityIndex;->keyOf(J)I

    move-result v0

    add-int/lit8 p3, p3, 0x1

    .line 264
    array-length v3, p2

    if-ne p3, v3, :cond_3a

    goto :goto_55

    .line 266
    :cond_3a
    aget-wide v3, p2, p3

    invoke-static {v3, v4}, Lorg/eclipse/jgit/diff/SimilarityIndex;->keyOf(J)I

    move-result v3

    goto :goto_15

    :cond_41
    if-ge v0, v3, :cond_50

    add-int/lit8 p1, p1, 0x1

    .line 270
    array-length v0, p0

    if-ne p1, v0, :cond_49

    goto :goto_55

    .line 272
    :cond_49
    aget-wide v4, p0, p1

    invoke-static {v4, v5}, Lorg/eclipse/jgit/diff/SimilarityIndex;->keyOf(J)I

    move-result v0

    goto :goto_15

    :cond_50
    add-int/lit8 p3, p3, 0x1

    .line 276
    array-length v3, p2

    if-ne p3, v3, :cond_56

    :goto_55
    return-wide v1

    .line 278
    :cond_56
    aget-wide v3, p2, p3

    invoke-static {v3, v4}, Lorg/eclipse/jgit/diff/SimilarityIndex;->keyOf(J)I

    move-result v3

    goto :goto_15

    :cond_5d
    :goto_5d
    return-wide v1
.end method

.method private static countOf(J)J
    .registers 4

    const-wide v0, 0xffffffffL

    and-long/2addr p0, v0

    return-wide p0
.end method

.method public static create(Lorg/eclipse/jgit/lib/ObjectLoader;)Lorg/eclipse/jgit/diff/SimilarityIndex;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/diff/SimilarityIndex$TableFullException;
        }
    .end annotation

    .line 93
    new-instance v0, Lorg/eclipse/jgit/diff/SimilarityIndex;

    invoke-direct {v0}, Lorg/eclipse/jgit/diff/SimilarityIndex;-><init>()V

    .line 94
    invoke-virtual {v0, p0}, Lorg/eclipse/jgit/diff/SimilarityIndex;->hash(Lorg/eclipse/jgit/lib/ObjectLoader;)V

    .line 95
    invoke-virtual {v0}, Lorg/eclipse/jgit/diff/SimilarityIndex;->sort()V

    return-object v0
.end method

.method private grow()V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/diff/SimilarityIndex$TableFullException;
        }
    .end annotation

    .line 362
    iget v0, p0, Lorg/eclipse/jgit/diff/SimilarityIndex;->idHashBits:I

    const/16 v1, 0x1e

    if-eq v0, v1, :cond_48

    .line 365
    iget-object v1, p0, Lorg/eclipse/jgit/diff/SimilarityIndex;->idHash:[J

    .line 366
    array-length v2, v1

    const/4 v3, 0x1

    add-int/2addr v0, v3

    .line 368
    iput v0, p0, Lorg/eclipse/jgit/diff/SimilarityIndex;->idHashBits:I

    .line 369
    invoke-static {v0}, Lorg/eclipse/jgit/diff/SimilarityIndex;->growAt(I)I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/diff/SimilarityIndex;->idGrowAt:I

    .line 372
    :try_start_13
    iget v0, p0, Lorg/eclipse/jgit/diff/SimilarityIndex;->idHashBits:I

    shl-int v0, v3, v0

    new-array v0, v0, [J

    iput-object v0, p0, Lorg/eclipse/jgit/diff/SimilarityIndex;->idHash:[J
    :try_end_1b
    .catch Ljava/lang/OutOfMemoryError; {:try_start_13 .. :try_end_1b} :catch_45

    const/4 v0, 0x0

    move v3, v0

    :goto_1d
    if-lt v3, v2, :cond_20

    return-void

    .line 378
    :cond_20
    aget-wide v4, v1, v3

    const-wide/16 v6, 0x0

    cmp-long v8, v4, v6

    if-eqz v8, :cond_42

    .line 380
    invoke-static {v4, v5}, Lorg/eclipse/jgit/diff/SimilarityIndex;->keyOf(J)I

    move-result v8

    invoke-direct {p0, v8}, Lorg/eclipse/jgit/diff/SimilarityIndex;->slot(I)I

    move-result v8

    .line 381
    :cond_30
    :goto_30
    iget-object v9, p0, Lorg/eclipse/jgit/diff/SimilarityIndex;->idHash:[J

    aget-wide v10, v9, v8

    cmp-long v10, v10, v6

    if-nez v10, :cond_3b

    .line 384
    aput-wide v4, v9, v8

    goto :goto_42

    :cond_3b
    add-int/lit8 v8, v8, 0x1

    .line 382
    array-length v9, v9

    if-lt v8, v9, :cond_30

    move v8, v0

    goto :goto_30

    :cond_42
    :goto_42
    add-int/lit8 v3, v3, 0x1

    goto :goto_1d

    .line 374
    :catch_45
    sget-object v0, Lorg/eclipse/jgit/diff/SimilarityIndex;->TABLE_FULL_OUT_OF_MEMORY:Lorg/eclipse/jgit/diff/SimilarityIndex$TableFullException;

    throw v0

    .line 363
    :cond_48
    new-instance v0, Lorg/eclipse/jgit/diff/SimilarityIndex$TableFullException;

    invoke-direct {v0}, Lorg/eclipse/jgit/diff/SimilarityIndex$TableFullException;-><init>()V

    throw v0
.end method

.method private static growAt(I)I
    .registers 3

    const/4 v0, 0x1

    shl-int/2addr v0, p0

    add-int/lit8 v1, p0, -0x3

    mul-int/2addr v0, v1

    .line 357
    div-int/2addr v0, p0

    return v0
.end method

.method private hashLargeObject(Lorg/eclipse/jgit/lib/ObjectLoader;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/diff/SimilarityIndex$TableFullException;
        }
    .end annotation

    .line 127
    invoke-static {p1}, Lorg/eclipse/jgit/diff/SimilarityIndex;->isBinary(Lorg/eclipse/jgit/lib/ObjectLoader;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    const/4 v1, 0x0

    .line 129
    :try_start_7
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectLoader;->openStream()Lorg/eclipse/jgit/lib/ObjectStream;

    move-result-object p1
    :try_end_b
    .catchall {:try_start_7 .. :try_end_b} :catchall_20

    .line 130
    :try_start_b
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectStream;->getSize()J

    move-result-wide v2

    invoke-virtual {p0, p1, v2, v3, v0}, Lorg/eclipse/jgit/diff/SimilarityIndex;->hash(Ljava/io/InputStream;JZ)V
    :try_end_12
    .catchall {:try_start_b .. :try_end_12} :catchall_18

    if-eqz p1, :cond_17

    .line 131
    :try_start_14
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectStream;->close()V

    :cond_17
    return-void

    :catchall_18
    move-exception v0

    move-object v1, v0

    if-eqz p1, :cond_1f

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectStream;->close()V

    :cond_1f
    throw v1
    :try_end_20
    .catchall {:try_start_14 .. :try_end_20} :catchall_20

    :catchall_20
    move-exception p1

    if-eqz v1, :cond_29

    if-eq v1, p1, :cond_28

    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_28
    move-object p1, v1

    :cond_29
    throw p1
.end method

.method static isBinary(Lorg/eclipse/jgit/lib/ObjectLoader;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 106
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectLoader;->isLarge()Z

    move-result v0

    if-eqz v0, :cond_26

    const/4 v0, 0x0

    .line 107
    :try_start_7
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectLoader;->openStream()Lorg/eclipse/jgit/lib/ObjectStream;

    move-result-object p0
    :try_end_b
    .catchall {:try_start_7 .. :try_end_b} :catchall_1c

    .line 108
    :try_start_b
    invoke-static {p0}, Lorg/eclipse/jgit/diff/RawText;->isBinary(Ljava/io/InputStream;)Z

    move-result v1
    :try_end_f
    .catchall {:try_start_b .. :try_end_f} :catchall_15

    if-eqz p0, :cond_14

    .line 109
    :try_start_11
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectStream;->close()V

    :cond_14
    return v1

    :catchall_15
    move-exception v0

    if-eqz p0, :cond_1b

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectStream;->close()V

    :cond_1b
    throw v0
    :try_end_1c
    .catchall {:try_start_11 .. :try_end_1c} :catchall_1c

    :catchall_1c
    move-exception p0

    if-eqz v0, :cond_25

    if-eq v0, p0, :cond_24

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_24
    move-object p0, v0

    :cond_25
    throw p0

    .line 111
    :cond_26
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectLoader;->getCachedBytes()[B

    move-result-object p0

    invoke-static {p0}, Lorg/eclipse/jgit/diff/RawText;->isBinary([B)Z

    move-result p0

    return p0
.end method

.method private static keyOf(J)I
    .registers 3

    const/16 v0, 0x20

    ushr-long/2addr p0, v0

    long-to-int p0, p0

    return p0
.end method

.method private packedIndex(I)I
    .registers 4

    .line 309
    iget-object v0, p0, Lorg/eclipse/jgit/diff/SimilarityIndex;->idHash:[J

    array-length v0, v0

    iget v1, p0, Lorg/eclipse/jgit/diff/SimilarityIndex;->idSize:I

    sub-int/2addr v0, v1

    add-int/2addr v0, p1

    return v0
.end method

.method private static pair(IJ)J
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/diff/SimilarityIndex$TableFullException;
        }
    .end annotation

    const-wide v0, 0xffffffffL

    cmp-long v0, v0, p1

    if-ltz v0, :cond_10

    int-to-long v0, p0

    const/16 p0, 0x20

    shl-long/2addr v0, p0

    or-long p0, v0, p1

    return-wide p0

    .line 344
    :cond_10
    new-instance p0, Lorg/eclipse/jgit/diff/SimilarityIndex$TableFullException;

    invoke-direct {p0}, Lorg/eclipse/jgit/diff/SimilarityIndex$TableFullException;-><init>()V

    throw p0
.end method

.method private slot(I)I
    .registers 3

    .line 353
    iget v0, p0, Lorg/eclipse/jgit/diff/SimilarityIndex;->idHashBits:I

    rsub-int/lit8 v0, v0, 0x1f

    ushr-int/2addr p1, v0

    return p1
.end method


# virtual methods
.method add(II)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/diff/SimilarityIndex$TableFullException;
        }
    .end annotation

    const v0, -0x61c8ffff

    mul-int/2addr p1, v0

    ushr-int/lit8 p1, p1, 0x1

    .line 315
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/diff/SimilarityIndex;->slot(I)I

    move-result v0

    .line 317
    :cond_a
    :goto_a
    iget-object v1, p0, Lorg/eclipse/jgit/diff/SimilarityIndex;->idHash:[J

    aget-wide v2, v1, v0

    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-nez v4, :cond_30

    .line 320
    iget v2, p0, Lorg/eclipse/jgit/diff/SimilarityIndex;->idGrowAt:I

    iget v3, p0, Lorg/eclipse/jgit/diff/SimilarityIndex;->idSize:I

    if-gt v2, v3, :cond_22

    .line 321
    invoke-direct {p0}, Lorg/eclipse/jgit/diff/SimilarityIndex;->grow()V

    .line 322
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/diff/SimilarityIndex;->slot(I)I

    move-result v0

    goto :goto_a

    :cond_22
    int-to-long v2, p2

    .line 325
    invoke-static {p1, v2, v3}, Lorg/eclipse/jgit/diff/SimilarityIndex;->pair(IJ)J

    move-result-wide p1

    aput-wide p1, v1, v0

    .line 326
    iget p1, p0, Lorg/eclipse/jgit/diff/SimilarityIndex;->idSize:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/eclipse/jgit/diff/SimilarityIndex;->idSize:I

    return-void

    .line 329
    :cond_30
    invoke-static {v2, v3}, Lorg/eclipse/jgit/diff/SimilarityIndex;->keyOf(J)I

    move-result v1

    if-ne v1, p1, :cond_45

    .line 333
    iget-object v1, p0, Lorg/eclipse/jgit/diff/SimilarityIndex;->idHash:[J

    invoke-static {v2, v3}, Lorg/eclipse/jgit/diff/SimilarityIndex;->countOf(J)J

    move-result-wide v2

    int-to-long v4, p2

    add-long/2addr v2, v4

    invoke-static {p1, v2, v3}, Lorg/eclipse/jgit/diff/SimilarityIndex;->pair(IJ)J

    move-result-wide p1

    aput-wide p1, v1, v0

    return-void

    :cond_45
    add-int/lit8 v0, v0, 0x1

    .line 336
    iget-object v1, p0, Lorg/eclipse/jgit/diff/SimilarityIndex;->idHash:[J

    array-length v1, v1

    if-lt v0, v1, :cond_a

    const/4 v0, 0x0

    goto :goto_a
.end method

.method common(Lorg/eclipse/jgit/diff/SimilarityIndex;)J
    .registers 4

    .line 235
    invoke-static {p0, p1}, Lorg/eclipse/jgit/diff/SimilarityIndex;->common(Lorg/eclipse/jgit/diff/SimilarityIndex;Lorg/eclipse/jgit/diff/SimilarityIndex;)J

    move-result-wide v0

    return-wide v0
.end method

.method count(I)J
    .registers 5

    .line 297
    iget-object v0, p0, Lorg/eclipse/jgit/diff/SimilarityIndex;->idHash:[J

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/diff/SimilarityIndex;->packedIndex(I)I

    move-result p1

    aget-wide v1, v0, p1

    invoke-static {v1, v2}, Lorg/eclipse/jgit/diff/SimilarityIndex;->countOf(J)J

    move-result-wide v0

    return-wide v0
.end method

.method findIndex(I)I
    .registers 4

    const/4 v0, 0x0

    .line 302
    :goto_1
    iget v1, p0, Lorg/eclipse/jgit/diff/SimilarityIndex;->idSize:I

    if-lt v0, v1, :cond_7

    const/4 p1, -0x1

    return p1

    .line 303
    :cond_7
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/diff/SimilarityIndex;->key(I)I

    move-result v1

    if-ne v1, p1, :cond_e

    return v0

    :cond_e
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method hash(Ljava/io/InputStream;JZ)V
    .registers 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/diff/SimilarityIndex$TableFullException;
        }
    .end annotation

    move-object/from16 v0, p0

    const/16 v1, 0x1000

    new-array v2, v1, [B

    const/4 v3, 0x0

    move-wide/from16 v4, p2

    move v6, v3

    move v7, v6

    :goto_b
    const-wide/16 v8, 0x0

    cmp-long v8, v8, v4

    if-ltz v8, :cond_12

    return-void

    :cond_12
    const/16 v8, 0x1505

    move v9, v3

    move v10, v9

    :goto_16
    move-object/from16 v11, p1

    if-ne v6, v7, :cond_29

    .line 173
    invoke-virtual {v11, v2, v3, v1}, Ljava/io/InputStream;->read([BII)I

    move-result v6

    if-lez v6, :cond_23

    move v7, v6

    move v6, v3

    goto :goto_29

    .line 175
    :cond_23
    new-instance v1, Ljava/io/EOFException;

    invoke-direct {v1}, Ljava/io/EOFException;-><init>()V

    throw v1

    :cond_29
    :goto_29
    add-int/lit8 v9, v9, 0x1

    add-int/lit8 v12, v6, 0x1

    .line 179
    aget-byte v6, v2, v6

    and-int/lit16 v6, v6, 0xff

    const/16 v13, 0xa

    if-eqz p4, :cond_40

    const/16 v14, 0xd

    if-ne v6, v14, :cond_40

    if-ge v12, v7, :cond_40

    .line 181
    aget-byte v14, v2, v12

    if-ne v14, v13, :cond_40

    goto :goto_4a

    :cond_40
    add-int/lit8 v10, v10, 0x1

    if-ne v6, v13, :cond_45

    goto :goto_56

    :cond_45
    shl-int/lit8 v13, v8, 0x5

    add-int/2addr v13, v8

    add-int/2addr v13, v6

    move v8, v13

    :goto_4a
    const/16 v6, 0x40

    if-ge v9, v6, :cond_56

    int-to-long v13, v9

    cmp-long v6, v13, v4

    if-ltz v6, :cond_54

    goto :goto_56

    :cond_54
    move v6, v12

    goto :goto_16

    .line 188
    :cond_56
    :goto_56
    iget-wide v13, v0, Lorg/eclipse/jgit/diff/SimilarityIndex;->hashedCnt:J

    move-object v15, v2

    int-to-long v1, v10

    add-long/2addr v13, v1

    iput-wide v13, v0, Lorg/eclipse/jgit/diff/SimilarityIndex;->hashedCnt:J

    .line 189
    invoke-virtual {v0, v8, v10}, Lorg/eclipse/jgit/diff/SimilarityIndex;->add(II)V

    int-to-long v1, v9

    sub-long/2addr v4, v1

    move v6, v12

    move-object v2, v15

    const/16 v1, 0x1000

    goto :goto_b
.end method

.method hash(Lorg/eclipse/jgit/lib/ObjectLoader;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/diff/SimilarityIndex$TableFullException;
        }
    .end annotation

    .line 116
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectLoader;->isLarge()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 117
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/diff/SimilarityIndex;->hashLargeObject(Lorg/eclipse/jgit/lib/ObjectLoader;)V

    goto :goto_13

    .line 119
    :cond_a
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectLoader;->getCachedBytes()[B

    move-result-object p1

    const/4 v0, 0x0

    .line 120
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lorg/eclipse/jgit/diff/SimilarityIndex;->hash([BII)V

    :goto_13
    return-void
.end method

.method hash([BII)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/diff/SimilarityIndex$TableFullException;
        }
    .end annotation

    .line 135
    invoke-static {p1}, Lorg/eclipse/jgit/diff/RawText;->isBinary([B)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    const-wide/16 v1, 0x0

    .line 136
    iput-wide v1, p0, Lorg/eclipse/jgit/diff/SimilarityIndex;->hashedCnt:J

    :goto_a
    if-lt p2, p3, :cond_d

    return-void

    :cond_d
    const/16 v1, 0x1505

    const/4 v2, 0x0

    move v3, p2

    :goto_11
    add-int/lit8 v4, v3, 0x1

    .line 144
    aget-byte v3, p1, v3

    and-int/lit16 v3, v3, 0xff

    const/16 v5, 0xa

    if-eqz v0, :cond_26

    const/16 v6, 0xd

    if-ne v3, v6, :cond_26

    if-ge v4, p3, :cond_26

    .line 146
    aget-byte v6, p1, v4

    if-ne v6, v5, :cond_26

    goto :goto_30

    :cond_26
    add-int/lit8 v2, v2, 0x1

    if-ne v3, v5, :cond_2b

    goto :goto_3b

    :cond_2b
    shl-int/lit8 v5, v1, 0x5

    add-int/2addr v5, v1

    add-int/2addr v5, v3

    move v1, v5

    :goto_30
    if-ge v4, p3, :cond_3b

    sub-int v3, v4, p2

    const/16 v5, 0x40

    if-lt v3, v5, :cond_39

    goto :goto_3b

    :cond_39
    move v3, v4

    goto :goto_11

    .line 153
    :cond_3b
    :goto_3b
    iget-wide v5, p0, Lorg/eclipse/jgit/diff/SimilarityIndex;->hashedCnt:J

    int-to-long v7, v2

    add-long/2addr v5, v7

    iput-wide v5, p0, Lorg/eclipse/jgit/diff/SimilarityIndex;->hashedCnt:J

    .line 154
    invoke-virtual {p0, v1, v2}, Lorg/eclipse/jgit/diff/SimilarityIndex;->add(II)V

    move p2, v4

    goto :goto_a
.end method

.method key(I)I
    .registers 5

    .line 292
    iget-object v0, p0, Lorg/eclipse/jgit/diff/SimilarityIndex;->idHash:[J

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/diff/SimilarityIndex;->packedIndex(I)I

    move-result p1

    aget-wide v1, v0, p1

    invoke-static {v1, v2}, Lorg/eclipse/jgit/diff/SimilarityIndex;->keyOf(J)I

    move-result p1

    return p1
.end method

.method public score(Lorg/eclipse/jgit/diff/SimilarityIndex;I)I
    .registers 7

    .line 228
    iget-wide v0, p0, Lorg/eclipse/jgit/diff/SimilarityIndex;->hashedCnt:J

    iget-wide v2, p1, Lorg/eclipse/jgit/diff/SimilarityIndex;->hashedCnt:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_f

    return p2

    .line 231
    :cond_f
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/diff/SimilarityIndex;->common(Lorg/eclipse/jgit/diff/SimilarityIndex;)J

    move-result-wide v2

    int-to-long p1, p2

    mul-long/2addr v2, p1

    div-long/2addr v2, v0

    long-to-int p1, v2

    return p1
.end method

.method size()I
    .registers 2

    .line 287
    iget v0, p0, Lorg/eclipse/jgit/diff/SimilarityIndex;->idSize:I

    return v0
.end method

.method sort()V
    .registers 2

    .line 204
    iget-object v0, p0, Lorg/eclipse/jgit/diff/SimilarityIndex;->idHash:[J

    invoke-static {v0}, Ljava/util/Arrays;->sort([J)V

    return-void
.end method

###### Class org.eclipse.jgit.diff.SimilarityIndex.TableFullException (org.eclipse.jgit.diff.SimilarityIndex$TableFullException)
.class public Lorg/eclipse/jgit/diff/SimilarityIndex$TableFullException;
.super Ljava/lang/Exception;
.source "SimilarityIndex.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/diff/SimilarityIndex;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TableFullException"
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 398
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    return-void
.end method
