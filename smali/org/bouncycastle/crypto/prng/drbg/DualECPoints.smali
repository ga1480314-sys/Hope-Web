###### Class org.bouncycastle.crypto.prng.drbg.DualECPoints (org.bouncycastle.crypto.prng.drbg.DualECPoints)
.class public Lorg/bouncycastle/crypto/prng/drbg/DualECPoints;
.super Ljava/lang/Object;


# instance fields
.field private final cofactor:I

.field private final p:Lorg/bouncycastle/math/ec/ECPoint;

.field private final q:Lorg/bouncycastle/math/ec/ECPoint;

.field private final securityStrength:I


# direct methods
.method public constructor <init>(ILorg/bouncycastle/math/ec/ECPoint;Lorg/bouncycastle/math/ec/ECPoint;I)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p2}, Lorg/bouncycastle/math/ec/ECPoint;->getCurve()Lorg/bouncycastle/math/ec/ECCurve;

    move-result-object v0

    invoke-virtual {p3}, Lorg/bouncycastle/math/ec/ECPoint;->getCurve()Lorg/bouncycastle/math/ec/ECCurve;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/bouncycastle/math/ec/ECCurve;->equals(Lorg/bouncycastle/math/ec/ECCurve;)Z

    move-result v0

    if-eqz v0, :cond_1a

    iput p1, p0, Lorg/bouncycastle/crypto/prng/drbg/DualECPoints;->securityStrength:I

    iput-object p2, p0, Lorg/bouncycastle/crypto/prng/drbg/DualECPoints;->p:Lorg/bouncycastle/math/ec/ECPoint;

    iput-object p3, p0, Lorg/bouncycastle/crypto/prng/drbg/DualECPoints;->q:Lorg/bouncycastle/math/ec/ECPoint;

    iput p4, p0, Lorg/bouncycastle/crypto/prng/drbg/DualECPoints;->cofactor:I

    return-void

    :cond_1a
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "points need to be on the same curve"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static log2(I)I
    .registers 2

    const/4 v0, 0x0

    :goto_1
    shr-int/lit8 p0, p0, 0x1

    if-eqz p0, :cond_8

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_8
    return v0
.end method


# virtual methods
.method public getCofactor()I
    .registers 2

    iget v0, p0, Lorg/bouncycastle/crypto/prng/drbg/DualECPoints;->cofactor:I

    return v0
.end method

.method public getMaxOutlen()I
    .registers 3

    iget-object v0, p0, Lorg/bouncycastle/crypto/prng/drbg/DualECPoints;->p:Lorg/bouncycastle/math/ec/ECPoint;

    invoke-virtual {v0}, Lorg/bouncycastle/math/ec/ECPoint;->getCurve()Lorg/bouncycastle/math/ec/ECCurve;

    move-result-object v0

    invoke-virtual {v0}, Lorg/bouncycastle/math/ec/ECCurve;->getFieldSize()I

    move-result v0

    iget v1, p0, Lorg/bouncycastle/crypto/prng/drbg/DualECPoints;->cofactor:I

    invoke-static {v1}, Lorg/bouncycastle/crypto/prng/drbg/DualECPoints;->log2(I)I

    move-result v1

    add-int/lit8 v1, v1, 0xd

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x8

    mul-int/lit8 v0, v0, 0x8

    return v0
.end method

.method public getP()Lorg/bouncycastle/math/ec/ECPoint;
    .registers 2

    iget-object v0, p0, Lorg/bouncycastle/crypto/prng/drbg/DualECPoints;->p:Lorg/bouncycastle/math/ec/ECPoint;

    return-object v0
.end method

.method public getQ()Lorg/bouncycastle/math/ec/ECPoint;
    .registers 2

    iget-object v0, p0, Lorg/bouncycastle/crypto/prng/drbg/DualECPoints;->q:Lorg/bouncycastle/math/ec/ECPoint;

    return-object v0
.end method

.method public getSecurityStrength()I
    .registers 2

    iget v0, p0, Lorg/bouncycastle/crypto/prng/drbg/DualECPoints;->securityStrength:I

    return v0
.end method

.method public getSeedLen()I
    .registers 2

    iget-object v0, p0, Lorg/bouncycastle/crypto/prng/drbg/DualECPoints;->p:Lorg/bouncycastle/math/ec/ECPoint;

    invoke-virtual {v0}, Lorg/bouncycastle/math/ec/ECPoint;->getCurve()Lorg/bouncycastle/math/ec/ECCurve;

    move-result-object v0

    invoke-virtual {v0}, Lorg/bouncycastle/math/ec/ECCurve;->getFieldSize()I

    move-result v0

    return v0
.end method
