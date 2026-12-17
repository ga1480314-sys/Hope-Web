###### Class org.apache.commons.text.CaseUtils (org.apache.commons.text.CaseUtils)
.class public Lorg/apache/commons/text/CaseUtils;
.super Ljava/lang/Object;
.source "CaseUtils.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 127
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static varargs toCamelCase(Ljava/lang/String;Z[C)Ljava/lang/String;
    .registers 11

    .line 70
    invoke-static {p0}, Lorg/apache/commons/lang3/StringUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-object p0

    .line 73
    :cond_7
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 74
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 75
    new-array v1, v0, [I

    .line 77
    invoke-static {p2}, Lorg/apache/commons/text/CaseUtils;->toDelimiterSet([C)Ljava/util/Set;

    move-result-object p2

    const/4 v2, 0x0

    move v5, p1

    move v3, v2

    move v4, v3

    :goto_19
    if-ge v3, v0, :cond_56

    .line 80
    invoke-virtual {p0, v3}, Ljava/lang/String;->codePointAt(I)I

    move-result v6

    .line 82
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {p2, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_34

    if-eqz v4, :cond_2d

    const/4 v5, 0x1

    goto :goto_2e

    :cond_2d
    move v5, v2

    .line 84
    :goto_2e
    invoke-static {v6}, Ljava/lang/Character;->charCount(I)I

    move-result v6

    add-int/2addr v3, v6

    goto :goto_19

    :cond_34
    if-nez v5, :cond_46

    if-nez v4, :cond_3b

    if-eqz p1, :cond_3b

    goto :goto_46

    :cond_3b
    add-int/lit8 v7, v4, 0x1

    .line 91
    aput v6, v1, v4

    .line 92
    invoke-static {v6}, Ljava/lang/Character;->charCount(I)I

    move-result v4

    add-int/2addr v3, v4

    move v4, v7

    goto :goto_19

    .line 86
    :cond_46
    :goto_46
    invoke-static {v6}, Ljava/lang/Character;->toTitleCase(I)I

    move-result v5

    add-int/lit8 v6, v4, 0x1

    .line 87
    aput v5, v1, v4

    .line 88
    invoke-static {v5}, Ljava/lang/Character;->charCount(I)I

    move-result v4

    add-int/2addr v3, v4

    move v5, v2

    move v4, v6

    goto :goto_19

    .line 96
    :cond_56
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v1, v2, v4}, Ljava/lang/String;-><init>([III)V

    return-object p0
.end method

.method private static toDelimiterSet([C)Ljava/util/Set;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([C)",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 107
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    const/4 v1, 0x1

    new-array v1, v1, [C

    const/16 v2, 0x20

    const/4 v3, 0x0

    aput-char v2, v1, v3

    .line 108
    invoke-static {v1, v3}, Ljava/lang/Character;->codePointAt([CI)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 109
    invoke-static {p0}, Lorg/apache/commons/lang3/ArrayUtils;->isEmpty([C)Z

    move-result v1

    if-eqz v1, :cond_1f

    return-object v0

    .line 113
    :cond_1f
    :goto_1f
    array-length v1, p0

    if-ge v3, v1, :cond_30

    .line 114
    invoke-static {p0, v3}, Ljava/lang/Character;->codePointAt([CI)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_1f

    :cond_30
    return-object v0
.end method
