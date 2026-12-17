###### Class org.eclipse.jgit.lib.MutableObjectId (org.eclipse.jgit.lib.MutableObjectId)
.class public Lorg/eclipse/jgit/lib/MutableObjectId;
.super Lorg/eclipse/jgit/lib/AnyObjectId;
.source "MutableObjectId.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 31
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/AnyObjectId;-><init>()V

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/lib/MutableObjectId;)V
    .registers 2

    .line 40
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/AnyObjectId;-><init>()V

    .line 41
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/lib/MutableObjectId;->fromObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    return-void
.end method

.method private fromHexString([BI)V
    .registers 6

    .line 232
    :try_start_0
    invoke-static {p1, p2}, Lorg/eclipse/jgit/util/RawParseUtils;->parseHexInt32([BI)I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/lib/MutableObjectId;->w1:I

    add-int/lit8 v0, p2, 0x8

    .line 233
    invoke-static {p1, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->parseHexInt32([BI)I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/lib/MutableObjectId;->w2:I

    add-int/lit8 v0, p2, 0x10

    .line 234
    invoke-static {p1, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->parseHexInt32([BI)I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/lib/MutableObjectId;->w3:I

    add-int/lit8 v0, p2, 0x18

    .line 235
    invoke-static {p1, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->parseHexInt32([BI)I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/lib/MutableObjectId;->w4:I

    add-int/lit8 v0, p2, 0x20

    .line 236
    invoke-static {p1, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->parseHexInt32([BI)I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/lib/MutableObjectId;->w5:I
    :try_end_26
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_26} :catch_27

    return-void

    :catch_27
    move-exception v0

    .line 238
    new-instance v1, Lorg/eclipse/jgit/errors/InvalidObjectIdException;

    const/16 v2, 0x28

    invoke-direct {v1, p1, p2, v2}, Lorg/eclipse/jgit/errors/InvalidObjectIdException;-><init>([BII)V

    .line 240
    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/errors/InvalidObjectIdException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 241
    throw v1
.end method

.method private static set(III)I
    .registers 4

    and-int/lit16 p2, p2, 0xff

    if-eqz p1, :cond_27

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1f

    const/4 v0, 0x2

    if-eq p1, v0, :cond_17

    const/4 v0, 0x3

    if-ne p1, v0, :cond_11

    and-int/lit16 p0, p0, -0x100

    or-int/2addr p0, p2

    return p0

    .line 96
    :cond_11
    new-instance p0, Ljava/lang/ArrayIndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>()V

    throw p0

    :cond_17
    const p1, -0xff01

    and-int/2addr p0, p1

    shl-int/lit8 p1, p2, 0x8

    or-int/2addr p0, p1

    return p0

    :cond_1f
    const p1, -0xff0001

    and-int/2addr p0, p1

    shl-int/lit8 p1, p2, 0x10

    or-int/2addr p0, p1

    return p0

    :cond_27
    const p1, 0xffffff

    and-int/2addr p0, p1

    shl-int/lit8 p1, p2, 0x18

    or-int/2addr p0, p1

    return p0
.end method


# virtual methods
.method public clear()V
    .registers 2

    const/4 v0, 0x0

    .line 104
    iput v0, p0, Lorg/eclipse/jgit/lib/MutableObjectId;->w1:I

    .line 105
    iput v0, p0, Lorg/eclipse/jgit/lib/MutableObjectId;->w2:I

    .line 106
    iput v0, p0, Lorg/eclipse/jgit/lib/MutableObjectId;->w3:I

    .line 107
    iput v0, p0, Lorg/eclipse/jgit/lib/MutableObjectId;->w4:I

    .line 108
    iput v0, p0, Lorg/eclipse/jgit/lib/MutableObjectId;->w5:I

    return-void
.end method

.method public fromObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 3

    .line 118
    iget v0, p1, Lorg/eclipse/jgit/lib/AnyObjectId;->w1:I

    iput v0, p0, Lorg/eclipse/jgit/lib/MutableObjectId;->w1:I

    .line 119
    iget v0, p1, Lorg/eclipse/jgit/lib/AnyObjectId;->w2:I

    iput v0, p0, Lorg/eclipse/jgit/lib/MutableObjectId;->w2:I

    .line 120
    iget v0, p1, Lorg/eclipse/jgit/lib/AnyObjectId;->w3:I

    iput v0, p0, Lorg/eclipse/jgit/lib/MutableObjectId;->w3:I

    .line 121
    iget v0, p1, Lorg/eclipse/jgit/lib/AnyObjectId;->w4:I

    iput v0, p0, Lorg/eclipse/jgit/lib/MutableObjectId;->w4:I

    .line 122
    iget p1, p1, Lorg/eclipse/jgit/lib/AnyObjectId;->w5:I

    iput p1, p0, Lorg/eclipse/jgit/lib/MutableObjectId;->w5:I

    return-void
.end method

.method public fromRaw([B)V
    .registers 3

    const/4 v0, 0x0

    .line 133
    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/lib/MutableObjectId;->fromRaw([BI)V

    return-void
.end method

.method public fromRaw([BI)V
    .registers 4

    .line 146
    invoke-static {p1, p2}, Lorg/eclipse/jgit/util/NB;->decodeInt32([BI)I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/lib/MutableObjectId;->w1:I

    add-int/lit8 v0, p2, 0x4

    .line 147
    invoke-static {p1, v0}, Lorg/eclipse/jgit/util/NB;->decodeInt32([BI)I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/lib/MutableObjectId;->w2:I

    add-int/lit8 v0, p2, 0x8

    .line 148
    invoke-static {p1, v0}, Lorg/eclipse/jgit/util/NB;->decodeInt32([BI)I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/lib/MutableObjectId;->w3:I

    add-int/lit8 v0, p2, 0xc

    .line 149
    invoke-static {p1, v0}, Lorg/eclipse/jgit/util/NB;->decodeInt32([BI)I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/lib/MutableObjectId;->w4:I

    add-int/lit8 p2, p2, 0x10

    .line 150
    invoke-static {p1, p2}, Lorg/eclipse/jgit/util/NB;->decodeInt32([BI)I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/lib/MutableObjectId;->w5:I

    return-void
.end method

.method public fromRaw([I)V
    .registers 3

    const/4 v0, 0x0

    .line 161
    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/lib/MutableObjectId;->fromRaw([II)V

    return-void
.end method

.method public fromRaw([II)V
    .registers 4

    .line 174
    aget v0, p1, p2

    iput v0, p0, Lorg/eclipse/jgit/lib/MutableObjectId;->w1:I

    add-int/lit8 v0, p2, 0x1

    .line 175
    aget v0, p1, v0

    iput v0, p0, Lorg/eclipse/jgit/lib/MutableObjectId;->w2:I

    add-int/lit8 v0, p2, 0x2

    .line 176
    aget v0, p1, v0

    iput v0, p0, Lorg/eclipse/jgit/lib/MutableObjectId;->w3:I

    add-int/lit8 v0, p2, 0x3

    .line 177
    aget v0, p1, v0

    iput v0, p0, Lorg/eclipse/jgit/lib/MutableObjectId;->w4:I

    add-int/lit8 p2, p2, 0x4

    .line 178
    aget p1, p1, p2

    iput p1, p0, Lorg/eclipse/jgit/lib/MutableObjectId;->w5:I

    return-void
.end method

.method public fromString(Ljava/lang/String;)V
    .registers 6

    .line 224
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x28

    const/4 v2, 0x0

    if-ne v0, v1, :cond_11

    .line 227
    invoke-static {p1}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object p1

    invoke-direct {p0, p1, v2}, Lorg/eclipse/jgit/lib/MutableObjectId;->fromHexString([BI)V

    return-void

    .line 225
    :cond_11
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 226
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->invalidId:Ljava/lang/String;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p1, v3, v2

    .line 225
    invoke-static {v1, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public fromString([BI)V
    .registers 3

    .line 214
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/lib/MutableObjectId;->fromHexString([BI)V

    return-void
.end method

.method public set(IIIII)V
    .registers 6

    .line 197
    iput p1, p0, Lorg/eclipse/jgit/lib/MutableObjectId;->w1:I

    .line 198
    iput p2, p0, Lorg/eclipse/jgit/lib/MutableObjectId;->w2:I

    .line 199
    iput p3, p0, Lorg/eclipse/jgit/lib/MutableObjectId;->w3:I

    .line 200
    iput p4, p0, Lorg/eclipse/jgit/lib/MutableObjectId;->w4:I

    .line 201
    iput p5, p0, Lorg/eclipse/jgit/lib/MutableObjectId;->w5:I

    return-void
.end method

.method public setByte(II)V
    .registers 6

    shr-int/lit8 v0, p1, 0x2

    const/4 v1, 0x3

    if-eqz v0, :cond_3e

    const/4 v2, 0x1

    if-eq v0, v2, :cond_34

    const/4 v2, 0x2

    if-eq v0, v2, :cond_2a

    if-eq v0, v1, :cond_20

    const/4 v2, 0x4

    if-ne v0, v2, :cond_1a

    .line 76
    iget v0, p0, Lorg/eclipse/jgit/lib/MutableObjectId;->w5:I

    and-int/2addr p1, v1

    invoke-static {v0, p1, p2}, Lorg/eclipse/jgit/lib/MutableObjectId;->set(III)I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/lib/MutableObjectId;->w5:I

    goto :goto_47

    .line 79
    :cond_1a
    new-instance p2, Ljava/lang/ArrayIndexOutOfBoundsException;

    invoke-direct {p2, p1}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(I)V

    throw p2

    .line 73
    :cond_20
    iget v0, p0, Lorg/eclipse/jgit/lib/MutableObjectId;->w4:I

    and-int/2addr p1, v1

    invoke-static {v0, p1, p2}, Lorg/eclipse/jgit/lib/MutableObjectId;->set(III)I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/lib/MutableObjectId;->w4:I

    goto :goto_47

    .line 70
    :cond_2a
    iget v0, p0, Lorg/eclipse/jgit/lib/MutableObjectId;->w3:I

    and-int/2addr p1, v1

    invoke-static {v0, p1, p2}, Lorg/eclipse/jgit/lib/MutableObjectId;->set(III)I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/lib/MutableObjectId;->w3:I

    goto :goto_47

    .line 67
    :cond_34
    iget v0, p0, Lorg/eclipse/jgit/lib/MutableObjectId;->w2:I

    and-int/2addr p1, v1

    invoke-static {v0, p1, p2}, Lorg/eclipse/jgit/lib/MutableObjectId;->set(III)I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/lib/MutableObjectId;->w2:I

    goto :goto_47

    .line 64
    :cond_3e
    iget v0, p0, Lorg/eclipse/jgit/lib/MutableObjectId;->w1:I

    and-int/2addr p1, v1

    invoke-static {v0, p1, p2}, Lorg/eclipse/jgit/lib/MutableObjectId;->set(III)I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/lib/MutableObjectId;->w1:I

    :goto_47
    return-void
.end method

.method public toObjectId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 248
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectId;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/lib/ObjectId;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    return-object v0
.end method
