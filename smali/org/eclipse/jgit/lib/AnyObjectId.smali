###### Class org.eclipse.jgit.lib.AnyObjectId (org.eclipse.jgit.lib.AnyObjectId)
.class public abstract Lorg/eclipse/jgit/lib/AnyObjectId;
.super Ljava/lang/Object;
.source "AnyObjectId.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lorg/eclipse/jgit/lib/AnyObjectId;",
        ">;"
    }
.end annotation


# static fields
.field private static final hexbyte:[B

.field private static final hexchar:[C


# instance fields
.field w1:I

.field w2:I

.field w3:I

.field w4:I

.field w5:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/16 v0, 0x10

    new-array v1, v0, [B

    .line 396
    fill-array-data v1, :array_12

    sput-object v1, Lorg/eclipse/jgit/lib/AnyObjectId;->hexbyte:[B

    new-array v0, v0, [C

    .line 467
    fill-array-data v0, :array_1e

    sput-object v0, Lorg/eclipse/jgit/lib/AnyObjectId;->hexchar:[C

    return-void

    nop

    :array_12
    .array-data 1
        0x30t
        0x31t
        0x32t
        0x33t
        0x34t
        0x35t
        0x36t
        0x37t
        0x38t
        0x39t
        0x61t
        0x62t
        0x63t
        0x64t
        0x65t
        0x66t
    .end array-data

    :array_1e
    .array-data 2
        0x30s
        0x31s
        0x32s
        0x33s
        0x34s
        0x35s
        0x36s
        0x37s
        0x38s
        0x39s
        0x61s
        0x62s
        0x63s
        0x64s
        0x65s
        0x66s
    .end array-data
.end method

.method public constructor <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static equals(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 44
    invoke-static {p0, p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->isEqual(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p0

    return p0
.end method

.method private static formatHexByte([BII)V
    .registers 7

    add-int/lit8 v0, p1, 0x7

    :goto_2
    if-lt v0, p1, :cond_15

    if-nez p2, :cond_7

    goto :goto_15

    :cond_7
    add-int/lit8 v1, v0, -0x1

    .line 402
    sget-object v2, Lorg/eclipse/jgit/lib/AnyObjectId;->hexbyte:[B

    and-int/lit8 v3, p2, 0xf

    aget-byte v2, v2, v3

    aput-byte v2, p0, v0

    ushr-int/lit8 p2, p2, 0x4

    move v0, v1

    goto :goto_2

    :cond_15
    :goto_15
    if-ge v0, p1, :cond_18

    return-void

    :cond_18
    add-int/lit8 p2, v0, -0x1

    const/16 v1, 0x30

    .line 406
    aput-byte v1, p0, v0

    move v0, p2

    goto :goto_15
.end method

.method static formatHexChar([CII)V
    .registers 7

    add-int/lit8 v0, p1, 0x7

    :goto_2
    if-lt v0, p1, :cond_15

    if-nez p2, :cond_7

    goto :goto_15

    :cond_7
    add-int/lit8 v1, v0, -0x1

    .line 473
    sget-object v2, Lorg/eclipse/jgit/lib/AnyObjectId;->hexchar:[C

    and-int/lit8 v3, p2, 0xf

    aget-char v2, v2, v3

    aput-char v2, p0, v0

    ushr-int/lit8 p2, p2, 0x4

    move v0, v1

    goto :goto_2

    :cond_15
    :goto_15
    if-ge v0, p1, :cond_18

    return-void

    :cond_18
    add-int/lit8 p2, v0, -0x1

    const/16 v1, 0x30

    .line 477
    aput-char v1, p0, v0

    move v0, p2

    goto :goto_15
.end method

.method public static isEqual(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 5

    .line 59
    invoke-static {p0, p1}, Lorg/eclipse/jgit/util/References;->isSameObject(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    return v1

    .line 69
    :cond_8
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w3:I

    iget v2, p1, Lorg/eclipse/jgit/lib/AnyObjectId;->w3:I

    if-ne v0, v2, :cond_27

    .line 70
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w4:I

    iget v2, p1, Lorg/eclipse/jgit/lib/AnyObjectId;->w4:I

    if-ne v0, v2, :cond_27

    .line 71
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w5:I

    iget v2, p1, Lorg/eclipse/jgit/lib/AnyObjectId;->w5:I

    if-ne v0, v2, :cond_27

    .line 72
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w1:I

    iget v2, p1, Lorg/eclipse/jgit/lib/AnyObjectId;->w1:I

    if-ne v0, v2, :cond_27

    .line 73
    iget p0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w2:I

    iget p1, p1, Lorg/eclipse/jgit/lib/AnyObjectId;->w2:I

    if-ne p0, p1, :cond_27

    return v1

    :cond_27
    const/4 p0, 0x0

    return p0
.end method

.method private toHexByteArray()[B
    .registers 4

    const/16 v0, 0x28

    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 388
    iget v2, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w1:I

    invoke-static {v0, v1, v2}, Lorg/eclipse/jgit/lib/AnyObjectId;->formatHexByte([BII)V

    const/16 v1, 0x8

    .line 389
    iget v2, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w2:I

    invoke-static {v0, v1, v2}, Lorg/eclipse/jgit/lib/AnyObjectId;->formatHexByte([BII)V

    const/16 v1, 0x10

    .line 390
    iget v2, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w3:I

    invoke-static {v0, v1, v2}, Lorg/eclipse/jgit/lib/AnyObjectId;->formatHexByte([BII)V

    const/16 v1, 0x18

    .line 391
    iget v2, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w4:I

    invoke-static {v0, v1, v2}, Lorg/eclipse/jgit/lib/AnyObjectId;->formatHexByte([BII)V

    const/16 v1, 0x20

    .line 392
    iget v2, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w5:I

    invoke-static {v0, v1, v2}, Lorg/eclipse/jgit/lib/AnyObjectId;->formatHexByte([BII)V

    return-object v0
.end method

.method private toHexCharArray([C)V
    .registers 4

    const/4 v0, 0x0

    .line 460
    iget v1, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w1:I

    invoke-static {p1, v0, v1}, Lorg/eclipse/jgit/lib/AnyObjectId;->formatHexChar([CII)V

    const/16 v0, 0x8

    .line 461
    iget v1, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w2:I

    invoke-static {p1, v0, v1}, Lorg/eclipse/jgit/lib/AnyObjectId;->formatHexChar([CII)V

    const/16 v0, 0x10

    .line 462
    iget v1, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w3:I

    invoke-static {p1, v0, v1}, Lorg/eclipse/jgit/lib/AnyObjectId;->formatHexChar([CII)V

    const/16 v0, 0x18

    .line 463
    iget v1, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w4:I

    invoke-static {p1, v0, v1}, Lorg/eclipse/jgit/lib/AnyObjectId;->formatHexChar([CII)V

    const/16 v0, 0x20

    .line 464
    iget v1, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w5:I

    invoke-static {p1, v0, v1}, Lorg/eclipse/jgit/lib/AnyObjectId;->formatHexChar([CII)V

    return-void
.end method

.method private toHexCharArray()[C
    .registers 2

    const/16 v0, 0x28

    new-array v0, v0, [C

    .line 455
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/lib/AnyObjectId;->toHexCharArray([C)V

    return-object v0
.end method

.method private static writeRawInt(Ljava/io/OutputStream;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    ushr-int/lit8 v0, p1, 0x18

    .line 342
    invoke-virtual {p0, v0}, Ljava/io/OutputStream;->write(I)V

    ushr-int/lit8 v0, p1, 0x10

    .line 343
    invoke-virtual {p0, v0}, Ljava/io/OutputStream;->write(I)V

    ushr-int/lit8 v0, p1, 0x8

    .line 344
    invoke-virtual {p0, v0}, Ljava/io/OutputStream;->write(I)V

    .line 345
    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write(I)V

    return-void
.end method


# virtual methods
.method public abbreviate(I)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;
    .registers 11

    const/4 v0, 0x1

    .line 519
    iget v1, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w1:I

    invoke-static {p1, v0, v1}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->mask(III)I

    move-result v4

    const/4 v0, 0x2

    .line 520
    iget v1, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w2:I

    invoke-static {p1, v0, v1}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->mask(III)I

    move-result v5

    const/4 v0, 0x3

    .line 521
    iget v1, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w3:I

    invoke-static {p1, v0, v1}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->mask(III)I

    move-result v6

    const/4 v0, 0x4

    .line 522
    iget v1, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w4:I

    invoke-static {p1, v0, v1}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->mask(III)I

    move-result v7

    const/4 v0, 0x5

    .line 523
    iget v1, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w5:I

    invoke-static {p1, v0, v1}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->mask(III)I

    move-result v8

    .line 524
    new-instance v0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-object v2, v0

    move v3, p1

    invoke-direct/range {v2 .. v8}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;-><init>(IIIIII)V

    return-object v0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .registers 2

    .line 1
    check-cast p1, Lorg/eclipse/jgit/lib/AnyObjectId;

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->compareTo(Lorg/eclipse/jgit/lib/AnyObjectId;)I

    move-result p1

    return p1
.end method

.method public final compareTo(Lorg/eclipse/jgit/lib/AnyObjectId;)I
    .registers 4

    if-ne p0, p1, :cond_4

    const/4 p1, 0x0

    return p1

    .line 155
    :cond_4
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w1:I

    iget v1, p1, Lorg/eclipse/jgit/lib/AnyObjectId;->w1:I

    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/NB;->compareUInt32(II)I

    move-result v0

    if-eqz v0, :cond_f

    return v0

    .line 159
    :cond_f
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w2:I

    iget v1, p1, Lorg/eclipse/jgit/lib/AnyObjectId;->w2:I

    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/NB;->compareUInt32(II)I

    move-result v0

    if-eqz v0, :cond_1a

    return v0

    .line 163
    :cond_1a
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w3:I

    iget v1, p1, Lorg/eclipse/jgit/lib/AnyObjectId;->w3:I

    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/NB;->compareUInt32(II)I

    move-result v0

    if-eqz v0, :cond_25

    return v0

    .line 167
    :cond_25
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w4:I

    iget v1, p1, Lorg/eclipse/jgit/lib/AnyObjectId;->w4:I

    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/NB;->compareUInt32(II)I

    move-result v0

    if-eqz v0, :cond_30

    return v0

    .line 171
    :cond_30
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w5:I

    iget p1, p1, Lorg/eclipse/jgit/lib/AnyObjectId;->w5:I

    invoke-static {v0, p1}, Lorg/eclipse/jgit/util/NB;->compareUInt32(II)I

    move-result p1

    return p1
.end method

.method public final compareTo([BI)I
    .registers 5

    .line 188
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w1:I

    invoke-static {p1, p2}, Lorg/eclipse/jgit/util/NB;->decodeInt32([BI)I

    move-result v1

    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/NB;->compareUInt32(II)I

    move-result v0

    if-eqz v0, :cond_d

    return v0

    .line 192
    :cond_d
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w2:I

    add-int/lit8 v1, p2, 0x4

    invoke-static {p1, v1}, Lorg/eclipse/jgit/util/NB;->decodeInt32([BI)I

    move-result v1

    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/NB;->compareUInt32(II)I

    move-result v0

    if-eqz v0, :cond_1c

    return v0

    .line 196
    :cond_1c
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w3:I

    add-int/lit8 v1, p2, 0x8

    invoke-static {p1, v1}, Lorg/eclipse/jgit/util/NB;->decodeInt32([BI)I

    move-result v1

    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/NB;->compareUInt32(II)I

    move-result v0

    if-eqz v0, :cond_2b

    return v0

    .line 200
    :cond_2b
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w4:I

    add-int/lit8 v1, p2, 0xc

    invoke-static {p1, v1}, Lorg/eclipse/jgit/util/NB;->decodeInt32([BI)I

    move-result v1

    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/NB;->compareUInt32(II)I

    move-result v0

    if-eqz v0, :cond_3a

    return v0

    .line 204
    :cond_3a
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w5:I

    add-int/lit8 p2, p2, 0x10

    invoke-static {p1, p2}, Lorg/eclipse/jgit/util/NB;->decodeInt32([BI)I

    move-result p1

    invoke-static {v0, p1}, Lorg/eclipse/jgit/util/NB;->compareUInt32(II)I

    move-result p1

    return p1
.end method

.method public final compareTo([II)I
    .registers 5

    .line 221
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w1:I

    aget v1, p1, p2

    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/NB;->compareUInt32(II)I

    move-result v0

    if-eqz v0, :cond_b

    return v0

    .line 225
    :cond_b
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w2:I

    add-int/lit8 v1, p2, 0x1

    aget v1, p1, v1

    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/NB;->compareUInt32(II)I

    move-result v0

    if-eqz v0, :cond_18

    return v0

    .line 229
    :cond_18
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w3:I

    add-int/lit8 v1, p2, 0x2

    aget v1, p1, v1

    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/NB;->compareUInt32(II)I

    move-result v0

    if-eqz v0, :cond_25

    return v0

    .line 233
    :cond_25
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w4:I

    add-int/lit8 v1, p2, 0x3

    aget v1, p1, v1

    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/NB;->compareUInt32(II)I

    move-result v0

    if-eqz v0, :cond_32

    return v0

    .line 237
    :cond_32
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w5:I

    add-int/lit8 p2, p2, 0x4

    aget p1, p1, p2

    invoke-static {v0, p1}, Lorg/eclipse/jgit/util/NB;->compareUInt32(II)I

    move-result p1

    return p1
.end method

.method public final copy()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 3

    .line 541
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lorg/eclipse/jgit/lib/ObjectId;

    if-ne v0, v1, :cond_c

    .line 542
    move-object v0, p0

    check-cast v0, Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0

    .line 543
    :cond_c
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectId;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/lib/ObjectId;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    return-object v0
.end method

.method public copyRawTo(Ljava/io/OutputStream;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 333
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w1:I

    invoke-static {p1, v0}, Lorg/eclipse/jgit/lib/AnyObjectId;->writeRawInt(Ljava/io/OutputStream;I)V

    .line 334
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w2:I

    invoke-static {p1, v0}, Lorg/eclipse/jgit/lib/AnyObjectId;->writeRawInt(Ljava/io/OutputStream;I)V

    .line 335
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w3:I

    invoke-static {p1, v0}, Lorg/eclipse/jgit/lib/AnyObjectId;->writeRawInt(Ljava/io/OutputStream;I)V

    .line 336
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w4:I

    invoke-static {p1, v0}, Lorg/eclipse/jgit/lib/AnyObjectId;->writeRawInt(Ljava/io/OutputStream;I)V

    .line 337
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w5:I

    invoke-static {p1, v0}, Lorg/eclipse/jgit/lib/AnyObjectId;->writeRawInt(Ljava/io/OutputStream;I)V

    return-void
.end method

.method public copyRawTo(Ljava/nio/ByteBuffer;)V
    .registers 3

    .line 285
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w1:I

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 286
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w2:I

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 287
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w3:I

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 288
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w4:I

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 289
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w5:I

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    return-void
.end method

.method public copyRawTo([BI)V
    .registers 5

    .line 301
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w1:I

    invoke-static {p1, p2, v0}, Lorg/eclipse/jgit/util/NB;->encodeInt32([BII)V

    add-int/lit8 v0, p2, 0x4

    .line 302
    iget v1, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w2:I

    invoke-static {p1, v0, v1}, Lorg/eclipse/jgit/util/NB;->encodeInt32([BII)V

    add-int/lit8 v0, p2, 0x8

    .line 303
    iget v1, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w3:I

    invoke-static {p1, v0, v1}, Lorg/eclipse/jgit/util/NB;->encodeInt32([BII)V

    add-int/lit8 v0, p2, 0xc

    .line 304
    iget v1, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w4:I

    invoke-static {p1, v0, v1}, Lorg/eclipse/jgit/util/NB;->encodeInt32([BII)V

    add-int/lit8 p2, p2, 0x10

    .line 305
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w5:I

    invoke-static {p1, p2, v0}, Lorg/eclipse/jgit/util/NB;->encodeInt32([BII)V

    return-void
.end method

.method public copyRawTo([II)V
    .registers 5

    .line 317
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w1:I

    aput v0, p1, p2

    add-int/lit8 v0, p2, 0x1

    .line 318
    iget v1, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w2:I

    aput v1, p1, v0

    add-int/lit8 v0, p2, 0x2

    .line 319
    iget v1, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w3:I

    aput v1, p1, v0

    add-int/lit8 v0, p2, 0x3

    .line 320
    iget v1, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w4:I

    aput v1, p1, v0

    add-int/lit8 p2, p2, 0x4

    .line 321
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w5:I

    aput v0, p1, p2

    return-void
.end method

.method public copyTo(Ljava/io/OutputStream;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 357
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/AnyObjectId;->toHexByteArray()[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write([B)V

    return-void
.end method

.method public copyTo(Ljava/io/Writer;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 418
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/AnyObjectId;->toHexCharArray()[C

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write([C)V

    return-void
.end method

.method public copyTo(Ljava/nio/ByteBuffer;)V
    .registers 3

    .line 383
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/AnyObjectId;->toHexByteArray()[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    return-void
.end method

.method public copyTo([BI)V
    .registers 5

    add-int/lit8 v0, p2, 0x0

    .line 369
    iget v1, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w1:I

    invoke-static {p1, v0, v1}, Lorg/eclipse/jgit/lib/AnyObjectId;->formatHexByte([BII)V

    add-int/lit8 v0, p2, 0x8

    .line 370
    iget v1, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w2:I

    invoke-static {p1, v0, v1}, Lorg/eclipse/jgit/lib/AnyObjectId;->formatHexByte([BII)V

    add-int/lit8 v0, p2, 0x10

    .line 371
    iget v1, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w3:I

    invoke-static {p1, v0, v1}, Lorg/eclipse/jgit/lib/AnyObjectId;->formatHexByte([BII)V

    add-int/lit8 v0, p2, 0x18

    .line 372
    iget v1, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w4:I

    invoke-static {p1, v0, v1}, Lorg/eclipse/jgit/lib/AnyObjectId;->formatHexByte([BII)V

    add-int/lit8 p2, p2, 0x20

    .line 373
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w5:I

    invoke-static {p1, p2, v0}, Lorg/eclipse/jgit/lib/AnyObjectId;->formatHexByte([BII)V

    return-void
.end method

.method public copyTo([CLjava/io/Writer;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 434
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->toHexCharArray([C)V

    const/4 v0, 0x0

    const/16 v1, 0x28

    .line 435
    invoke-virtual {p2, p1, v0, v1}, Ljava/io/Writer;->write([CII)V

    return-void
.end method

.method public copyTo([CLjava/lang/StringBuilder;)V
    .registers 5

    .line 449
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->toHexCharArray([C)V

    const/4 v0, 0x0

    const/16 v1, 0x28

    .line 450
    invoke-virtual {p2, p1, v0, v1}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    return-void
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 3

    .line 272
    instance-of v0, p1, Lorg/eclipse/jgit/lib/AnyObjectId;

    if-eqz v0, :cond_b

    .line 273
    check-cast p1, Lorg/eclipse/jgit/lib/AnyObjectId;

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1

    return p1

    :cond_b
    const/4 p1, 0x0

    return p1
.end method

.method public final equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 2

    if-eqz p1, :cond_7

    .line 266
    invoke-static {p0, p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->isEqual(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1

    goto :goto_8

    :cond_7
    const/4 p1, 0x0

    :goto_8
    return p1
.end method

.method public final getByte(I)I
    .registers 5

    shr-int/lit8 v0, p1, 0x2

    const/4 v1, 0x3

    if-eqz v0, :cond_22

    const/4 v2, 0x1

    if-eq v0, v2, :cond_1f

    const/4 v2, 0x2

    if-eq v0, v2, :cond_1c

    if-eq v0, v1, :cond_19

    const/4 v2, 0x4

    if-ne v0, v2, :cond_13

    .line 134
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w5:I

    goto :goto_24

    .line 137
    :cond_13
    new-instance v0, Ljava/lang/ArrayIndexOutOfBoundsException;

    invoke-direct {v0, p1}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(I)V

    throw v0

    .line 131
    :cond_19
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w4:I

    goto :goto_24

    .line 128
    :cond_1c
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w3:I

    goto :goto_24

    .line 125
    :cond_1f
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w2:I

    goto :goto_24

    .line 122
    :cond_22
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w1:I

    :goto_24
    and-int/2addr p1, v1

    sub-int/2addr v1, p1

    mul-int/lit8 v1, v1, 0x8

    ushr-int p1, v0, v1

    and-int/lit16 p1, p1, 0xff

    return p1
.end method

.method public final getFirstByte()I
    .registers 2

    .line 96
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w1:I

    ushr-int/lit8 v0, v0, 0x18

    return v0
.end method

.method public final getName()Ljava/lang/String;
    .registers 2

    .line 502
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/AnyObjectId;->name()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final hashCode()I
    .registers 2

    .line 254
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w2:I

    return v0
.end method

.method public final name()Ljava/lang/String;
    .registers 3

    .line 493
    new-instance v0, Ljava/lang/String;

    invoke-direct {p0}, Lorg/eclipse/jgit/lib/AnyObjectId;->toHexCharArray()[C

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>([C)V

    return-object v0
.end method

.method public startsWith(Lorg/eclipse/jgit/lib/AbbreviatedObjectId;)Z
    .registers 2

    .line 248
    invoke-virtual {p1, p0}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->prefixCompare(Lorg/eclipse/jgit/lib/AnyObjectId;)I

    move-result p1

    if-nez p1, :cond_8

    const/4 p1, 0x1

    return p1

    :cond_8
    const/4 p1, 0x0

    return p1
.end method

.method public abstract toObjectId()Lorg/eclipse/jgit/lib/ObjectId;
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 484
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AnyObjectId["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/AnyObjectId;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
