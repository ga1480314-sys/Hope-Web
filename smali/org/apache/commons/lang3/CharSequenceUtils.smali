###### Class org.apache.commons.lang3.CharSequenceUtils (org.apache.commons.lang3.CharSequenceUtils)
.class public Lorg/apache/commons/lang3/CharSequenceUtils;
.super Ljava/lang/Object;
.source "CharSequenceUtils.java"


# static fields
.field private static final NOT_FOUND:I = -0x1

.field static final TO_STRING_LIMIT:I = 0x10


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 387
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static checkLaterThan1(Ljava/lang/CharSequence;Ljava/lang/CharSequence;II)Z
    .registers 8

    const/4 v0, 0x1

    sub-int/2addr p2, v0

    move v1, v0

    :goto_3
    if-gt v1, p2, :cond_25

    add-int v2, p3, v1

    .line 34
    invoke-interface {p0, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    invoke-interface {p1, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    if-ne v2, v3, :cond_23

    add-int v2, p3, p2

    invoke-interface {p0, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    invoke-interface {p1, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    if-eq v2, v3, :cond_1e

    goto :goto_23

    :cond_1e
    add-int/lit8 v1, v1, 0x1

    add-int/lit8 p2, p2, -0x1

    goto :goto_3

    :cond_23
    :goto_23
    const/4 p0, 0x0

    return p0

    :cond_25
    return v0
.end method

.method static indexOf(Ljava/lang/CharSequence;II)I
    .registers 11

    .line 113
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_b

    .line 114
    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Ljava/lang/String;->indexOf(II)I

    move-result p0

    return p0

    .line 116
    :cond_b
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x0

    if-gez p2, :cond_13

    move p2, v1

    :cond_13
    const/high16 v2, 0x10000

    const/4 v3, -0x1

    if-ge p1, v2, :cond_25

    :goto_18
    if-ge p2, v0, :cond_24

    .line 122
    invoke-interface {p0, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    if-ne v1, p1, :cond_21

    return p2

    :cond_21
    add-int/lit8 p2, p2, 0x1

    goto :goto_18

    :cond_24
    return v3

    :cond_25
    const v2, 0x10ffff

    if-gt p1, v2, :cond_48

    .line 130
    invoke-static {p1}, Ljava/lang/Character;->toChars(I)[C

    move-result-object p1

    :goto_2e
    const/4 v2, 0x1

    add-int/lit8 v4, v0, -0x1

    if-ge p2, v4, :cond_48

    .line 132
    invoke-interface {p0, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    add-int/lit8 v5, p2, 0x1

    .line 133
    invoke-interface {p0, v5}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v6

    .line 134
    aget-char v7, p1, v1

    if-ne v4, v7, :cond_46

    aget-char v2, p1, v2

    if-ne v6, v2, :cond_46

    return p2

    :cond_46
    move p2, v5

    goto :goto_2e

    :cond_48
    return v3
.end method

.method static indexOf(Ljava/lang/CharSequence;Ljava/lang/CharSequence;I)I
    .registers 4

    .line 50
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_f

    .line 51
    check-cast p0, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result p0

    return p0

    .line 53
    :cond_f
    instance-of v0, p0, Ljava/lang/StringBuilder;

    if-eqz v0, :cond_1e

    .line 54
    check-cast p0, Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;I)I

    move-result p0

    return p0

    .line 56
    :cond_1e
    instance-of v0, p0, Ljava/lang/StringBuffer;

    if-eqz v0, :cond_2d

    .line 57
    check-cast p0, Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuffer;->indexOf(Ljava/lang/String;I)I

    move-result p0

    return p0

    .line 59
    :cond_2d
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method static lastIndexOf(Ljava/lang/CharSequence;II)I
    .registers 8

    .line 246
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_b

    .line 247
    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Ljava/lang/String;->lastIndexOf(II)I

    move-result p0

    return p0

    .line 249
    :cond_b
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, -0x1

    if-gez p2, :cond_13

    return v1

    :cond_13
    if-lt p2, v0, :cond_17

    add-int/lit8 p2, v0, -0x1

    :cond_17
    const/high16 v2, 0x10000

    if-ge p1, v2, :cond_28

    :goto_1b
    if-ltz p2, :cond_27

    .line 258
    invoke-interface {p0, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    if-ne v0, p1, :cond_24

    return p2

    :cond_24
    add-int/lit8 p2, p2, -0x1

    goto :goto_1b

    :cond_27
    return v1

    :cond_28
    const v2, 0x10ffff

    if-gt p1, v2, :cond_4f

    .line 267
    invoke-static {p1}, Ljava/lang/Character;->toChars(I)[C

    move-result-object p1

    const/4 v2, 0x1

    sub-int/2addr v0, v2

    if-ne p2, v0, :cond_36

    return v1

    :cond_36
    :goto_36
    if-ltz p2, :cond_4f

    .line 273
    invoke-interface {p0, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    add-int/lit8 v3, p2, 0x1

    .line 274
    invoke-interface {p0, v3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    const/4 v4, 0x0

    .line 275
    aget-char v4, p1, v4

    if-ne v4, v0, :cond_4c

    aget-char v0, p1, v2

    if-ne v0, v3, :cond_4c

    return p2

    :cond_4c
    add-int/lit8 p2, p2, -0x1

    goto :goto_36

    :cond_4f
    return v1
.end method

.method static lastIndexOf(Ljava/lang/CharSequence;Ljava/lang/CharSequence;I)I
    .registers 7

    const/4 v0, -0x1

    if-eqz p1, :cond_97

    if-nez p0, :cond_7

    goto/16 :goto_97

    .line 154
    :cond_7
    instance-of v1, p1, Ljava/lang/String;

    if-eqz v1, :cond_32

    .line 155
    instance-of v1, p0, Ljava/lang/String;

    if-eqz v1, :cond_18

    .line 156
    check-cast p0, Ljava/lang/String;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;I)I

    move-result p0

    return p0

    .line 158
    :cond_18
    instance-of v1, p0, Ljava/lang/StringBuilder;

    if-eqz v1, :cond_25

    .line 159
    check-cast p0, Ljava/lang/StringBuilder;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->lastIndexOf(Ljava/lang/String;I)I

    move-result p0

    return p0

    .line 161
    :cond_25
    instance-of v1, p0, Ljava/lang/StringBuffer;

    if-eqz v1, :cond_32

    .line 162
    check-cast p0, Ljava/lang/StringBuffer;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuffer;->lastIndexOf(Ljava/lang/String;I)I

    move-result p0

    return p0

    .line 166
    :cond_32
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    .line 167
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-le p2, v1, :cond_3d

    move p2, v1

    :cond_3d
    if-ltz p2, :cond_97

    if-le v2, v1, :cond_42

    goto :goto_97

    :cond_42
    if-nez v2, :cond_45

    return p2

    :cond_45
    const/16 v3, 0x10

    if-gt v2, v3, :cond_76

    .line 182
    instance-of v3, p0, Ljava/lang/String;

    if-eqz v3, :cond_58

    .line 183
    check-cast p0, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;I)I

    move-result p0

    return p0

    .line 185
    :cond_58
    instance-of v3, p0, Ljava/lang/StringBuilder;

    if-eqz v3, :cond_67

    .line 186
    check-cast p0, Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->lastIndexOf(Ljava/lang/String;I)I

    move-result p0

    return p0

    .line 188
    :cond_67
    instance-of v3, p0, Ljava/lang/StringBuffer;

    if-eqz v3, :cond_76

    .line 189
    check-cast p0, Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuffer;->lastIndexOf(Ljava/lang/String;I)I

    move-result p0

    return p0

    :cond_76
    add-int v3, p2, v2

    if-le v3, v1, :cond_7c

    sub-int p2, v1, v2

    :cond_7c
    const/4 v1, 0x0

    .line 197
    invoke-interface {p1, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    .line 201
    :cond_81
    invoke-interface {p0, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    if-eq v3, v1, :cond_8c

    add-int/lit8 p2, p2, -0x1

    if-gez p2, :cond_81

    return v0

    .line 207
    :cond_8c
    invoke-static {p0, p1, v2, p2}, Lorg/apache/commons/lang3/CharSequenceUtils;->checkLaterThan1(Ljava/lang/CharSequence;Ljava/lang/CharSequence;II)Z

    move-result v3

    if-eqz v3, :cond_93

    return p2

    :cond_93
    add-int/lit8 p2, p2, -0x1

    if-gez p2, :cond_81

    :cond_97
    :goto_97
    return v0
.end method

.method static regionMatches(Ljava/lang/CharSequence;ZILjava/lang/CharSequence;II)Z
    .registers 13

    .line 296
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_17

    instance-of v0, p3, Ljava/lang/String;

    if-eqz v0, :cond_17

    .line 297
    move-object v1, p0

    check-cast v1, Ljava/lang/String;

    move-object v4, p3

    check-cast v4, Ljava/lang/String;

    move v2, p1

    move v3, p2

    move v5, p4

    move v6, p5

    invoke-virtual/range {v1 .. v6}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result p0

    return p0

    .line 304
    :cond_17
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    sub-int/2addr v0, p2

    .line 305
    invoke-interface {p3}, Ljava/lang/CharSequence;->length()I

    move-result v1

    sub-int/2addr v1, p4

    const/4 v2, 0x0

    if-ltz p2, :cond_5f

    if-ltz p4, :cond_5f

    if-gez p5, :cond_29

    goto :goto_5f

    :cond_29
    if-lt v0, p5, :cond_5f

    if-ge v1, p5, :cond_2e

    goto :goto_5f

    :cond_2e
    :goto_2e
    add-int/lit8 v0, p5, -0x1

    if-lez p5, :cond_5d

    add-int/lit8 p5, p2, 0x1

    .line 318
    invoke-interface {p0, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p2

    add-int/lit8 v1, p4, 0x1

    .line 319
    invoke-interface {p3, p4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p4

    if-ne p2, p4, :cond_41

    goto :goto_59

    :cond_41
    if-nez p1, :cond_44

    return v2

    .line 330
    :cond_44
    invoke-static {p2}, Ljava/lang/Character;->toUpperCase(C)C

    move-result p2

    .line 331
    invoke-static {p4}, Ljava/lang/Character;->toUpperCase(C)C

    move-result p4

    if-eq p2, p4, :cond_59

    .line 332
    invoke-static {p2}, Ljava/lang/Character;->toLowerCase(C)C

    move-result p2

    invoke-static {p4}, Ljava/lang/Character;->toLowerCase(C)C

    move-result p4

    if-eq p2, p4, :cond_59

    return v2

    :cond_59
    :goto_59
    move p2, p5

    move p5, v0

    move p4, v1

    goto :goto_2e

    :cond_5d
    const/4 p0, 0x1

    return p0

    :cond_5f
    :goto_5f
    return v2
.end method

.method public static subSequence(Ljava/lang/CharSequence;I)Ljava/lang/CharSequence;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    goto :goto_c

    .line 355
    :cond_4
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    invoke-interface {p0, p1, v0}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p0

    :goto_c
    return-object p0
.end method

.method public static toCharArray(Ljava/lang/CharSequence;)[C
    .registers 5

    .line 366
    invoke-static {p0}, Lorg/apache/commons/lang3/StringUtils;->length(Ljava/lang/CharSequence;)I

    move-result v0

    if-nez v0, :cond_9

    .line 368
    sget-object p0, Lorg/apache/commons/lang3/ArrayUtils;->EMPTY_CHAR_ARRAY:[C

    return-object p0

    .line 370
    :cond_9
    instance-of v1, p0, Ljava/lang/String;

    if-eqz v1, :cond_14

    .line 371
    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    return-object p0

    .line 373
    :cond_14
    new-array v1, v0, [C

    const/4 v2, 0x0

    :goto_17
    if-ge v2, v0, :cond_22

    .line 375
    invoke-interface {p0, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    aput-char v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_17

    :cond_22
    return-object v1
.end method
