###### Class org.apache.tools.tar.TarUtils (org.apache.tools.tar.TarUtils)
.class public Lorg/apache/tools/tar/TarUtils;
.super Ljava/lang/Object;
.source "TarUtils.java"


# static fields
.field private static final BYTE_MASK:I = 0xff

.field static final DEFAULT_ENCODING:Lorg/apache/tools/zip/ZipEncoding;

.field static final FALLBACK_ENCODING:Lorg/apache/tools/zip/ZipEncoding;

.field private static final NUL:Ljava/lang/String; = "\u0000"

.field private static final NUL_BY_ENCODING:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Lorg/apache/tools/zip/ZipEncoding;",
            "[B>;"
        }
    .end annotation
.end field

.field private static final X:Ljava/lang/String; = "X"

.field private static final X_NUL:Ljava/lang/String; = "X\u0000"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 46
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lorg/apache/tools/tar/TarUtils;->NUL_BY_ENCODING:Ljava/util/WeakHashMap;

    const/4 v0, 0x0

    .line 49
    invoke-static {v0}, Lorg/apache/tools/zip/ZipEncodingHelper;->getZipEncoding(Ljava/lang/String;)Lorg/apache/tools/zip/ZipEncoding;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/tar/TarUtils;->DEFAULT_ENCODING:Lorg/apache/tools/zip/ZipEncoding;

    .line 54
    new-instance v0, Lorg/apache/tools/tar/TarUtils$1;

    invoke-direct {v0}, Lorg/apache/tools/tar/TarUtils$1;-><init>()V

    sput-object v0, Lorg/apache/tools/tar/TarUtils;->FALLBACK_ENCODING:Lorg/apache/tools/zip/ZipEncoding;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static computeCheckSum([B)J
    .registers 7

    .line 620
    array-length v0, p0

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    :goto_4
    if-ge v3, v0, :cond_f

    aget-byte v4, p0, v3

    and-int/lit16 v4, v4, 0xff

    int-to-long v4, v4

    add-long/2addr v1, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_f
    return-wide v1
.end method

.method private static exceptionMessage([BIIIB)Ljava/lang/String;
    .registers 7

    .line 248
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p0, p1, p2}, Ljava/lang/String;-><init>([BII)V

    const-string p0, "\u0000"

    const-string/jumbo v1, "{NUL}"

    .line 250
    invoke-virtual {v0, p0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 252
    invoke-static {p4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p4

    aput-object p4, v0, v1

    sub-int/2addr p3, p1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p3, 0x1

    aput-object p1, v0, p3

    const/4 p1, 0x2

    aput-object p0, v0, p1

    const/4 p0, 0x3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v0, p0

    const-string p0, "Invalid byte %s at offset %d in \'%s\' len=%d"

    .line 251
    invoke-static {p0, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static formatBigIntegerBinary(J[BIIZ)V
    .registers 7

    .line 575
    invoke-static {p0, p1}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object p0

    .line 576
    invoke-virtual {p0}, Ljava/math/BigInteger;->toByteArray()[B

    move-result-object p0

    .line 577
    array-length p1, p0

    add-int/2addr p4, p3

    sub-int/2addr p4, p1

    const/4 v0, 0x0

    .line 579
    invoke-static {p0, v0, p2, p4, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    if-eqz p5, :cond_13

    const/16 v0, 0xff

    :cond_13
    int-to-byte p0, v0

    :goto_14
    add-int/lit8 p3, p3, 0x1

    if-ge p3, p4, :cond_1b

    .line 582
    aput-byte p0, p2, p3

    goto :goto_14

    :cond_1b
    return-void
.end method

.method public static formatCheckSumOctalBytes(J[BII)I
    .registers 6

    add-int/lit8 v0, p4, -0x2

    .line 603
    invoke-static {p0, p1, p2, p3, v0}, Lorg/apache/tools/tar/TarUtils;->formatUnsignedOctalString(J[BII)V

    add-int/lit8 p0, v0, 0x1

    add-int/2addr v0, p3

    const/4 p1, 0x0

    .line 605
    aput-byte p1, p2, v0

    add-int/2addr p0, p3

    const/16 p1, 0x20

    .line 606
    aput-byte p1, p2, p0

    add-int/2addr p3, p4

    return p3
.end method

.method private static formatLongBinary(J[BIIZ)V
    .registers 15

    add-int/lit8 v0, p4, -0x1

    const/16 v1, 0x8

    mul-int/2addr v0, v1

    const-wide/16 v2, 0x1

    shl-long v4, v2, v0

    .line 555
    invoke-static {p0, p1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v6

    cmp-long v8, v6, v4

    if-gez v8, :cond_2b

    if-eqz p5, :cond_1d

    sub-long/2addr v4, v2

    xor-long p0, v6, v4

    const/16 p5, 0xff

    shl-int/2addr p5, v0

    int-to-long v4, p5

    or-long/2addr p0, v4

    add-long v6, p0, v2

    :cond_1d
    add-int/2addr p4, p3

    add-int/lit8 p4, p4, -0x1

    :goto_20
    if-lt p4, p3, :cond_2a

    long-to-int p0, v6

    int-to-byte p0, p0

    .line 566
    aput-byte p0, p2, p4

    shr-long/2addr v6, v1

    add-int/lit8 p4, p4, -0x1

    goto :goto_20

    :cond_2a
    return-void

    .line 557
    :cond_2b
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p5, "Value "

    invoke-direct {p3, p5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " is too large for "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " byte field."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public static formatLongOctalBytes(J[BII)I
    .registers 6

    add-int/lit8 v0, p4, -0x1

    .line 508
    invoke-static {p0, p1, p2, p3, v0}, Lorg/apache/tools/tar/TarUtils;->formatUnsignedOctalString(J[BII)V

    add-int/2addr v0, p3

    const/16 p0, 0x20

    .line 509
    aput-byte p0, p2, v0

    add-int/2addr p3, p4

    return p3
.end method

.method public static formatLongOctalOrBinaryBytes(J[BII)I
    .registers 14

    const/16 v0, 0x8

    if-ne p4, v0, :cond_8

    const-wide/32 v0, 0x1fffff

    goto :goto_d

    :cond_8
    const-wide v0, 0x1ffffffffL

    :goto_d
    const-wide/16 v2, 0x0

    cmp-long v2, p0, v2

    if-gez v2, :cond_15

    const/4 v2, 0x1

    goto :goto_16

    :cond_15
    const/4 v2, 0x0

    :goto_16
    if-nez v2, :cond_21

    cmp-long v0, p0, v0

    if-gtz v0, :cond_21

    .line 538
    invoke-static {p0, p1, p2, p3, p4}, Lorg/apache/tools/tar/TarUtils;->formatLongOctalBytes(J[BII)I

    move-result p0

    return p0

    :cond_21
    const/16 v0, 0x9

    if-ge p4, v0, :cond_2d

    move-wide v3, p0

    move-object v5, p2

    move v6, p3

    move v7, p4

    move v8, v2

    .line 542
    invoke-static/range {v3 .. v8}, Lorg/apache/tools/tar/TarUtils;->formatLongBinary(J[BIIZ)V

    :cond_2d
    move-wide v3, p0

    move-object v5, p2

    move v6, p3

    move v7, p4

    move v8, v2

    .line 544
    invoke-static/range {v3 .. v8}, Lorg/apache/tools/tar/TarUtils;->formatBigIntegerBinary(J[BIIZ)V

    if-eqz v2, :cond_3a

    const/16 p0, 0xff

    goto :goto_3c

    :cond_3a
    const/16 p0, 0x80

    :goto_3c
    int-to-byte p0, p0

    .line 546
    aput-byte p0, p2, p3

    add-int/2addr p3, p4

    return p3
.end method

.method public static formatNameBytes(Ljava/lang/String;[BII)I
    .registers 5

    .line 381
    :try_start_0
    sget-object v0, Lorg/apache/tools/tar/TarUtils;->DEFAULT_ENCODING:Lorg/apache/tools/zip/ZipEncoding;

    invoke-static {p0, p1, p2, p3, v0}, Lorg/apache/tools/tar/TarUtils;->formatNameBytes(Ljava/lang/String;[BIILorg/apache/tools/zip/ZipEncoding;)I

    move-result p0
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_6} :catch_7

    return p0

    .line 384
    :catch_7
    :try_start_7
    sget-object v0, Lorg/apache/tools/tar/TarUtils;->FALLBACK_ENCODING:Lorg/apache/tools/zip/ZipEncoding;

    invoke-static {p0, p1, p2, p3, v0}, Lorg/apache/tools/tar/TarUtils;->formatNameBytes(Ljava/lang/String;[BIILorg/apache/tools/zip/ZipEncoding;)I

    move-result p0
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_d} :catch_e

    return p0

    :catch_e
    move-exception p0

    .line 388
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public static formatNameBytes(Ljava/lang/String;[BIILorg/apache/tools/zip/ZipEncoding;)I
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 414
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 415
    invoke-interface {p4, p0}, Lorg/apache/tools/zip/ZipEncoding;->encode(Ljava/lang/String;)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 416
    :goto_8
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v2

    const/4 v3, 0x0

    if-le v2, p3, :cond_1c

    if-lez v0, :cond_1c

    add-int/lit8 v0, v0, -0x1

    .line 417
    invoke-virtual {p0, v3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p4, v1}, Lorg/apache/tools/zip/ZipEncoding;->encode(Ljava/lang/String;)Ljava/nio/ByteBuffer;

    move-result-object v1

    goto :goto_8

    .line 419
    :cond_1c
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->limit()I

    move-result p0

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result p4

    sub-int/2addr p0, p4

    .line 420
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p4

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v0

    invoke-static {p4, v0, p1, p2, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :goto_30
    if-ge p0, p3, :cond_39

    add-int p4, p2, p0

    .line 424
    aput-byte v3, p1, p4

    add-int/lit8 p0, p0, 0x1

    goto :goto_30

    :cond_39
    add-int/2addr p2, p3

    return p2
.end method

.method public static formatOctalBytes(J[BII)I
    .registers 6

    add-int/lit8 v0, p4, -0x2

    .line 482
    invoke-static {p0, p1, p2, p3, v0}, Lorg/apache/tools/tar/TarUtils;->formatUnsignedOctalString(J[BII)V

    add-int/lit8 p0, v0, 0x1

    add-int/2addr v0, p3

    const/16 p1, 0x20

    .line 484
    aput-byte p1, p2, v0

    add-int/2addr p0, p3

    const/4 p1, 0x0

    .line 485
    aput-byte p1, p2, p0

    add-int/2addr p3, p4

    return p3
.end method

.method public static formatUnsignedOctalString(J[BII)V
    .registers 15

    add-int/lit8 v0, p4, -0x1

    const-wide/16 v1, 0x0

    cmp-long v3, p0, v1

    const/16 v4, 0x30

    if-nez v3, :cond_10

    add-int/lit8 p0, v0, -0x1

    add-int/2addr v0, p3

    .line 444
    aput-byte v4, p2, v0

    goto :goto_2c

    :cond_10
    move-wide v5, p0

    :goto_11
    const/4 v3, 0x3

    if-ltz v0, :cond_27

    cmp-long v7, v5, v1

    if-eqz v7, :cond_27

    add-int v7, p3, v0

    const-wide/16 v8, 0x7

    and-long/2addr v8, v5

    long-to-int v8, v8

    int-to-byte v8, v8

    add-int/2addr v8, v4

    int-to-byte v8, v8

    .line 449
    aput-byte v8, p2, v7

    ushr-long/2addr v5, v3

    add-int/lit8 v0, v0, -0x1

    goto :goto_11

    :cond_27
    cmp-long v1, v5, v1

    if-nez v1, :cond_36

    move p0, v0

    :goto_2c
    if-ltz p0, :cond_35

    add-int p1, p3, p0

    .line 461
    aput-byte v4, p2, p1

    add-int/lit8 p0, p0, -0x1

    goto :goto_2c

    :cond_35
    return-void

    .line 454
    :cond_36
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-array p3, v3, [Ljava/lang/Object;

    const/4 v0, 0x0

    .line 456
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    aput-object v1, p3, v0

    const/4 v0, 0x1

    invoke-static {p0, p1}, Ljava/lang/Long;->toOctalString(J)Ljava/lang/String;

    move-result-object p0

    aput-object p0, p3, v0

    const/4 p0, 0x2

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, p3, p0

    const-string p0, "%d=%s will not fit in octal number buffer of length %d"

    .line 454
    invoke-static {p0, p3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method private static getNulByteEquivalent(Lorg/apache/tools/zip/ZipEncoding;)[B
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 329
    sget-object v0, Lorg/apache/tools/tar/TarUtils;->NUL_BY_ENCODING:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    if-nez v1, :cond_11

    .line 331
    invoke-static {p0}, Lorg/apache/tools/tar/TarUtils;->getUncachedNulByteEquivalent(Lorg/apache/tools/zip/ZipEncoding;)[B

    move-result-object v1

    .line 332
    invoke-virtual {v0, p0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_11
    return-object v1
.end method

.method private static getUncachedNulByteEquivalent(Lorg/apache/tools/zip/ZipEncoding;)[B
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "\u0000"

    .line 338
    invoke-interface {p0, v0}, Lorg/apache/tools/zip/ZipEncoding;->encode(Ljava/lang/String;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 339
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v1

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    sub-int/2addr v1, v2

    .line 341
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v2

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v3

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v0

    add-int/2addr v0, v1

    invoke-static {v2, v3, v0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    const/4 v2, 0x1

    if-gt v1, v2, :cond_24

    return-object v0

    :cond_24
    const-string v1, "X"

    .line 345
    invoke-interface {p0, v1}, Lorg/apache/tools/zip/ZipEncoding;->encode(Ljava/lang/String;)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 346
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v2

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v3

    sub-int/2addr v2, v3

    const-string v3, "X\u0000"

    .line 347
    invoke-interface {p0, v3}, Lorg/apache/tools/zip/ZipEncoding;->encode(Ljava/lang/String;)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 348
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v3

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v4

    sub-int/2addr v3, v4

    if-lt v2, v3, :cond_45

    return-object v0

    .line 353
    :cond_45
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v4

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v5

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v1

    add-int/2addr v1, v2

    invoke-static {v4, v5, v1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v1

    .line 355
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v4

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v5

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v6

    add-int/2addr v6, v2

    invoke-static {v4, v5, v6}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v4

    .line 356
    invoke-static {v1, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_80

    .line 358
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v1

    add-int/2addr v1, v2

    .line 359
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result p0

    add-int/2addr p0, v3

    .line 358
    invoke-static {v0, v1, p0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p0

    return-object p0

    :cond_80
    return-object v0
.end method

.method private static parseBinaryBigInteger([BIIZ)J
    .registers 8

    add-int/lit8 v0, p2, -0x1

    .line 209
    new-array v1, v0, [B

    add-int/lit8 v2, p1, 0x1

    const/4 v3, 0x0

    .line 210
    invoke-static {p0, v2, v1, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 211
    new-instance p0, Ljava/math/BigInteger;

    invoke-direct {p0, v1}, Ljava/math/BigInteger;-><init>([B)V

    if-eqz p3, :cond_1f

    const-wide/16 v0, -0x1

    .line 214
    invoke-static {v0, v1}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/math/BigInteger;->add(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p0

    invoke-virtual {p0}, Ljava/math/BigInteger;->not()Ljava/math/BigInteger;

    move-result-object p0

    .line 216
    :cond_1f
    invoke-virtual {p0}, Ljava/math/BigInteger;->bitLength()I

    move-result v0

    const/16 v1, 0x3f

    if-gt v0, v1, :cond_2f

    .line 221
    invoke-virtual {p0}, Ljava/math/BigInteger;->longValue()J

    move-result-wide p0

    if-eqz p3, :cond_2e

    neg-long p0, p0

    :cond_2e
    return-wide p0

    .line 217
    :cond_2f
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const/4 p3, 0x2

    new-array p3, p3, [Ljava/lang/Object;

    .line 219
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, p3, v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, p3, p2

    const-string p1, "At offset %d, %d byte binary number exceeds maximum signed long value"

    .line 217
    invoke-static {p1, p3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static parseBinaryLong([BIIZ)J
    .registers 10

    const/16 v0, 0x9

    const/4 v1, 0x1

    if-ge p2, v0, :cond_2f

    const-wide/16 v2, 0x0

    move v0, v1

    :goto_8
    if-ge v0, p2, :cond_18

    const/16 v4, 0x8

    shl-long/2addr v2, v4

    add-int v4, p1, v0

    .line 195
    aget-byte v4, p0, v4

    and-int/lit16 v4, v4, 0xff

    int-to-long v4, v4

    add-long/2addr v2, v4

    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    :cond_18
    if-eqz p3, :cond_2b

    const-wide/16 p0, 0x1

    sub-long/2addr v2, p0

    sub-int/2addr p2, v1

    int-to-double v0, p2

    const-wide/high16 v4, 0x4020000000000000L    # 8.0

    mul-double/2addr v0, v4

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    .line 200
    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    double-to-long v0, v0

    sub-long/2addr v0, p0

    xor-long/2addr v2, v0

    :cond_2b
    if-eqz p3, :cond_2e

    neg-long v2, v2

    :cond_2e
    return-wide v2

    .line 189
    :cond_2f
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const/4 p3, 0x2

    new-array p3, p3, [Ljava/lang/Object;

    const/4 v0, 0x0

    .line 191
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, p3, v0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, p3, v1

    const-string p1, "At offset %d, %d byte binary number exceeds maximum signed long value"

    .line 189
    invoke-static {p1, p3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static parseBoolean([BI)Z
    .registers 2

    .line 235
    aget-byte p0, p0, p1

    const/4 p1, 0x1

    if-ne p0, p1, :cond_6

    goto :goto_7

    :cond_6
    const/4 p1, 0x0

    :goto_7
    return p1
.end method

.method public static parseName([BII)Ljava/lang/String;
    .registers 4

    .line 267
    :try_start_0
    sget-object v0, Lorg/apache/tools/tar/TarUtils;->DEFAULT_ENCODING:Lorg/apache/tools/zip/ZipEncoding;

    invoke-static {p0, p1, p2, v0}, Lorg/apache/tools/tar/TarUtils;->parseName([BIILorg/apache/tools/zip/ZipEncoding;)Ljava/lang/String;

    move-result-object p0
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_6} :catch_7

    return-object p0

    .line 270
    :catch_7
    :try_start_7
    sget-object v0, Lorg/apache/tools/tar/TarUtils;->FALLBACK_ENCODING:Lorg/apache/tools/zip/ZipEncoding;

    invoke-static {p0, p1, p2, v0}, Lorg/apache/tools/tar/TarUtils;->parseName([BIILorg/apache/tools/zip/ZipEncoding;)Ljava/lang/String;

    move-result-object p0
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_d} :catch_e

    return-object p0

    :catch_e
    move-exception p0

    .line 273
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public static parseName([BIILorg/apache/tools/zip/ZipEncoding;)Ljava/lang/String;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 295
    invoke-static {p3}, Lorg/apache/tools/tar/TarUtils;->getNulByteEquivalent(Lorg/apache/tools/zip/ZipEncoding;)[B

    move-result-object v0

    .line 296
    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v3, :cond_19

    .line 299
    aget-byte v0, v0, v2

    :goto_b
    if-ge v2, p2, :cond_17

    add-int v1, p1, v2

    .line 301
    aget-byte v1, p0, v1

    if-ne v1, v0, :cond_14

    goto :goto_17

    :cond_14
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    :cond_17
    :goto_17
    move p2, v2

    goto :goto_38

    :cond_19
    if-nez v1, :cond_1c

    goto :goto_38

    :cond_1c
    move v4, v2

    :goto_1d
    sub-int v5, p2, v1

    if-gt v4, v5, :cond_34

    add-int v5, p1, v4

    add-int v6, v5, v1

    .line 311
    invoke-static {p0, v5, v6}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v5

    .line 312
    invoke-static {v5, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v5

    if-eqz v5, :cond_31

    move v2, v3

    goto :goto_34

    :cond_31
    add-int/lit8 v4, v4, 0x1

    goto :goto_1d

    :cond_34
    :goto_34
    if-nez v2, :cond_37

    goto :goto_38

    :cond_37
    move p2, v4

    :goto_38
    if-lez p2, :cond_44

    add-int/2addr p2, p1

    .line 322
    invoke-static {p0, p1, p2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p0

    .line 323
    invoke-interface {p3, p0}, Lorg/apache/tools/zip/ZipEncoding;->decode([B)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_44
    const-string p0, ""

    return-object p0
.end method

.method public static parseOctal([BII)J
    .registers 9

    add-int v0, p1, p2

    const/4 v1, 0x2

    if-lt p2, v1, :cond_49

    .line 118
    aget-byte v1, p0, p1

    const-wide/16 v2, 0x0

    if-nez v1, :cond_c

    return-wide v2

    :cond_c
    move v1, p1

    :goto_d
    const/16 v4, 0x20

    if-ge v1, v0, :cond_18

    .line 124
    aget-byte v5, p0, v1

    if-ne v5, v4, :cond_18

    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    :cond_18
    add-int/lit8 v5, v0, -0x1

    .line 135
    aget-byte v5, p0, v5

    :goto_1c
    if-ge v1, v0, :cond_29

    if-eqz v5, :cond_22

    if-ne v5, v4, :cond_29

    :cond_22
    add-int/lit8 v0, v0, -0x1

    add-int/lit8 v5, v0, -0x1

    .line 138
    aget-byte v5, p0, v5

    goto :goto_1c

    :cond_29
    :goto_29
    if-ge v1, v0, :cond_48

    .line 142
    aget-byte v4, p0, v1

    const/16 v5, 0x30

    if-lt v4, v5, :cond_3e

    const/16 v5, 0x37

    if-gt v4, v5, :cond_3e

    const/4 v5, 0x3

    shl-long/2addr v2, v5

    add-int/lit8 v4, v4, -0x30

    int-to-long v4, v4

    add-long/2addr v2, v4

    add-int/lit8 v1, v1, 0x1

    goto :goto_29

    .line 145
    :cond_3e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 146
    invoke-static {p0, p1, p2, v1, v4}, Lorg/apache/tools/tar/TarUtils;->exceptionMessage([BIIIB)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_48
    return-wide v2

    .line 115
    :cond_49
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Length "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " must be at least 2"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static parseOctalOrBinary([BII)J
    .registers 5

    .line 175
    aget-byte v0, p0, p1

    and-int/lit16 v1, v0, 0x80

    if-nez v1, :cond_b

    .line 176
    invoke-static {p0, p1, p2}, Lorg/apache/tools/tar/TarUtils;->parseOctal([BII)J

    move-result-wide p0

    return-wide p0

    :cond_b
    const/4 v1, -0x1

    if-ne v0, v1, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    const/16 v1, 0x9

    if-ge p2, v1, :cond_1a

    .line 180
    invoke-static {p0, p1, p2, v0}, Lorg/apache/tools/tar/TarUtils;->parseBinaryLong([BIIZ)J

    move-result-wide p0

    return-wide p0

    .line 182
    :cond_1a
    invoke-static {p0, p1, p2, v0}, Lorg/apache/tools/tar/TarUtils;->parseBinaryBigInteger([BIIZ)J

    move-result-wide p0

    return-wide p0
.end method

###### Class org.apache.tools.tar.TarUtils.AnonymousClass1 (org.apache.tools.tar.TarUtils$1)
.class Lorg/apache/tools/tar/TarUtils$1;
.super Ljava/lang/Object;
.source "TarUtils.java"

# interfaces
.implements Lorg/apache/tools/zip/ZipEncoding;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/tar/TarUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public canEncode(Ljava/lang/String;)Z
    .registers 2

    const/4 p1, 0x1

    return p1
.end method

.method public decode([B)Ljava/lang/String;
    .registers 6

    .line 71
    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 73
    array-length v1, p1

    const/4 v2, 0x0

    :goto_8
    if-ge v2, v1, :cond_18

    aget-byte v3, p1, v2

    if-nez v3, :cond_f

    goto :goto_18

    :cond_f
    and-int/lit16 v3, v3, 0xff

    int-to-char v3, v3

    .line 77
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    .line 80
    :cond_18
    :goto_18
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public encode(Ljava/lang/String;)Ljava/nio/ByteBuffer;
    .registers 6

    .line 60
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    .line 61
    new-array v1, v0, [B

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v0, :cond_13

    .line 65
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    int-to-byte v3, v3

    aput-byte v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 67
    :cond_13
    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    return-object p1
.end method
