###### Class org.bouncycastle.jcajce.provider.asymmetric.util.PrimeCertaintyCalculator (org.bouncycastle.jcajce.provider.asymmetric.util.PrimeCertaintyCalculator)
.class public Lorg/bouncycastle/jcajce/provider/asymmetric/util/PrimeCertaintyCalculator;
.super Ljava/lang/Object;


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getDefaultCertainty(I)I
    .registers 2

    const/16 v0, 0x400

    if-gt p0, v0, :cond_7

    const/16 p0, 0x50

    goto :goto_e

    :cond_7
    add-int/lit8 p0, p0, -0x1

    div-int/2addr p0, v0

    mul-int/lit8 p0, p0, 0x10

    add-int/lit8 p0, p0, 0x60

    :goto_e
    return p0
.end method
