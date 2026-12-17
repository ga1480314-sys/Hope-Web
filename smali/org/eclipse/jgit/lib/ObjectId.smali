###### Class org.eclipse.jgit.lib.ObjectId (org.eclipse.jgit.lib.ObjectId)
.class public Lorg/eclipse/jgit/lib/ObjectId;
.super Lorg/eclipse/jgit/lib/AnyObjectId;
.source "ObjectId.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final ZEROID:Lorg/eclipse/jgit/lib/ObjectId;

.field private static final ZEROID_STR:Ljava/lang/String;

.field private static final serialVersionUID:J = 0x1L


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 35
    new-instance v6, Lorg/eclipse/jgit/lib/ObjectId;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/lib/ObjectId;-><init>(IIIII)V

    sput-object v6, Lorg/eclipse/jgit/lib/ObjectId;->ZEROID:Lorg/eclipse/jgit/lib/ObjectId;

    .line 36
    invoke-virtual {v6}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/lib/ObjectId;->ZEROID_STR:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(IIIII)V
    .registers 6

    .line 239
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/AnyObjectId;-><init>()V

    .line 240
    iput p1, p0, Lorg/eclipse/jgit/lib/ObjectId;->w1:I

    .line 241
    iput p2, p0, Lorg/eclipse/jgit/lib/ObjectId;->w2:I

    .line 242
    iput p3, p0, Lorg/eclipse/jgit/lib/ObjectId;->w3:I

    .line 243
    iput p4, p0, Lorg/eclipse/jgit/lib/ObjectId;->w4:I

    .line 244
    iput p5, p0, Lorg/eclipse/jgit/lib/ObjectId;->w5:I

    return-void
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 3

    .line 257
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/AnyObjectId;-><init>()V

    .line 258
    iget v0, p1, Lorg/eclipse/jgit/lib/AnyObjectId;->w1:I

    iput v0, p0, Lorg/eclipse/jgit/lib/ObjectId;->w1:I

    .line 259
    iget v0, p1, Lorg/eclipse/jgit/lib/AnyObjectId;->w2:I

    iput v0, p0, Lorg/eclipse/jgit/lib/ObjectId;->w2:I

    .line 260
    iget v0, p1, Lorg/eclipse/jgit/lib/AnyObjectId;->w3:I

    iput v0, p0, Lorg/eclipse/jgit/lib/ObjectId;->w3:I

    .line 261
    iget v0, p1, Lorg/eclipse/jgit/lib/AnyObjectId;->w4:I

    iput v0, p0, Lorg/eclipse/jgit/lib/ObjectId;->w4:I

    .line 262
    iget p1, p1, Lorg/eclipse/jgit/lib/AnyObjectId;->w5:I

    iput p1, p0, Lorg/eclipse/jgit/lib/ObjectId;->w5:I

    return-void
.end method

.method public static equals([BI[BI)Z
    .registers 6

    .line 101
    aget-byte v0, p0, p1

    aget-byte v1, p2, p3

    if-ne v0, v1, :cond_c6

    add-int/lit8 v0, p1, 0x1

    .line 102
    aget-byte v0, p0, v0

    add-int/lit8 v1, p3, 0x1

    aget-byte v1, p2, v1

    if-ne v0, v1, :cond_c6

    add-int/lit8 v0, p1, 0x2

    .line 103
    aget-byte v0, p0, v0

    add-int/lit8 v1, p3, 0x2

    aget-byte v1, p2, v1

    if-ne v0, v1, :cond_c6

    add-int/lit8 v0, p1, 0x3

    .line 104
    aget-byte v0, p0, v0

    add-int/lit8 v1, p3, 0x3

    aget-byte v1, p2, v1

    if-ne v0, v1, :cond_c6

    add-int/lit8 v0, p1, 0x4

    .line 105
    aget-byte v0, p0, v0

    add-int/lit8 v1, p3, 0x4

    aget-byte v1, p2, v1

    if-ne v0, v1, :cond_c6

    add-int/lit8 v0, p1, 0x5

    .line 106
    aget-byte v0, p0, v0

    add-int/lit8 v1, p3, 0x5

    aget-byte v1, p2, v1

    if-ne v0, v1, :cond_c6

    add-int/lit8 v0, p1, 0x6

    .line 107
    aget-byte v0, p0, v0

    add-int/lit8 v1, p3, 0x6

    aget-byte v1, p2, v1

    if-ne v0, v1, :cond_c6

    add-int/lit8 v0, p1, 0x7

    .line 108
    aget-byte v0, p0, v0

    add-int/lit8 v1, p3, 0x7

    aget-byte v1, p2, v1

    if-ne v0, v1, :cond_c6

    add-int/lit8 v0, p1, 0x8

    .line 109
    aget-byte v0, p0, v0

    add-int/lit8 v1, p3, 0x8

    aget-byte v1, p2, v1

    if-ne v0, v1, :cond_c6

    add-int/lit8 v0, p1, 0x9

    .line 110
    aget-byte v0, p0, v0

    add-int/lit8 v1, p3, 0x9

    aget-byte v1, p2, v1

    if-ne v0, v1, :cond_c6

    add-int/lit8 v0, p1, 0xa

    .line 111
    aget-byte v0, p0, v0

    add-int/lit8 v1, p3, 0xa

    aget-byte v1, p2, v1

    if-ne v0, v1, :cond_c6

    add-int/lit8 v0, p1, 0xb

    .line 112
    aget-byte v0, p0, v0

    add-int/lit8 v1, p3, 0xb

    aget-byte v1, p2, v1

    if-ne v0, v1, :cond_c6

    add-int/lit8 v0, p1, 0xc

    .line 113
    aget-byte v0, p0, v0

    add-int/lit8 v1, p3, 0xc

    aget-byte v1, p2, v1

    if-ne v0, v1, :cond_c6

    add-int/lit8 v0, p1, 0xd

    .line 114
    aget-byte v0, p0, v0

    add-int/lit8 v1, p3, 0xd

    aget-byte v1, p2, v1

    if-ne v0, v1, :cond_c6

    add-int/lit8 v0, p1, 0xe

    .line 115
    aget-byte v0, p0, v0

    add-int/lit8 v1, p3, 0xe

    aget-byte v1, p2, v1

    if-ne v0, v1, :cond_c6

    add-int/lit8 v0, p1, 0xf

    .line 116
    aget-byte v0, p0, v0

    add-int/lit8 v1, p3, 0xf

    aget-byte v1, p2, v1

    if-ne v0, v1, :cond_c6

    add-int/lit8 v0, p1, 0x10

    .line 117
    aget-byte v0, p0, v0

    add-int/lit8 v1, p3, 0x10

    aget-byte v1, p2, v1

    if-ne v0, v1, :cond_c6

    add-int/lit8 v0, p1, 0x11

    .line 118
    aget-byte v0, p0, v0

    add-int/lit8 v1, p3, 0x11

    aget-byte v1, p2, v1

    if-ne v0, v1, :cond_c6

    add-int/lit8 v0, p1, 0x12

    .line 119
    aget-byte v0, p0, v0

    add-int/lit8 v1, p3, 0x12

    aget-byte v1, p2, v1

    if-ne v0, v1, :cond_c6

    add-int/lit8 p1, p1, 0x13

    .line 120
    aget-byte p0, p0, p1

    add-int/lit8 p3, p3, 0x13

    aget-byte p1, p2, p3

    if-ne p0, p1, :cond_c6

    const/4 p0, 0x1

    return p0

    :cond_c6
    const/4 p0, 0x0

    return p0
.end method

.method private static final fromHexString([BI)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 9

    .line 210
    :try_start_0
    invoke-static {p0, p1}, Lorg/eclipse/jgit/util/RawParseUtils;->parseHexInt32([BI)I

    move-result v1

    add-int/lit8 v0, p1, 0x8

    .line 211
    invoke-static {p0, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->parseHexInt32([BI)I

    move-result v2

    add-int/lit8 v0, p1, 0x10

    .line 212
    invoke-static {p0, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->parseHexInt32([BI)I

    move-result v3

    add-int/lit8 v0, p1, 0x18

    .line 213
    invoke-static {p0, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->parseHexInt32([BI)I

    move-result v4

    add-int/lit8 v0, p1, 0x20

    .line 214
    invoke-static {p0, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->parseHexInt32([BI)I

    move-result v5

    .line 215
    new-instance v6, Lorg/eclipse/jgit/lib/ObjectId;

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/lib/ObjectId;-><init>(IIIII)V
    :try_end_22
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_22} :catch_23

    return-object v6

    :catch_23
    move-exception v0

    .line 217
    new-instance v1, Lorg/eclipse/jgit/errors/InvalidObjectIdException;

    const/16 v2, 0x28

    invoke-direct {v1, p0, p1, v2}, Lorg/eclipse/jgit/errors/InvalidObjectIdException;-><init>([BII)V

    .line 219
    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/errors/InvalidObjectIdException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 220
    throw v1
.end method

.method public static final fromRaw([B)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    const/4 v0, 0x0

    .line 132
    invoke-static {p0, v0}, Lorg/eclipse/jgit/lib/ObjectId;->fromRaw([BI)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p0

    return-object p0
.end method

.method public static final fromRaw([BI)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 8

    .line 146
    invoke-static {p0, p1}, Lorg/eclipse/jgit/util/NB;->decodeInt32([BI)I

    move-result v1

    add-int/lit8 v0, p1, 0x4

    .line 147
    invoke-static {p0, v0}, Lorg/eclipse/jgit/util/NB;->decodeInt32([BI)I

    move-result v2

    add-int/lit8 v0, p1, 0x8

    .line 148
    invoke-static {p0, v0}, Lorg/eclipse/jgit/util/NB;->decodeInt32([BI)I

    move-result v3

    add-int/lit8 v0, p1, 0xc

    .line 149
    invoke-static {p0, v0}, Lorg/eclipse/jgit/util/NB;->decodeInt32([BI)I

    move-result v4

    add-int/lit8 p1, p1, 0x10

    .line 150
    invoke-static {p0, p1}, Lorg/eclipse/jgit/util/NB;->decodeInt32([BI)I

    move-result v5

    .line 151
    new-instance p0, Lorg/eclipse/jgit/lib/ObjectId;

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/lib/ObjectId;-><init>(IIIII)V

    return-object p0
.end method

.method public static final fromRaw([I)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    const/4 v0, 0x0

    .line 163
    invoke-static {p0, v0}, Lorg/eclipse/jgit/lib/ObjectId;->fromRaw([II)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p0

    return-object p0
.end method

.method public static final fromRaw([II)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 9

    .line 177
    new-instance v6, Lorg/eclipse/jgit/lib/ObjectId;

    aget v1, p0, p1

    add-int/lit8 v0, p1, 0x1

    aget v2, p0, v0

    add-int/lit8 v0, p1, 0x2

    aget v3, p0, v0

    add-int/lit8 v0, p1, 0x3

    aget v4, p0, v0

    add-int/lit8 p1, p1, 0x4

    aget v5, p0, p1

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/lib/ObjectId;-><init>(IIIII)V

    return-object v6
.end method

.method public static fromString(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 3

    .line 202
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x28

    if-ne v0, v1, :cond_12

    .line 205
    invoke-static {p0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lorg/eclipse/jgit/lib/ObjectId;->fromHexString([BI)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p0

    return-object p0

    .line 203
    :cond_12
    new-instance v0, Lorg/eclipse/jgit/errors/InvalidObjectIdException;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/errors/InvalidObjectIdException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static final fromString([BI)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 191
    invoke-static {p0, p1}, Lorg/eclipse/jgit/lib/ObjectId;->fromHexString([BI)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p0

    return-object p0
.end method

.method public static final isId(Ljava/lang/String;)Z
    .registers 5
    .param p0    # Ljava/lang/String;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 61
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x28

    if-eq v1, v2, :cond_d

    return v0

    :cond_d
    move v1, v0

    :goto_e
    if-lt v1, v2, :cond_12

    const/4 p0, 0x1

    return p0

    .line 65
    :cond_12
    :try_start_12
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    int-to-byte v3, v3

    invoke-static {v3}, Lorg/eclipse/jgit/util/RawParseUtils;->parseHexInt4(B)I
    :try_end_1a
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_12 .. :try_end_1a} :catch_1d

    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    :catch_1d
    return v0
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 280
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readInt()I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/lib/ObjectId;->w1:I

    .line 281
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readInt()I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/lib/ObjectId;->w2:I

    .line 282
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readInt()I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/lib/ObjectId;->w3:I

    .line 283
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readInt()I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/lib/ObjectId;->w4:I

    .line 284
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readInt()I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/lib/ObjectId;->w5:I

    return-void
.end method

.method public static final toString(Lorg/eclipse/jgit/lib/ObjectId;)Ljava/lang/String;
    .registers 1

    if-eqz p0, :cond_7

    .line 81
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object p0

    goto :goto_9

    :cond_7
    sget-object p0, Lorg/eclipse/jgit/lib/ObjectId;->ZEROID_STR:Ljava/lang/String;

    :goto_9
    return-object p0
.end method

.method private writeObject(Ljava/io/ObjectOutputStream;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 272
    iget v0, p0, Lorg/eclipse/jgit/lib/ObjectId;->w1:I

    invoke-virtual {p1, v0}, Ljava/io/ObjectOutputStream;->writeInt(I)V

    .line 273
    iget v0, p0, Lorg/eclipse/jgit/lib/ObjectId;->w2:I

    invoke-virtual {p1, v0}, Ljava/io/ObjectOutputStream;->writeInt(I)V

    .line 274
    iget v0, p0, Lorg/eclipse/jgit/lib/ObjectId;->w3:I

    invoke-virtual {p1, v0}, Ljava/io/ObjectOutputStream;->writeInt(I)V

    .line 275
    iget v0, p0, Lorg/eclipse/jgit/lib/ObjectId;->w4:I

    invoke-virtual {p1, v0}, Ljava/io/ObjectOutputStream;->writeInt(I)V

    .line 276
    iget v0, p0, Lorg/eclipse/jgit/lib/ObjectId;->w5:I

    invoke-virtual {p1, v0}, Ljava/io/ObjectOutputStream;->writeInt(I)V

    return-void
.end method

.method public static final zeroId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 1

    .line 45
    sget-object v0, Lorg/eclipse/jgit/lib/ObjectId;->ZEROID:Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method


# virtual methods
.method public toObjectId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 1

    return-object p0
.end method
