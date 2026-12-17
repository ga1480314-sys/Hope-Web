###### Class org.eclipse.jgit.util.Base64 (org.eclipse.jgit.util.Base64)
.class public Lorg/eclipse/jgit/util/Base64;
.super Ljava/lang/Object;
.source "Base64.java"


# static fields
.field private static final DEC:[B

.field private static final ENC:[B

.field private static final EQUALS_SIGN:B = 0x3dt

.field private static final EQUALS_SIGN_DEC:B = -0x1t

.field private static final INVALID_DEC:B = -0x3t

.field private static final WHITE_SPACE_DEC:B = -0x2t


# direct methods
.method static constructor <clinit>()V
    .registers 4

    const-string v0, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"

    .line 57
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    .line 53
    sput-object v0, Lorg/eclipse/jgit/util/Base64;->ENC:[B

    const/16 v0, 0x80

    new-array v0, v0, [B

    .line 59
    sput-object v0, Lorg/eclipse/jgit/util/Base64;->DEC:[B

    const/4 v1, -0x3

    .line 60
    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([BB)V

    const/4 v0, 0x0

    :goto_15
    const/16 v1, 0x40

    if-lt v0, v1, :cond_32

    .line 64
    sget-object v0, Lorg/eclipse/jgit/util/Base64;->DEC:[B

    const/16 v1, 0x3d

    const/4 v2, -0x1

    aput-byte v2, v0, v1

    const/16 v1, 0x9

    const/4 v2, -0x2

    .line 66
    aput-byte v2, v0, v1

    const/16 v1, 0xa

    .line 67
    aput-byte v2, v0, v1

    const/16 v1, 0xd

    .line 68
    aput-byte v2, v0, v1

    const/16 v1, 0x20

    .line 69
    aput-byte v2, v0, v1

    return-void

    .line 63
    :cond_32
    sget-object v1, Lorg/eclipse/jgit/util/Base64;->DEC:[B

    sget-object v2, Lorg/eclipse/jgit/util/Base64;->ENC:[B

    aget-byte v2, v2, v0

    int-to-byte v3, v0

    aput-byte v3, v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_15
.end method

.method private constructor <init>()V
    .registers 1

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static decode(Ljava/lang/String;)[B
    .registers 3

    .line 296
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    const/4 v0, 0x0

    .line 297
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lorg/eclipse/jgit/util/Base64;->decode([BII)[B

    move-result-object p0

    return-object p0
.end method

.method public static decode([BII)[B
    .registers 13

    mul-int/lit8 v0, p2, 0x3

    const/4 v1, 0x4

    .line 253
    div-int/2addr v0, v1

    new-array v2, v0, [B

    new-array v1, v1, [B

    const/4 v3, 0x0

    move v4, p1

    move v5, v3

    move v6, v5

    :goto_c
    add-int v7, p1, p2

    if-lt v4, v7, :cond_11

    goto :goto_2d

    .line 260
    :cond_11
    aget-byte v7, p0, v4

    and-int/lit8 v7, v7, 0x7f

    int-to-byte v7, v7

    .line 261
    sget-object v8, Lorg/eclipse/jgit/util/Base64;->DEC:[B

    aget-byte v8, v8, v7

    const/4 v9, -0x1

    if-gt v9, v8, :cond_3a

    add-int/lit8 v8, v5, 0x1

    .line 264
    aput-byte v7, v1, v5

    const/4 v5, 0x3

    if-le v8, v5, :cond_38

    .line 266
    invoke-static {v1, v3, v2, v6}, Lorg/eclipse/jgit/util/Base64;->decode4to3([BI[BI)I

    move-result v5

    add-int/2addr v6, v5

    const/16 v5, 0x3d

    if-ne v7, v5, :cond_36

    :goto_2d
    if-ne v0, v6, :cond_30

    return-object v2

    .line 283
    :cond_30
    new-array p0, v6, [B

    .line 284
    invoke-static {v2, v3, p0, v3, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p0

    :cond_36
    move v5, v3

    goto :goto_3d

    :cond_38
    move v5, v8

    goto :goto_3d

    :cond_3a
    const/4 v7, -0x2

    if-ne v8, v7, :cond_40

    :goto_3d
    add-int/lit8 v4, v4, 0x1

    goto :goto_c

    .line 275
    :cond_40
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 276
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->badBase64InputCharacterAt:Ljava/lang/String;

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    .line 277
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v3

    aget-byte p0, p0, v4

    and-int/lit16 p0, p0, 0xff

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/4 v1, 0x1

    aput-object p0, v0, v1

    .line 275
    invoke-static {p2, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static decode4to3([BI[BI)I
    .registers 10

    add-int/lit8 v0, p1, 0x2

    .line 207
    aget-byte v0, p0, v0

    const/4 v1, 0x1

    const/16 v2, 0x3d

    if-ne v0, v2, :cond_23

    .line 208
    sget-object v0, Lorg/eclipse/jgit/util/Base64;->DEC:[B

    aget-byte v2, p0, p1

    aget-byte v2, v0, v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x12

    add-int/2addr p1, v1

    .line 209
    aget-byte p0, p0, p1

    aget-byte p0, v0, p0

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0xc

    or-int/2addr p0, v2

    ushr-int/lit8 p0, p0, 0x10

    int-to-byte p0, p0

    .line 210
    aput-byte p0, p2, p3

    return v1

    :cond_23
    add-int/lit8 v3, p1, 0x3

    .line 215
    aget-byte v3, p0, v3

    const/4 v4, 0x2

    if-ne v3, v2, :cond_51

    .line 216
    sget-object v2, Lorg/eclipse/jgit/util/Base64;->DEC:[B

    aget-byte v3, p0, p1

    aget-byte v3, v2, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x12

    add-int/2addr p1, v1

    .line 217
    aget-byte p0, p0, p1

    aget-byte p0, v2, p0

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0xc

    or-int/2addr p0, v3

    .line 218
    aget-byte p1, v2, v0

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x6

    or-int/2addr p0, p1

    ushr-int/lit8 p1, p0, 0x10

    int-to-byte p1, p1

    .line 219
    aput-byte p1, p2, p3

    add-int/2addr p3, v1

    ushr-int/lit8 p0, p0, 0x8

    int-to-byte p0, p0

    .line 220
    aput-byte p0, p2, p3

    return v4

    .line 226
    :cond_51
    sget-object v2, Lorg/eclipse/jgit/util/Base64;->DEC:[B

    aget-byte v5, p0, p1

    aget-byte v5, v2, v5

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x12

    add-int/2addr p1, v1

    .line 227
    aget-byte p0, p0, p1

    aget-byte p0, v2, p0

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0xc

    or-int/2addr p0, v5

    .line 228
    aget-byte p1, v2, v0

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x6

    or-int/2addr p0, p1

    .line 229
    aget-byte p1, v2, v3

    and-int/lit16 p1, p1, 0xff

    or-int/2addr p0, p1

    shr-int/lit8 p1, p0, 0x10

    int-to-byte p1, p1

    .line 231
    aput-byte p1, p2, p3

    add-int/lit8 p1, p3, 0x1

    shr-int/lit8 v0, p0, 0x8

    int-to-byte v0, v0

    .line 232
    aput-byte v0, p2, p1

    add-int/2addr p3, v4

    int-to-byte p0, p0

    .line 233
    aput-byte p0, p2, p3

    const/4 p0, 0x3

    return p0
.end method

.method private static encode3to4([BII[BI)V
    .registers 10

    const/4 v0, 0x3

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eq p2, v2, :cond_1d

    if-eq p2, v1, :cond_14

    if-eq p2, v0, :cond_b

    goto :goto_24

    :cond_b
    add-int/lit8 v4, p1, 0x2

    .line 107
    aget-byte v4, p0, v4

    shl-int/lit8 v4, v4, 0x18

    ushr-int/lit8 v4, v4, 0x18

    or-int/2addr v3, v4

    :cond_14
    add-int/lit8 v4, p1, 0x1

    .line 111
    aget-byte v4, p0, v4

    shl-int/lit8 v4, v4, 0x18

    ushr-int/lit8 v4, v4, 0x10

    or-int/2addr v3, v4

    .line 115
    :cond_1d
    aget-byte p0, p0, p1

    shl-int/lit8 p0, p0, 0x18

    ushr-int/lit8 p0, p0, 0x8

    or-int/2addr v3, p0

    :goto_24
    const/16 p0, 0x3d

    if-eq p2, v2, :cond_71

    if-eq p2, v1, :cond_51

    if-eq p2, v0, :cond_2d

    goto :goto_8a

    .line 120
    :cond_2d
    sget-object p0, Lorg/eclipse/jgit/util/Base64;->ENC:[B

    ushr-int/lit8 p1, v3, 0x12

    aget-byte p1, p0, p1

    aput-byte p1, p3, p4

    add-int/lit8 p1, p4, 0x1

    ushr-int/lit8 p2, v3, 0xc

    and-int/lit8 p2, p2, 0x3f

    .line 121
    aget-byte p2, p0, p2

    aput-byte p2, p3, p1

    add-int/lit8 p1, p4, 0x2

    ushr-int/lit8 p2, v3, 0x6

    and-int/lit8 p2, p2, 0x3f

    .line 122
    aget-byte p2, p0, p2

    aput-byte p2, p3, p1

    add-int/2addr p4, v0

    and-int/lit8 p1, v3, 0x3f

    .line 123
    aget-byte p0, p0, p1

    aput-byte p0, p3, p4

    goto :goto_8a

    .line 127
    :cond_51
    sget-object p1, Lorg/eclipse/jgit/util/Base64;->ENC:[B

    ushr-int/lit8 p2, v3, 0x12

    aget-byte p2, p1, p2

    aput-byte p2, p3, p4

    add-int/lit8 p2, p4, 0x1

    ushr-int/lit8 v1, v3, 0xc

    and-int/lit8 v1, v1, 0x3f

    .line 128
    aget-byte v1, p1, v1

    aput-byte v1, p3, p2

    add-int/lit8 p2, p4, 0x2

    ushr-int/lit8 v1, v3, 0x6

    and-int/lit8 v1, v1, 0x3f

    .line 129
    aget-byte p1, p1, v1

    aput-byte p1, p3, p2

    add-int/2addr p4, v0

    .line 130
    aput-byte p0, p3, p4

    goto :goto_8a

    .line 134
    :cond_71
    sget-object p1, Lorg/eclipse/jgit/util/Base64;->ENC:[B

    ushr-int/lit8 p2, v3, 0x12

    aget-byte p2, p1, p2

    aput-byte p2, p3, p4

    add-int/lit8 p2, p4, 0x1

    ushr-int/lit8 v1, v3, 0xc

    and-int/lit8 v1, v1, 0x3f

    .line 135
    aget-byte p1, p1, v1

    aput-byte p1, p3, p2

    add-int/lit8 p1, p4, 0x2

    .line 136
    aput-byte p0, p3, p1

    add-int/2addr p4, v0

    .line 137
    aput-byte p0, p3, p4

    :goto_8a
    return-void
.end method

.method public static encodeBytes([B)Ljava/lang/String;
    .registers 3

    const/4 v0, 0x0

    .line 150
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lorg/eclipse/jgit/util/Base64;->encodeBytes([BII)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static encodeBytes([BII)Ljava/lang/String;
    .registers 10

    mul-int/lit8 v0, p2, 0x4

    const/4 v1, 0x3

    .line 165
    div-int/2addr v0, v1

    .line 167
    rem-int/lit8 v2, p2, 0x3

    const/4 v3, 0x0

    if-lez v2, :cond_b

    const/4 v2, 0x4

    goto :goto_c

    :cond_b
    move v2, v3

    :goto_c
    add-int/2addr v0, v2

    new-array v0, v0, [B

    add-int/lit8 v2, p2, -0x2

    move v4, v3

    move v5, v4

    :goto_13
    if-lt v4, v2, :cond_26

    if-ge v4, p2, :cond_1e

    add-int/2addr p1, v4

    sub-int/2addr p2, v4

    .line 176
    invoke-static {p0, p1, p2, v0, v5}, Lorg/eclipse/jgit/util/Base64;->encode3to4([BII[BI)V

    add-int/lit8 v5, v5, 0x4

    .line 180
    :cond_1e
    new-instance p0, Ljava/lang/String;

    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p0, v0, v3, v5, p1}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    return-object p0

    :cond_26
    add-int v6, v4, p1

    .line 173
    invoke-static {p0, v6, v1, v0, v5}, Lorg/eclipse/jgit/util/Base64;->encode3to4([BII[BI)V

    add-int/lit8 v4, v4, 0x3

    add-int/lit8 v5, v5, 0x4

    goto :goto_13
.end method
