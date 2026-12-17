###### Class org.apache.commons.codec.digest.Blake3 (org.apache.commons.codec.digest.Blake3)
.class public final Lorg/apache/commons/codec/digest/Blake3;
.super Ljava/lang/Object;
.source "Blake3.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/commons/codec/digest/Blake3$EngineState;,
        Lorg/apache/commons/codec/digest/Blake3$ChunkState;,
        Lorg/apache/commons/codec/digest/Blake3$Output;
    }
.end annotation


# static fields
.field private static final BLOCK_INTS:I = 0x10

.field private static final BLOCK_LEN:I = 0x40

.field private static final CHAINING_VALUE_INTS:I = 0x8

.field private static final CHUNK_END:I = 0x2

.field private static final CHUNK_LEN:I = 0x400

.field private static final CHUNK_START:I = 0x1

.field private static final DERIVE_KEY_CONTEXT:I = 0x20

.field private static final DERIVE_KEY_MATERIAL:I = 0x40

.field private static final IV:[I

.field private static final KEYED_HASH:I = 0x10

.field private static final KEY_INTS:I = 0x8

.field private static final KEY_LEN:I = 0x20

.field private static final MSG_SCHEDULE:[[B

.field private static final OUT_LEN:I = 0x20

.field private static final PARENT:I = 0x4

.field private static final ROOT:I = 0x8


# instance fields
.field private final engineState:Lorg/apache/commons/codec/digest/Blake3$EngineState;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    const/16 v0, 0x8

    new-array v0, v0, [I

    .line 89
    fill-array-data v0, :array_4a

    sput-object v0, Lorg/apache/commons/codec/digest/Blake3;->IV:[I

    const/4 v0, 0x7

    new-array v0, v0, [[B

    const/16 v1, 0x10

    new-array v2, v1, [B

    .line 104
    fill-array-data v2, :array_5e

    const/4 v3, 0x0

    aput-object v2, v0, v3

    new-array v2, v1, [B

    fill-array-data v2, :array_6a

    const/4 v3, 0x1

    aput-object v2, v0, v3

    new-array v2, v1, [B

    fill-array-data v2, :array_76

    const/4 v3, 0x2

    aput-object v2, v0, v3

    new-array v2, v1, [B

    fill-array-data v2, :array_82

    const/4 v3, 0x3

    aput-object v2, v0, v3

    new-array v2, v1, [B

    fill-array-data v2, :array_8e

    const/4 v3, 0x4

    aput-object v2, v0, v3

    new-array v2, v1, [B

    fill-array-data v2, :array_9a

    const/4 v3, 0x5

    aput-object v2, v0, v3

    new-array v1, v1, [B

    fill-array-data v1, :array_a6

    const/4 v2, 0x6

    aput-object v1, v0, v2

    sput-object v0, Lorg/apache/commons/codec/digest/Blake3;->MSG_SCHEDULE:[[B

    return-void

    nop

    :array_4a
    .array-data 4
        0x6a09e667
        -0x4498517b
        0x3c6ef372
        -0x5ab00ac6
        0x510e527f
        -0x64fa9774
        0x1f83d9ab
        0x5be0cd19
    .end array-data

    :array_5e
    .array-data 1
        0x0t
        0x1t
        0x2t
        0x3t
        0x4t
        0x5t
        0x6t
        0x7t
        0x8t
        0x9t
        0xat
        0xbt
        0xct
        0xdt
        0xet
        0xft
    .end array-data

    :array_6a
    .array-data 1
        0x2t
        0x6t
        0x3t
        0xat
        0x7t
        0x0t
        0x4t
        0xdt
        0x1t
        0xbt
        0xct
        0x5t
        0x9t
        0xet
        0xft
        0x8t
    .end array-data

    :array_76
    .array-data 1
        0x3t
        0x4t
        0xat
        0xct
        0xdt
        0x2t
        0x7t
        0xet
        0x6t
        0x5t
        0x9t
        0x0t
        0xbt
        0xft
        0x8t
        0x1t
    .end array-data

    :array_82
    .array-data 1
        0xat
        0x7t
        0xct
        0x9t
        0xet
        0x3t
        0xdt
        0xft
        0x4t
        0x0t
        0xbt
        0x2t
        0x5t
        0x8t
        0x1t
        0x6t
    .end array-data

    :array_8e
    .array-data 1
        0xct
        0xdt
        0x9t
        0xbt
        0xft
        0xat
        0xet
        0x8t
        0x7t
        0x2t
        0x5t
        0x3t
        0x0t
        0x1t
        0x6t
        0x4t
    .end array-data

    :array_9a
    .array-data 1
        0x9t
        0xet
        0xbt
        0x5t
        0x8t
        0xct
        0xft
        0x1t
        0xdt
        0x3t
        0x0t
        0xat
        0x2t
        0x6t
        0x4t
        0x7t
    .end array-data

    :array_a6
    .array-data 1
        0xbt
        0xft
        0x5t
        0x0t
        0x1t
        0x9t
        0x8t
        0x6t
        0xet
        0xat
        0x2t
        0xct
        0x3t
        0x4t
        0x7t
        0xdt
    .end array-data
.end method

.method private constructor <init>([II)V
    .registers 5

    .line 116
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 117
    new-instance v0, Lorg/apache/commons/codec/digest/Blake3$EngineState;

    const/4 v1, 0x0

    invoke-direct {v0, p1, p2, v1}, Lorg/apache/commons/codec/digest/Blake3$EngineState;-><init>([IILorg/apache/commons/codec/digest/Blake3$1;)V

    iput-object v0, p0, Lorg/apache/commons/codec/digest/Blake3;->engineState:Lorg/apache/commons/codec/digest/Blake3$EngineState;

    return-void
.end method

.method static synthetic access$1400([I[I[II)Lorg/apache/commons/codec/digest/Blake3$Output;
    .registers 4

    .line 76
    invoke-static {p0, p1, p2, p3}, Lorg/apache/commons/codec/digest/Blake3;->parentOutput([I[I[II)Lorg/apache/commons/codec/digest/Blake3$Output;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1600([I[I[II)[I
    .registers 4

    .line 76
    invoke-static {p0, p1, p2, p3}, Lorg/apache/commons/codec/digest/Blake3;->parentChainingValue([I[I[II)[I

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$600([I[IIJI)[I
    .registers 6

    .line 76
    invoke-static/range {p0 .. p5}, Lorg/apache/commons/codec/digest/Blake3;->compress([I[IIJI)[I

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700(I[BII)V
    .registers 4

    .line 76
    invoke-static {p0, p1, p2, p3}, Lorg/apache/commons/codec/digest/Blake3;->packInt(I[BII)V

    return-void
.end method

.method static synthetic access$800([BI)[I
    .registers 2

    .line 76
    invoke-static {p0, p1}, Lorg/apache/commons/codec/digest/Blake3;->unpackInts([BI)[I

    move-result-object p0

    return-object p0
.end method

.method private static checkBufferArgs([BII)V
    .registers 6

    .line 271
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    if-ltz p1, :cond_3e

    if-ltz p2, :cond_36

    .line 278
    array-length p0, p0

    sub-int v0, p0, p2

    if-gt p1, v0, :cond_d

    return-void

    .line 280
    :cond_d
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Offset "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " and length "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " out of bounds with buffer length "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 276
    :cond_36
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    const-string p1, "Length must be non-negative"

    invoke-direct {p0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 273
    :cond_3e
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    const-string p1, "Offset must be non-negative"

    invoke-direct {p0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static compress([I[IIJI)[I
    .registers 11

    const/16 v0, 0x10

    .line 335
    invoke-static {p0, v0}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    .line 336
    sget-object v1, Lorg/apache/commons/codec/digest/Blake3;->IV:[I

    const/16 v2, 0x8

    const/4 v3, 0x4

    const/4 v4, 0x0

    invoke-static {v1, v4, v0, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/16 v1, 0xc

    long-to-int v2, p3

    .line 337
    aput v2, v0, v1

    const/16 v1, 0x20

    shr-long/2addr p3, v1

    long-to-int p3, p3

    const/16 p4, 0xd

    .line 338
    aput p3, v0, p4

    const/16 p3, 0xe

    .line 339
    aput p2, v0, p3

    const/16 p2, 0xf

    .line 340
    aput p5, v0, p2

    move p2, v4

    :goto_25
    const/4 p3, 0x7

    if-ge p2, p3, :cond_32

    .line 342
    sget-object p3, Lorg/apache/commons/codec/digest/Blake3;->MSG_SCHEDULE:[[B

    aget-object p3, p3, p2

    .line 343
    invoke-static {v0, p1, p3}, Lorg/apache/commons/codec/digest/Blake3;->round([I[I[B)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_25

    .line 345
    :cond_32
    :goto_32
    array-length p1, v0

    div-int/lit8 p1, p1, 0x2

    if-ge v4, p1, :cond_4a

    .line 346
    aget p1, v0, v4

    add-int/lit8 p2, v4, 0x8

    aget p3, v0, p2

    xor-int/2addr p1, p3

    aput p1, v0, v4

    .line 347
    aget p1, v0, p2

    aget p3, p0, v4

    xor-int/2addr p1, p3

    aput p1, v0, p2

    add-int/lit8 v4, v4, 0x1

    goto :goto_32

    :cond_4a
    return-object v0
.end method

.method private static g([IIIIIII)V
    .registers 9

    .line 308
    aget v0, p0, p1

    aget v1, p0, p2

    add-int/2addr v1, p5

    add-int/2addr v0, v1

    aput v0, p0, p1

    .line 309
    aget p5, p0, p4

    xor-int/2addr p5, v0

    const/16 v0, 0x10

    invoke-static {p5, v0}, Ljava/lang/Integer;->rotateRight(II)I

    move-result p5

    aput p5, p0, p4

    .line 310
    aget v0, p0, p3

    add-int/2addr v0, p5

    aput v0, p0, p3

    .line 311
    aget p5, p0, p2

    xor-int/2addr p5, v0

    const/16 v0, 0xc

    invoke-static {p5, v0}, Ljava/lang/Integer;->rotateRight(II)I

    move-result p5

    aput p5, p0, p2

    .line 312
    aget v0, p0, p1

    add-int/2addr p5, p6

    add-int/2addr v0, p5

    aput v0, p0, p1

    .line 313
    aget p1, p0, p4

    xor-int/2addr p1, v0

    const/16 p5, 0x8

    invoke-static {p1, p5}, Ljava/lang/Integer;->rotateRight(II)I

    move-result p1

    aput p1, p0, p4

    .line 314
    aget p4, p0, p3

    add-int/2addr p4, p1

    aput p4, p0, p3

    .line 315
    aget p1, p0, p2

    xor-int/2addr p1, p4

    const/4 p3, 0x7

    invoke-static {p1, p3}, Ljava/lang/Integer;->rotateRight(II)I

    move-result p1

    aput p1, p0, p2

    return-void
.end method

.method public static hash([B)[B
    .registers 2

    .line 255
    invoke-static {}, Lorg/apache/commons/codec/digest/Blake3;->initHash()Lorg/apache/commons/codec/digest/Blake3;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/apache/commons/codec/digest/Blake3;->update([B)Lorg/apache/commons/codec/digest/Blake3;

    move-result-object p0

    const/16 v0, 0x20

    invoke-virtual {p0, v0}, Lorg/apache/commons/codec/digest/Blake3;->doFinalize(I)[B

    move-result-object p0

    return-object p0
.end method

.method public static initHash()Lorg/apache/commons/codec/digest/Blake3;
    .registers 3

    .line 209
    new-instance v0, Lorg/apache/commons/codec/digest/Blake3;

    sget-object v1, Lorg/apache/commons/codec/digest/Blake3;->IV:[I

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/apache/commons/codec/digest/Blake3;-><init>([II)V

    return-object v0
.end method

.method public static initKeyDerivationFunction([B)Lorg/apache/commons/codec/digest/Blake3;
    .registers 5

    .line 239
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 240
    new-instance v0, Lorg/apache/commons/codec/digest/Blake3$EngineState;

    sget-object v1, Lorg/apache/commons/codec/digest/Blake3;->IV:[I

    const/4 v2, 0x0

    const/16 v3, 0x20

    invoke-direct {v0, v1, v3, v2}, Lorg/apache/commons/codec/digest/Blake3$EngineState;-><init>([IILorg/apache/commons/codec/digest/Blake3$1;)V

    .line 241
    array-length v1, p0

    const/4 v2, 0x0

    invoke-static {v0, p0, v2, v1}, Lorg/apache/commons/codec/digest/Blake3$EngineState;->access$200(Lorg/apache/commons/codec/digest/Blake3$EngineState;[BII)V

    new-array p0, v3, [B

    .line 243
    invoke-static {v0, p0, v2, v3}, Lorg/apache/commons/codec/digest/Blake3$EngineState;->access$300(Lorg/apache/commons/codec/digest/Blake3$EngineState;[BII)V

    .line 244
    new-instance v0, Lorg/apache/commons/codec/digest/Blake3;

    const/16 v1, 0x8

    invoke-static {p0, v1}, Lorg/apache/commons/codec/digest/Blake3;->unpackInts([BI)[I

    move-result-object p0

    const/16 v1, 0x40

    invoke-direct {v0, p0, v1}, Lorg/apache/commons/codec/digest/Blake3;-><init>([II)V

    return-object v0
.end method

.method public static initKeyedHash([B)Lorg/apache/commons/codec/digest/Blake3;
    .registers 3

    .line 222
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 223
    array-length v0, p0

    const/16 v1, 0x20

    if-ne v0, v1, :cond_16

    .line 226
    new-instance v0, Lorg/apache/commons/codec/digest/Blake3;

    const/16 v1, 0x8

    invoke-static {p0, v1}, Lorg/apache/commons/codec/digest/Blake3;->unpackInts([BI)[I

    move-result-object p0

    const/16 v1, 0x10

    invoke-direct {v0, p0, v1}, Lorg/apache/commons/codec/digest/Blake3;-><init>([II)V

    return-object v0

    .line 224
    :cond_16
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Blake3 keys must be 32 bytes"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static keyedHash([B[B)[B
    .registers 2

    .line 267
    invoke-static {p0}, Lorg/apache/commons/codec/digest/Blake3;->initKeyedHash([B)Lorg/apache/commons/codec/digest/Blake3;

    move-result-object p0

    invoke-virtual {p0, p1}, Lorg/apache/commons/codec/digest/Blake3;->update([B)Lorg/apache/commons/codec/digest/Blake3;

    move-result-object p0

    const/16 p1, 0x20

    invoke-virtual {p0, p1}, Lorg/apache/commons/codec/digest/Blake3;->doFinalize(I)[B

    move-result-object p0

    return-object p0
.end method

.method private static packInt(I[BII)V
    .registers 7

    const/4 v0, 0x0

    :goto_1
    if-ge v0, p3, :cond_f

    add-int v1, p2, v0

    mul-int/lit8 v2, v0, 0x8

    ushr-int v2, p0, v2

    int-to-byte v2, v2

    .line 287
    aput-byte v2, p1, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_f
    return-void
.end method

.method private static parentChainingValue([I[I[II)[I
    .registers 4

    .line 361
    invoke-static {p0, p1, p2, p3}, Lorg/apache/commons/codec/digest/Blake3;->parentOutput([I[I[II)Lorg/apache/commons/codec/digest/Blake3$Output;

    move-result-object p0

    invoke-static {p0}, Lorg/apache/commons/codec/digest/Blake3$Output;->access$500(Lorg/apache/commons/codec/digest/Blake3$Output;)[I

    move-result-object p0

    return-object p0
.end method

.method private static parentOutput([I[I[II)Lorg/apache/commons/codec/digest/Blake3$Output;
    .registers 13

    const/16 v0, 0x10

    .line 354
    invoke-static {p0, v0}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v3

    const/4 p0, 0x0

    const/16 v0, 0x8

    .line 355
    invoke-static {p1, p0, v3, v0, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 356
    new-instance p0, Lorg/apache/commons/codec/digest/Blake3$Output;

    invoke-virtual {p2}, [I->clone()Ljava/lang/Object;

    move-result-object p1

    move-object v2, p1

    check-cast v2, [I

    const-wide/16 v4, 0x0

    const/16 v6, 0x40

    or-int/lit8 v7, p3, 0x4

    const/4 v8, 0x0

    move-object v1, p0

    invoke-direct/range {v1 .. v8}, Lorg/apache/commons/codec/digest/Blake3$Output;-><init>([I[IJIILorg/apache/commons/codec/digest/Blake3$1;)V

    return-object p0
.end method

.method private static round([I[I[B)V
    .registers 17

    const/4 v1, 0x0

    const/4 v2, 0x4

    const/16 v3, 0x8

    const/16 v4, 0xc

    const/4 v0, 0x0

    .line 320
    aget-byte v0, p2, v0

    aget v5, p1, v0

    const/4 v0, 0x1

    aget-byte v0, p2, v0

    aget v6, p1, v0

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Lorg/apache/commons/codec/digest/Blake3;->g([IIIIIII)V

    const/4 v8, 0x1

    const/4 v9, 0x5

    const/16 v10, 0x9

    const/16 v11, 0xd

    const/4 v0, 0x2

    .line 321
    aget-byte v0, p2, v0

    aget v12, p1, v0

    const/4 v0, 0x3

    aget-byte v0, p2, v0

    aget v13, p1, v0

    move-object v7, p0

    invoke-static/range {v7 .. v13}, Lorg/apache/commons/codec/digest/Blake3;->g([IIIIIII)V

    const/4 v1, 0x2

    const/4 v2, 0x6

    const/16 v3, 0xa

    const/16 v4, 0xe

    const/4 v0, 0x4

    .line 322
    aget-byte v0, p2, v0

    aget v5, p1, v0

    const/4 v0, 0x5

    aget-byte v0, p2, v0

    aget v6, p1, v0

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Lorg/apache/commons/codec/digest/Blake3;->g([IIIIIII)V

    const/4 v8, 0x3

    const/4 v9, 0x7

    const/16 v10, 0xb

    const/16 v11, 0xf

    const/4 v0, 0x6

    .line 323
    aget-byte v0, p2, v0

    aget v12, p1, v0

    const/4 v0, 0x7

    aget-byte v0, p2, v0

    aget v13, p1, v0

    invoke-static/range {v7 .. v13}, Lorg/apache/commons/codec/digest/Blake3;->g([IIIIIII)V

    const/4 v1, 0x0

    const/4 v2, 0x5

    const/16 v4, 0xf

    const/16 v0, 0x8

    .line 326
    aget-byte v0, p2, v0

    aget v5, p1, v0

    const/16 v0, 0x9

    aget-byte v0, p2, v0

    aget v6, p1, v0

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Lorg/apache/commons/codec/digest/Blake3;->g([IIIIIII)V

    const/4 v8, 0x1

    const/4 v9, 0x6

    const/16 v11, 0xc

    const/16 v0, 0xa

    .line 327
    aget-byte v0, p2, v0

    aget v12, p1, v0

    const/16 v0, 0xb

    aget-byte v0, p2, v0

    aget v13, p1, v0

    invoke-static/range {v7 .. v13}, Lorg/apache/commons/codec/digest/Blake3;->g([IIIIIII)V

    const/4 v1, 0x2

    const/4 v2, 0x7

    const/16 v3, 0x8

    const/16 v4, 0xd

    const/16 v0, 0xc

    .line 328
    aget-byte v0, p2, v0

    aget v5, p1, v0

    const/16 v0, 0xd

    aget-byte v0, p2, v0

    aget v6, p1, v0

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Lorg/apache/commons/codec/digest/Blake3;->g([IIIIIII)V

    const/4 v8, 0x3

    const/4 v9, 0x4

    const/16 v10, 0x9

    const/16 v11, 0xe

    const/16 v0, 0xe

    .line 329
    aget-byte v0, p2, v0

    aget v12, p1, v0

    const/16 v0, 0xf

    aget-byte v0, p2, v0

    aget v13, p1, v0

    invoke-static/range {v7 .. v13}, Lorg/apache/commons/codec/digest/Blake3;->g([IIIIIII)V

    return-void
.end method

.method private static unpackInt([BI)I
    .registers 4

    .line 292
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr p0, v0

    return p0
.end method

.method private static unpackInts([BI)[I
    .registers 6

    .line 296
    new-array v0, p1, [I

    const/4 v1, 0x0

    move v2, v1

    :goto_4
    if-ge v1, p1, :cond_11

    .line 298
    invoke-static {p0, v2}, Lorg/apache/commons/codec/digest/Blake3;->unpackInt([BI)I

    move-result v3

    aput v3, v0, v1

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v2, v2, 0x4

    goto :goto_4

    :cond_11
    return-object v0
.end method


# virtual methods
.method public doFinalize([B)Lorg/apache/commons/codec/digest/Blake3;
    .registers 4

    const/4 v0, 0x0

    .line 166
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lorg/apache/commons/codec/digest/Blake3;->doFinalize([BII)Lorg/apache/commons/codec/digest/Blake3;

    move-result-object p1

    return-object p1
.end method

.method public doFinalize([BII)Lorg/apache/commons/codec/digest/Blake3;
    .registers 5

    .line 182
    invoke-static {p1, p2, p3}, Lorg/apache/commons/codec/digest/Blake3;->checkBufferArgs([BII)V

    .line 183
    iget-object v0, p0, Lorg/apache/commons/codec/digest/Blake3;->engineState:Lorg/apache/commons/codec/digest/Blake3$EngineState;

    invoke-static {v0, p1, p2, p3}, Lorg/apache/commons/codec/digest/Blake3$EngineState;->access$300(Lorg/apache/commons/codec/digest/Blake3$EngineState;[BII)V

    return-object p0
.end method

.method public doFinalize(I)[B
    .registers 3

    if-ltz p1, :cond_8

    .line 198
    new-array p1, p1, [B

    .line 199
    invoke-virtual {p0, p1}, Lorg/apache/commons/codec/digest/Blake3;->doFinalize([B)Lorg/apache/commons/codec/digest/Blake3;

    return-object p1

    .line 196
    :cond_8
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Requested bytes must be non-negative"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public reset()Lorg/apache/commons/codec/digest/Blake3;
    .registers 2

    .line 125
    iget-object v0, p0, Lorg/apache/commons/codec/digest/Blake3;->engineState:Lorg/apache/commons/codec/digest/Blake3$EngineState;

    invoke-static {v0}, Lorg/apache/commons/codec/digest/Blake3$EngineState;->access$100(Lorg/apache/commons/codec/digest/Blake3$EngineState;)V

    return-object p0
.end method

.method public update([B)Lorg/apache/commons/codec/digest/Blake3;
    .registers 4

    const/4 v0, 0x0

    .line 137
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lorg/apache/commons/codec/digest/Blake3;->update([BII)Lorg/apache/commons/codec/digest/Blake3;

    move-result-object p1

    return-object p1
.end method

.method public update([BII)Lorg/apache/commons/codec/digest/Blake3;
    .registers 5

    .line 152
    invoke-static {p1, p2, p3}, Lorg/apache/commons/codec/digest/Blake3;->checkBufferArgs([BII)V

    .line 153
    iget-object v0, p0, Lorg/apache/commons/codec/digest/Blake3;->engineState:Lorg/apache/commons/codec/digest/Blake3$EngineState;

    invoke-static {v0, p1, p2, p3}, Lorg/apache/commons/codec/digest/Blake3$EngineState;->access$200(Lorg/apache/commons/codec/digest/Blake3$EngineState;[BII)V

    return-object p0
.end method

###### Class org.apache.commons.codec.digest.Blake3.AnonymousClass1 (org.apache.commons.codec.digest.Blake3$1)
.class synthetic Lorg/apache/commons/codec/digest/Blake3$1;
.super Ljava/lang/Object;
.source "Blake3.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/codec/digest/Blake3;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation

###### Class org.apache.commons.codec.digest.Blake3.ChunkState (org.apache.commons.codec.digest.Blake3$ChunkState)
.class Lorg/apache/commons/codec/digest/Blake3$ChunkState;
.super Ljava/lang/Object;
.source "Blake3.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/codec/digest/Blake3;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ChunkState"
.end annotation


# instance fields
.field private final block:[B

.field private blockLength:I

.field private blocksCompressed:I

.field private chainingValue:[I

.field private final chunkCounter:J

.field private final flags:I


# direct methods
.method private constructor <init>([IJI)V
    .registers 6

    .line 417
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x40

    new-array v0, v0, [B

    .line 413
    iput-object v0, p0, Lorg/apache/commons/codec/digest/Blake3$ChunkState;->block:[B

    .line 418
    iput-object p1, p0, Lorg/apache/commons/codec/digest/Blake3$ChunkState;->chainingValue:[I

    .line 419
    iput-wide p2, p0, Lorg/apache/commons/codec/digest/Blake3$ChunkState;->chunkCounter:J

    .line 420
    iput p4, p0, Lorg/apache/commons/codec/digest/Blake3$ChunkState;->flags:I

    return-void
.end method

.method synthetic constructor <init>([IJILorg/apache/commons/codec/digest/Blake3$1;)V
    .registers 6

    .line 408
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/apache/commons/codec/digest/Blake3$ChunkState;-><init>([IJI)V

    return-void
.end method

.method static synthetic access$1000(Lorg/apache/commons/codec/digest/Blake3$ChunkState;)I
    .registers 1

    .line 408
    invoke-direct {p0}, Lorg/apache/commons/codec/digest/Blake3$ChunkState;->length()I

    move-result p0

    return p0
.end method

.method static synthetic access$1100(Lorg/apache/commons/codec/digest/Blake3$ChunkState;)Lorg/apache/commons/codec/digest/Blake3$Output;
    .registers 1

    .line 408
    invoke-direct {p0}, Lorg/apache/commons/codec/digest/Blake3$ChunkState;->output()Lorg/apache/commons/codec/digest/Blake3$Output;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1200(Lorg/apache/commons/codec/digest/Blake3$ChunkState;)J
    .registers 3

    .line 408
    iget-wide v0, p0, Lorg/apache/commons/codec/digest/Blake3$ChunkState;->chunkCounter:J

    return-wide v0
.end method

.method static synthetic access$1300(Lorg/apache/commons/codec/digest/Blake3$ChunkState;[BII)V
    .registers 4

    .line 408
    invoke-direct {p0, p1, p2, p3}, Lorg/apache/commons/codec/digest/Blake3$ChunkState;->update([BII)V

    return-void
.end method

.method private length()I
    .registers 3

    .line 424
    iget v0, p0, Lorg/apache/commons/codec/digest/Blake3$ChunkState;->blocksCompressed:I

    mul-int/lit8 v0, v0, 0x40

    iget v1, p0, Lorg/apache/commons/codec/digest/Blake3$ChunkState;->blockLength:I

    add-int/2addr v0, v1

    return v0
.end method

.method private output()Lorg/apache/commons/codec/digest/Blake3$Output;
    .registers 11

    .line 455
    iget-object v0, p0, Lorg/apache/commons/codec/digest/Blake3$ChunkState;->block:[B

    const/16 v1, 0x10

    invoke-static {v0, v1}, Lorg/apache/commons/codec/digest/Blake3;->access$800([BI)[I

    move-result-object v4

    .line 456
    iget v0, p0, Lorg/apache/commons/codec/digest/Blake3$ChunkState;->flags:I

    invoke-direct {p0}, Lorg/apache/commons/codec/digest/Blake3$ChunkState;->startFlag()I

    move-result v1

    or-int/2addr v0, v1

    or-int/lit8 v8, v0, 0x2

    .line 457
    new-instance v0, Lorg/apache/commons/codec/digest/Blake3$Output;

    iget-object v3, p0, Lorg/apache/commons/codec/digest/Blake3$ChunkState;->chainingValue:[I

    iget-wide v5, p0, Lorg/apache/commons/codec/digest/Blake3$ChunkState;->chunkCounter:J

    iget v7, p0, Lorg/apache/commons/codec/digest/Blake3$ChunkState;->blockLength:I

    const/4 v9, 0x0

    move-object v2, v0

    invoke-direct/range {v2 .. v9}, Lorg/apache/commons/codec/digest/Blake3$Output;-><init>([I[IJIILorg/apache/commons/codec/digest/Blake3$1;)V

    return-object v0
.end method

.method private startFlag()I
    .registers 2

    .line 428
    iget v0, p0, Lorg/apache/commons/codec/digest/Blake3$ChunkState;->blocksCompressed:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method private update([BII)V
    .registers 13

    :goto_0
    if-lez p3, :cond_4e

    .line 433
    iget v0, p0, Lorg/apache/commons/codec/digest/Blake3$ChunkState;->blockLength:I

    const/16 v1, 0x40

    if-ne v0, v1, :cond_38

    .line 436
    iget-object v0, p0, Lorg/apache/commons/codec/digest/Blake3$ChunkState;->block:[B

    const/16 v2, 0x10

    invoke-static {v0, v2}, Lorg/apache/commons/codec/digest/Blake3;->access$800([BI)[I

    move-result-object v4

    .line 437
    iget-object v3, p0, Lorg/apache/commons/codec/digest/Blake3$ChunkState;->chainingValue:[I

    const/16 v5, 0x40

    iget-wide v6, p0, Lorg/apache/commons/codec/digest/Blake3$ChunkState;->chunkCounter:J

    iget v0, p0, Lorg/apache/commons/codec/digest/Blake3$ChunkState;->flags:I

    .line 438
    invoke-direct {p0}, Lorg/apache/commons/codec/digest/Blake3$ChunkState;->startFlag()I

    move-result v2

    or-int v8, v0, v2

    invoke-static/range {v3 .. v8}, Lorg/apache/commons/codec/digest/Blake3;->access$600([I[IIJI)[I

    move-result-object v0

    const/16 v2, 0x8

    .line 437
    invoke-static {v0, v2}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    iput-object v0, p0, Lorg/apache/commons/codec/digest/Blake3$ChunkState;->chainingValue:[I

    .line 440
    iget v0, p0, Lorg/apache/commons/codec/digest/Blake3$ChunkState;->blocksCompressed:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/apache/commons/codec/digest/Blake3$ChunkState;->blocksCompressed:I

    const/4 v0, 0x0

    .line 441
    iput v0, p0, Lorg/apache/commons/codec/digest/Blake3$ChunkState;->blockLength:I

    .line 442
    iget-object v2, p0, Lorg/apache/commons/codec/digest/Blake3$ChunkState;->block:[B

    invoke-static {v2, v0}, Ljava/util/Arrays;->fill([BB)V

    .line 445
    :cond_38
    iget v0, p0, Lorg/apache/commons/codec/digest/Blake3$ChunkState;->blockLength:I

    sub-int/2addr v1, v0

    .line 446
    invoke-static {v1, p3}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 447
    iget-object v1, p0, Lorg/apache/commons/codec/digest/Blake3$ChunkState;->block:[B

    iget v2, p0, Lorg/apache/commons/codec/digest/Blake3$ChunkState;->blockLength:I

    invoke-static {p1, p2, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 448
    iget v1, p0, Lorg/apache/commons/codec/digest/Blake3$ChunkState;->blockLength:I

    add-int/2addr v1, v0

    iput v1, p0, Lorg/apache/commons/codec/digest/Blake3$ChunkState;->blockLength:I

    add-int/2addr p2, v0

    sub-int/2addr p3, v0

    goto :goto_0

    :cond_4e
    return-void
.end method

###### Class org.apache.commons.codec.digest.Blake3.EngineState (org.apache.commons.codec.digest.Blake3$EngineState)
.class Lorg/apache/commons/codec/digest/Blake3$EngineState;
.super Ljava/lang/Object;
.source "Blake3.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/codec/digest/Blake3;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "EngineState"
.end annotation


# instance fields
.field private final cvStack:[[I

.field private final flags:I

.field private final key:[I

.field private stackLen:I

.field private state:Lorg/apache/commons/codec/digest/Blake3$ChunkState;


# direct methods
.method private constructor <init>([II)V
    .registers 10

    .line 472
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x36

    new-array v0, v0, [[I

    .line 468
    iput-object v0, p0, Lorg/apache/commons/codec/digest/Blake3$EngineState;->cvStack:[[I

    .line 473
    iput-object p1, p0, Lorg/apache/commons/codec/digest/Blake3$EngineState;->key:[I

    .line 474
    iput p2, p0, Lorg/apache/commons/codec/digest/Blake3$EngineState;->flags:I

    .line 475
    new-instance v0, Lorg/apache/commons/codec/digest/Blake3$ChunkState;

    const-wide/16 v3, 0x0

    const/4 v6, 0x0

    move-object v1, v0

    move-object v2, p1

    move v5, p2

    invoke-direct/range {v1 .. v6}, Lorg/apache/commons/codec/digest/Blake3$ChunkState;-><init>([IJILorg/apache/commons/codec/digest/Blake3$1;)V

    iput-object v0, p0, Lorg/apache/commons/codec/digest/Blake3$EngineState;->state:Lorg/apache/commons/codec/digest/Blake3$ChunkState;

    return-void
.end method

.method synthetic constructor <init>([IILorg/apache/commons/codec/digest/Blake3$1;)V
    .registers 4

    .line 461
    invoke-direct {p0, p1, p2}, Lorg/apache/commons/codec/digest/Blake3$EngineState;-><init>([II)V

    return-void
.end method

.method static synthetic access$100(Lorg/apache/commons/codec/digest/Blake3$EngineState;)V
    .registers 1

    .line 461
    invoke-direct {p0}, Lorg/apache/commons/codec/digest/Blake3$EngineState;->reset()V

    return-void
.end method

.method static synthetic access$200(Lorg/apache/commons/codec/digest/Blake3$EngineState;[BII)V
    .registers 4

    .line 461
    invoke-direct {p0, p1, p2, p3}, Lorg/apache/commons/codec/digest/Blake3$EngineState;->inputData([BII)V

    return-void
.end method

.method static synthetic access$300(Lorg/apache/commons/codec/digest/Blake3$EngineState;[BII)V
    .registers 4

    .line 461
    invoke-direct {p0, p1, p2, p3}, Lorg/apache/commons/codec/digest/Blake3$EngineState;->outputHash([BII)V

    return-void
.end method

.method private addChunkCV([IJ)V
    .registers 8

    :goto_0
    const-wide/16 v0, 0x1

    and-long/2addr v0, p2

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_18

    .line 529
    invoke-direct {p0}, Lorg/apache/commons/codec/digest/Blake3$EngineState;->popCV()[I

    move-result-object v0

    iget-object v1, p0, Lorg/apache/commons/codec/digest/Blake3$EngineState;->key:[I

    iget v2, p0, Lorg/apache/commons/codec/digest/Blake3$EngineState;->flags:I

    invoke-static {v0, p1, v1, v2}, Lorg/apache/commons/codec/digest/Blake3;->access$1600([I[I[II)[I

    move-result-object p1

    const/4 v0, 0x1

    shr-long/2addr p2, v0

    goto :goto_0

    .line 532
    :cond_18
    invoke-direct {p0, p1}, Lorg/apache/commons/codec/digest/Blake3$EngineState;->pushCV([I)V

    return-void
.end method

.method private inputData([BII)V
    .registers 16

    :goto_0
    if-lez p3, :cond_43

    .line 482
    iget-object v0, p0, Lorg/apache/commons/codec/digest/Blake3$EngineState;->state:Lorg/apache/commons/codec/digest/Blake3$ChunkState;

    invoke-static {v0}, Lorg/apache/commons/codec/digest/Blake3$ChunkState;->access$1000(Lorg/apache/commons/codec/digest/Blake3$ChunkState;)I

    move-result v0

    const/16 v1, 0x400

    if-ne v0, v1, :cond_30

    .line 483
    iget-object v0, p0, Lorg/apache/commons/codec/digest/Blake3$EngineState;->state:Lorg/apache/commons/codec/digest/Blake3$ChunkState;

    invoke-static {v0}, Lorg/apache/commons/codec/digest/Blake3$ChunkState;->access$1100(Lorg/apache/commons/codec/digest/Blake3$ChunkState;)Lorg/apache/commons/codec/digest/Blake3$Output;

    move-result-object v0

    invoke-static {v0}, Lorg/apache/commons/codec/digest/Blake3$Output;->access$500(Lorg/apache/commons/codec/digest/Blake3$Output;)[I

    move-result-object v0

    .line 484
    iget-object v2, p0, Lorg/apache/commons/codec/digest/Blake3$EngineState;->state:Lorg/apache/commons/codec/digest/Blake3$ChunkState;

    invoke-static {v2}, Lorg/apache/commons/codec/digest/Blake3$ChunkState;->access$1200(Lorg/apache/commons/codec/digest/Blake3$ChunkState;)J

    move-result-wide v2

    const-wide/16 v4, 0x1

    add-long v8, v2, v4

    .line 485
    invoke-direct {p0, v0, v8, v9}, Lorg/apache/commons/codec/digest/Blake3$EngineState;->addChunkCV([IJ)V

    .line 486
    new-instance v0, Lorg/apache/commons/codec/digest/Blake3$ChunkState;

    iget-object v7, p0, Lorg/apache/commons/codec/digest/Blake3$EngineState;->key:[I

    iget v10, p0, Lorg/apache/commons/codec/digest/Blake3$EngineState;->flags:I

    const/4 v11, 0x0

    move-object v6, v0

    invoke-direct/range {v6 .. v11}, Lorg/apache/commons/codec/digest/Blake3$ChunkState;-><init>([IJILorg/apache/commons/codec/digest/Blake3$1;)V

    iput-object v0, p0, Lorg/apache/commons/codec/digest/Blake3$EngineState;->state:Lorg/apache/commons/codec/digest/Blake3$ChunkState;

    .line 490
    :cond_30
    iget-object v0, p0, Lorg/apache/commons/codec/digest/Blake3$EngineState;->state:Lorg/apache/commons/codec/digest/Blake3$ChunkState;

    invoke-static {v0}, Lorg/apache/commons/codec/digest/Blake3$ChunkState;->access$1000(Lorg/apache/commons/codec/digest/Blake3$ChunkState;)I

    move-result v0

    sub-int/2addr v1, v0

    .line 491
    invoke-static {v1, p3}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 492
    iget-object v1, p0, Lorg/apache/commons/codec/digest/Blake3$EngineState;->state:Lorg/apache/commons/codec/digest/Blake3$ChunkState;

    invoke-static {v1, p1, p2, v0}, Lorg/apache/commons/codec/digest/Blake3$ChunkState;->access$1300(Lorg/apache/commons/codec/digest/Blake3$ChunkState;[BII)V

    add-int/2addr p2, v0

    sub-int/2addr p3, v0

    goto :goto_0

    :cond_43
    return-void
.end method

.method private outputHash([BII)V
    .registers 9

    .line 502
    iget-object v0, p0, Lorg/apache/commons/codec/digest/Blake3$EngineState;->state:Lorg/apache/commons/codec/digest/Blake3$ChunkState;

    invoke-static {v0}, Lorg/apache/commons/codec/digest/Blake3$ChunkState;->access$1100(Lorg/apache/commons/codec/digest/Blake3$ChunkState;)Lorg/apache/commons/codec/digest/Blake3$Output;

    move-result-object v0

    .line 503
    iget v1, p0, Lorg/apache/commons/codec/digest/Blake3$EngineState;->stackLen:I

    :goto_8
    add-int/lit8 v2, v1, -0x1

    if-lez v1, :cond_1e

    .line 505
    iget-object v1, p0, Lorg/apache/commons/codec/digest/Blake3$EngineState;->cvStack:[[I

    aget-object v1, v1, v2

    .line 506
    invoke-static {v0}, Lorg/apache/commons/codec/digest/Blake3$Output;->access$500(Lorg/apache/commons/codec/digest/Blake3$Output;)[I

    move-result-object v0

    iget-object v3, p0, Lorg/apache/commons/codec/digest/Blake3$EngineState;->key:[I

    iget v4, p0, Lorg/apache/commons/codec/digest/Blake3$EngineState;->flags:I

    invoke-static {v1, v0, v3, v4}, Lorg/apache/commons/codec/digest/Blake3;->access$1400([I[I[II)Lorg/apache/commons/codec/digest/Blake3$Output;

    move-result-object v0

    move v1, v2

    goto :goto_8

    .line 508
    :cond_1e
    invoke-static {v0, p1, p2, p3}, Lorg/apache/commons/codec/digest/Blake3$Output;->access$1500(Lorg/apache/commons/codec/digest/Blake3$Output;[BII)V

    return-void
.end method

.method private popCV()[I
    .registers 3

    .line 540
    iget-object v0, p0, Lorg/apache/commons/codec/digest/Blake3$EngineState;->cvStack:[[I

    iget v1, p0, Lorg/apache/commons/codec/digest/Blake3$EngineState;->stackLen:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lorg/apache/commons/codec/digest/Blake3$EngineState;->stackLen:I

    aget-object v0, v0, v1

    return-object v0
.end method

.method private pushCV([I)V
    .registers 5

    .line 536
    iget-object v0, p0, Lorg/apache/commons/codec/digest/Blake3$EngineState;->cvStack:[[I

    iget v1, p0, Lorg/apache/commons/codec/digest/Blake3$EngineState;->stackLen:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/apache/commons/codec/digest/Blake3$EngineState;->stackLen:I

    aput-object p1, v0, v1

    return-void
.end method

.method private reset()V
    .registers 9

    const/4 v0, 0x0

    .line 512
    iput v0, p0, Lorg/apache/commons/codec/digest/Blake3$EngineState;->stackLen:I

    .line 513
    iget-object v0, p0, Lorg/apache/commons/codec/digest/Blake3$EngineState;->cvStack:[[I

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    .line 514
    new-instance v0, Lorg/apache/commons/codec/digest/Blake3$ChunkState;

    iget-object v3, p0, Lorg/apache/commons/codec/digest/Blake3$EngineState;->key:[I

    const-wide/16 v4, 0x0

    iget v6, p0, Lorg/apache/commons/codec/digest/Blake3$EngineState;->flags:I

    const/4 v7, 0x0

    move-object v2, v0

    invoke-direct/range {v2 .. v7}, Lorg/apache/commons/codec/digest/Blake3$ChunkState;-><init>([IJILorg/apache/commons/codec/digest/Blake3$1;)V

    iput-object v0, p0, Lorg/apache/commons/codec/digest/Blake3$EngineState;->state:Lorg/apache/commons/codec/digest/Blake3$ChunkState;

    return-void
.end method

###### Class org.apache.commons.codec.digest.Blake3.Output (org.apache.commons.codec.digest.Blake3$Output)
.class Lorg/apache/commons/codec/digest/Blake3$Output;
.super Ljava/lang/Object;
.source "Blake3.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/codec/digest/Blake3;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Output"
.end annotation


# instance fields
.field private final blockLength:I

.field private final blockWords:[I

.field private final counter:J

.field private final flags:I

.field private final inputChainingValue:[I


# direct methods
.method private constructor <init>([I[IJII)V
    .registers 7

    .line 377
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 378
    iput-object p1, p0, Lorg/apache/commons/codec/digest/Blake3$Output;->inputChainingValue:[I

    .line 379
    iput-object p2, p0, Lorg/apache/commons/codec/digest/Blake3$Output;->blockWords:[I

    .line 380
    iput-wide p3, p0, Lorg/apache/commons/codec/digest/Blake3$Output;->counter:J

    .line 381
    iput p5, p0, Lorg/apache/commons/codec/digest/Blake3$Output;->blockLength:I

    .line 382
    iput p6, p0, Lorg/apache/commons/codec/digest/Blake3$Output;->flags:I

    return-void
.end method

.method synthetic constructor <init>([I[IJIILorg/apache/commons/codec/digest/Blake3$1;)V
    .registers 8

    .line 368
    invoke-direct/range {p0 .. p6}, Lorg/apache/commons/codec/digest/Blake3$Output;-><init>([I[IJII)V

    return-void
.end method

.method static synthetic access$1500(Lorg/apache/commons/codec/digest/Blake3$Output;[BII)V
    .registers 4

    .line 368
    invoke-direct {p0, p1, p2, p3}, Lorg/apache/commons/codec/digest/Blake3$Output;->rootOutputBytes([BII)V

    return-void
.end method

.method static synthetic access$500(Lorg/apache/commons/codec/digest/Blake3$Output;)[I
    .registers 1

    .line 368
    invoke-direct {p0}, Lorg/apache/commons/codec/digest/Blake3$Output;->chainingValue()[I

    move-result-object p0

    return-object p0
.end method

.method private chainingValue()[I
    .registers 7

    .line 386
    iget-object v0, p0, Lorg/apache/commons/codec/digest/Blake3$Output;->inputChainingValue:[I

    iget-object v1, p0, Lorg/apache/commons/codec/digest/Blake3$Output;->blockWords:[I

    iget v2, p0, Lorg/apache/commons/codec/digest/Blake3$Output;->blockLength:I

    iget-wide v3, p0, Lorg/apache/commons/codec/digest/Blake3$Output;->counter:J

    iget v5, p0, Lorg/apache/commons/codec/digest/Blake3$Output;->flags:I

    .line 387
    invoke-static/range {v0 .. v5}, Lorg/apache/commons/codec/digest/Blake3;->access$600([I[IIJI)[I

    move-result-object v0

    const/16 v1, 0x8

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    return-object v0
.end method

.method private rootOutputBytes([BII)V
    .registers 14

    const/4 v0, 0x0

    move v1, v0

    :goto_2
    if-lez p3, :cond_31

    const/16 v2, 0x40

    .line 393
    invoke-static {v2, p3}, Ljava/lang/Math;->min(II)I

    move-result v2

    sub-int/2addr p3, v2

    .line 395
    iget-object v3, p0, Lorg/apache/commons/codec/digest/Blake3$Output;->inputChainingValue:[I

    iget-object v4, p0, Lorg/apache/commons/codec/digest/Blake3$Output;->blockWords:[I

    iget v5, p0, Lorg/apache/commons/codec/digest/Blake3$Output;->blockLength:I

    add-int/lit8 v9, v1, 0x1

    int-to-long v6, v1

    iget v1, p0, Lorg/apache/commons/codec/digest/Blake3$Output;->flags:I

    or-int/lit8 v8, v1, 0x8

    .line 396
    invoke-static/range {v3 .. v8}, Lorg/apache/commons/codec/digest/Blake3;->access$600([I[IIJI)[I

    move-result-object v1

    move v3, v0

    :goto_1d
    if-lez v2, :cond_2f

    const/4 v4, 0x4

    .line 399
    invoke-static {v4, v2}, Ljava/lang/Math;->min(II)I

    move-result v4

    add-int/lit8 v5, v3, 0x1

    .line 400
    aget v3, v1, v3

    invoke-static {v3, p1, p2, v4}, Lorg/apache/commons/codec/digest/Blake3;->access$700(I[BII)V

    add-int/2addr p2, v4

    sub-int/2addr v2, v4

    move v3, v5

    goto :goto_1d

    :cond_2f
    move v1, v9

    goto :goto_2

    :cond_31
    return-void
.end method
