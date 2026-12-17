###### Class org.bouncycastle.crypto.engines.SM4Engine (org.bouncycastle.crypto.engines.SM4Engine)
.class public Lorg/bouncycastle/crypto/engines/SM4Engine;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/bouncycastle/crypto/BlockCipher;


# static fields
.field private static final BLOCK_SIZE:I = 0x10

.field private static final CK:[I

.field private static final FK:[I

.field private static final Sbox:[B


# instance fields
.field private final X:[I

.field private rk:[I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x100

    new-array v0, v0, [B

    fill-array-data v0, :array_1c

    sput-object v0, Lorg/bouncycastle/crypto/engines/SM4Engine;->Sbox:[B

    const/16 v0, 0x20

    new-array v0, v0, [I

    fill-array-data v0, :array_a0

    sput-object v0, Lorg/bouncycastle/crypto/engines/SM4Engine;->CK:[I

    const/4 v0, 0x4

    new-array v0, v0, [I

    fill-array-data v0, :array_e4

    sput-object v0, Lorg/bouncycastle/crypto/engines/SM4Engine;->FK:[I

    return-void

    nop

    :array_1c
    .array-data 1
        -0x2at
        -0x70t
        -0x17t
        -0x2t
        -0x34t
        -0x1ft
        0x3dt
        -0x49t
        0x16t
        -0x4at
        0x14t
        -0x3et
        0x28t
        -0x5t
        0x2ct
        0x5t
        0x2bt
        0x67t
        -0x66t
        0x76t
        0x2at
        -0x42t
        0x4t
        -0x3dt
        -0x56t
        0x44t
        0x13t
        0x26t
        0x49t
        -0x7at
        0x6t
        -0x67t
        -0x64t
        0x42t
        0x50t
        -0xct
        -0x6ft
        -0x11t
        -0x68t
        0x7at
        0x33t
        0x54t
        0xbt
        0x43t
        -0x13t
        -0x31t
        -0x54t
        0x62t
        -0x1ct
        -0x4dt
        0x1ct
        -0x57t
        -0x37t
        0x8t
        -0x18t
        -0x6bt
        -0x80t
        -0x21t
        -0x6ct
        -0x6t
        0x75t
        -0x71t
        0x3ft
        -0x5at
        0x47t
        0x7t
        -0x59t
        -0x4t
        -0xdt
        0x73t
        0x17t
        -0x46t
        -0x7dt
        0x59t
        0x3ct
        0x19t
        -0x1at
        -0x7bt
        0x4ft
        -0x58t
        0x68t
        0x6bt
        -0x7ft
        -0x4et
        0x71t
        0x64t
        -0x26t
        -0x75t
        -0x8t
        -0x15t
        0xft
        0x4bt
        0x70t
        0x56t
        -0x63t
        0x35t
        0x1et
        0x24t
        0xet
        0x5et
        0x63t
        0x58t
        -0x2ft
        -0x5et
        0x25t
        0x22t
        0x7ct
        0x3bt
        0x1t
        0x21t
        0x78t
        -0x79t
        -0x2ct
        0x0t
        0x46t
        0x57t
        -0x61t
        -0x2dt
        0x27t
        0x52t
        0x4ct
        0x36t
        0x2t
        -0x19t
        -0x60t
        -0x3ct
        -0x38t
        -0x62t
        -0x16t
        -0x41t
        -0x76t
        -0x2et
        0x40t
        -0x39t
        0x38t
        -0x4bt
        -0x5dt
        -0x9t
        -0xet
        -0x32t
        -0x7t
        0x61t
        0x15t
        -0x5ft
        -0x20t
        -0x52t
        0x5dt
        -0x5ct
        -0x65t
        0x34t
        0x1at
        0x55t
        -0x53t
        -0x6dt
        0x32t
        0x30t
        -0xbt
        -0x74t
        -0x4ft
        -0x1dt
        0x1dt
        -0xat
        -0x1et
        0x2et
        -0x7et
        0x66t
        -0x36t
        0x60t
        -0x40t
        0x29t
        0x23t
        -0x55t
        0xdt
        0x53t
        0x4et
        0x6ft
        -0x2bt
        -0x25t
        0x37t
        0x45t
        -0x22t
        -0x3t
        -0x72t
        0x2ft
        0x3t
        -0x1t
        0x6at
        0x72t
        0x6dt
        0x6ct
        0x5bt
        0x51t
        -0x73t
        0x1bt
        -0x51t
        -0x6et
        -0x45t
        -0x23t
        -0x44t
        0x7ft
        0x11t
        -0x27t
        0x5ct
        0x41t
        0x1ft
        0x10t
        0x5at
        -0x28t
        0xat
        -0x3ft
        0x31t
        -0x78t
        -0x5bt
        -0x33t
        0x7bt
        -0x43t
        0x2dt
        0x74t
        -0x30t
        0x12t
        -0x48t
        -0x1bt
        -0x4ct
        -0x50t
        -0x77t
        0x69t
        -0x69t
        0x4at
        0xct
        -0x6at
        0x77t
        0x7et
        0x65t
        -0x47t
        -0xft
        0x9t
        -0x3bt
        0x6et
        -0x3at
        -0x7ct
        0x18t
        -0x10t
        0x7dt
        -0x14t
        0x3at
        -0x24t
        0x4dt
        0x20t
        0x79t
        -0x12t
        0x5ft
        0x3et
        -0x29t
        -0x35t
        0x39t
        0x48t
    .end array-data

    :array_a0
    .array-data 4
        0x70e15
        0x1c232a31
        0x383f464d
        0x545b6269
        0x70777e85    # 3.06383E29f
        -0x736c655f    # -2.2742E-31f
        -0x57504943
        -0x3b342d27
        -0x1f18110b
        -0x3fcf5ef
        0x181f262d
        0x343b4249
        0x50575e65
        0x6c737a81
        -0x77706963
        -0x5b544d47
        -0x3f38312b
        -0x231c150f
        -0x700f9f3
        0x141b2229
        0x30373e45
        0x4c535a61    # 5.5404932E7f
        0x686f767d
        -0x7b746d67
        -0x5f58514b
        -0x433c352f
        -0x27201913
        -0xb04fdf7
        0x10171e25
        0x2c333a41
        0x484f565d
        0x646b7279
    .end array-data

    :array_e4
    .array-data 4
        -0x5c4e453a
        0x56aa3350
        0x677d9197
        -0x4d8fdd24
    .end array-data
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    new-array v0, v0, [I

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/SM4Engine;->X:[I

    return-void
.end method

.method private F0([II)I
    .registers 6

    const/4 v0, 0x0

    aget v0, p1, v0

    const/4 v1, 0x1

    aget v1, p1, v1

    const/4 v2, 0x2

    aget v2, p1, v2

    xor-int/2addr v1, v2

    const/4 v2, 0x3

    aget p1, p1, v2

    xor-int/2addr p1, v1

    xor-int/2addr p1, p2

    invoke-direct {p0, p1}, Lorg/bouncycastle/crypto/engines/SM4Engine;->T(I)I

    move-result p1

    xor-int/2addr p1, v0

    return p1
.end method

.method private F1([II)I
    .registers 6

    const/4 v0, 0x1

    aget v0, p1, v0

    const/4 v1, 0x2

    aget v1, p1, v1

    const/4 v2, 0x3

    aget v2, p1, v2

    xor-int/2addr v1, v2

    const/4 v2, 0x0

    aget p1, p1, v2

    xor-int/2addr p1, v1

    xor-int/2addr p1, p2

    invoke-direct {p0, p1}, Lorg/bouncycastle/crypto/engines/SM4Engine;->T(I)I

    move-result p1

    xor-int/2addr p1, v0

    return p1
.end method

.method private F2([II)I
    .registers 6

    const/4 v0, 0x2

    aget v0, p1, v0

    const/4 v1, 0x3

    aget v1, p1, v1

    const/4 v2, 0x0

    aget v2, p1, v2

    xor-int/2addr v1, v2

    const/4 v2, 0x1

    aget p1, p1, v2

    xor-int/2addr p1, v1

    xor-int/2addr p1, p2

    invoke-direct {p0, p1}, Lorg/bouncycastle/crypto/engines/SM4Engine;->T(I)I

    move-result p1

    xor-int/2addr p1, v0

    return p1
.end method

.method private F3([II)I
    .registers 6

    const/4 v0, 0x3

    aget v0, p1, v0

    const/4 v1, 0x0

    aget v1, p1, v1

    const/4 v2, 0x1

    aget v2, p1, v2

    xor-int/2addr v1, v2

    const/4 v2, 0x2

    aget p1, p1, v2

    xor-int/2addr p1, v1

    xor-int/2addr p1, p2

    invoke-direct {p0, p1}, Lorg/bouncycastle/crypto/engines/SM4Engine;->T(I)I

    move-result p1

    xor-int/2addr p1, v0

    return p1
.end method

.method private L(I)I
    .registers 4

    const/4 v0, 0x2

    invoke-direct {p0, p1, v0}, Lorg/bouncycastle/crypto/engines/SM4Engine;->rotateLeft(II)I

    move-result v0

    xor-int/2addr v0, p1

    const/16 v1, 0xa

    invoke-direct {p0, p1, v1}, Lorg/bouncycastle/crypto/engines/SM4Engine;->rotateLeft(II)I

    move-result v1

    xor-int/2addr v0, v1

    const/16 v1, 0x12

    invoke-direct {p0, p1, v1}, Lorg/bouncycastle/crypto/engines/SM4Engine;->rotateLeft(II)I

    move-result v1

    xor-int/2addr v0, v1

    const/16 v1, 0x18

    invoke-direct {p0, p1, v1}, Lorg/bouncycastle/crypto/engines/SM4Engine;->rotateLeft(II)I

    move-result p1

    xor-int/2addr p1, v0

    return p1
.end method

.method private L_ap(I)I
    .registers 4

    const/16 v0, 0xd

    invoke-direct {p0, p1, v0}, Lorg/bouncycastle/crypto/engines/SM4Engine;->rotateLeft(II)I

    move-result v0

    xor-int/2addr v0, p1

    const/16 v1, 0x17

    invoke-direct {p0, p1, v1}, Lorg/bouncycastle/crypto/engines/SM4Engine;->rotateLeft(II)I

    move-result p1

    xor-int/2addr p1, v0

    return p1
.end method

.method private T(I)I
    .registers 2

    invoke-direct {p0, p1}, Lorg/bouncycastle/crypto/engines/SM4Engine;->tau(I)I

    move-result p1

    invoke-direct {p0, p1}, Lorg/bouncycastle/crypto/engines/SM4Engine;->L(I)I

    move-result p1

    return p1
.end method

.method private T_ap(I)I
    .registers 2

    invoke-direct {p0, p1}, Lorg/bouncycastle/crypto/engines/SM4Engine;->tau(I)I

    move-result p1

    invoke-direct {p0, p1}, Lorg/bouncycastle/crypto/engines/SM4Engine;->L_ap(I)I

    move-result p1

    return p1
.end method

.method private expandKey(Z[B)[I
    .registers 16

    const/16 v0, 0x20

    new-array v1, v0, [I

    const/4 v2, 0x4

    new-array v3, v2, [I

    const/4 v4, 0x0

    invoke-static {p2, v4}, Lorg/bouncycastle/util/Pack;->bigEndianToInt([BI)I

    move-result v5

    aput v5, v3, v4

    invoke-static {p2, v2}, Lorg/bouncycastle/util/Pack;->bigEndianToInt([BI)I

    move-result v5

    const/4 v6, 0x1

    aput v5, v3, v6

    const/16 v5, 0x8

    invoke-static {p2, v5}, Lorg/bouncycastle/util/Pack;->bigEndianToInt([BI)I

    move-result v5

    const/4 v7, 0x2

    aput v5, v3, v7

    const/16 v5, 0xc

    invoke-static {p2, v5}, Lorg/bouncycastle/util/Pack;->bigEndianToInt([BI)I

    move-result p2

    const/4 v5, 0x3

    aput p2, v3, v5

    new-array v8, v2, [I

    aget v9, v3, v4

    sget-object v10, Lorg/bouncycastle/crypto/engines/SM4Engine;->FK:[I

    aget v11, v10, v4

    xor-int/2addr v9, v11

    aput v9, v8, v4

    aget v11, v3, v6

    aget v12, v10, v6

    xor-int/2addr v11, v12

    aput v11, v8, v6

    aget v3, v3, v7

    aget v12, v10, v7

    xor-int/2addr v3, v12

    aput v3, v8, v7

    aget v10, v10, v5

    xor-int/2addr p2, v10

    aput p2, v8, v5

    if-eqz p1, :cond_af

    xor-int p1, v11, v3

    xor-int/2addr p1, p2

    sget-object p2, Lorg/bouncycastle/crypto/engines/SM4Engine;->CK:[I

    aget v3, p2, v4

    xor-int/2addr p1, v3

    invoke-direct {p0, p1}, Lorg/bouncycastle/crypto/engines/SM4Engine;->T_ap(I)I

    move-result p1

    xor-int/2addr p1, v9

    aput p1, v1, v4

    aget v3, v8, v6

    aget v9, v8, v7

    aget v10, v8, v5

    xor-int/2addr v9, v10

    xor-int/2addr p1, v9

    aget v9, p2, v6

    xor-int/2addr p1, v9

    invoke-direct {p0, p1}, Lorg/bouncycastle/crypto/engines/SM4Engine;->T_ap(I)I

    move-result p1

    xor-int/2addr p1, v3

    aput p1, v1, v6

    aget v3, v8, v7

    aget v9, v8, v5

    aget v10, v1, v4

    xor-int/2addr v9, v10

    xor-int/2addr p1, v9

    aget v9, p2, v7

    xor-int/2addr p1, v9

    invoke-direct {p0, p1}, Lorg/bouncycastle/crypto/engines/SM4Engine;->T_ap(I)I

    move-result p1

    xor-int/2addr p1, v3

    aput p1, v1, v7

    aget v3, v8, v5

    aget v4, v1, v4

    aget v6, v1, v6

    xor-int/2addr v4, v6

    xor-int/2addr p1, v4

    aget p2, p2, v5

    xor-int/2addr p1, p2

    invoke-direct {p0, p1}, Lorg/bouncycastle/crypto/engines/SM4Engine;->T_ap(I)I

    move-result p1

    xor-int/2addr p1, v3

    aput p1, v1, v5

    :goto_8c
    if-ge v2, v0, :cond_123

    add-int/lit8 p1, v2, -0x4

    aget p1, v1, p1

    add-int/lit8 p2, v2, -0x3

    aget p2, v1, p2

    add-int/lit8 v3, v2, -0x2

    aget v3, v1, v3

    xor-int/2addr p2, v3

    add-int/lit8 v3, v2, -0x1

    aget v3, v1, v3

    xor-int/2addr p2, v3

    sget-object v3, Lorg/bouncycastle/crypto/engines/SM4Engine;->CK:[I

    aget v3, v3, v2

    xor-int/2addr p2, v3

    invoke-direct {p0, p2}, Lorg/bouncycastle/crypto/engines/SM4Engine;->T_ap(I)I

    move-result p2

    xor-int/2addr p1, p2

    aput p1, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_8c

    :cond_af
    xor-int p1, v11, v3

    xor-int/2addr p1, p2

    sget-object p2, Lorg/bouncycastle/crypto/engines/SM4Engine;->CK:[I

    aget v0, p2, v4

    xor-int/2addr p1, v0

    invoke-direct {p0, p1}, Lorg/bouncycastle/crypto/engines/SM4Engine;->T_ap(I)I

    move-result p1

    xor-int/2addr p1, v9

    const/16 v0, 0x1f

    aput p1, v1, v0

    aget v2, v8, v6

    aget v3, v8, v7

    aget v4, v8, v5

    xor-int/2addr v3, v4

    xor-int/2addr p1, v3

    aget v3, p2, v6

    xor-int/2addr p1, v3

    invoke-direct {p0, p1}, Lorg/bouncycastle/crypto/engines/SM4Engine;->T_ap(I)I

    move-result p1

    xor-int/2addr p1, v2

    const/16 v2, 0x1e

    aput p1, v1, v2

    aget v3, v8, v7

    aget v4, v8, v5

    aget v6, v1, v0

    xor-int/2addr v4, v6

    xor-int/2addr p1, v4

    aget v4, p2, v7

    xor-int/2addr p1, v4

    invoke-direct {p0, p1}, Lorg/bouncycastle/crypto/engines/SM4Engine;->T_ap(I)I

    move-result p1

    xor-int/2addr p1, v3

    const/16 v3, 0x1d

    aput p1, v1, v3

    aget v3, v8, v5

    aget v0, v1, v0

    aget v2, v1, v2

    xor-int/2addr v0, v2

    xor-int/2addr p1, v0

    aget p2, p2, v5

    xor-int/2addr p1, p2

    invoke-direct {p0, p1}, Lorg/bouncycastle/crypto/engines/SM4Engine;->T_ap(I)I

    move-result p1

    xor-int/2addr p1, v3

    const/16 p2, 0x1c

    aput p1, v1, p2

    const/16 p1, 0x1b

    :goto_fe
    if-ltz p1, :cond_123

    add-int/lit8 p2, p1, 0x4

    aget p2, v1, p2

    add-int/lit8 v0, p1, 0x3

    aget v0, v1, v0

    add-int/lit8 v2, p1, 0x2

    aget v2, v1, v2

    xor-int/2addr v0, v2

    add-int/lit8 v2, p1, 0x1

    aget v2, v1, v2

    xor-int/2addr v0, v2

    sget-object v2, Lorg/bouncycastle/crypto/engines/SM4Engine;->CK:[I

    rsub-int/lit8 v3, p1, 0x1f

    aget v2, v2, v3

    xor-int/2addr v0, v2

    invoke-direct {p0, v0}, Lorg/bouncycastle/crypto/engines/SM4Engine;->T_ap(I)I

    move-result v0

    xor-int/2addr p2, v0

    aput p2, v1, p1

    add-int/lit8 p1, p1, -0x1

    goto :goto_fe

    :cond_123
    return-object v1
.end method

.method private rotateLeft(II)I
    .registers 4

    shl-int v0, p1, p2

    neg-int p2, p2

    ushr-int/2addr p1, p2

    or-int/2addr p1, v0

    return p1
.end method

.method private tau(I)I
    .registers 6

    sget-object v0, Lorg/bouncycastle/crypto/engines/SM4Engine;->Sbox:[B

    shr-int/lit8 v1, p1, 0x18

    and-int/lit16 v1, v1, 0xff

    aget-byte v1, v0, v1

    and-int/lit16 v1, v1, 0xff

    shr-int/lit8 v2, p1, 0x10

    and-int/lit16 v2, v2, 0xff

    aget-byte v2, v0, v2

    and-int/lit16 v2, v2, 0xff

    shr-int/lit8 v3, p1, 0x8

    and-int/lit16 v3, v3, 0xff

    aget-byte v3, v0, v3

    and-int/lit16 v3, v3, 0xff

    and-int/lit16 p1, p1, 0xff

    aget-byte p1, v0, p1

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 v0, v1, 0x18

    shl-int/lit8 v1, v2, 0x10

    or-int/2addr v0, v1

    shl-int/lit8 v1, v3, 0x8

    or-int/2addr v0, v1

    or-int/2addr p1, v0

    return p1
.end method


# virtual methods
.method public getAlgorithmName()Ljava/lang/String;
    .registers 2

    const-string v0, "SM4"

    return-object v0
.end method

.method public getBlockSize()I
    .registers 2

    const/16 v0, 0x10

    return v0
.end method

.method public init(ZLorg/bouncycastle/crypto/CipherParameters;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    instance-of v0, p2, Lorg/bouncycastle/crypto/params/KeyParameter;

    if-eqz v0, :cond_1e

    check-cast p2, Lorg/bouncycastle/crypto/params/KeyParameter;

    invoke-virtual {p2}, Lorg/bouncycastle/crypto/params/KeyParameter;->getKey()[B

    move-result-object p2

    array-length v0, p2

    const/16 v1, 0x10

    if-ne v0, v1, :cond_16

    invoke-direct {p0, p1, p2}, Lorg/bouncycastle/crypto/engines/SM4Engine;->expandKey(Z[B)[I

    move-result-object p1

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/SM4Engine;->rk:[I

    return-void

    :cond_16
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "SM4 requires a 128 bit key"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1e
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "invalid parameter passed to SM4 init - "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public processBlock([BI[BI)I
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/bouncycastle/crypto/DataLengthException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/SM4Engine;->rk:[I

    if-eqz v0, :cond_ab

    add-int/lit8 v0, p2, 0x10

    array-length v1, p1

    if-gt v0, v1, :cond_a3

    add-int/lit8 v0, p4, 0x10

    array-length v1, p3

    if-gt v0, v1, :cond_9b

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/SM4Engine;->X:[I

    invoke-static {p1, p2}, Lorg/bouncycastle/util/Pack;->bigEndianToInt([BI)I

    move-result v1

    const/4 v2, 0x0

    aput v1, v0, v2

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/SM4Engine;->X:[I

    add-int/lit8 v1, p2, 0x4

    invoke-static {p1, v1}, Lorg/bouncycastle/util/Pack;->bigEndianToInt([BI)I

    move-result v1

    const/4 v3, 0x1

    aput v1, v0, v3

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/SM4Engine;->X:[I

    add-int/lit8 v1, p2, 0x8

    invoke-static {p1, v1}, Lorg/bouncycastle/util/Pack;->bigEndianToInt([BI)I

    move-result v1

    const/4 v4, 0x2

    aput v1, v0, v4

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/SM4Engine;->X:[I

    add-int/lit8 p2, p2, 0xc

    invoke-static {p1, p2}, Lorg/bouncycastle/util/Pack;->bigEndianToInt([BI)I

    move-result p1

    const/4 p2, 0x3

    aput p1, v0, p2

    move p1, v2

    :goto_39
    const/16 v0, 0x20

    if-ge p1, v0, :cond_76

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/SM4Engine;->X:[I

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/SM4Engine;->rk:[I

    aget v1, v1, p1

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/crypto/engines/SM4Engine;->F0([II)I

    move-result v1

    aput v1, v0, v2

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/SM4Engine;->X:[I

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/SM4Engine;->rk:[I

    add-int/lit8 v5, p1, 0x1

    aget v1, v1, v5

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/crypto/engines/SM4Engine;->F1([II)I

    move-result v1

    aput v1, v0, v3

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/SM4Engine;->X:[I

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/SM4Engine;->rk:[I

    add-int/lit8 v5, p1, 0x2

    aget v1, v1, v5

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/crypto/engines/SM4Engine;->F2([II)I

    move-result v1

    aput v1, v0, v4

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/SM4Engine;->X:[I

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/SM4Engine;->rk:[I

    add-int/lit8 v5, p1, 0x3

    aget v1, v1, v5

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/crypto/engines/SM4Engine;->F3([II)I

    move-result v1

    aput v1, v0, p2

    add-int/lit8 p1, p1, 0x4

    goto :goto_39

    :cond_76
    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/SM4Engine;->X:[I

    aget p1, p1, p2

    invoke-static {p1, p3, p4}, Lorg/bouncycastle/util/Pack;->intToBigEndian(I[BI)V

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/SM4Engine;->X:[I

    aget p1, p1, v4

    add-int/lit8 p2, p4, 0x4

    invoke-static {p1, p3, p2}, Lorg/bouncycastle/util/Pack;->intToBigEndian(I[BI)V

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/SM4Engine;->X:[I

    aget p1, p1, v3

    add-int/lit8 p2, p4, 0x8

    invoke-static {p1, p3, p2}, Lorg/bouncycastle/util/Pack;->intToBigEndian(I[BI)V

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/SM4Engine;->X:[I

    aget p1, p1, v2

    add-int/lit8 p4, p4, 0xc

    invoke-static {p1, p3, p4}, Lorg/bouncycastle/util/Pack;->intToBigEndian(I[BI)V

    const/16 p1, 0x10

    return p1

    :cond_9b
    new-instance p1, Lorg/bouncycastle/crypto/OutputLengthException;

    const-string p2, "output buffer too short"

    invoke-direct {p1, p2}, Lorg/bouncycastle/crypto/OutputLengthException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_a3
    new-instance p1, Lorg/bouncycastle/crypto/DataLengthException;

    const-string p2, "input buffer too short"

    invoke-direct {p1, p2}, Lorg/bouncycastle/crypto/DataLengthException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_ab
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "SM4 not initialised"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public reset()V
    .registers 1

    return-void
.end method
