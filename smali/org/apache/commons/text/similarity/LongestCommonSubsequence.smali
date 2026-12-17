###### Class org.apache.commons.text.similarity.LongestCommonSubsequence (org.apache.commons.text.similarity.LongestCommonSubsequence)
.class public Lorg/apache/commons/text/similarity/LongestCommonSubsequence;
.super Ljava/lang/Object;
.source "LongestCommonSubsequence.java"

# interfaces
.implements Lorg/apache/commons/text/similarity/SimilarityScore;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/apache/commons/text/similarity/SimilarityScore<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static algorithmB(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)[I
    .registers 12

    .line 67
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    .line 68
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    add-int/lit8 v2, v1, 0x1

    const/4 v3, 0x2

    new-array v4, v3, [I

    const/4 v5, 0x1

    aput v2, v4, v5

    const/4 v2, 0x0

    aput v3, v4, v2

    .line 71
    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v3, v4}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[I

    move v4, v5

    :goto_1c
    if-gt v4, v0, :cond_55

    .line 79
    aget-object v6, v3, v2

    .line 80
    aget-object v7, v3, v5

    aput-object v7, v3, v2

    .line 81
    aput-object v6, v3, v5

    move v6, v5

    :goto_27
    if-gt v6, v1, :cond_52

    add-int/lit8 v7, v4, -0x1

    .line 84
    invoke-interface {p0, v7}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v7

    add-int/lit8 v8, v6, -0x1

    invoke-interface {p1, v8}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v9

    if-ne v7, v9, :cond_41

    .line 85
    aget-object v7, v3, v5

    aget-object v9, v3, v2

    aget v8, v9, v8

    add-int/2addr v8, v5

    aput v8, v7, v6

    goto :goto_4f

    .line 87
    :cond_41
    aget-object v7, v3, v5

    aget v8, v7, v8

    aget-object v9, v3, v2

    aget v9, v9, v6

    invoke-static {v8, v9}, Ljava/lang/Math;->max(II)I

    move-result v8

    aput v8, v7, v6

    :goto_4f
    add-int/lit8 v6, v6, 0x1

    goto :goto_27

    :cond_52
    add-int/lit8 v4, v4, 0x1

    goto :goto_1c

    .line 94
    :cond_55
    aget-object p0, v3, v5

    return-object p0
.end method

.method private static algorithmC(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    .registers 13

    .line 109
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    .line 110
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    .line 112
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v0, v4, :cond_24

    .line 115
    invoke-interface {p0, v3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p0

    :goto_15
    if-ge v3, v1, :cond_6b

    .line 117
    invoke-interface {p1, v3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    if-ne p0, v0, :cond_21

    .line 118
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_6b

    :cond_21
    add-int/lit8 v3, v3, 0x1

    goto :goto_15

    :cond_24
    if-lez v1, :cond_6b

    if-le v0, v4, :cond_6b

    .line 123
    div-int/lit8 v4, v0, 0x2

    .line 125
    invoke-interface {p0, v3, v4}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v5

    .line 126
    invoke-interface {p0, v4, v0}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p0

    .line 129
    invoke-static {v5, p1}, Lorg/apache/commons/text/similarity/LongestCommonSubsequence;->algorithmB(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)[I

    move-result-object v0

    .line 130
    invoke-static {p0}, Lorg/apache/commons/text/similarity/LongestCommonSubsequence;->reverse(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    invoke-static {p1}, Lorg/apache/commons/text/similarity/LongestCommonSubsequence;->reverse(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Lorg/apache/commons/text/similarity/LongestCommonSubsequence;->algorithmB(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)[I

    move-result-object v4

    move v6, v3

    move v7, v6

    move v8, v7

    :goto_45
    if-gt v6, v1, :cond_55

    .line 136
    aget v9, v0, v6

    sub-int v10, v1, v6

    aget v10, v4, v10

    add-int/2addr v9, v10

    if-ge v8, v9, :cond_52

    move v7, v6

    move v8, v9

    :cond_52
    add-int/lit8 v6, v6, 0x1

    goto :goto_45

    .line 144
    :cond_55
    invoke-interface {p1, v3, v7}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v5, v0}, Lorg/apache/commons/text/similarity/LongestCommonSubsequence;->algorithmC(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 145
    invoke-interface {p1, v7, v1}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-static {p0, p1}, Lorg/apache/commons/text/similarity/LongestCommonSubsequence;->algorithmC(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 148
    :cond_6b
    :goto_6b
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static reverse(Ljava/lang/CharSequence;)Ljava/lang/String;
    .registers 2

    .line 153
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/CharSequence;)V

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->reverse()Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public apply(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/Integer;
    .registers 5

    if-eqz p1, :cond_2f

    if-eqz p2, :cond_2f

    .line 182
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    .line 183
    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-eqz v0, :cond_29

    if-nez v1, :cond_11

    goto :goto_29

    :cond_11
    if-ge v0, v1, :cond_1e

    .line 192
    invoke-static {p2, p1}, Lorg/apache/commons/text/similarity/LongestCommonSubsequence;->algorithmB(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)[I

    move-result-object p1

    aget p1, p1, v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    .line 194
    :cond_1e
    invoke-static {p1, p2}, Lorg/apache/commons/text/similarity/LongestCommonSubsequence;->algorithmB(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)[I

    move-result-object p1

    aget p1, p1, v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :cond_29
    :goto_29
    const/4 p1, 0x0

    .line 187
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    .line 179
    :cond_2f
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Inputs must not be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public bridge synthetic apply(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/Object;
    .registers 3

    .line 52
    invoke-virtual {p0, p1, p2}, Lorg/apache/commons/text/similarity/LongestCommonSubsequence;->apply(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public logestCommonSubsequence(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 223
    invoke-virtual {p0, p1, p2}, Lorg/apache/commons/text/similarity/LongestCommonSubsequence;->longestCommonSubsequence(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method

.method public longestCommonSubsequence(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .registers 5

    if-eqz p1, :cond_20

    if-eqz p2, :cond_20

    .line 261
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    .line 262
    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-eqz v0, :cond_1d

    if-nez v1, :cond_11

    goto :goto_1d

    :cond_11
    if-ge v0, v1, :cond_18

    .line 271
    invoke-static {p2, p1}, Lorg/apache/commons/text/similarity/LongestCommonSubsequence;->algorithmC(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 273
    :cond_18
    invoke-static {p1, p2}, Lorg/apache/commons/text/similarity/LongestCommonSubsequence;->algorithmC(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1d
    :goto_1d
    const-string p1, ""

    return-object p1

    .line 258
    :cond_20
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Inputs must not be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public longestCommonSubstringLengthArray(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)[[I
    .registers 12
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 290
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    add-int/2addr v2, v1

    const/4 v3, 0x2

    new-array v3, v3, [I

    aput v2, v3, v1

    const/4 v2, 0x0

    aput v0, v3, v2

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v0, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[I

    move v3, v2

    .line 291
    :goto_1c
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-ge v3, v4, :cond_65

    move v4, v2

    .line 292
    :goto_23
    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-ge v4, v5, :cond_62

    if-nez v3, :cond_2f

    .line 294
    aget-object v5, v0, v3

    aput v2, v5, v4

    :cond_2f
    if-nez v4, :cond_35

    .line 297
    aget-object v5, v0, v3

    aput v2, v5, v4

    .line 299
    :cond_35
    invoke-interface {p1, v3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v5

    invoke-interface {p2, v4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v6

    if-ne v5, v6, :cond_4d

    add-int/lit8 v5, v3, 0x1

    .line 300
    aget-object v5, v0, v5

    add-int/lit8 v6, v4, 0x1

    aget-object v7, v0, v3

    aget v7, v7, v4

    add-int/2addr v7, v1

    aput v7, v5, v6

    goto :goto_5f

    :cond_4d
    add-int/lit8 v5, v3, 0x1

    .line 302
    aget-object v5, v0, v5

    add-int/lit8 v6, v4, 0x1

    aget v7, v5, v4

    aget-object v8, v0, v3

    aget v8, v8, v6

    invoke-static {v7, v8}, Ljava/lang/Math;->max(II)I

    move-result v7

    aput v7, v5, v6

    :goto_5f
    add-int/lit8 v4, v4, 0x1

    goto :goto_23

    :cond_62
    add-int/lit8 v3, v3, 0x1

    goto :goto_1c

    :cond_65
    return-object v0
.end method
