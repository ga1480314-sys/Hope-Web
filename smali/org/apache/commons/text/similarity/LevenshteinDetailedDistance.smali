###### Class org.apache.commons.text.similarity.LevenshteinDetailedDistance (org.apache.commons.text.similarity.LevenshteinDetailedDistance)
.class public Lorg/apache/commons/text/similarity/LevenshteinDetailedDistance;
.super Ljava/lang/Object;
.source "LevenshteinDetailedDistance.java"

# interfaces
.implements Lorg/apache/commons/text/similarity/EditDistance;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/apache/commons/text/similarity/EditDistance<",
        "Lorg/apache/commons/text/similarity/LevenshteinResults;",
        ">;"
    }
.end annotation


# static fields
.field private static final DEFAULT_INSTANCE:Lorg/apache/commons/text/similarity/LevenshteinDetailedDistance;


# instance fields
.field private final threshold:Ljava/lang/Integer;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 37
    new-instance v0, Lorg/apache/commons/text/similarity/LevenshteinDetailedDistance;

    invoke-direct {v0}, Lorg/apache/commons/text/similarity/LevenshteinDetailedDistance;-><init>()V

    sput-object v0, Lorg/apache/commons/text/similarity/LevenshteinDetailedDistance;->DEFAULT_INSTANCE:Lorg/apache/commons/text/similarity/LevenshteinDetailedDistance;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    .line 457
    invoke-direct {p0, v0}, Lorg/apache/commons/text/similarity/LevenshteinDetailedDistance;-><init>(Ljava/lang/Integer;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Integer;)V
    .registers 3

    .line 467
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_14

    .line 468
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ltz v0, :cond_c

    goto :goto_14

    .line 469
    :cond_c
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Threshold must not be negative"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 471
    :cond_14
    :goto_14
    iput-object p1, p0, Lorg/apache/commons/text/similarity/LevenshteinDetailedDistance;->threshold:Ljava/lang/Integer;

    return-void
.end method

.method private static findDetailedResults(Ljava/lang/CharSequence;Ljava/lang/CharSequence;[[IZ)Lorg/apache/commons/text/similarity/LevenshteinResults;
    .registers 19

    .line 60
    invoke-interface/range {p1 .. p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    .line 61
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    move v5, v4

    :cond_c
    :goto_c
    if-ltz v0, :cond_8e

    if-ltz v1, :cond_8e

    const/4 v6, -0x1

    if-nez v1, :cond_15

    move v7, v6

    goto :goto_1b

    .line 75
    :cond_15
    aget-object v7, p2, v0

    add-int/lit8 v8, v1, -0x1

    aget v7, v7, v8

    :goto_1b
    if-nez v0, :cond_1f

    move v8, v6

    goto :goto_25

    :cond_1f
    add-int/lit8 v8, v0, -0x1

    .line 80
    aget-object v8, p2, v8

    aget v8, v8, v1

    :goto_25
    if-lez v0, :cond_32

    if-lez v1, :cond_32

    add-int/lit8 v9, v0, -0x1

    .line 83
    aget-object v9, p2, v9

    add-int/lit8 v10, v1, -0x1

    aget v9, v9, v10

    goto :goto_33

    :cond_32
    move v9, v6

    :goto_33
    if-ne v7, v6, :cond_3b

    if-ne v8, v6, :cond_3b

    if-ne v9, v6, :cond_3b

    goto/16 :goto_8e

    .line 90
    :cond_3b
    aget-object v10, p2, v0

    aget v10, v10, v1

    if-lez v1, :cond_59

    if-lez v0, :cond_59

    add-int/lit8 v11, v1, -0x1

    move-object v12, p0

    .line 94
    invoke-interface {p0, v11}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v11

    add-int/lit8 v13, v0, -0x1

    move-object/from16 v14, p1

    invoke-interface {v14, v13}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v13

    if-ne v11, v13, :cond_5c

    :goto_54
    add-int/lit8 v1, v1, -0x1

    add-int/lit8 v0, v0, -0x1

    goto :goto_c

    :cond_59
    move-object v12, p0

    move-object/from16 v14, p1

    :cond_5c
    add-int/lit8 v11, v10, -0x1

    const/4 v13, 0x1

    if-ne v11, v7, :cond_65

    if-gt v10, v9, :cond_65

    if-le v10, v8, :cond_69

    :cond_65
    if-ne v9, v6, :cond_76

    if-ne v8, v6, :cond_76

    :cond_69
    add-int/lit8 v1, v1, -0x1

    if-eqz p3, :cond_71

    :cond_6d
    add-int/lit8 v4, v4, 0x1

    move v6, v2

    goto :goto_87

    :cond_71
    :goto_71
    add-int/lit8 v3, v3, 0x1

    move v6, v13

    move v13, v2

    goto :goto_87

    :cond_76
    if-ne v11, v8, :cond_7c

    if-gt v10, v9, :cond_7c

    if-le v10, v7, :cond_80

    :cond_7c
    if-ne v9, v6, :cond_85

    if-ne v7, v6, :cond_85

    :cond_80
    add-int/lit8 v0, v0, -0x1

    if-eqz p3, :cond_6d

    goto :goto_71

    :cond_85
    move v6, v2

    move v13, v6

    :goto_87
    if-nez v13, :cond_c

    if-nez v6, :cond_c

    add-int/lit8 v5, v5, 0x1

    goto :goto_54

    .line 132
    :cond_8e
    :goto_8e
    new-instance v0, Lorg/apache/commons/text/similarity/LevenshteinResults;

    add-int v1, v4, v3

    add-int/2addr v1, v5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v0, v1, v2, v3, v4}, Lorg/apache/commons/text/similarity/LevenshteinResults;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;)V

    return-object v0
.end method

.method public static getDefaultInstance()Lorg/apache/commons/text/similarity/LevenshteinDetailedDistance;
    .registers 1

    .line 141
    sget-object v0, Lorg/apache/commons/text/similarity/LevenshteinDetailedDistance;->DEFAULT_INSTANCE:Lorg/apache/commons/text/similarity/LevenshteinDetailedDistance;

    return-object v0
.end method

.method private static limitedCompare(Ljava/lang/CharSequence;Ljava/lang/CharSequence;I)Lorg/apache/commons/text/similarity/LevenshteinResults;
    .registers 20

    move/from16 v0, p2

    if-eqz p0, :cond_16c

    if-eqz p1, :cond_16c

    if-ltz v0, :cond_164

    .line 235
    invoke-interface/range {p0 .. p0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    .line 236
    invoke-interface/range {p1 .. p1}, Ljava/lang/CharSequence;->length()I

    move-result v2

    const/4 v3, -0x1

    const/4 v4, 0x0

    if-nez v1, :cond_42

    if-gt v2, v0, :cond_2c

    .line 240
    new-instance v0, Lorg/apache/commons/text/similarity/LevenshteinResults;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v0, v1, v2, v3, v4}, Lorg/apache/commons/text/similarity/LevenshteinResults;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;)V

    goto :goto_41

    :cond_2c
    new-instance v0, Lorg/apache/commons/text/similarity/LevenshteinResults;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v0, v1, v2, v3, v4}, Lorg/apache/commons/text/similarity/LevenshteinResults;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;)V

    :goto_41
    return-object v0

    :cond_42
    if-nez v2, :cond_72

    if-gt v1, v0, :cond_5c

    .line 243
    new-instance v0, Lorg/apache/commons/text/similarity/LevenshteinResults;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v0, v2, v3, v1, v4}, Lorg/apache/commons/text/similarity/LevenshteinResults;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;)V

    goto :goto_71

    :cond_5c
    new-instance v0, Lorg/apache/commons/text/similarity/LevenshteinResults;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v0, v1, v2, v3, v4}, Lorg/apache/commons/text/similarity/LevenshteinResults;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;)V

    :goto_71
    return-object v0

    :cond_72
    const/4 v5, 0x1

    if-le v1, v2, :cond_81

    .line 253
    invoke-interface/range {p0 .. p0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    move v7, v1

    move v6, v2

    move v8, v5

    move-object/from16 v2, p0

    move-object/from16 v1, p1

    goto :goto_88

    :cond_81
    move v6, v1

    move v7, v2

    move v8, v4

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    :goto_88
    add-int/lit8 v9, v6, 0x1

    .line 257
    new-array v10, v9, [I

    .line 258
    new-array v11, v9, [I

    add-int/lit8 v12, v7, 0x1

    const/4 v13, 0x2

    new-array v13, v13, [I

    aput v9, v13, v5

    aput v12, v13, v4

    .line 260
    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v12, v13}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, [[I

    move v13, v4

    :goto_a0
    if-gt v13, v6, :cond_a9

    .line 264
    aget-object v14, v12, v4

    aput v13, v14, v13

    add-int/lit8 v13, v13, 0x1

    goto :goto_a0

    :cond_a9
    move v13, v4

    :goto_aa
    if-gt v13, v7, :cond_b3

    .line 267
    aget-object v14, v12, v13

    aput v13, v14, v4

    add-int/lit8 v13, v13, 0x1

    goto :goto_aa

    .line 271
    :cond_b3
    invoke-static {v6, v0}, Ljava/lang/Math;->min(II)I

    move-result v13

    add-int/2addr v13, v5

    move v14, v4

    :goto_b9
    if-ge v14, v13, :cond_c0

    .line 273
    aput v14, v10, v14

    add-int/lit8 v14, v14, 0x1

    goto :goto_b9

    :cond_c0
    const v14, 0x7fffffff

    .line 277
    invoke-static {v10, v13, v9, v14}, Ljava/util/Arrays;->fill([IIII)V

    .line 278
    invoke-static {v11, v14}, Ljava/util/Arrays;->fill([II)V

    move v9, v5

    :goto_ca
    if-gt v9, v7, :cond_143

    add-int/lit8 v13, v9, -0x1

    .line 282
    invoke-interface {v2, v13}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v13

    .line 283
    aput v9, v11, v4

    sub-int v15, v9, v0

    .line 286
    invoke-static {v5, v15}, Ljava/lang/Math;->max(II)I

    move-result v15

    sub-int v5, v14, v0

    if-le v9, v5, :cond_e0

    move v5, v6

    goto :goto_e6

    :cond_e0
    add-int v5, v9, v0

    .line 287
    invoke-static {v6, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    :goto_e6
    if-le v15, v5, :cond_fe

    .line 292
    new-instance v0, Lorg/apache/commons/text/similarity/LevenshteinResults;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v0, v1, v2, v3, v4}, Lorg/apache/commons/text/similarity/LevenshteinResults;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;)V

    return-object v0

    :cond_fe
    const/4 v4, 0x1

    if-le v15, v4, :cond_105

    add-int/lit8 v4, v15, -0x1

    .line 297
    aput v14, v11, v4

    :cond_105
    :goto_105
    if-gt v15, v5, :cond_134

    add-int/lit8 v4, v15, -0x1

    .line 302
    invoke-interface {v1, v4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v14

    if-ne v14, v13, :cond_115

    .line 304
    aget v4, v10, v4

    aput v4, v11, v15

    const/4 v4, 0x1

    goto :goto_127

    .line 307
    :cond_115
    aget v14, v11, v4

    aget v3, v10, v15

    invoke-static {v14, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    aget v4, v10, v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/4 v4, 0x1

    add-int/2addr v3, v4

    aput v3, v11, v15

    .line 309
    :goto_127
    aget-object v3, v12, v9

    aget v14, v11, v15

    aput v14, v3, v15

    add-int/lit8 v15, v15, 0x1

    const/4 v3, -0x1

    const v14, 0x7fffffff

    goto :goto_105

    :cond_134
    const/4 v4, 0x1

    add-int/lit8 v9, v9, 0x1

    move v5, v4

    const/4 v3, -0x1

    const/4 v4, 0x0

    const v14, 0x7fffffff

    move-object/from16 v16, v11

    move-object v11, v10

    move-object/from16 v10, v16

    goto :goto_ca

    .line 319
    :cond_143
    aget v3, v10, v6

    if-gt v3, v0, :cond_14c

    .line 320
    invoke-static {v1, v2, v12, v8}, Lorg/apache/commons/text/similarity/LevenshteinDetailedDistance;->findDetailedResults(Ljava/lang/CharSequence;Ljava/lang/CharSequence;[[IZ)Lorg/apache/commons/text/similarity/LevenshteinResults;

    move-result-object v0

    return-object v0

    .line 322
    :cond_14c
    new-instance v0, Lorg/apache/commons/text/similarity/LevenshteinResults;

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {v0, v1, v3, v4, v2}, Lorg/apache/commons/text/similarity/LevenshteinResults;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;)V

    return-object v0

    .line 182
    :cond_164
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Threshold must not be negative"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 179
    :cond_16c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "CharSequences must not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static unlimitedCompare(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Lorg/apache/commons/text/similarity/LevenshteinResults;
    .registers 20

    if-eqz p0, :cond_c9

    if-eqz p1, :cond_c9

    .line 379
    invoke-interface/range {p0 .. p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    .line 380
    invoke-interface/range {p1 .. p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const/4 v2, 0x0

    if-nez v0, :cond_25

    .line 383
    new-instance v0, Lorg/apache/commons/text/similarity/LevenshteinResults;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {v0, v3, v1, v4, v2}, Lorg/apache/commons/text/similarity/LevenshteinResults;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;)V

    return-object v0

    :cond_25
    if-nez v1, :cond_3d

    .line 386
    new-instance v1, Lorg/apache/commons/text/similarity/LevenshteinResults;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {v1, v3, v4, v0, v2}, Lorg/apache/commons/text/similarity/LevenshteinResults;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;)V

    return-object v1

    :cond_3d
    const/4 v3, 0x1

    if-le v0, v1, :cond_4c

    .line 395
    invoke-interface/range {p0 .. p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    move v5, v0

    move v4, v1

    move v6, v3

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    goto :goto_53

    :cond_4c
    move v4, v0

    move v5, v1

    move v6, v2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    :goto_53
    add-int/lit8 v7, v4, 0x1

    .line 399
    new-array v8, v7, [I

    .line 400
    new-array v9, v7, [I

    add-int/lit8 v10, v5, 0x1

    const/4 v11, 0x2

    new-array v11, v11, [I

    aput v7, v11, v3

    aput v10, v11, v2

    .line 402
    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v7, v11}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [[I

    move v10, v2

    :goto_6b
    if-gt v10, v4, :cond_74

    .line 406
    aget-object v11, v7, v2

    aput v10, v11, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_6b

    :cond_74
    move v10, v2

    :goto_75
    if-gt v10, v5, :cond_7e

    .line 409
    aget-object v11, v7, v10

    aput v10, v11, v2

    add-int/lit8 v10, v10, 0x1

    goto :goto_75

    :cond_7e
    move v10, v2

    :goto_7f
    if-gt v10, v4, :cond_86

    .line 420
    aput v10, v8, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_7f

    :cond_86
    move v10, v3

    :goto_87
    move-object/from16 v17, v9

    move-object v9, v8

    move-object/from16 v8, v17

    if-gt v10, v5, :cond_c4

    add-int/lit8 v11, v10, -0x1

    .line 424
    invoke-interface {v1, v11}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v11

    .line 425
    aput v10, v8, v2

    move v12, v3

    :goto_97
    if-gt v12, v4, :cond_c0

    add-int/lit8 v13, v12, -0x1

    .line 428
    invoke-interface {v0, v13}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v14

    if-ne v14, v11, :cond_a3

    move v14, v2

    goto :goto_a4

    :cond_a3
    move v14, v3

    .line 430
    :goto_a4
    aget v15, v8, v13

    add-int/2addr v15, v3

    aget v16, v9, v12

    add-int/lit8 v2, v16, 0x1

    invoke-static {v15, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    aget v13, v9, v13

    add-int/2addr v13, v14

    invoke-static {v2, v13}, Ljava/lang/Math;->min(II)I

    move-result v2

    aput v2, v8, v12

    .line 432
    aget-object v13, v7, v10

    aput v2, v13, v12

    add-int/lit8 v12, v12, 0x1

    const/4 v2, 0x0

    goto :goto_97

    :cond_c0
    add-int/lit8 v10, v10, 0x1

    const/4 v2, 0x0

    goto :goto_87

    .line 440
    :cond_c4
    invoke-static {v0, v1, v7, v6}, Lorg/apache/commons/text/similarity/LevenshteinDetailedDistance;->findDetailedResults(Ljava/lang/CharSequence;Ljava/lang/CharSequence;[[IZ)Lorg/apache/commons/text/similarity/LevenshteinResults;

    move-result-object v0

    return-object v0

    .line 359
    :cond_c9
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "CharSequences must not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public bridge synthetic apply(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/Object;
    .registers 3

    .line 32
    invoke-virtual {p0, p1, p2}, Lorg/apache/commons/text/similarity/LevenshteinDetailedDistance;->apply(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Lorg/apache/commons/text/similarity/LevenshteinResults;

    move-result-object p1

    return-object p1
.end method

.method public apply(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Lorg/apache/commons/text/similarity/LevenshteinResults;
    .registers 4

    .line 508
    iget-object v0, p0, Lorg/apache/commons/text/similarity/LevenshteinDetailedDistance;->threshold:Ljava/lang/Integer;

    if-eqz v0, :cond_d

    .line 509
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {p1, p2, v0}, Lorg/apache/commons/text/similarity/LevenshteinDetailedDistance;->limitedCompare(Ljava/lang/CharSequence;Ljava/lang/CharSequence;I)Lorg/apache/commons/text/similarity/LevenshteinResults;

    move-result-object p1

    return-object p1

    .line 511
    :cond_d
    invoke-static {p1, p2}, Lorg/apache/commons/text/similarity/LevenshteinDetailedDistance;->unlimitedCompare(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Lorg/apache/commons/text/similarity/LevenshteinResults;

    move-result-object p1

    return-object p1
.end method

.method public getThreshold()Ljava/lang/Integer;
    .registers 2

    .line 520
    iget-object v0, p0, Lorg/apache/commons/text/similarity/LevenshteinDetailedDistance;->threshold:Ljava/lang/Integer;

    return-object v0
.end method
