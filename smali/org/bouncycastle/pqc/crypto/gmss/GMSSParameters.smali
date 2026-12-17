###### Class org.bouncycastle.pqc.crypto.gmss.GMSSParameters (org.bouncycastle.pqc.crypto.gmss.GMSSParameters)
.class public Lorg/bouncycastle/pqc/crypto/gmss/GMSSParameters;
.super Ljava/lang/Object;


# instance fields
.field private K:[I

.field private heightOfTrees:[I

.field private numOfLayers:I

.field private winternitzParameter:[I


# direct methods
.method public constructor <init>(I)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    const/16 v1, 0xa

    if-gt p1, v1, :cond_1b

    const/4 p1, 0x1

    new-array v2, p1, [I

    const/4 v3, 0x0

    aput v1, v2, v3

    new-array v1, p1, [I

    const/4 v4, 0x3

    aput v4, v1, v3

    new-array v4, p1, [I

    aput v0, v4, v3

    invoke-direct {p0, p1, v2, v1, v4}, Lorg/bouncycastle/pqc/crypto/gmss/GMSSParameters;->init(I[I[I[I)V

    goto :goto_45

    :cond_1b
    const/16 v1, 0x14

    if-gt p1, v1, :cond_32

    new-array p1, v0, [I

    fill-array-data p1, :array_46

    new-array v1, v0, [I

    fill-array-data v1, :array_4e

    new-array v2, v0, [I

    fill-array-data v2, :array_56

    invoke-direct {p0, v0, p1, v1, v2}, Lorg/bouncycastle/pqc/crypto/gmss/GMSSParameters;->init(I[I[I[I)V

    goto :goto_45

    :cond_32
    const/4 p1, 0x4

    new-array v0, p1, [I

    fill-array-data v0, :array_5e

    new-array v1, p1, [I

    fill-array-data v1, :array_6a

    new-array v2, p1, [I

    fill-array-data v2, :array_76

    invoke-direct {p0, p1, v0, v1, v2}, Lorg/bouncycastle/pqc/crypto/gmss/GMSSParameters;->init(I[I[I[I)V

    :goto_45
    return-void

    :array_46
    .array-data 4
        0xa
        0xa
    .end array-data

    :array_4e
    .array-data 4
        0x5
        0x4
    .end array-data

    :array_56
    .array-data 4
        0x2
        0x2
    .end array-data

    :array_5e
    .array-data 4
        0xa
        0xa
        0xa
        0xa
    .end array-data

    :array_6a
    .array-data 4
        0x9
        0x9
        0x9
        0x3
    .end array-data

    :array_76
    .array-data 4
        0x2
        0x2
        0x2
        0x2
    .end array-data
.end method

.method public constructor <init>(I[I[I[I)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-direct {p0, p1, p2, p3, p4}, Lorg/bouncycastle/pqc/crypto/gmss/GMSSParameters;->init(I[I[I[I)V

    return-void
.end method

.method private init(I[I[I[I)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    iput p1, p0, Lorg/bouncycastle/pqc/crypto/gmss/GMSSParameters;->numOfLayers:I

    array-length v0, p3

    const/4 v1, 0x0

    if-ne p1, v0, :cond_11

    array-length v0, p2

    if-ne p1, v0, :cond_11

    array-length v0, p4

    if-eq p1, v0, :cond_d

    goto :goto_11

    :cond_d
    const/4 p1, 0x1

    const-string v0, ""

    goto :goto_14

    :cond_11
    :goto_11
    const-string v0, "Unexpected parameterset format"

    move p1, v1

    :goto_14
    move v2, v1

    :goto_15
    iget v3, p0, Lorg/bouncycastle/pqc/crypto/gmss/GMSSParameters;->numOfLayers:I

    if-ge v2, v3, :cond_37

    aget v3, p4, v2

    const/4 v4, 0x2

    if-lt v3, v4, :cond_24

    aget v5, p2, v2

    sub-int/2addr v5, v3

    rem-int/2addr v5, v4

    if-eqz v5, :cond_27

    :cond_24
    const-string v0, "Wrong parameter K (K >= 2 and H-K even required)!"

    move p1, v1

    :cond_27
    aget v3, p2, v2

    const/4 v5, 0x4

    if-lt v3, v5, :cond_30

    aget v3, p3, v2

    if-ge v3, v4, :cond_34

    :cond_30
    const-string p1, "Wrong parameter H or w (H > 3 and w > 1 required)!"

    move-object v0, p1

    move p1, v1

    :cond_34
    add-int/lit8 v2, v2, 0x1

    goto :goto_15

    :cond_37
    if-eqz p1, :cond_4c

    invoke-static {p2}, Lorg/bouncycastle/util/Arrays;->clone([I)[I

    move-result-object p1

    iput-object p1, p0, Lorg/bouncycastle/pqc/crypto/gmss/GMSSParameters;->heightOfTrees:[I

    invoke-static {p3}, Lorg/bouncycastle/util/Arrays;->clone([I)[I

    move-result-object p1

    iput-object p1, p0, Lorg/bouncycastle/pqc/crypto/gmss/GMSSParameters;->winternitzParameter:[I

    invoke-static {p4}, Lorg/bouncycastle/util/Arrays;->clone([I)[I

    move-result-object p1

    iput-object p1, p0, Lorg/bouncycastle/pqc/crypto/gmss/GMSSParameters;->K:[I

    return-void

    :cond_4c
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public getHeightOfTrees()[I
    .registers 2

    iget-object v0, p0, Lorg/bouncycastle/pqc/crypto/gmss/GMSSParameters;->heightOfTrees:[I

    invoke-static {v0}, Lorg/bouncycastle/util/Arrays;->clone([I)[I

    move-result-object v0

    return-object v0
.end method

.method public getK()[I
    .registers 2

    iget-object v0, p0, Lorg/bouncycastle/pqc/crypto/gmss/GMSSParameters;->K:[I

    invoke-static {v0}, Lorg/bouncycastle/util/Arrays;->clone([I)[I

    move-result-object v0

    return-object v0
.end method

.method public getNumOfLayers()I
    .registers 2

    iget v0, p0, Lorg/bouncycastle/pqc/crypto/gmss/GMSSParameters;->numOfLayers:I

    return v0
.end method

.method public getWinternitzParameter()[I
    .registers 2

    iget-object v0, p0, Lorg/bouncycastle/pqc/crypto/gmss/GMSSParameters;->winternitzParameter:[I

    invoke-static {v0}, Lorg/bouncycastle/util/Arrays;->clone([I)[I

    move-result-object v0

    return-object v0
.end method
