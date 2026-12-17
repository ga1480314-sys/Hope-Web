###### Class org.apache.commons.codec.binary.BinaryCodec (org.apache.commons.codec.binary.BinaryCodec)
.class public Lorg/apache/commons/codec/binary/BinaryCodec;
.super Ljava/lang/Object;
.source "BinaryCodec.java"

# interfaces
.implements Lorg/apache/commons/codec/BinaryDecoder;
.implements Lorg/apache/commons/codec/BinaryEncoder;


# static fields
.field private static final BITS:[I

.field private static final BIT_0:I = 0x1

.field private static final BIT_1:I = 0x2

.field private static final BIT_2:I = 0x4

.field private static final BIT_3:I = 0x8

.field private static final BIT_4:I = 0x10

.field private static final BIT_5:I = 0x20

.field private static final BIT_6:I = 0x40

.field private static final BIT_7:I = 0x80

.field private static final EMPTY_BYTE_ARRAY:[B

.field private static final EMPTY_CHAR_ARRAY:[C


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/4 v0, 0x0

    new-array v1, v0, [C

    .line 41
    sput-object v1, Lorg/apache/commons/codec/binary/BinaryCodec;->EMPTY_CHAR_ARRAY:[C

    new-array v0, v0, [B

    .line 44
    sput-object v0, Lorg/apache/commons/codec/binary/BinaryCodec;->EMPTY_BYTE_ARRAY:[B

    const/16 v0, 0x8

    new-array v0, v0, [I

    .line 70
    fill-array-data v0, :array_14

    sput-object v0, Lorg/apache/commons/codec/binary/BinaryCodec;->BITS:[I

    return-void

    nop

    :array_14
    .array-data 4
        0x1
        0x2
        0x4
        0x8
        0x10
        0x20
        0x40
        0x80
    .end array-data
.end method

.method public constructor <init>()V
    .registers 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static fromAscii([B)[B
    .registers 10

    .line 80
    invoke-static {p0}, Lorg/apache/commons/codec/binary/BinaryCodec;->isEmpty([B)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 81
    sget-object p0, Lorg/apache/commons/codec/binary/BinaryCodec;->EMPTY_BYTE_ARRAY:[B

    return-object p0

    .line 83
    :cond_9
    array-length v0, p0

    shr-int/lit8 v1, v0, 0x3

    .line 85
    new-array v2, v1, [B

    add-int/lit8 v0, v0, -0x1

    const/4 v3, 0x0

    move v4, v3

    :goto_12
    if-ge v4, v1, :cond_32

    move v5, v3

    .line 91
    :goto_15
    sget-object v6, Lorg/apache/commons/codec/binary/BinaryCodec;->BITS:[I

    array-length v7, v6

    if-ge v5, v7, :cond_2d

    sub-int v7, v0, v5

    .line 92
    aget-byte v7, p0, v7

    const/16 v8, 0x31

    if-ne v7, v8, :cond_2a

    .line 93
    aget-byte v7, v2, v4

    aget v6, v6, v5

    or-int/2addr v6, v7

    int-to-byte v6, v6

    aput-byte v6, v2, v4

    :cond_2a
    add-int/lit8 v5, v5, 0x1

    goto :goto_15

    :cond_2d
    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v0, v0, -0x8

    goto :goto_12

    :cond_32
    return-object v2
.end method

.method public static fromAscii([C)[B
    .registers 10

    if-eqz p0, :cond_30

    .line 113
    array-length v0, p0

    if-nez v0, :cond_6

    goto :goto_30

    .line 116
    :cond_6
    array-length v0, p0

    shr-int/lit8 v1, v0, 0x3

    .line 118
    new-array v2, v1, [B

    add-int/lit8 v0, v0, -0x1

    const/4 v3, 0x0

    move v4, v3

    :goto_f
    if-ge v4, v1, :cond_2f

    move v5, v3

    .line 124
    :goto_12
    sget-object v6, Lorg/apache/commons/codec/binary/BinaryCodec;->BITS:[I

    array-length v7, v6

    if-ge v5, v7, :cond_2a

    sub-int v7, v0, v5

    .line 125
    aget-char v7, p0, v7

    const/16 v8, 0x31

    if-ne v7, v8, :cond_27

    .line 126
    aget-byte v7, v2, v4

    aget v6, v6, v5

    or-int/2addr v6, v7

    int-to-byte v6, v6

    aput-byte v6, v2, v4

    :cond_27
    add-int/lit8 v5, v5, 0x1

    goto :goto_12

    :cond_2a
    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v0, v0, -0x8

    goto :goto_f

    :cond_2f
    return-object v2

    .line 114
    :cond_30
    :goto_30
    sget-object p0, Lorg/apache/commons/codec/binary/BinaryCodec;->EMPTY_BYTE_ARRAY:[B

    return-object p0
.end method

.method static isEmpty([B)Z
    .registers 1

    if-eqz p0, :cond_8

    .line 141
    array-length p0, p0

    if-nez p0, :cond_6

    goto :goto_8

    :cond_6
    const/4 p0, 0x0

    goto :goto_9

    :cond_8
    :goto_8
    const/4 p0, 0x1

    :goto_9
    return p0
.end method

.method public static toAsciiBytes([B)[B
    .registers 9

    .line 154
    invoke-static {p0}, Lorg/apache/commons/codec/binary/BinaryCodec;->isEmpty([B)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 155
    sget-object p0, Lorg/apache/commons/codec/binary/BinaryCodec;->EMPTY_BYTE_ARRAY:[B

    return-object p0

    .line 157
    :cond_9
    array-length v0, p0

    shl-int/lit8 v1, v0, 0x3

    .line 159
    new-array v2, v1, [B

    add-int/lit8 v1, v1, -0x1

    const/4 v3, 0x0

    move v4, v3

    :goto_12
    if-ge v4, v0, :cond_36

    move v5, v3

    .line 165
    :goto_15
    sget-object v6, Lorg/apache/commons/codec/binary/BinaryCodec;->BITS:[I

    array-length v7, v6

    if-ge v5, v7, :cond_31

    .line 166
    aget-byte v7, p0, v4

    aget v6, v6, v5

    and-int/2addr v6, v7

    if-nez v6, :cond_28

    sub-int v6, v1, v5

    const/16 v7, 0x30

    .line 167
    aput-byte v7, v2, v6

    goto :goto_2e

    :cond_28
    sub-int v6, v1, v5

    const/16 v7, 0x31

    .line 169
    aput-byte v7, v2, v6

    :goto_2e
    add-int/lit8 v5, v5, 0x1

    goto :goto_15

    :cond_31
    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v1, v1, -0x8

    goto :goto_12

    :cond_36
    return-object v2
.end method

.method public static toAsciiChars([B)[C
    .registers 9

    .line 185
    invoke-static {p0}, Lorg/apache/commons/codec/binary/BinaryCodec;->isEmpty([B)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 186
    sget-object p0, Lorg/apache/commons/codec/binary/BinaryCodec;->EMPTY_CHAR_ARRAY:[C

    return-object p0

    .line 188
    :cond_9
    array-length v0, p0

    shl-int/lit8 v1, v0, 0x3

    .line 190
    new-array v2, v1, [C

    add-int/lit8 v1, v1, -0x1

    const/4 v3, 0x0

    move v4, v3

    :goto_12
    if-ge v4, v0, :cond_36

    move v5, v3

    .line 196
    :goto_15
    sget-object v6, Lorg/apache/commons/codec/binary/BinaryCodec;->BITS:[I

    array-length v7, v6

    if-ge v5, v7, :cond_31

    .line 197
    aget-byte v7, p0, v4

    aget v6, v6, v5

    and-int/2addr v6, v7

    if-nez v6, :cond_28

    sub-int v6, v1, v5

    const/16 v7, 0x30

    .line 198
    aput-char v7, v2, v6

    goto :goto_2e

    :cond_28
    sub-int v6, v1, v5

    const/16 v7, 0x31

    .line 200
    aput-char v7, v2, v6

    :goto_2e
    add-int/lit8 v5, v5, 0x1

    goto :goto_15

    :cond_31
    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v1, v1, -0x8

    goto :goto_12

    :cond_36
    return-object v2
.end method

.method public static toAsciiString([B)Ljava/lang/String;
    .registers 2

    .line 216
    new-instance v0, Ljava/lang/String;

    invoke-static {p0}, Lorg/apache/commons/codec/binary/BinaryCodec;->toAsciiChars([B)[C

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/String;-><init>([C)V

    return-object v0
.end method


# virtual methods
.method public decode(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/commons/codec/DecoderException;
        }
    .end annotation

    if-nez p1, :cond_5

    .line 245
    sget-object p1, Lorg/apache/commons/codec/binary/BinaryCodec;->EMPTY_BYTE_ARRAY:[B

    return-object p1

    .line 247
    :cond_5
    instance-of v0, p1, [B

    if-eqz v0, :cond_12

    .line 248
    check-cast p1, [B

    check-cast p1, [B

    invoke-static {p1}, Lorg/apache/commons/codec/binary/BinaryCodec;->fromAscii([B)[B

    move-result-object p1

    return-object p1

    .line 250
    :cond_12
    instance-of v0, p1, [C

    if-eqz v0, :cond_1f

    .line 251
    check-cast p1, [C

    check-cast p1, [C

    invoke-static {p1}, Lorg/apache/commons/codec/binary/BinaryCodec;->fromAscii([C)[B

    move-result-object p1

    return-object p1

    .line 253
    :cond_1f
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_2e

    .line 254
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object p1

    invoke-static {p1}, Lorg/apache/commons/codec/binary/BinaryCodec;->fromAscii([C)[B

    move-result-object p1

    return-object p1

    .line 256
    :cond_2e
    new-instance p1, Lorg/apache/commons/codec/DecoderException;

    const-string v0, "argument not a byte array"

    invoke-direct {p1, v0}, Lorg/apache/commons/codec/DecoderException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public decode([B)[B
    .registers 2

    .line 229
    invoke-static {p1}, Lorg/apache/commons/codec/binary/BinaryCodec;->fromAscii([B)[B

    move-result-object p1

    return-object p1
.end method

.method public encode(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/commons/codec/EncoderException;
        }
    .end annotation

    .line 284
    instance-of v0, p1, [B

    if-eqz v0, :cond_d

    .line 287
    check-cast p1, [B

    check-cast p1, [B

    invoke-static {p1}, Lorg/apache/commons/codec/binary/BinaryCodec;->toAsciiChars([B)[C

    move-result-object p1

    return-object p1

    .line 285
    :cond_d
    new-instance p1, Lorg/apache/commons/codec/EncoderException;

    const-string v0, "argument not a byte array"

    invoke-direct {p1, v0}, Lorg/apache/commons/codec/EncoderException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public encode([B)[B
    .registers 2

    .line 269
    invoke-static {p1}, Lorg/apache/commons/codec/binary/BinaryCodec;->toAsciiBytes([B)[B

    move-result-object p1

    return-object p1
.end method

.method public toByteArray(Ljava/lang/String;)[B
    .registers 2

    if-nez p1, :cond_5

    .line 300
    sget-object p1, Lorg/apache/commons/codec/binary/BinaryCodec;->EMPTY_BYTE_ARRAY:[B

    return-object p1

    .line 302
    :cond_5
    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object p1

    invoke-static {p1}, Lorg/apache/commons/codec/binary/BinaryCodec;->fromAscii([C)[B

    move-result-object p1

    return-object p1
.end method
