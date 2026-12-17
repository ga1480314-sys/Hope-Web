###### Class org.eclipse.jgit.lib.AbbreviatedObjectId (org.eclipse.jgit.lib.AbbreviatedObjectId)
.class public final Lorg/eclipse/jgit/lib/AbbreviatedObjectId;
.super Ljava/lang/Object;
.source "AbbreviatedObjectId.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field final nibbles:I

.field final w1:I

.field final w2:I

.field final w3:I

.field final w4:I

.field final w5:I


# direct methods
.method constructor <init>(IIIIII)V
    .registers 7

    .line 169
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 171
    iput p1, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->nibbles:I

    .line 172
    iput p2, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->w1:I

    .line 173
    iput p3, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->w2:I

    .line 174
    iput p4, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->w3:I

    .line 175
    iput p5, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->w4:I

    .line 176
    iput p6, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->w5:I

    return-void
.end method

.method private static final fromHexString([BII)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;
    .registers 11

    .line 111
    :try_start_0
    invoke-static {p0, p1, p2}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->hexUInt32([BII)I

    move-result v2

    add-int/lit8 v0, p1, 0x8

    .line 112
    invoke-static {p0, v0, p2}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->hexUInt32([BII)I

    move-result v3

    add-int/lit8 v0, p1, 0x10

    .line 113
    invoke-static {p0, v0, p2}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->hexUInt32([BII)I

    move-result v4

    add-int/lit8 v0, p1, 0x18

    .line 114
    invoke-static {p0, v0, p2}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->hexUInt32([BII)I

    move-result v5

    add-int/lit8 v0, p1, 0x20

    .line 115
    invoke-static {p0, v0, p2}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->hexUInt32([BII)I

    move-result v6

    .line 116
    new-instance v7, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    sub-int v1, p2, p1

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;-><init>(IIIIII)V
    :try_end_24
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_24} :catch_25

    return-object v7

    :catch_25
    move-exception v0

    .line 118
    new-instance v1, Lorg/eclipse/jgit/errors/InvalidObjectIdException;

    sub-int/2addr p2, p1

    invoke-direct {v1, p0, p1, p2}, Lorg/eclipse/jgit/errors/InvalidObjectIdException;-><init>([BII)V

    .line 120
    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/errors/InvalidObjectIdException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 121
    throw v1
.end method

.method public static final fromObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;
    .registers 9

    .line 90
    new-instance v7, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    const/16 v1, 0x28

    .line 91
    iget v2, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w1:I

    iget v3, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w2:I

    iget v4, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w3:I

    iget v5, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w4:I

    iget v6, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w5:I

    move-object v0, v7

    .line 90
    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;-><init>(IIIIII)V

    return-object v7
.end method

.method public static final fromString(Ljava/lang/String;)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;
    .registers 5

    .line 102
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x28

    const/4 v2, 0x0

    if-gt v0, v1, :cond_13

    .line 104
    invoke-static {p0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object p0

    .line 105
    array-length v0, p0

    invoke-static {p0, v2, v0}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->fromHexString([BII)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object p0

    return-object p0

    .line 103
    :cond_13
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->invalidId:Ljava/lang/String;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p0, v3, v2

    invoke-static {v1, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static final fromString([BII)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;
    .registers 6

    sub-int v0, p2, p1

    const/16 v1, 0x28

    if-gt v0, v1, :cond_b

    .line 75
    invoke-static {p0, p1, p2}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->fromHexString([BII)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object p0

    return-object p0

    .line 71
    :cond_b
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 72
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p1

    iget-object p1, p1, Lorg/eclipse/jgit/internal/JGitText;->invalidIdLength:Ljava/lang/String;

    const/4 p2, 0x2

    new-array p2, p2, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 73
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p2, v2

    const/4 v0, 0x1

    .line 74
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, p2, v0

    .line 71
    invoke-static {p1, p2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static final hexUInt32([BII)I
    .registers 7

    sub-int v0, p2, p1

    const/16 v1, 0x8

    if-gt v1, v0, :cond_b

    .line 127
    invoke-static {p0, p1}, Lorg/eclipse/jgit/util/RawParseUtils;->parseHexInt32([BI)I

    move-result p0

    return p0

    :cond_b
    const/4 v0, 0x0

    move v2, v0

    :goto_d
    if-ge v0, v1, :cond_21

    if-lt p1, p2, :cond_12

    goto :goto_21

    :cond_12
    shl-int/lit8 v2, v2, 0x4

    add-int/lit8 v3, p1, 0x1

    .line 132
    aget-byte p1, p0, p1

    invoke-static {p1}, Lorg/eclipse/jgit/util/RawParseUtils;->parseHexInt4(B)I

    move-result p1

    or-int/2addr v2, p1

    add-int/lit8 v0, v0, 0x1

    move p1, v3

    goto :goto_d

    :cond_21
    :goto_21
    sub-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x4

    shl-int p0, v2, v1

    return p0
.end method

.method public static final isId(Ljava/lang/String;)Z
    .registers 4

    .line 45
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-lt v0, v1, :cond_25

    const/16 v0, 0x28

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_11

    goto :goto_25

    :cond_11
    move v0, v2

    .line 48
    :goto_12
    :try_start_12
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-lt v0, v1, :cond_1a

    const/4 p0, 0x1

    return p0

    .line 49
    :cond_1a
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    int-to-byte v1, v1

    invoke-static {v1}, Lorg/eclipse/jgit/util/RawParseUtils;->parseHexInt4(B)I
    :try_end_22
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_12 .. :try_end_22} :catch_25

    add-int/lit8 v0, v0, 0x1

    goto :goto_12

    :catch_25
    :cond_25
    :goto_25
    return v2
.end method

.method private mask(II)I
    .registers 4

    .line 321
    iget v0, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->nibbles:I

    invoke-static {v0, p1, p2}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->mask(III)I

    move-result p1

    return p1
.end method

.method static mask(III)I
    .registers 4

    add-int/lit8 p1, p1, -0x1

    mul-int/lit8 p1, p1, 0x8

    add-int/lit8 v0, p1, 0x8

    if-gt v0, p0, :cond_9

    return p2

    :cond_9
    if-gt p0, p1, :cond_d

    const/4 p0, 0x0

    return p0

    :cond_d
    sub-int/2addr p0, p1

    mul-int/lit8 p0, p0, 0x4

    rsub-int/lit8 p0, p0, 0x20

    ushr-int p1, p2, p0

    shl-int p0, p1, p0

    return p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    .line 333
    instance-of v0, p1, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    const/4 v1, 0x0

    if-eqz v0, :cond_2d

    .line 334
    check-cast p1, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    .line 335
    iget v0, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->nibbles:I

    iget v2, p1, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->nibbles:I

    if-ne v0, v2, :cond_2d

    iget v0, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->w1:I

    iget v2, p1, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->w1:I

    if-ne v0, v2, :cond_2d

    iget v0, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->w2:I

    iget v2, p1, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->w2:I

    if-ne v0, v2, :cond_2d

    .line 336
    iget v0, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->w3:I

    iget v2, p1, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->w3:I

    if-ne v0, v2, :cond_2d

    iget v0, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->w4:I

    iget v2, p1, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->w4:I

    if-ne v0, v2, :cond_2d

    iget v0, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->w5:I

    iget p1, p1, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->w5:I

    if-ne v0, p1, :cond_2d

    const/4 p1, 0x1

    return p1

    :cond_2d
    return v1
.end method

.method public final getFirstByte()I
    .registers 2

    .line 317
    iget v0, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->w1:I

    ushr-int/lit8 v0, v0, 0x18

    return v0
.end method

.method public hashCode()I
    .registers 2

    .line 327
    iget v0, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->w1:I

    return v0
.end method

.method public isComplete()Z
    .registers 3

    .line 194
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->length()I

    move-result v0

    const/16 v1, 0x28

    if-ne v0, v1, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public length()I
    .registers 2

    .line 185
    iget v0, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->nibbles:I

    return v0
.end method

.method public final name()Ljava/lang/String;
    .registers 5

    const/16 v0, 0x28

    new-array v0, v0, [C

    .line 349
    iget v1, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->w1:I

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Lorg/eclipse/jgit/lib/AnyObjectId;->formatHexChar([CII)V

    .line 350
    iget v1, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->nibbles:I

    const/16 v3, 0x8

    if-gt v1, v3, :cond_18

    .line 351
    new-instance v1, Ljava/lang/String;

    iget v3, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->nibbles:I

    invoke-direct {v1, v0, v2, v3}, Ljava/lang/String;-><init>([CII)V

    return-object v1

    .line 353
    :cond_18
    iget v1, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->w2:I

    invoke-static {v0, v3, v1}, Lorg/eclipse/jgit/lib/AnyObjectId;->formatHexChar([CII)V

    .line 354
    iget v1, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->nibbles:I

    const/16 v3, 0x10

    if-gt v1, v3, :cond_2b

    .line 355
    new-instance v1, Ljava/lang/String;

    iget v3, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->nibbles:I

    invoke-direct {v1, v0, v2, v3}, Ljava/lang/String;-><init>([CII)V

    return-object v1

    .line 357
    :cond_2b
    iget v1, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->w3:I

    invoke-static {v0, v3, v1}, Lorg/eclipse/jgit/lib/AnyObjectId;->formatHexChar([CII)V

    .line 358
    iget v1, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->nibbles:I

    const/16 v3, 0x18

    if-gt v1, v3, :cond_3e

    .line 359
    new-instance v1, Ljava/lang/String;

    iget v3, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->nibbles:I

    invoke-direct {v1, v0, v2, v3}, Ljava/lang/String;-><init>([CII)V

    return-object v1

    .line 361
    :cond_3e
    iget v1, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->w4:I

    invoke-static {v0, v3, v1}, Lorg/eclipse/jgit/lib/AnyObjectId;->formatHexChar([CII)V

    .line 362
    iget v1, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->nibbles:I

    const/16 v3, 0x20

    if-gt v1, v3, :cond_51

    .line 363
    new-instance v1, Ljava/lang/String;

    iget v3, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->nibbles:I

    invoke-direct {v1, v0, v2, v3}, Ljava/lang/String;-><init>([CII)V

    return-object v1

    .line 365
    :cond_51
    iget v1, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->w5:I

    invoke-static {v0, v3, v1}, Lorg/eclipse/jgit/lib/AnyObjectId;->formatHexChar([CII)V

    .line 366
    new-instance v1, Ljava/lang/String;

    iget v3, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->nibbles:I

    invoke-direct {v1, v0, v2, v3}, Ljava/lang/String;-><init>([CII)V

    return-object v1
.end method

.method public final prefixCompare(Lorg/eclipse/jgit/lib/AnyObjectId;)I
    .registers 5

    .line 220
    iget v0, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->w1:I

    const/4 v1, 0x1

    iget v2, p1, Lorg/eclipse/jgit/lib/AnyObjectId;->w1:I

    invoke-direct {p0, v1, v2}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->mask(II)I

    move-result v1

    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/NB;->compareUInt32(II)I

    move-result v0

    if-eqz v0, :cond_10

    return v0

    .line 224
    :cond_10
    iget v0, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->w2:I

    const/4 v1, 0x2

    iget v2, p1, Lorg/eclipse/jgit/lib/AnyObjectId;->w2:I

    invoke-direct {p0, v1, v2}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->mask(II)I

    move-result v1

    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/NB;->compareUInt32(II)I

    move-result v0

    if-eqz v0, :cond_20

    return v0

    .line 228
    :cond_20
    iget v0, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->w3:I

    const/4 v1, 0x3

    iget v2, p1, Lorg/eclipse/jgit/lib/AnyObjectId;->w3:I

    invoke-direct {p0, v1, v2}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->mask(II)I

    move-result v1

    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/NB;->compareUInt32(II)I

    move-result v0

    if-eqz v0, :cond_30

    return v0

    .line 232
    :cond_30
    iget v0, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->w4:I

    const/4 v1, 0x4

    iget v2, p1, Lorg/eclipse/jgit/lib/AnyObjectId;->w4:I

    invoke-direct {p0, v1, v2}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->mask(II)I

    move-result v1

    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/NB;->compareUInt32(II)I

    move-result v0

    if-eqz v0, :cond_40

    return v0

    .line 236
    :cond_40
    iget v0, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->w5:I

    const/4 v1, 0x5

    iget p1, p1, Lorg/eclipse/jgit/lib/AnyObjectId;->w5:I

    invoke-direct {p0, v1, p1}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->mask(II)I

    move-result p1

    invoke-static {v0, p1}, Lorg/eclipse/jgit/util/NB;->compareUInt32(II)I

    move-result p1

    return p1
.end method

.method public final prefixCompare([BI)I
    .registers 6

    .line 256
    iget v0, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->w1:I

    const/4 v1, 0x1

    invoke-static {p1, p2}, Lorg/eclipse/jgit/util/NB;->decodeInt32([BI)I

    move-result v2

    invoke-direct {p0, v1, v2}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->mask(II)I

    move-result v1

    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/NB;->compareUInt32(II)I

    move-result v0

    if-eqz v0, :cond_12

    return v0

    .line 260
    :cond_12
    iget v0, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->w2:I

    add-int/lit8 v1, p2, 0x4

    invoke-static {p1, v1}, Lorg/eclipse/jgit/util/NB;->decodeInt32([BI)I

    move-result v1

    const/4 v2, 0x2

    invoke-direct {p0, v2, v1}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->mask(II)I

    move-result v1

    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/NB;->compareUInt32(II)I

    move-result v0

    if-eqz v0, :cond_26

    return v0

    .line 264
    :cond_26
    iget v0, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->w3:I

    add-int/lit8 v1, p2, 0x8

    invoke-static {p1, v1}, Lorg/eclipse/jgit/util/NB;->decodeInt32([BI)I

    move-result v1

    const/4 v2, 0x3

    invoke-direct {p0, v2, v1}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->mask(II)I

    move-result v1

    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/NB;->compareUInt32(II)I

    move-result v0

    if-eqz v0, :cond_3a

    return v0

    .line 268
    :cond_3a
    iget v0, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->w4:I

    add-int/lit8 v1, p2, 0xc

    invoke-static {p1, v1}, Lorg/eclipse/jgit/util/NB;->decodeInt32([BI)I

    move-result v1

    const/4 v2, 0x4

    invoke-direct {p0, v2, v1}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->mask(II)I

    move-result v1

    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/NB;->compareUInt32(II)I

    move-result v0

    if-eqz v0, :cond_4e

    return v0

    .line 272
    :cond_4e
    iget v0, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->w5:I

    add-int/lit8 p2, p2, 0x10

    invoke-static {p1, p2}, Lorg/eclipse/jgit/util/NB;->decodeInt32([BI)I

    move-result p1

    const/4 p2, 0x5

    invoke-direct {p0, p2, p1}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->mask(II)I

    move-result p1

    invoke-static {v0, p1}, Lorg/eclipse/jgit/util/NB;->compareUInt32(II)I

    move-result p1

    return p1
.end method

.method public final prefixCompare([II)I
    .registers 6

    .line 292
    iget v0, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->w1:I

    const/4 v1, 0x1

    aget v2, p1, p2

    invoke-direct {p0, v1, v2}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->mask(II)I

    move-result v1

    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/NB;->compareUInt32(II)I

    move-result v0

    if-eqz v0, :cond_10

    return v0

    .line 296
    :cond_10
    iget v0, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->w2:I

    add-int/lit8 v1, p2, 0x1

    aget v1, p1, v1

    const/4 v2, 0x2

    invoke-direct {p0, v2, v1}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->mask(II)I

    move-result v1

    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/NB;->compareUInt32(II)I

    move-result v0

    if-eqz v0, :cond_22

    return v0

    .line 300
    :cond_22
    iget v0, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->w3:I

    add-int/lit8 v1, p2, 0x2

    aget v1, p1, v1

    const/4 v2, 0x3

    invoke-direct {p0, v2, v1}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->mask(II)I

    move-result v1

    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/NB;->compareUInt32(II)I

    move-result v0

    if-eqz v0, :cond_34

    return v0

    .line 304
    :cond_34
    iget v0, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->w4:I

    add-int/lit8 v1, p2, 0x3

    aget v1, p1, v1

    const/4 v2, 0x4

    invoke-direct {p0, v2, v1}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->mask(II)I

    move-result v1

    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/NB;->compareUInt32(II)I

    move-result v0

    if-eqz v0, :cond_46

    return v0

    .line 308
    :cond_46
    iget v0, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->w5:I

    add-int/2addr p2, v2

    aget p1, p1, p2

    const/4 p2, 0x5

    invoke-direct {p0, p2, p1}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->mask(II)I

    move-result p1

    invoke-static {v0, p1}, Lorg/eclipse/jgit/util/NB;->compareUInt32(II)I

    move-result p1

    return p1
.end method

.method public toObjectId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 8

    .line 203
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->isComplete()Z

    move-result v0

    if-eqz v0, :cond_17

    new-instance v0, Lorg/eclipse/jgit/lib/ObjectId;

    iget v2, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->w1:I

    iget v3, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->w2:I

    iget v4, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->w3:I

    iget v5, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->w4:I

    iget v6, p0, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->w5:I

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/eclipse/jgit/lib/ObjectId;-><init>(IIIII)V

    goto :goto_18

    :cond_17
    const/4 v0, 0x0

    :goto_18
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 373
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AbbreviatedObjectId["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->name()Ljava/lang/String;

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
