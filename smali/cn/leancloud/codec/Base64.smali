###### Class cn.leancloud.codec.Base64 (cn.leancloud.codec.Base64)
.class public Lcn/leancloud/codec/Base64;
.super Ljava/lang/Object;
.source "Base64.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/leancloud/codec/Base64$Encoder;,
        Lcn/leancloud/codec/Base64$Decoder;,
        Lcn/leancloud/codec/Base64$Coder;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field public static final CRLF:I = 0x4

.field public static final DEFAULT:I = 0x0

.field public static final NO_CLOSE:I = 0x10

.field public static final NO_PADDING:I = 0x1

.field public static final NO_WRAP:I = 0x2

.field public static final URL_SAFE:I = 0x8


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 719
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static decode(Ljava/lang/String;I)[B
    .registers 2

    .line 97
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    invoke-static {p0, p1}, Lcn/leancloud/codec/Base64;->decode([BI)[B

    move-result-object p0

    return-object p0
.end method

.method public static decode([BI)[B
    .registers 4

    const/4 v0, 0x0

    .line 115
    array-length v1, p0

    invoke-static {p0, v0, v1, p1}, Lcn/leancloud/codec/Base64;->decode([BIII)[B

    move-result-object p0

    return-object p0
.end method

.method public static decode([BIII)[B
    .registers 6

    .line 137
    new-instance v0, Lcn/leancloud/codec/Base64$Decoder;

    mul-int/lit8 v1, p2, 0x3

    div-int/lit8 v1, v1, 0x4

    new-array v1, v1, [B

    invoke-direct {v0, p3, v1}, Lcn/leancloud/codec/Base64$Decoder;-><init>(I[B)V

    const/4 p3, 0x1

    .line 139
    invoke-virtual {v0, p0, p1, p2, p3}, Lcn/leancloud/codec/Base64$Decoder;->process([BIIZ)Z

    move-result p0

    if-eqz p0, :cond_29

    .line 144
    iget p0, v0, Lcn/leancloud/codec/Base64$Decoder;->op:I

    iget-object p1, v0, Lcn/leancloud/codec/Base64$Decoder;->output:[B

    array-length p1, p1

    if-ne p0, p1, :cond_1c

    .line 145
    iget-object p0, v0, Lcn/leancloud/codec/Base64$Decoder;->output:[B

    return-object p0

    .line 150
    :cond_1c
    iget p0, v0, Lcn/leancloud/codec/Base64$Decoder;->op:I

    new-array p0, p0, [B

    .line 151
    iget-object p1, v0, Lcn/leancloud/codec/Base64$Decoder;->output:[B

    iget p2, v0, Lcn/leancloud/codec/Base64$Decoder;->op:I

    const/4 p3, 0x0

    invoke-static {p1, p3, p0, p3, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p0

    .line 140
    :cond_29
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "bad base-64"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static encode([BI)[B
    .registers 4

    const/4 v0, 0x0

    .line 473
    array-length v1, p0

    invoke-static {p0, v0, v1, p1}, Lcn/leancloud/codec/Base64;->encode([BIII)[B

    move-result-object p0

    return-object p0
.end method

.method public static encode([BIII)[B
    .registers 9

    .line 489
    new-instance v0, Lcn/leancloud/codec/Base64$Encoder;

    const/4 v1, 0x0

    invoke-direct {v0, p3, v1}, Lcn/leancloud/codec/Base64$Encoder;-><init>(I[B)V

    .line 492
    div-int/lit8 p3, p2, 0x3

    mul-int/lit8 p3, p3, 0x4

    .line 495
    iget-boolean v1, v0, Lcn/leancloud/codec/Base64$Encoder;->do_padding:Z

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v1, :cond_17

    .line 496
    rem-int/lit8 v1, p2, 0x3

    if-lez v1, :cond_23

    add-int/lit8 p3, p3, 0x4

    goto :goto_23

    .line 500
    :cond_17
    rem-int/lit8 v1, p2, 0x3

    if-eq v1, v3, :cond_21

    if-eq v1, v2, :cond_1e

    goto :goto_23

    :cond_1e
    add-int/lit8 p3, p3, 0x3

    goto :goto_23

    :cond_21
    add-int/lit8 p3, p3, 0x2

    .line 508
    :cond_23
    :goto_23
    iget-boolean v1, v0, Lcn/leancloud/codec/Base64$Encoder;->do_newline:Z

    if-eqz v1, :cond_36

    if-lez p2, :cond_36

    add-int/lit8 v1, p2, -0x1

    .line 509
    div-int/lit8 v1, v1, 0x39

    add-int/2addr v1, v3

    iget-boolean v4, v0, Lcn/leancloud/codec/Base64$Encoder;->do_cr:Z

    if-eqz v4, :cond_33

    goto :goto_34

    :cond_33
    move v2, v3

    :goto_34
    mul-int/2addr v1, v2

    add-int/2addr p3, v1

    .line 513
    :cond_36
    new-array p3, p3, [B

    iput-object p3, v0, Lcn/leancloud/codec/Base64$Encoder;->output:[B

    .line 514
    invoke-virtual {v0, p0, p1, p2, v3}, Lcn/leancloud/codec/Base64$Encoder;->process([BIIZ)Z

    .line 518
    iget-object p0, v0, Lcn/leancloud/codec/Base64$Encoder;->output:[B

    return-object p0
.end method

.method public static encodeToString([BI)Ljava/lang/String;
    .registers 3

    .line 435
    :try_start_0
    new-instance v0, Ljava/lang/String;

    invoke-static {p0, p1}, Lcn/leancloud/codec/Base64;->encode([BI)[B

    move-result-object p0

    const-string p1, "US-ASCII"

    invoke-direct {v0, p0, p1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_b
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_b} :catch_c

    return-object v0

    :catch_c
    move-exception p0

    .line 438
    new-instance p1, Ljava/lang/AssertionError;

    invoke-direct {p1, p0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p1
.end method

.method public static encodeToString([BIII)Ljava/lang/String;
    .registers 5

    .line 456
    :try_start_0
    new-instance v0, Ljava/lang/String;

    invoke-static {p0, p1, p2, p3}, Lcn/leancloud/codec/Base64;->encode([BIII)[B

    move-result-object p0

    const-string p1, "US-ASCII"

    invoke-direct {v0, p0, p1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_b
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_b} :catch_c

    return-object v0

    :catch_c
    move-exception p0

    .line 459
    new-instance p1, Ljava/lang/AssertionError;

    invoke-direct {p1, p0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p1
.end method

###### Class cn.leancloud.codec.Base64.Coder (cn.leancloud.codec.Base64$Coder)
.class abstract Lcn/leancloud/codec/Base64$Coder;
.super Ljava/lang/Object;
.source "Base64.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/leancloud/codec/Base64;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x408
    name = "Coder"
.end annotation


# instance fields
.field public op:I

.field public output:[B


# direct methods
.method constructor <init>()V
    .registers 1

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract maxOutputSize(I)I
.end method

.method public abstract process([BIIZ)Z
.end method

###### Class cn.leancloud.codec.Base64.Decoder (cn.leancloud.codec.Base64$Decoder)
.class Lcn/leancloud/codec/Base64$Decoder;
.super Lcn/leancloud/codec/Base64$Coder;
.source "Base64.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/leancloud/codec/Base64;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Decoder"
.end annotation


# static fields
.field private static final DECODE:[I

.field private static final DECODE_WEBSAFE:[I

.field private static final EQUALS:I = -0x2

.field private static final SKIP:I = -0x1


# instance fields
.field private final alphabet:[I

.field private state:I

.field private value:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/16 v0, 0x100

    new-array v1, v0, [I

    .line 160
    fill-array-data v1, :array_12

    sput-object v1, Lcn/leancloud/codec/Base64$Decoder;->DECODE:[I

    new-array v0, v0, [I

    .line 183
    fill-array-data v0, :array_216

    sput-object v0, Lcn/leancloud/codec/Base64$Decoder;->DECODE_WEBSAFE:[I

    return-void

    nop

    :array_12
    .array-data 4
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        0x3e
        -0x1
        -0x1
        -0x1
        0x3f
        0x34
        0x35
        0x36
        0x37
        0x38
        0x39
        0x3a
        0x3b
        0x3c
        0x3d
        -0x1
        -0x1
        -0x1
        -0x2
        -0x1
        -0x1
        -0x1
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
        0x6
        0x7
        0x8
        0x9
        0xa
        0xb
        0xc
        0xd
        0xe
        0xf
        0x10
        0x11
        0x12
        0x13
        0x14
        0x15
        0x16
        0x17
        0x18
        0x19
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        0x1a
        0x1b
        0x1c
        0x1d
        0x1e
        0x1f
        0x20
        0x21
        0x22
        0x23
        0x24
        0x25
        0x26
        0x27
        0x28
        0x29
        0x2a
        0x2b
        0x2c
        0x2d
        0x2e
        0x2f
        0x30
        0x31
        0x32
        0x33
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
    .end array-data

    :array_216
    .array-data 4
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        0x3e
        -0x1
        -0x1
        0x34
        0x35
        0x36
        0x37
        0x38
        0x39
        0x3a
        0x3b
        0x3c
        0x3d
        -0x1
        -0x1
        -0x1
        -0x2
        -0x1
        -0x1
        -0x1
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
        0x6
        0x7
        0x8
        0x9
        0xa
        0xb
        0xc
        0xd
        0xe
        0xf
        0x10
        0x11
        0x12
        0x13
        0x14
        0x15
        0x16
        0x17
        0x18
        0x19
        -0x1
        -0x1
        -0x1
        -0x1
        0x3f
        -0x1
        0x1a
        0x1b
        0x1c
        0x1d
        0x1e
        0x1f
        0x20
        0x21
        0x22
        0x23
        0x24
        0x25
        0x26
        0x27
        0x28
        0x29
        0x2a
        0x2b
        0x2c
        0x2d
        0x2e
        0x2f
        0x30
        0x31
        0x32
        0x33
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
    .end array-data
.end method

.method public constructor <init>(I[B)V
    .registers 3

    .line 220
    invoke-direct {p0}, Lcn/leancloud/codec/Base64$Coder;-><init>()V

    .line 221
    iput-object p2, p0, Lcn/leancloud/codec/Base64$Decoder;->output:[B

    and-int/lit8 p1, p1, 0x8

    if-nez p1, :cond_c

    .line 223
    sget-object p1, Lcn/leancloud/codec/Base64$Decoder;->DECODE:[I

    goto :goto_e

    :cond_c
    sget-object p1, Lcn/leancloud/codec/Base64$Decoder;->DECODE_WEBSAFE:[I

    :goto_e
    iput-object p1, p0, Lcn/leancloud/codec/Base64$Decoder;->alphabet:[I

    const/4 p1, 0x0

    .line 224
    iput p1, p0, Lcn/leancloud/codec/Base64$Decoder;->state:I

    .line 225
    iput p1, p0, Lcn/leancloud/codec/Base64$Decoder;->value:I

    return-void
.end method


# virtual methods
.method public maxOutputSize(I)I
    .registers 2

    mul-int/lit8 p1, p1, 0x3

    .line 233
    div-int/lit8 p1, p1, 0x4

    add-int/lit8 p1, p1, 0xa

    return p1
.end method

.method public process([BIIZ)Z
    .registers 21

    move-object/from16 v0, p0

    .line 243
    iget v1, v0, Lcn/leancloud/codec/Base64$Decoder;->state:I

    const/4 v2, 0x0

    const/4 v3, 0x6

    if-ne v1, v3, :cond_9

    return v2

    :cond_9
    add-int v4, p3, p2

    .line 254
    iget v5, v0, Lcn/leancloud/codec/Base64$Decoder;->value:I

    .line 256
    iget-object v6, v0, Lcn/leancloud/codec/Base64$Decoder;->output:[B

    .line 257
    iget-object v7, v0, Lcn/leancloud/codec/Base64$Decoder;->alphabet:[I

    move v9, v2

    move v8, v5

    move v5, v1

    move/from16 v1, p2

    :goto_16
    const/4 v10, 0x3

    const/4 v11, 0x4

    const/4 v12, 0x2

    const/4 v13, 0x1

    if-ge v1, v4, :cond_eb

    if-nez v5, :cond_63

    :goto_1e
    add-int/lit8 v14, v1, 0x4

    if-gt v14, v4, :cond_5f

    .line 275
    aget-byte v8, p1, v1

    and-int/lit16 v8, v8, 0xff

    aget v8, v7, v8

    shl-int/lit8 v8, v8, 0x12

    add-int/lit8 v15, v1, 0x1

    aget-byte v15, p1, v15

    and-int/lit16 v15, v15, 0xff

    aget v15, v7, v15

    shl-int/lit8 v15, v15, 0xc

    or-int/2addr v8, v15

    add-int/lit8 v15, v1, 0x2

    aget-byte v15, p1, v15

    and-int/lit16 v15, v15, 0xff

    aget v15, v7, v15

    shl-int/2addr v15, v3

    or-int/2addr v8, v15

    add-int/lit8 v15, v1, 0x3

    aget-byte v15, p1, v15

    and-int/lit16 v15, v15, 0xff

    aget v15, v7, v15

    or-int/2addr v8, v15

    if-ltz v8, :cond_5f

    add-int/lit8 v1, v9, 0x2

    int-to-byte v15, v8

    .line 280
    aput-byte v15, v6, v1

    add-int/lit8 v1, v9, 0x1

    shr-int/lit8 v15, v8, 0x8

    int-to-byte v15, v15

    .line 281
    aput-byte v15, v6, v1

    shr-int/lit8 v1, v8, 0x10

    int-to-byte v1, v1

    .line 282
    aput-byte v1, v6, v9

    add-int/lit8 v9, v9, 0x3

    move v1, v14

    goto :goto_1e

    :cond_5f
    if-lt v1, v4, :cond_63

    goto/16 :goto_eb

    :cond_63
    add-int/lit8 v14, v1, 0x1

    .line 294
    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    aget v1, v7, v1

    const/4 v15, -0x1

    if-eqz v5, :cond_dd

    if-eq v5, v13, :cond_d2

    const/4 v13, -0x2

    if-eq v5, v12, :cond_be

    const/4 v12, 0x5

    if-eq v5, v10, :cond_8c

    if-eq v5, v11, :cond_81

    if-eq v5, v12, :cond_7c

    goto/16 :goto_e8

    :cond_7c
    if-eq v1, v15, :cond_e8

    .line 365
    iput v3, v0, Lcn/leancloud/codec/Base64$Decoder;->state:I

    return v2

    :cond_81
    if-ne v1, v13, :cond_87

    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_e8

    :cond_87
    if-eq v1, v15, :cond_e8

    .line 358
    iput v3, v0, Lcn/leancloud/codec/Base64$Decoder;->state:I

    return v2

    :cond_8c
    if-ltz v1, :cond_a7

    shl-int/lit8 v5, v8, 0x6

    or-int/2addr v1, v5

    add-int/lit8 v5, v9, 0x2

    int-to-byte v8, v1

    .line 336
    aput-byte v8, v6, v5

    add-int/lit8 v5, v9, 0x1

    shr-int/lit8 v8, v1, 0x8

    int-to-byte v8, v8

    .line 337
    aput-byte v8, v6, v5

    shr-int/lit8 v5, v1, 0x10

    int-to-byte v5, v5

    .line 338
    aput-byte v5, v6, v9

    add-int/lit8 v9, v9, 0x3

    move v8, v1

    move v5, v2

    goto :goto_e8

    :cond_a7
    if-ne v1, v13, :cond_b9

    add-int/lit8 v1, v9, 0x1

    shr-int/lit8 v5, v8, 0x2

    int-to-byte v5, v5

    .line 344
    aput-byte v5, v6, v1

    shr-int/lit8 v1, v8, 0xa

    int-to-byte v1, v1

    .line 345
    aput-byte v1, v6, v9

    add-int/lit8 v9, v9, 0x2

    move v5, v12

    goto :goto_e8

    :cond_b9
    if-eq v1, v15, :cond_e8

    .line 349
    iput v3, v0, Lcn/leancloud/codec/Base64$Decoder;->state:I

    return v2

    :cond_be
    if-ltz v1, :cond_c1

    goto :goto_d4

    :cond_c1
    if-ne v1, v13, :cond_cd

    add-int/lit8 v1, v9, 0x1

    shr-int/lit8 v5, v8, 0x4

    int-to-byte v5, v5

    .line 324
    aput-byte v5, v6, v9

    move v9, v1

    move v5, v11

    goto :goto_e8

    :cond_cd
    if-eq v1, v15, :cond_e8

    .line 327
    iput v3, v0, Lcn/leancloud/codec/Base64$Decoder;->state:I

    return v2

    :cond_d2
    if-ltz v1, :cond_d8

    :goto_d4
    shl-int/lit8 v8, v8, 0x6

    or-int/2addr v1, v8

    goto :goto_df

    :cond_d8
    if-eq v1, v15, :cond_e8

    .line 312
    iput v3, v0, Lcn/leancloud/codec/Base64$Decoder;->state:I

    return v2

    :cond_dd
    if-ltz v1, :cond_e3

    :goto_df
    add-int/lit8 v5, v5, 0x1

    move v8, v1

    goto :goto_e8

    :cond_e3
    if-eq v1, v15, :cond_e8

    .line 302
    iput v3, v0, Lcn/leancloud/codec/Base64$Decoder;->state:I

    return v2

    :cond_e8
    :goto_e8
    move v1, v14

    goto/16 :goto_16

    :cond_eb
    :goto_eb
    if-nez p4, :cond_f4

    .line 375
    iput v5, v0, Lcn/leancloud/codec/Base64$Decoder;->state:I

    .line 376
    iput v8, v0, Lcn/leancloud/codec/Base64$Decoder;->value:I

    .line 377
    iput v9, v0, Lcn/leancloud/codec/Base64$Decoder;->op:I

    return v13

    :cond_f4
    if-eq v5, v13, :cond_11c

    if-eq v5, v12, :cond_10f

    if-eq v5, v10, :cond_100

    if-eq v5, v11, :cond_fd

    goto :goto_117

    .line 406
    :cond_fd
    iput v3, v0, Lcn/leancloud/codec/Base64$Decoder;->state:I

    return v2

    :cond_100
    add-int/lit8 v1, v9, 0x1

    shr-int/lit8 v2, v8, 0xa

    int-to-byte v2, v2

    .line 401
    aput-byte v2, v6, v9

    add-int/lit8 v9, v1, 0x1

    shr-int/lit8 v2, v8, 0x2

    int-to-byte v2, v2

    .line 402
    aput-byte v2, v6, v1

    goto :goto_117

    :cond_10f
    add-int/lit8 v1, v9, 0x1

    shr-int/lit8 v2, v8, 0x4

    int-to-byte v2, v2

    .line 396
    aput-byte v2, v6, v9

    move v9, v1

    .line 414
    :goto_117
    iput v5, v0, Lcn/leancloud/codec/Base64$Decoder;->state:I

    .line 415
    iput v9, v0, Lcn/leancloud/codec/Base64$Decoder;->op:I

    return v13

    .line 391
    :cond_11c
    iput v3, v0, Lcn/leancloud/codec/Base64$Decoder;->state:I

    return v2
.end method

###### Class cn.leancloud.codec.Base64.Encoder (cn.leancloud.codec.Base64$Encoder)
.class Lcn/leancloud/codec/Base64$Encoder;
.super Lcn/leancloud/codec/Base64$Coder;
.source "Base64.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/leancloud/codec/Base64;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Encoder"
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final ENCODE:[B

.field private static final ENCODE_WEBSAFE:[B

.field public static final LINE_GROUPS:I = 0x13


# instance fields
.field private final alphabet:[B

.field private count:I

.field public final do_cr:Z

.field public final do_newline:Z

.field public final do_padding:Z

.field private final tail:[B

.field tailLen:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 521
    const-class v0, Lcn/leancloud/codec/Base64;

    const/16 v0, 0x40

    new-array v1, v0, [B

    .line 533
    fill-array-data v1, :array_14

    sput-object v1, Lcn/leancloud/codec/Base64$Encoder;->ENCODE:[B

    new-array v0, v0, [B

    .line 544
    fill-array-data v0, :array_38

    sput-object v0, Lcn/leancloud/codec/Base64$Encoder;->ENCODE_WEBSAFE:[B

    return-void

    nop

    :array_14
    .array-data 1
        0x41t
        0x42t
        0x43t
        0x44t
        0x45t
        0x46t
        0x47t
        0x48t
        0x49t
        0x4at
        0x4bt
        0x4ct
        0x4dt
        0x4et
        0x4ft
        0x50t
        0x51t
        0x52t
        0x53t
        0x54t
        0x55t
        0x56t
        0x57t
        0x58t
        0x59t
        0x5at
        0x61t
        0x62t
        0x63t
        0x64t
        0x65t
        0x66t
        0x67t
        0x68t
        0x69t
        0x6at
        0x6bt
        0x6ct
        0x6dt
        0x6et
        0x6ft
        0x70t
        0x71t
        0x72t
        0x73t
        0x74t
        0x75t
        0x76t
        0x77t
        0x78t
        0x79t
        0x7at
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
        0x2bt
        0x2ft
    .end array-data

    :array_38
    .array-data 1
        0x41t
        0x42t
        0x43t
        0x44t
        0x45t
        0x46t
        0x47t
        0x48t
        0x49t
        0x4at
        0x4bt
        0x4ct
        0x4dt
        0x4et
        0x4ft
        0x50t
        0x51t
        0x52t
        0x53t
        0x54t
        0x55t
        0x56t
        0x57t
        0x58t
        0x59t
        0x5at
        0x61t
        0x62t
        0x63t
        0x64t
        0x65t
        0x66t
        0x67t
        0x68t
        0x69t
        0x6at
        0x6bt
        0x6ct
        0x6dt
        0x6et
        0x6ft
        0x70t
        0x71t
        0x72t
        0x73t
        0x74t
        0x75t
        0x76t
        0x77t
        0x78t
        0x79t
        0x7at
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
        0x2dt
        0x5ft
    .end array-data
.end method

.method public constructor <init>(I[B)V
    .registers 6

    .line 560
    invoke-direct {p0}, Lcn/leancloud/codec/Base64$Coder;-><init>()V

    .line 561
    iput-object p2, p0, Lcn/leancloud/codec/Base64$Encoder;->output:[B

    and-int/lit8 p2, p1, 0x1

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p2, :cond_d

    move p2, v1

    goto :goto_e

    :cond_d
    move p2, v0

    .line 563
    :goto_e
    iput-boolean p2, p0, Lcn/leancloud/codec/Base64$Encoder;->do_padding:Z

    and-int/lit8 p2, p1, 0x2

    if-nez p2, :cond_16

    move p2, v1

    goto :goto_17

    :cond_16
    move p2, v0

    .line 564
    :goto_17
    iput-boolean p2, p0, Lcn/leancloud/codec/Base64$Encoder;->do_newline:Z

    and-int/lit8 v2, p1, 0x4

    if-eqz v2, :cond_1e

    goto :goto_1f

    :cond_1e
    move v1, v0

    .line 565
    :goto_1f
    iput-boolean v1, p0, Lcn/leancloud/codec/Base64$Encoder;->do_cr:Z

    and-int/lit8 p1, p1, 0x8

    if-nez p1, :cond_28

    .line 566
    sget-object p1, Lcn/leancloud/codec/Base64$Encoder;->ENCODE:[B

    goto :goto_2a

    :cond_28
    sget-object p1, Lcn/leancloud/codec/Base64$Encoder;->ENCODE_WEBSAFE:[B

    :goto_2a
    iput-object p1, p0, Lcn/leancloud/codec/Base64$Encoder;->alphabet:[B

    const/4 p1, 0x2

    new-array p1, p1, [B

    .line 568
    iput-object p1, p0, Lcn/leancloud/codec/Base64$Encoder;->tail:[B

    .line 569
    iput v0, p0, Lcn/leancloud/codec/Base64$Encoder;->tailLen:I

    if-eqz p2, :cond_38

    const/16 p1, 0x13

    goto :goto_39

    :cond_38
    const/4 p1, -0x1

    .line 571
    :goto_39
    iput p1, p0, Lcn/leancloud/codec/Base64$Encoder;->count:I

    return-void
.end method


# virtual methods
.method public maxOutputSize(I)I
    .registers 2

    mul-int/lit8 p1, p1, 0x8

    .line 579
    div-int/lit8 p1, p1, 0x5

    add-int/lit8 p1, p1, 0xa

    return p1
.end method

.method public process([BIIZ)Z
    .registers 22

    move-object/from16 v0, p0

    .line 584
    iget-object v1, v0, Lcn/leancloud/codec/Base64$Encoder;->alphabet:[B

    .line 585
    iget-object v2, v0, Lcn/leancloud/codec/Base64$Encoder;->output:[B

    .line 587
    iget v3, v0, Lcn/leancloud/codec/Base64$Encoder;->count:I

    add-int v4, p3, p2

    .line 597
    iget v5, v0, Lcn/leancloud/codec/Base64$Encoder;->tailLen:I

    const/4 v6, 0x2

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v9, -0x1

    if-eq v5, v7, :cond_31

    if-eq v5, v6, :cond_15

    goto :goto_50

    :cond_15
    add-int/lit8 v5, p2, 0x1

    if-gt v5, v4, :cond_50

    .line 616
    iget-object v10, v0, Lcn/leancloud/codec/Base64$Encoder;->tail:[B

    aget-byte v11, v10, v8

    and-int/lit16 v11, v11, 0xff

    shl-int/lit8 v11, v11, 0x10

    aget-byte v10, v10, v7

    and-int/lit16 v10, v10, 0xff

    shl-int/lit8 v10, v10, 0x8

    or-int/2addr v10, v11

    aget-byte v11, p1, p2

    and-int/lit16 v11, v11, 0xff

    or-int/2addr v10, v11

    .line 619
    iput v8, v0, Lcn/leancloud/codec/Base64$Encoder;->tailLen:I

    move v11, v5

    goto :goto_53

    :cond_31
    add-int/lit8 v5, p2, 0x2

    if-gt v5, v4, :cond_50

    .line 606
    iget-object v5, v0, Lcn/leancloud/codec/Base64$Encoder;->tail:[B

    aget-byte v5, v5, v8

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x10

    add-int/lit8 v10, p2, 0x1

    aget-byte v11, p1, p2

    and-int/lit16 v11, v11, 0xff

    shl-int/lit8 v11, v11, 0x8

    or-int/2addr v5, v11

    add-int/lit8 v11, v10, 0x1

    aget-byte v10, p1, v10

    and-int/lit16 v10, v10, 0xff

    or-int/2addr v10, v5

    .line 609
    iput v8, v0, Lcn/leancloud/codec/Base64$Encoder;->tailLen:I

    goto :goto_53

    :cond_50
    :goto_50
    move/from16 v11, p2

    move v10, v9

    :goto_53
    const/4 v12, 0x4

    const/16 v13, 0xd

    const/16 v14, 0xa

    if-eq v10, v9, :cond_8f

    shr-int/lit8 v9, v10, 0x12

    and-int/lit8 v9, v9, 0x3f

    .line 625
    aget-byte v9, v1, v9

    aput-byte v9, v2, v8

    shr-int/lit8 v9, v10, 0xc

    and-int/lit8 v9, v9, 0x3f

    .line 626
    aget-byte v9, v1, v9

    aput-byte v9, v2, v7

    shr-int/lit8 v9, v10, 0x6

    and-int/lit8 v9, v9, 0x3f

    .line 627
    aget-byte v9, v1, v9

    aput-byte v9, v2, v6

    and-int/lit8 v9, v10, 0x3f

    .line 628
    aget-byte v9, v1, v9

    const/4 v10, 0x3

    aput-byte v9, v2, v10

    add-int/lit8 v3, v3, -0x1

    if-nez v3, :cond_8d

    .line 630
    iget-boolean v3, v0, Lcn/leancloud/codec/Base64$Encoder;->do_cr:Z

    if-eqz v3, :cond_85

    aput-byte v13, v2, v12

    const/4 v3, 0x5

    goto :goto_86

    :cond_85
    move v3, v12

    :goto_86
    add-int/lit8 v9, v3, 0x1

    .line 631
    aput-byte v14, v2, v3

    :goto_8a
    const/16 v3, 0x13

    goto :goto_90

    :cond_8d
    move v9, v12

    goto :goto_90

    :cond_8f
    move v9, v8

    :goto_90
    add-int/lit8 v10, v11, 0x3

    if-gt v10, v4, :cond_e6

    .line 642
    aget-byte v15, p1, v11

    and-int/lit16 v15, v15, 0xff

    shl-int/lit8 v15, v15, 0x10

    add-int/lit8 v16, v11, 0x1

    aget-byte v5, p1, v16

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x8

    or-int/2addr v5, v15

    add-int/lit8 v11, v11, 0x2

    aget-byte v11, p1, v11

    and-int/lit16 v11, v11, 0xff

    or-int/2addr v5, v11

    shr-int/lit8 v11, v5, 0x12

    and-int/lit8 v11, v11, 0x3f

    .line 645
    aget-byte v11, v1, v11

    aput-byte v11, v2, v9

    add-int/lit8 v11, v9, 0x1

    shr-int/lit8 v15, v5, 0xc

    and-int/lit8 v15, v15, 0x3f

    .line 646
    aget-byte v15, v1, v15

    aput-byte v15, v2, v11

    add-int/lit8 v11, v9, 0x2

    shr-int/lit8 v15, v5, 0x6

    and-int/lit8 v15, v15, 0x3f

    .line 647
    aget-byte v15, v1, v15

    aput-byte v15, v2, v11

    add-int/lit8 v11, v9, 0x3

    and-int/lit8 v5, v5, 0x3f

    .line 648
    aget-byte v5, v1, v5

    aput-byte v5, v2, v11

    add-int/lit8 v9, v9, 0x4

    add-int/lit8 v3, v3, -0x1

    if-nez v3, :cond_e4

    .line 652
    iget-boolean v3, v0, Lcn/leancloud/codec/Base64$Encoder;->do_cr:Z

    if-eqz v3, :cond_dd

    add-int/lit8 v3, v9, 0x1

    aput-byte v13, v2, v9

    move v9, v3

    :cond_dd
    add-int/lit8 v3, v9, 0x1

    .line 653
    aput-byte v14, v2, v9

    move v9, v3

    move v11, v10

    goto :goto_8a

    :cond_e4
    move v11, v10

    goto :goto_90

    :cond_e6
    if-eqz p4, :cond_1b2

    .line 664
    iget v5, v0, Lcn/leancloud/codec/Base64$Encoder;->tailLen:I

    sub-int v10, v11, v5

    add-int/lit8 v15, v4, -0x1

    const/16 v16, 0x3d

    if-ne v10, v15, :cond_135

    if-lez v5, :cond_fa

    .line 666
    iget-object v4, v0, Lcn/leancloud/codec/Base64$Encoder;->tail:[B

    aget-byte v4, v4, v8

    move v8, v7

    goto :goto_fc

    :cond_fa
    aget-byte v4, p1, v11

    :goto_fc
    and-int/lit16 v4, v4, 0xff

    shl-int/2addr v4, v12

    sub-int/2addr v5, v8

    .line 667
    iput v5, v0, Lcn/leancloud/codec/Base64$Encoder;->tailLen:I

    add-int/lit8 v5, v9, 0x1

    shr-int/lit8 v6, v4, 0x6

    and-int/lit8 v6, v6, 0x3f

    .line 668
    aget-byte v6, v1, v6

    aput-byte v6, v2, v9

    add-int/lit8 v6, v5, 0x1

    and-int/lit8 v4, v4, 0x3f

    .line 669
    aget-byte v1, v1, v4

    aput-byte v1, v2, v5

    .line 670
    iget-boolean v1, v0, Lcn/leancloud/codec/Base64$Encoder;->do_padding:Z

    if-eqz v1, :cond_120

    add-int/lit8 v1, v6, 0x1

    .line 671
    aput-byte v16, v2, v6

    add-int/lit8 v6, v1, 0x1

    .line 672
    aput-byte v16, v2, v1

    .line 674
    :cond_120
    iget-boolean v1, v0, Lcn/leancloud/codec/Base64$Encoder;->do_newline:Z

    if-eqz v1, :cond_132

    .line 675
    iget-boolean v1, v0, Lcn/leancloud/codec/Base64$Encoder;->do_cr:Z

    if-eqz v1, :cond_12d

    add-int/lit8 v1, v6, 0x1

    aput-byte v13, v2, v6

    move v6, v1

    :cond_12d
    add-int/lit8 v1, v6, 0x1

    .line 676
    aput-byte v14, v2, v6

    move v6, v1

    :cond_132
    move v9, v6

    goto/16 :goto_1d9

    :cond_135
    sub-int v10, v11, v5

    sub-int/2addr v4, v6

    if-ne v10, v4, :cond_199

    if-le v5, v7, :cond_142

    .line 680
    iget-object v4, v0, Lcn/leancloud/codec/Base64$Encoder;->tail:[B

    aget-byte v4, v4, v8

    move v8, v7

    goto :goto_148

    :cond_142
    add-int/lit8 v4, v11, 0x1

    aget-byte v10, p1, v11

    move v11, v4

    move v4, v10

    :goto_148
    and-int/lit16 v4, v4, 0xff

    shl-int/2addr v4, v14

    if-lez v5, :cond_154

    iget-object v10, v0, Lcn/leancloud/codec/Base64$Encoder;->tail:[B

    add-int/lit8 v11, v8, 0x1

    aget-byte v8, v10, v8

    goto :goto_158

    :cond_154
    aget-byte v10, p1, v11

    move v11, v8

    move v8, v10

    :goto_158
    and-int/lit16 v8, v8, 0xff

    shl-int/lit8 v6, v8, 0x2

    or-int/2addr v4, v6

    sub-int/2addr v5, v11

    .line 682
    iput v5, v0, Lcn/leancloud/codec/Base64$Encoder;->tailLen:I

    add-int/lit8 v5, v9, 0x1

    shr-int/lit8 v6, v4, 0xc

    and-int/lit8 v6, v6, 0x3f

    .line 683
    aget-byte v6, v1, v6

    aput-byte v6, v2, v9

    add-int/lit8 v6, v5, 0x1

    shr-int/lit8 v8, v4, 0x6

    and-int/lit8 v8, v8, 0x3f

    .line 684
    aget-byte v8, v1, v8

    aput-byte v8, v2, v5

    add-int/lit8 v5, v6, 0x1

    and-int/lit8 v4, v4, 0x3f

    .line 685
    aget-byte v1, v1, v4

    aput-byte v1, v2, v6

    .line 686
    iget-boolean v1, v0, Lcn/leancloud/codec/Base64$Encoder;->do_padding:Z

    if-eqz v1, :cond_185

    add-int/lit8 v1, v5, 0x1

    .line 687
    aput-byte v16, v2, v5

    move v5, v1

    .line 689
    :cond_185
    iget-boolean v1, v0, Lcn/leancloud/codec/Base64$Encoder;->do_newline:Z

    if-eqz v1, :cond_197

    .line 690
    iget-boolean v1, v0, Lcn/leancloud/codec/Base64$Encoder;->do_cr:Z

    if-eqz v1, :cond_192

    add-int/lit8 v1, v5, 0x1

    aput-byte v13, v2, v5

    move v5, v1

    :cond_192
    add-int/lit8 v1, v5, 0x1

    .line 691
    aput-byte v14, v2, v5

    move v5, v1

    :cond_197
    move v9, v5

    goto :goto_1d9

    .line 693
    :cond_199
    iget-boolean v1, v0, Lcn/leancloud/codec/Base64$Encoder;->do_newline:Z

    if-eqz v1, :cond_1d9

    if-lez v9, :cond_1d9

    const/16 v1, 0x13

    if-eq v3, v1, :cond_1d9

    .line 694
    iget-boolean v1, v0, Lcn/leancloud/codec/Base64$Encoder;->do_cr:Z

    if-eqz v1, :cond_1ac

    add-int/lit8 v1, v9, 0x1

    aput-byte v13, v2, v9

    move v9, v1

    :cond_1ac
    add-int/lit8 v1, v9, 0x1

    .line 695
    aput-byte v14, v2, v9

    move v9, v1

    goto :goto_1d9

    :cond_1b2
    add-int/lit8 v1, v4, -0x1

    if-ne v11, v1, :cond_1c3

    .line 705
    iget-object v1, v0, Lcn/leancloud/codec/Base64$Encoder;->tail:[B

    iget v2, v0, Lcn/leancloud/codec/Base64$Encoder;->tailLen:I

    add-int/lit8 v4, v2, 0x1

    iput v4, v0, Lcn/leancloud/codec/Base64$Encoder;->tailLen:I

    aget-byte v4, p1, v11

    aput-byte v4, v1, v2

    goto :goto_1d9

    :cond_1c3
    sub-int/2addr v4, v6

    if-ne v11, v4, :cond_1d9

    .line 707
    iget-object v1, v0, Lcn/leancloud/codec/Base64$Encoder;->tail:[B

    iget v2, v0, Lcn/leancloud/codec/Base64$Encoder;->tailLen:I

    add-int/lit8 v4, v2, 0x1

    aget-byte v5, p1, v11

    aput-byte v5, v1, v2

    add-int/lit8 v2, v4, 0x1

    .line 708
    iput v2, v0, Lcn/leancloud/codec/Base64$Encoder;->tailLen:I

    add-int/2addr v11, v7

    aget-byte v2, p1, v11

    aput-byte v2, v1, v4

    .line 712
    :cond_1d9
    :goto_1d9
    iput v9, v0, Lcn/leancloud/codec/Base64$Encoder;->op:I

    .line 713
    iput v3, v0, Lcn/leancloud/codec/Base64$Encoder;->count:I

    return v7
.end method
