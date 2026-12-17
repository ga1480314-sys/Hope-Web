###### Class org.bouncycastle.crypto.digests.SkeinEngine (org.bouncycastle.crypto.digests.SkeinEngine)
.class public Lorg/bouncycastle/crypto/digests/SkeinEngine;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/bouncycastle/util/Memoable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/bouncycastle/crypto/digests/SkeinEngine$Configuration;,
        Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;,
        Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;,
        Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;
    }
.end annotation


# static fields
.field private static final INITIAL_STATES:Ljava/util/Hashtable;

.field private static final PARAM_TYPE_CONFIG:I = 0x4

.field private static final PARAM_TYPE_KEY:I = 0x0

.field private static final PARAM_TYPE_MESSAGE:I = 0x30

.field private static final PARAM_TYPE_OUTPUT:I = 0x3f

.field public static final SKEIN_1024:I = 0x400

.field public static final SKEIN_256:I = 0x100

.field public static final SKEIN_512:I = 0x200


# instance fields
.field chain:[J

.field private initialState:[J

.field private key:[B

.field private final outputSizeBytes:I

.field private postMessageParameters:[Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;

.field private preMessageParameters:[Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;

.field private final singleByte:[B

.field final threefish:Lorg/bouncycastle/crypto/engines/ThreefishEngine;

.field private final ubi:Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    sput-object v0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->INITIAL_STATES:Ljava/util/Hashtable;

    const/4 v0, 0x4

    new-array v1, v0, [J

    fill-array-data v1, :array_60

    const/16 v2, 0x100

    const/16 v3, 0x80

    invoke-static {v2, v3, v1}, Lorg/bouncycastle/crypto/digests/SkeinEngine;->initialState(II[J)V

    new-array v1, v0, [J

    fill-array-data v1, :array_74

    const/16 v4, 0xa0

    invoke-static {v2, v4, v1}, Lorg/bouncycastle/crypto/digests/SkeinEngine;->initialState(II[J)V

    new-array v1, v0, [J

    fill-array-data v1, :array_88

    const/16 v5, 0xe0

    invoke-static {v2, v5, v1}, Lorg/bouncycastle/crypto/digests/SkeinEngine;->initialState(II[J)V

    new-array v0, v0, [J

    fill-array-data v0, :array_9c

    invoke-static {v2, v2, v0}, Lorg/bouncycastle/crypto/digests/SkeinEngine;->initialState(II[J)V

    const/16 v0, 0x8

    new-array v1, v0, [J

    fill-array-data v1, :array_b0

    const/16 v2, 0x200

    invoke-static {v2, v3, v1}, Lorg/bouncycastle/crypto/digests/SkeinEngine;->initialState(II[J)V

    new-array v1, v0, [J

    fill-array-data v1, :array_d4

    invoke-static {v2, v4, v1}, Lorg/bouncycastle/crypto/digests/SkeinEngine;->initialState(II[J)V

    new-array v1, v0, [J

    fill-array-data v1, :array_f8

    invoke-static {v2, v5, v1}, Lorg/bouncycastle/crypto/digests/SkeinEngine;->initialState(II[J)V

    new-array v1, v0, [J

    fill-array-data v1, :array_11c

    const/16 v3, 0x180

    invoke-static {v2, v3, v1}, Lorg/bouncycastle/crypto/digests/SkeinEngine;->initialState(II[J)V

    new-array v0, v0, [J

    fill-array-data v0, :array_140

    invoke-static {v2, v2, v0}, Lorg/bouncycastle/crypto/digests/SkeinEngine;->initialState(II[J)V

    return-void

    nop

    :array_60
    .array-data 8
        -0x1eeee6f969b28da0L    # -3.755924499506369E159
        -0x77c2555883727ee4L
        0x10080df491960f7aL    # 1.936733715973684E-231
        -0x3308221a4ba43e3eL    # -6.136391494407059E62
    .end array-data

    :array_74
    .array-data 8
        0x1420231472825e98L    # 9.586866583092151E-212
        0x2ac4e9a25a77e590L
        -0x2b85a7a977c729c2L    # -9.003636605138722E98
        0x2dd2e4968586ab7dL    # 5.935815605536115E-88
    .end array-data

    :array_88
    .array-data 8
        -0x39f67573651a15f5L    # -2.5294787191403843E29
        -0x7892a979f73ae6e4L    # -6.778977455371991E-273
        -0x66347728280ac77cL    # -2.02502573808248E-184
        0x384bddb1aeddb5deL    # 1.6378158369262575E-37
    .end array-data

    :array_9c
    .array-data 8
        -0x362579f2fb74bb7L
        0x2fca66479fa7d833L    # 1.781178079886423E-78
        -0x4cc43c7699a97bf1L    # -6.749009640937583E-62
        0x6a54e920fde8da69L    # 1.6390221063977923E204
    .end array-data

    :array_b0
    .array-data 8
        -0x5743840c904060aeL
        0x1e9872cebd1af0aaL
        0x309b1790b32190d3L    # 1.4974177594959565E-74
        -0x430447abc06b7fa4L    # -6.155084337311389E-15
        0xda61bcd6e31b11bL
        0x1a18ebead46a32e3L    # 5.86513116755826E-183
        -0x5d33a4e7317b557eL    # -4.650660861511907E-141
        0x6982ab289d46982dL    # 1.7862350882471686E200
    .end array-data

    :array_d4
    .array-data 8
        0x28b81a2ae013bd91L
        -0x3d0ee9974a420871L    # -3.0060709910104894E14
        0x1760d8f3f6a56f12L    # 4.507623037519005E-196
        0x4fb747588239904fL    # 1.0529252523548142E76
        0x21ede07f7eaf5056L    # 2.990806367775679E-145
        -0x26f76dd19c128f48L    # -7.93106429127717E120
        -0x471389001334ad06L    # -1.7131653979910983E-34
        0x1a47bb8a3f27a6eL    # 9.55815287055376E-301
    .end array-data

    :array_f8
    .array-data 8
        -0x332f9e9db7988ddcL    # -1.0528918985767222E62
        -0x3459a30c56dcc611L    # -2.741707220167551E56
        -0x73329629ad00b49cL
        0x398aed7b3ab890b4L    # 1.6595452726835055E-31
        0xf59d1b1457d2bd0L
        0x6776fe6575d4eb3dL    # 2.5612195686199393E190
        -0x660438f1668bec17L
        -0x61d303301e3be109L    # -2.516887647587867E-163
    .end array-data

    :array_11c
    .array-data 8
        -0x5c093940c58a10a1L
        -0x4f010633027b055cL    # -1.0957295332530228E-72
        -0x62882299c288f302L
        -0x2867340c4b970226L    # -9.541398731956652E113
        0x1bc4a6668a0e4465L    # 6.522778463246742E-175
        0x7ed7d434e5807407L    # 1.02131623536852E303
        0x548fc1acd4ec44d6L    # 2.170610083874673E99
        0x266e17546aa18ff8L    # 1.422493577730732E-123
    .end array-data

    :array_140
    .array-data 8
        0x4903adff749c51ceL    # 5.485893890549328E43
        0xd95de399746df03L
        -0x702e6cbed8386432L
        -0x65daa9d600cad34fL
        0x5db62599df6ca7b0L    # 2.7006635905297533E143
        -0x1541c6b3562a3c0cL    # -1.5161650890352393E206
        -0x66eeed38e58a4addL    # -6.13114337881356E-188
        -0x51e75bf499f033cdL    # -1.238671206473047E-86
    .end array-data
.end method

.method public constructor <init>(II)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    new-array v0, v0, [B

    iput-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->singleByte:[B

    rem-int/lit8 v0, p2, 0x8

    if-nez v0, :cond_23

    div-int/lit8 p2, p2, 0x8

    iput p2, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->outputSizeBytes:I

    new-instance p2, Lorg/bouncycastle/crypto/engines/ThreefishEngine;

    invoke-direct {p2, p1}, Lorg/bouncycastle/crypto/engines/ThreefishEngine;-><init>(I)V

    iput-object p2, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->threefish:Lorg/bouncycastle/crypto/engines/ThreefishEngine;

    new-instance p1, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;

    invoke-virtual {p2}, Lorg/bouncycastle/crypto/engines/ThreefishEngine;->getBlockSize()I

    move-result p2

    invoke-direct {p1, p0, p2}, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;-><init>(Lorg/bouncycastle/crypto/digests/SkeinEngine;I)V

    iput-object p1, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->ubi:Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;

    return-void

    :cond_23
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Output size must be a multiple of 8 bits. :"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public constructor <init>(Lorg/bouncycastle/crypto/digests/SkeinEngine;)V
    .registers 4

    invoke-virtual {p1}, Lorg/bouncycastle/crypto/digests/SkeinEngine;->getBlockSize()I

    move-result v0

    mul-int/lit8 v0, v0, 0x8

    invoke-virtual {p1}, Lorg/bouncycastle/crypto/digests/SkeinEngine;->getOutputSize()I

    move-result v1

    mul-int/lit8 v1, v1, 0x8

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/crypto/digests/SkeinEngine;-><init>(II)V

    invoke-direct {p0, p1}, Lorg/bouncycastle/crypto/digests/SkeinEngine;->copyIn(Lorg/bouncycastle/crypto/digests/SkeinEngine;)V

    return-void
.end method

.method private checkInitialised()V
    .registers 3

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->ubi:Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;

    if-eqz v0, :cond_5

    return-void

    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Skein engine is not initialised."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static clone([Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;[Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;)[Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;
    .registers 4

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    if-eqz p1, :cond_a

    array-length v0, p1

    array-length v1, p0

    if-eq v0, v1, :cond_d

    :cond_a
    array-length p1, p0

    new-array p1, p1, [Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;

    :cond_d
    array-length v0, p1

    const/4 v1, 0x0

    invoke-static {p0, v1, p1, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p1
.end method

.method private copyIn(Lorg/bouncycastle/crypto/digests/SkeinEngine;)V
    .registers 4

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->ubi:Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;

    iget-object v1, p1, Lorg/bouncycastle/crypto/digests/SkeinEngine;->ubi:Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;

    invoke-virtual {v0, v1}, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->reset(Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;)V

    iget-object v0, p1, Lorg/bouncycastle/crypto/digests/SkeinEngine;->chain:[J

    iget-object v1, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->chain:[J

    invoke-static {v0, v1}, Lorg/bouncycastle/util/Arrays;->clone([J[J)[J

    move-result-object v0

    iput-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->chain:[J

    iget-object v0, p1, Lorg/bouncycastle/crypto/digests/SkeinEngine;->initialState:[J

    iget-object v1, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->initialState:[J

    invoke-static {v0, v1}, Lorg/bouncycastle/util/Arrays;->clone([J[J)[J

    move-result-object v0

    iput-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->initialState:[J

    iget-object v0, p1, Lorg/bouncycastle/crypto/digests/SkeinEngine;->key:[B

    iget-object v1, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->key:[B

    invoke-static {v0, v1}, Lorg/bouncycastle/util/Arrays;->clone([B[B)[B

    move-result-object v0

    iput-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->key:[B

    iget-object v0, p1, Lorg/bouncycastle/crypto/digests/SkeinEngine;->preMessageParameters:[Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;

    iget-object v1, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->preMessageParameters:[Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;

    invoke-static {v0, v1}, Lorg/bouncycastle/crypto/digests/SkeinEngine;->clone([Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;[Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;)[Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;

    move-result-object v0

    iput-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->preMessageParameters:[Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;

    iget-object p1, p1, Lorg/bouncycastle/crypto/digests/SkeinEngine;->postMessageParameters:[Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->postMessageParameters:[Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;

    invoke-static {p1, v0}, Lorg/bouncycastle/crypto/digests/SkeinEngine;->clone([Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;[Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;)[Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;

    move-result-object p1

    iput-object p1, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->postMessageParameters:[Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;

    return-void
.end method

.method private createInitialState()V
    .registers 6

    sget-object v0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->INITIAL_STATES:Ljava/util/Hashtable;

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/digests/SkeinEngine;->getBlockSize()I

    move-result v1

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/digests/SkeinEngine;->getOutputSize()I

    move-result v2

    invoke-static {v1, v2}, Lorg/bouncycastle/crypto/digests/SkeinEngine;->variantIdentifier(II)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    check-cast v0, [J

    iget-object v1, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->key:[B

    const/4 v2, 0x0

    if-nez v1, :cond_24

    if-eqz v0, :cond_24

    invoke-static {v0}, Lorg/bouncycastle/util/Arrays;->clone([J)[J

    move-result-object v0

    iput-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->chain:[J

    goto :goto_47

    :cond_24
    invoke-virtual {p0}, Lorg/bouncycastle/crypto/digests/SkeinEngine;->getBlockSize()I

    move-result v0

    div-int/lit8 v0, v0, 0x8

    new-array v0, v0, [J

    iput-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->chain:[J

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->key:[B

    if-eqz v0, :cond_35

    invoke-direct {p0, v2, v0}, Lorg/bouncycastle/crypto/digests/SkeinEngine;->ubiComplete(I[B)V

    :cond_35
    new-instance v0, Lorg/bouncycastle/crypto/digests/SkeinEngine$Configuration;

    iget v1, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->outputSizeBytes:I

    mul-int/lit8 v1, v1, 0x8

    int-to-long v3, v1

    invoke-direct {v0, v3, v4}, Lorg/bouncycastle/crypto/digests/SkeinEngine$Configuration;-><init>(J)V

    invoke-virtual {v0}, Lorg/bouncycastle/crypto/digests/SkeinEngine$Configuration;->getBytes()[B

    move-result-object v0

    const/4 v1, 0x4

    invoke-direct {p0, v1, v0}, Lorg/bouncycastle/crypto/digests/SkeinEngine;->ubiComplete(I[B)V

    :goto_47
    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->preMessageParameters:[Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;

    if-eqz v0, :cond_60

    :goto_4b
    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->preMessageParameters:[Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;

    array-length v1, v0

    if-ge v2, v1, :cond_60

    aget-object v0, v0, v2

    invoke-virtual {v0}, Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;->getType()I

    move-result v1

    invoke-virtual {v0}, Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;->getValue()[B

    move-result-object v0

    invoke-direct {p0, v1, v0}, Lorg/bouncycastle/crypto/digests/SkeinEngine;->ubiComplete(I[B)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4b

    :cond_60
    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->chain:[J

    invoke-static {v0}, Lorg/bouncycastle/util/Arrays;->clone([J)[J

    move-result-object v0

    iput-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->initialState:[J

    return-void
.end method

.method private initParams(Ljava/util/Hashtable;)V
    .registers 9

    invoke-virtual {p1}, Ljava/util/Hashtable;->keys()Ljava/util/Enumeration;

    move-result-object v0

    new-instance v1, Ljava/util/Vector;

    invoke-direct {v1}, Ljava/util/Vector;-><init>()V

    new-instance v2, Ljava/util/Vector;

    invoke-direct {v2}, Ljava/util/Vector;-><init>()V

    :goto_e
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v3

    if-eqz v3, :cond_4d

    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {p1, v3}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    check-cast v4, [B

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-nez v5, :cond_2b

    iput-object v4, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->key:[B

    goto :goto_e

    :cond_2b
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v5

    const/16 v6, 0x30

    if-ge v5, v6, :cond_40

    new-instance v5, Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-direct {v5, v3, v4}, Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;-><init>(I[B)V

    invoke-virtual {v1, v5}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_e

    :cond_40
    new-instance v5, Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-direct {v5, v3, v4}, Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;-><init>(I[B)V

    invoke-virtual {v2, v5}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_e

    :cond_4d
    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result p1

    new-array p1, p1, [Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;

    iput-object p1, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->preMessageParameters:[Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;

    invoke-virtual {v1, p1}, Ljava/util/Vector;->copyInto([Ljava/lang/Object;)V

    iget-object p1, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->preMessageParameters:[Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;

    invoke-static {p1}, Lorg/bouncycastle/crypto/digests/SkeinEngine;->sort([Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;)V

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result p1

    new-array p1, p1, [Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;

    iput-object p1, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->postMessageParameters:[Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;

    invoke-virtual {v2, p1}, Ljava/util/Vector;->copyInto([Ljava/lang/Object;)V

    iget-object p1, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->postMessageParameters:[Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;

    invoke-static {p1}, Lorg/bouncycastle/crypto/digests/SkeinEngine;->sort([Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;)V

    return-void
.end method

.method private static initialState(II[J)V
    .registers 4

    sget-object v0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->INITIAL_STATES:Ljava/util/Hashtable;

    div-int/lit8 p0, p0, 0x8

    div-int/lit8 p1, p1, 0x8

    invoke-static {p0, p1}, Lorg/bouncycastle/crypto/digests/SkeinEngine;->variantIdentifier(II)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v0, p0, p2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private output(J[BII)V
    .registers 14

    const/16 v0, 0x8

    new-array v1, v0, [B

    const/4 v2, 0x0

    invoke-static {p1, p2, v1, v2}, Lorg/bouncycastle/crypto/engines/ThreefishEngine;->wordToBytes(J[BI)V

    iget-object p1, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->chain:[J

    array-length p1, p1

    new-array p1, p1, [J

    const/16 p2, 0x3f

    invoke-direct {p0, p2}, Lorg/bouncycastle/crypto/digests/SkeinEngine;->ubiInit(I)V

    iget-object p2, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->ubi:Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;

    invoke-virtual {p2, v1, v2, v0, p1}, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->update([BII[J)V

    iget-object p2, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->ubi:Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;

    invoke-virtual {p2, p1}, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->doFinal([J)V

    add-int/lit8 p2, p5, 0x8

    add-int/lit8 p2, p2, -0x1

    div-int/2addr p2, v0

    move v3, v2

    :goto_22
    if-ge v3, p2, :cond_41

    mul-int/lit8 v4, v3, 0x8

    sub-int v5, p5, v4

    invoke-static {v0, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    if-ne v5, v0, :cond_35

    aget-wide v5, p1, v3

    add-int/2addr v4, p4

    invoke-static {v5, v6, p3, v4}, Lorg/bouncycastle/crypto/engines/ThreefishEngine;->wordToBytes(J[BI)V

    goto :goto_3e

    :cond_35
    aget-wide v6, p1, v3

    invoke-static {v6, v7, v1, v2}, Lorg/bouncycastle/crypto/engines/ThreefishEngine;->wordToBytes(J[BI)V

    add-int/2addr v4, p4

    invoke-static {v1, v2, p3, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :goto_3e
    add-int/lit8 v3, v3, 0x1

    goto :goto_22

    :cond_41
    return-void
.end method

.method private static sort([Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;)V
    .registers 7

    if-nez p0, :cond_3

    return-void

    :cond_3
    const/4 v0, 0x1

    :goto_4
    array-length v1, p0

    if-ge v0, v1, :cond_25

    aget-object v1, p0, v0

    move v2, v0

    :goto_a
    if-lez v2, :cond_20

    invoke-virtual {v1}, Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;->getType()I

    move-result v3

    add-int/lit8 v4, v2, -0x1

    aget-object v5, p0, v4

    invoke-virtual {v5}, Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;->getType()I

    move-result v5

    if-ge v3, v5, :cond_20

    aget-object v3, p0, v4

    aput-object v3, p0, v2

    move v2, v4

    goto :goto_a

    :cond_20
    aput-object v1, p0, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_25
    return-void
.end method

.method private ubiComplete(I[B)V
    .registers 6

    invoke-direct {p0, p1}, Lorg/bouncycastle/crypto/digests/SkeinEngine;->ubiInit(I)V

    iget-object p1, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->ubi:Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;

    array-length v0, p2

    iget-object v1, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->chain:[J

    const/4 v2, 0x0

    invoke-virtual {p1, p2, v2, v0, v1}, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->update([BII[J)V

    invoke-direct {p0}, Lorg/bouncycastle/crypto/digests/SkeinEngine;->ubiFinal()V

    return-void
.end method

.method private ubiFinal()V
    .registers 3

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->ubi:Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;

    iget-object v1, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->chain:[J

    invoke-virtual {v0, v1}, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->doFinal([J)V

    return-void
.end method

.method private ubiInit(I)V
    .registers 3

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->ubi:Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;

    invoke-virtual {v0, p1}, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->reset(I)V

    return-void
.end method

.method private static variantIdentifier(II)Ljava/lang/Integer;
    .registers 2

    shl-int/lit8 p1, p1, 0x10

    or-int/2addr p0, p1

    invoke-static {p0}, Lorg/bouncycastle/util/Integers;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public copy()Lorg/bouncycastle/util/Memoable;
    .registers 2

    new-instance v0, Lorg/bouncycastle/crypto/digests/SkeinEngine;

    invoke-direct {v0, p0}, Lorg/bouncycastle/crypto/digests/SkeinEngine;-><init>(Lorg/bouncycastle/crypto/digests/SkeinEngine;)V

    return-object v0
.end method

.method public doFinal([BI)I
    .registers 14

    invoke-direct {p0}, Lorg/bouncycastle/crypto/digests/SkeinEngine;->checkInitialised()V

    array-length v0, p1

    iget v1, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->outputSizeBytes:I

    add-int/2addr v1, p2

    if-lt v0, v1, :cond_4d

    invoke-direct {p0}, Lorg/bouncycastle/crypto/digests/SkeinEngine;->ubiFinal()V

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->postMessageParameters:[Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;

    const/4 v1, 0x0

    if-eqz v0, :cond_27

    move v0, v1

    :goto_12
    iget-object v2, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->postMessageParameters:[Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;

    array-length v3, v2

    if-ge v0, v3, :cond_27

    aget-object v2, v2, v0

    invoke-virtual {v2}, Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;->getType()I

    move-result v3

    invoke-virtual {v2}, Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;->getValue()[B

    move-result-object v2

    invoke-direct {p0, v3, v2}, Lorg/bouncycastle/crypto/digests/SkeinEngine;->ubiComplete(I[B)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_12

    :cond_27
    invoke-virtual {p0}, Lorg/bouncycastle/crypto/digests/SkeinEngine;->getBlockSize()I

    move-result v0

    iget v2, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->outputSizeBytes:I

    add-int/2addr v2, v0

    add-int/lit8 v2, v2, -0x1

    div-int/2addr v2, v0

    :goto_31
    if-ge v1, v2, :cond_47

    iget v3, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->outputSizeBytes:I

    mul-int v4, v1, v0

    sub-int/2addr v3, v4

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v10

    int-to-long v6, v1

    add-int v9, p2, v4

    move-object v5, p0

    move-object v8, p1

    invoke-direct/range {v5 .. v10}, Lorg/bouncycastle/crypto/digests/SkeinEngine;->output(J[BII)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_31

    :cond_47
    invoke-virtual {p0}, Lorg/bouncycastle/crypto/digests/SkeinEngine;->reset()V

    iget p1, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->outputSizeBytes:I

    return p1

    :cond_4d
    new-instance p1, Lorg/bouncycastle/crypto/OutputLengthException;

    const-string p2, "Output buffer is too short to hold output"

    invoke-direct {p1, p2}, Lorg/bouncycastle/crypto/OutputLengthException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getBlockSize()I
    .registers 2

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->threefish:Lorg/bouncycastle/crypto/engines/ThreefishEngine;

    invoke-virtual {v0}, Lorg/bouncycastle/crypto/engines/ThreefishEngine;->getBlockSize()I

    move-result v0

    return v0
.end method

.method public getOutputSize()I
    .registers 2

    iget v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->outputSizeBytes:I

    return v0
.end method

.method public init(Lorg/bouncycastle/crypto/params/SkeinParameters;)V
    .registers 4

    const/4 v0, 0x0

    iput-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->chain:[J

    iput-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->key:[B

    iput-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->preMessageParameters:[Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;

    iput-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->postMessageParameters:[Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;

    if-eqz p1, :cond_24

    invoke-virtual {p1}, Lorg/bouncycastle/crypto/params/SkeinParameters;->getKey()[B

    move-result-object v0

    array-length v0, v0

    const/16 v1, 0x10

    if-lt v0, v1, :cond_1c

    invoke-virtual {p1}, Lorg/bouncycastle/crypto/params/SkeinParameters;->getParameters()Ljava/util/Hashtable;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/bouncycastle/crypto/digests/SkeinEngine;->initParams(Ljava/util/Hashtable;)V

    goto :goto_24

    :cond_1c
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Skein key must be at least 128 bits."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_24
    :goto_24
    invoke-direct {p0}, Lorg/bouncycastle/crypto/digests/SkeinEngine;->createInitialState()V

    const/16 p1, 0x30

    invoke-direct {p0, p1}, Lorg/bouncycastle/crypto/digests/SkeinEngine;->ubiInit(I)V

    return-void
.end method

.method public reset()V
    .registers 5

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->initialState:[J

    iget-object v1, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->chain:[J

    array-length v2, v1

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/16 v0, 0x30

    invoke-direct {p0, v0}, Lorg/bouncycastle/crypto/digests/SkeinEngine;->ubiInit(I)V

    return-void
.end method

.method public reset(Lorg/bouncycastle/util/Memoable;)V
    .registers 4

    check-cast p1, Lorg/bouncycastle/crypto/digests/SkeinEngine;

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/digests/SkeinEngine;->getBlockSize()I

    move-result v0

    invoke-virtual {p1}, Lorg/bouncycastle/crypto/digests/SkeinEngine;->getBlockSize()I

    move-result v1

    if-ne v0, v1, :cond_16

    iget v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->outputSizeBytes:I

    iget v1, p1, Lorg/bouncycastle/crypto/digests/SkeinEngine;->outputSizeBytes:I

    if-ne v0, v1, :cond_16

    invoke-direct {p0, p1}, Lorg/bouncycastle/crypto/digests/SkeinEngine;->copyIn(Lorg/bouncycastle/crypto/digests/SkeinEngine;)V

    return-void

    :cond_16
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Incompatible parameters in provided SkeinEngine."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public update(B)V
    .registers 4

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->singleByte:[B

    const/4 v1, 0x0

    aput-byte p1, v0, v1

    const/4 p1, 0x1

    invoke-virtual {p0, v0, v1, p1}, Lorg/bouncycastle/crypto/digests/SkeinEngine;->update([BII)V

    return-void
.end method

.method public update([BII)V
    .registers 6

    invoke-direct {p0}, Lorg/bouncycastle/crypto/digests/SkeinEngine;->checkInitialised()V

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->ubi:Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;

    iget-object v1, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->chain:[J

    invoke-virtual {v0, p1, p2, p3, v1}, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->update([BII[J)V

    return-void
.end method

###### Class org.bouncycastle.crypto.digests.SkeinEngine.Configuration (org.bouncycastle.crypto.digests.SkeinEngine$Configuration)
.class Lorg/bouncycastle/crypto/digests/SkeinEngine$Configuration;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/crypto/digests/SkeinEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Configuration"
.end annotation


# instance fields
.field private bytes:[B


# direct methods
.method public constructor <init>(J)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x20

    new-array v0, v0, [B

    iput-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$Configuration;->bytes:[B

    const/16 v1, 0x53

    const/4 v2, 0x0

    aput-byte v1, v0, v2

    const/16 v1, 0x48

    const/4 v3, 0x1

    aput-byte v1, v0, v3

    const/4 v1, 0x2

    const/16 v4, 0x41

    aput-byte v4, v0, v1

    const/4 v1, 0x3

    const/16 v4, 0x33

    aput-byte v4, v0, v1

    const/4 v1, 0x4

    aput-byte v3, v0, v1

    const/4 v1, 0x5

    aput-byte v2, v0, v1

    const/16 v1, 0x8

    invoke-static {p1, p2, v0, v1}, Lorg/bouncycastle/crypto/engines/ThreefishEngine;->wordToBytes(J[BI)V

    return-void
.end method


# virtual methods
.method public getBytes()[B
    .registers 2

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$Configuration;->bytes:[B

    return-object v0
.end method

###### Class org.bouncycastle.crypto.digests.SkeinEngine.Parameter (org.bouncycastle.crypto.digests.SkeinEngine$Parameter)
.class public Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/crypto/digests/SkeinEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Parameter"
.end annotation


# instance fields
.field private type:I

.field private value:[B


# direct methods
.method public constructor <init>(I[B)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;->type:I

    iput-object p2, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;->value:[B

    return-void
.end method


# virtual methods
.method public getType()I
    .registers 2

    iget v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;->type:I

    return v0
.end method

.method public getValue()[B
    .registers 2

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$Parameter;->value:[B

    return-object v0
.end method

###### Class org.bouncycastle.crypto.digests.SkeinEngine.UBI (org.bouncycastle.crypto.digests.SkeinEngine$UBI)
.class Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/crypto/digests/SkeinEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "UBI"
.end annotation


# instance fields
.field private currentBlock:[B

.field private currentOffset:I

.field private message:[J

.field final synthetic this$0:Lorg/bouncycastle/crypto/digests/SkeinEngine;

.field private final tweak:Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;


# direct methods
.method public constructor <init>(Lorg/bouncycastle/crypto/digests/SkeinEngine;I)V
    .registers 3

    iput-object p1, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->this$0:Lorg/bouncycastle/crypto/digests/SkeinEngine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p1, Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;

    invoke-direct {p1}, Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;-><init>()V

    iput-object p1, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->tweak:Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;

    new-array p1, p2, [B

    iput-object p1, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->currentBlock:[B

    array-length p1, p1

    div-int/lit8 p1, p1, 0x8

    new-array p1, p1, [J

    iput-object p1, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->message:[J

    return-void
.end method

.method private processBlock([J)V
    .registers 8

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->this$0:Lorg/bouncycastle/crypto/digests/SkeinEngine;

    iget-object v0, v0, Lorg/bouncycastle/crypto/digests/SkeinEngine;->threefish:Lorg/bouncycastle/crypto/engines/ThreefishEngine;

    iget-object v1, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->this$0:Lorg/bouncycastle/crypto/digests/SkeinEngine;

    iget-object v1, v1, Lorg/bouncycastle/crypto/digests/SkeinEngine;->chain:[J

    iget-object v2, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->tweak:Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;

    invoke-virtual {v2}, Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;->getWords()[J

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v0, v3, v1, v2}, Lorg/bouncycastle/crypto/engines/ThreefishEngine;->init(Z[J[J)V

    const/4 v0, 0x0

    move v1, v0

    :goto_14
    iget-object v2, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->message:[J

    array-length v3, v2

    if-ge v1, v3, :cond_26

    iget-object v3, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->currentBlock:[B

    mul-int/lit8 v4, v1, 0x8

    invoke-static {v3, v4}, Lorg/bouncycastle/crypto/engines/ThreefishEngine;->bytesToWord([BI)J

    move-result-wide v3

    aput-wide v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    :cond_26
    iget-object v1, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->this$0:Lorg/bouncycastle/crypto/digests/SkeinEngine;

    iget-object v1, v1, Lorg/bouncycastle/crypto/digests/SkeinEngine;->threefish:Lorg/bouncycastle/crypto/engines/ThreefishEngine;

    iget-object v2, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->message:[J

    invoke-virtual {v1, v2, p1}, Lorg/bouncycastle/crypto/engines/ThreefishEngine;->processBlock([J[J)I

    :goto_2f
    array-length v1, p1

    if-ge v0, v1, :cond_3e

    aget-wide v1, p1, v0

    iget-object v3, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->message:[J

    aget-wide v4, v3, v0

    xor-long/2addr v1, v4

    aput-wide v1, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_2f

    :cond_3e
    return-void
.end method


# virtual methods
.method public doFinal([J)V
    .registers 5

    iget v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->currentOffset:I

    :goto_2
    iget-object v1, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->currentBlock:[B

    array-length v2, v1

    if-ge v0, v2, :cond_d

    const/4 v2, 0x0

    aput-byte v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_d
    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->tweak:Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;->setFinal(Z)V

    invoke-direct {p0, p1}, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->processBlock([J)V

    return-void
.end method

.method public reset(I)V
    .registers 3

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->tweak:Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;

    invoke-virtual {v0}, Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;->reset()V

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->tweak:Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;

    invoke-virtual {v0, p1}, Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;->setType(I)V

    const/4 p1, 0x0

    iput p1, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->currentOffset:I

    return-void
.end method

.method public reset(Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;)V
    .registers 4

    iget-object v0, p1, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->currentBlock:[B

    iget-object v1, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->currentBlock:[B

    invoke-static {v0, v1}, Lorg/bouncycastle/util/Arrays;->clone([B[B)[B

    move-result-object v0

    iput-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->currentBlock:[B

    iget v0, p1, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->currentOffset:I

    iput v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->currentOffset:I

    iget-object v0, p1, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->message:[J

    iget-object v1, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->message:[J

    invoke-static {v0, v1}, Lorg/bouncycastle/util/Arrays;->clone([J[J)[J

    move-result-object v0

    iput-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->message:[J

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->tweak:Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;

    iget-object p1, p1, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->tweak:Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;

    invoke-virtual {v0, p1}, Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;->reset(Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;)V

    return-void
.end method

.method public update([BII[J)V
    .registers 11

    const/4 v0, 0x0

    move v1, v0

    :goto_2
    if-le p3, v1, :cond_36

    iget v2, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->currentOffset:I

    iget-object v3, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->currentBlock:[B

    array-length v3, v3

    if-ne v2, v3, :cond_15

    invoke-direct {p0, p4}, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->processBlock([J)V

    iget-object v2, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->tweak:Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;

    invoke-virtual {v2, v0}, Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;->setFirst(Z)V

    iput v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->currentOffset:I

    :cond_15
    sub-int v2, p3, v1

    iget-object v3, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->currentBlock:[B

    array-length v3, v3

    iget v4, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->currentOffset:I

    sub-int/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    add-int v3, p2, v1

    iget-object v4, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->currentBlock:[B

    iget v5, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->currentOffset:I

    invoke-static {p1, v3, v4, v5, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v1, v2

    iget v3, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->currentOffset:I

    add-int/2addr v3, v2

    iput v3, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->currentOffset:I

    iget-object v3, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UBI;->tweak:Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;

    invoke-virtual {v3, v2}, Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;->advancePosition(I)V

    goto :goto_2

    :cond_36
    return-void
.end method

###### Class org.bouncycastle.crypto.digests.SkeinEngine.UbiTweak (org.bouncycastle.crypto.digests.SkeinEngine$UbiTweak)
.class Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/crypto/digests/SkeinEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "UbiTweak"
.end annotation


# static fields
.field private static final LOW_RANGE:J = 0x7fffffff80000000L

.field private static final T1_FINAL:J = -0x8000000000000000L

.field private static final T1_FIRST:J = 0x4000000000000000L


# instance fields
.field private extendedPosition:Z

.field private tweak:[J


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    new-array v0, v0, [J

    iput-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;->tweak:[J

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;->reset()V

    return-void
.end method


# virtual methods
.method public advancePosition(I)V
    .registers 14

    iget-boolean v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;->extendedPosition:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_4c

    const/4 v0, 0x3

    new-array v3, v0, [J

    iget-object v4, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;->tweak:[J

    aget-wide v5, v4, v2

    const-wide v7, 0xffffffffL

    and-long/2addr v5, v7

    aput-wide v5, v3, v2

    aget-wide v5, v4, v2

    const/16 v9, 0x20

    ushr-long/2addr v5, v9

    and-long/2addr v5, v7

    aput-wide v5, v3, v1

    aget-wide v5, v4, v1

    and-long v4, v5, v7

    const/4 v6, 0x2

    aput-wide v4, v3, v6

    int-to-long v4, p1

    move p1, v2

    :goto_26
    if-ge p1, v0, :cond_31

    aget-wide v10, v3, p1

    add-long/2addr v4, v10

    aput-wide v4, v3, p1

    ushr-long/2addr v4, v9

    add-int/lit8 p1, p1, 0x1

    goto :goto_26

    :cond_31
    iget-object p1, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;->tweak:[J

    aget-wide v4, v3, v1

    and-long/2addr v4, v7

    shl-long/2addr v4, v9

    aget-wide v9, v3, v2

    and-long/2addr v9, v7

    or-long/2addr v4, v9

    aput-wide v4, p1, v2

    aget-wide v4, p1, v1

    const-wide v9, -0x100000000L

    and-long/2addr v4, v9

    aget-wide v2, v3, v6

    and-long/2addr v2, v7

    or-long/2addr v2, v4

    aput-wide v2, p1, v1

    goto :goto_5f

    :cond_4c
    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;->tweak:[J

    aget-wide v3, v0, v2

    int-to-long v5, p1

    add-long/2addr v3, v5

    aput-wide v3, v0, v2

    const-wide v5, 0x7fffffff80000000L

    cmp-long p1, v3, v5

    if-lez p1, :cond_5f

    iput-boolean v1, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;->extendedPosition:Z

    :cond_5f
    :goto_5f
    return-void
.end method

.method public getType()I
    .registers 5

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;->tweak:[J

    const/4 v1, 0x1

    aget-wide v1, v0, v1

    const/16 v0, 0x38

    ushr-long v0, v1, v0

    const-wide/16 v2, 0x3f

    and-long/2addr v0, v2

    long-to-int v0, v0

    return v0
.end method

.method public getWords()[J
    .registers 2

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;->tweak:[J

    return-object v0
.end method

.method public isFinal()Z
    .registers 7

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;->tweak:[J

    const/4 v1, 0x1

    aget-wide v2, v0, v1

    const-wide/high16 v4, -0x8000000000000000L

    and-long/2addr v2, v4

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-eqz v0, :cond_f

    goto :goto_10

    :cond_f
    const/4 v1, 0x0

    :goto_10
    return v1
.end method

.method public isFirst()Z
    .registers 7

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;->tweak:[J

    const/4 v1, 0x1

    aget-wide v2, v0, v1

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    and-long/2addr v2, v4

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-eqz v0, :cond_f

    goto :goto_10

    :cond_f
    const/4 v1, 0x0

    :goto_10
    return v1
.end method

.method public reset()V
    .registers 6

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;->tweak:[J

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    aput-wide v2, v0, v1

    const/4 v4, 0x1

    aput-wide v2, v0, v4

    iput-boolean v1, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;->extendedPosition:Z

    invoke-virtual {p0, v4}, Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;->setFirst(Z)V

    return-void
.end method

.method public reset(Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;)V
    .registers 4

    iget-object v0, p1, Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;->tweak:[J

    iget-object v1, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;->tweak:[J

    invoke-static {v0, v1}, Lorg/bouncycastle/util/Arrays;->clone([J[J)[J

    move-result-object v0

    iput-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;->tweak:[J

    iget-boolean p1, p1, Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;->extendedPosition:Z

    iput-boolean p1, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;->extendedPosition:Z

    return-void
.end method

.method public setFinal(Z)V
    .registers 7

    const/4 v0, 0x1

    if-eqz p1, :cond_d

    iget-object p1, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;->tweak:[J

    aget-wide v1, p1, v0

    const-wide/high16 v3, -0x8000000000000000L

    or-long/2addr v1, v3

    aput-wide v1, p1, v0

    goto :goto_19

    :cond_d
    iget-object p1, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;->tweak:[J

    aget-wide v1, p1, v0

    const-wide v3, 0x7fffffffffffffffL

    and-long/2addr v1, v3

    aput-wide v1, p1, v0

    :goto_19
    return-void
.end method

.method public setFirst(Z)V
    .registers 7

    const/4 v0, 0x1

    if-eqz p1, :cond_d

    iget-object p1, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;->tweak:[J

    aget-wide v1, p1, v0

    const-wide/high16 v3, 0x4000000000000000L    # 2.0

    or-long/2addr v1, v3

    aput-wide v1, p1, v0

    goto :goto_19

    :cond_d
    iget-object p1, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;->tweak:[J

    aget-wide v1, p1, v0

    const-wide v3, -0x4000000000000001L    # -1.9999999999999998

    and-long/2addr v1, v3

    aput-wide v1, p1, v0

    :goto_19
    return-void
.end method

.method public setType(I)V
    .registers 10

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;->tweak:[J

    const/4 v1, 0x1

    aget-wide v2, v0, v1

    const-wide v4, -0x4000000000L

    and-long/2addr v2, v4

    int-to-long v4, p1

    const-wide/16 v6, 0x3f

    and-long/2addr v4, v6

    const/16 p1, 0x38

    shl-long/2addr v4, p1

    or-long/2addr v2, v4

    aput-wide v2, v0, v1

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;->getType()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " first: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;->isFirst()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", final: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/digests/SkeinEngine$UbiTweak;->isFinal()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
