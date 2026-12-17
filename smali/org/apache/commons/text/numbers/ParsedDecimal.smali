###### Class org.apache.commons.text.numbers.ParsedDecimal (org.apache.commons.text.numbers.ParsedDecimal)
.class final Lorg/apache/commons/text/numbers/ParsedDecimal;
.super Ljava/lang/Object;
.source "ParsedDecimal.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;
    }
.end annotation


# static fields
.field private static final DECIMAL_RADIX:I = 0xa

.field private static final DECIMAL_SEP_CHAR:C = '.'

.field private static final ENG_EXPONENT_MOD:I = 0x3

.field private static final EXPONENT_CHAR:C = 'E'

.field private static final MINUS_CHAR:C = '-'

.field private static final ROUND_CENTER:I = 0x5

.field private static final THOUSANDS_GROUP_SIZE:I = 0x3

.field private static final ZERO_CHAR:C = '0'


# instance fields
.field digitCount:I

.field final digits:[I

.field exponent:I

.field final negative:Z

.field private outputChars:[C

.field private outputIdx:I


# direct methods
.method private constructor <init>(Z[III)V
    .registers 5

    .line 254
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 255
    iput-boolean p1, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->negative:Z

    .line 256
    iput-object p2, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->digits:[I

    .line 257
    iput p3, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->digitCount:I

    .line 258
    iput p4, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->exponent:I

    return-void
.end method

.method private append(C)V
    .registers 5

    .line 266
    iget-object v0, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->outputChars:[C

    iget v1, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->outputIdx:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->outputIdx:I

    aput-char p1, v0, v1

    return-void
.end method

.method private append([C)V
    .registers 5

    .line 274
    array-length v0, p1

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v0, :cond_c

    aget-char v2, p1, v1

    .line 275
    invoke-direct {p0, v2}, Lorg/apache/commons/text/numbers/ParsedDecimal;->append(C)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_c
    return-void
.end method

.method private appendFraction(IILorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;)V
    .registers 8

    .line 287
    invoke-interface {p3}, Lorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;->getDigits()[C

    move-result-object v0

    const/4 v1, 0x0

    .line 288
    aget-char v2, v0, v1

    .line 290
    iget v3, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->digitCount:I

    if-ge p2, v3, :cond_28

    .line 291
    invoke-interface {p3}, Lorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;->getDecimalSeparator()C

    move-result p3

    invoke-direct {p0, p3}, Lorg/apache/commons/text/numbers/ParsedDecimal;->append(C)V

    :goto_12
    if-ge v1, p1, :cond_1a

    .line 295
    invoke-direct {p0, v2}, Lorg/apache/commons/text/numbers/ParsedDecimal;->append(C)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_12

    .line 299
    :cond_1a
    :goto_1a
    iget p1, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->digitCount:I

    if-ge p2, p1, :cond_38

    .line 300
    iget-object p1, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->digits:[I

    aget p1, p1, p2

    invoke-direct {p0, p1, v0}, Lorg/apache/commons/text/numbers/ParsedDecimal;->appendLocalizedDigit(I[C)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_1a

    .line 302
    :cond_28
    invoke-interface {p3}, Lorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;->isIncludeFractionPlaceholder()Z

    move-result p1

    if-eqz p1, :cond_38

    .line 303
    invoke-interface {p3}, Lorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;->getDecimalSeparator()C

    move-result p1

    invoke-direct {p0, p1}, Lorg/apache/commons/text/numbers/ParsedDecimal;->append(C)V

    .line 304
    invoke-direct {p0, v2}, Lorg/apache/commons/text/numbers/ParsedDecimal;->append(C)V

    :cond_38
    return-void
.end method

.method private appendLocalizedDigit(I[C)V
    .registers 3

    .line 315
    aget-char p1, p2, p1

    invoke-direct {p0, p1}, Lorg/apache/commons/text/numbers/ParsedDecimal;->append(C)V

    return-void
.end method

.method private appendWhole(ILorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;)I
    .registers 7

    .line 327
    invoke-direct {p0, p2}, Lorg/apache/commons/text/numbers/ParsedDecimal;->shouldIncludeMinus(Lorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 328
    invoke-interface {p2}, Lorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;->getMinusSign()C

    move-result v0

    invoke-direct {p0, v0}, Lorg/apache/commons/text/numbers/ParsedDecimal;->append(C)V

    .line 331
    :cond_d
    invoke-interface {p2}, Lorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;->getDigits()[C

    move-result-object p2

    const/4 v0, 0x0

    .line 332
    aget-char v1, p2, v0

    .line 334
    iget v2, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->digitCount:I

    invoke-static {p1, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    if-lez v2, :cond_34

    :goto_20
    if-ge v0, v2, :cond_2c

    .line 339
    iget-object v3, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->digits:[I

    aget v3, v3, v0

    invoke-direct {p0, v3, p2}, Lorg/apache/commons/text/numbers/ParsedDecimal;->appendLocalizedDigit(I[C)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_20

    :cond_2c
    :goto_2c
    if-ge v0, p1, :cond_37

    .line 343
    invoke-direct {p0, v1}, Lorg/apache/commons/text/numbers/ParsedDecimal;->append(C)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_2c

    .line 346
    :cond_34
    invoke-direct {p0, v1}, Lorg/apache/commons/text/numbers/ParsedDecimal;->append(C)V

    :cond_37
    return v2
.end method

.method private appendWholeGrouped(ILorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;)I
    .registers 9

    .line 361
    invoke-direct {p0, p2}, Lorg/apache/commons/text/numbers/ParsedDecimal;->shouldIncludeMinus(Lorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 362
    invoke-interface {p2}, Lorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;->getMinusSign()C

    move-result v0

    invoke-direct {p0, v0}, Lorg/apache/commons/text/numbers/ParsedDecimal;->append(C)V

    .line 365
    :cond_d
    invoke-interface {p2}, Lorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;->getDigits()[C

    move-result-object v0

    const/4 v1, 0x0

    .line 366
    aget-char v2, v0, v1

    .line 367
    invoke-interface {p2}, Lorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;->getGroupingSeparator()C

    move-result p2

    .line 369
    iget v3, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->digitCount:I

    invoke-static {p1, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    if-lez v3, :cond_4f

    move v4, p1

    :goto_25
    if-ge v1, v3, :cond_3c

    .line 375
    iget-object v5, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->digits:[I

    aget v5, v5, v1

    invoke-direct {p0, v5, v0}, Lorg/apache/commons/text/numbers/ParsedDecimal;->appendLocalizedDigit(I[C)V

    .line 376
    invoke-direct {p0, v4}, Lorg/apache/commons/text/numbers/ParsedDecimal;->requiresGroupingSeparatorAfterPosition(I)Z

    move-result v5

    if-eqz v5, :cond_37

    .line 377
    invoke-direct {p0, p2}, Lorg/apache/commons/text/numbers/ParsedDecimal;->append(C)V

    :cond_37
    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v4, v4, -0x1

    goto :goto_25

    :cond_3c
    :goto_3c
    if-ge v1, p1, :cond_52

    .line 382
    invoke-direct {p0, v2}, Lorg/apache/commons/text/numbers/ParsedDecimal;->append(C)V

    .line 383
    invoke-direct {p0, v4}, Lorg/apache/commons/text/numbers/ParsedDecimal;->requiresGroupingSeparatorAfterPosition(I)Z

    move-result v0

    if-eqz v0, :cond_4a

    .line 384
    invoke-direct {p0, p2}, Lorg/apache/commons/text/numbers/ParsedDecimal;->append(C)V

    :cond_4a
    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v4, v4, -0x1

    goto :goto_3c

    .line 388
    :cond_4f
    invoke-direct {p0, v2}, Lorg/apache/commons/text/numbers/ParsedDecimal;->append(C)V

    :cond_52
    return v3
.end method

.method private static digitValue(C)I
    .registers 1

    add-int/lit8 p0, p0, -0x30

    return p0
.end method

.method public static from(D)Lorg/apache/commons/text/numbers/ParsedDecimal;
    .registers 12

    .line 145
    invoke-static {p0, p1}, Ljava/lang/Double;->isFinite(D)Z

    move-result v0

    if-eqz v0, :cond_6b

    .line 156
    invoke-static {p0, p1}, Ljava/lang/Double;->toString(D)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    const/4 p1, 0x0

    .line 158
    aget-char v0, p0, p1

    const/16 v1, 0x2d

    const/4 v2, 0x1

    if-ne v0, v1, :cond_18

    move v0, v2

    goto :goto_19

    :cond_18
    move v0, p1

    .line 161
    :goto_19
    array-length v1, p0

    sub-int/2addr v1, v0

    sub-int/2addr v1, v2

    new-array v1, v1, [I

    move v4, p1

    move v5, v4

    move v6, v5

    move v7, v6

    move v3, v0

    .line 169
    :goto_23
    array-length v8, p0

    if-ge v3, v8, :cond_4f

    .line 170
    aget-char v8, p0, v3

    const/16 v9, 0x2e

    if-ne v8, v9, :cond_2f

    move v7, v2

    move v5, v4

    goto :goto_4c

    :cond_2f
    const/16 v9, 0x45

    if-ne v8, v9, :cond_34

    goto :goto_4f

    :cond_34
    const/16 v9, 0x30

    if-ne v8, v9, :cond_40

    if-lez v4, :cond_3b

    goto :goto_40

    :cond_3b
    if-eqz v7, :cond_4c

    add-int/lit8 v5, v5, -0x1

    goto :goto_4c

    .line 180
    :cond_40
    :goto_40
    invoke-static {v8}, Lorg/apache/commons/text/numbers/ParsedDecimal;->digitValue(C)I

    move-result v8

    add-int/lit8 v9, v4, 0x1

    .line 181
    aput v8, v1, v4

    if-lez v8, :cond_4b

    move v6, v9

    :cond_4b
    move v4, v9

    :cond_4c
    :goto_4c
    add-int/lit8 v3, v3, 0x1

    goto :goto_23

    :cond_4f
    :goto_4f
    if-lez v4, :cond_61

    .line 194
    array-length v4, p0

    if-ge v3, v4, :cond_59

    add-int/2addr v3, v2

    .line 195
    invoke-static {p0, v3}, Lorg/apache/commons/text/numbers/ParsedDecimal;->parseExponent([CI)I

    move-result p1

    :cond_59
    add-int/2addr p1, v5

    sub-int/2addr p1, v6

    .line 199
    new-instance p0, Lorg/apache/commons/text/numbers/ParsedDecimal;

    invoke-direct {p0, v0, v1, v6, p1}, Lorg/apache/commons/text/numbers/ParsedDecimal;-><init>(Z[III)V

    return-object p0

    .line 203
    :cond_61
    new-instance p0, Lorg/apache/commons/text/numbers/ParsedDecimal;

    new-array v1, v2, [I

    aput p1, v1, p1

    invoke-direct {p0, v0, v1, v2, p1}, Lorg/apache/commons/text/numbers/ParsedDecimal;-><init>(Z[III)V

    return-object p0

    .line 146
    :cond_6b
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Double is not finite"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private getDigitStringSize(ILorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;)I
    .registers 6

    .line 403
    iget v0, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->digitCount:I

    .line 404
    invoke-direct {p0, p2}, Lorg/apache/commons/text/numbers/ParsedDecimal;->shouldIncludeMinus(Lorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;)Z

    move-result v1

    if-eqz v1, :cond_a

    add-int/lit8 v0, v0, 0x1

    :cond_a
    const/4 v1, 0x1

    if-ge p1, v1, :cond_15

    .line 410
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    add-int/lit8 p1, p1, 0x2

    add-int/2addr v0, p1

    goto :goto_25

    .line 411
    :cond_15
    iget v2, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->digitCount:I

    if-lt p1, v2, :cond_24

    sub-int/2addr p1, v2

    add-int/2addr v0, p1

    .line 415
    invoke-interface {p2}, Lorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;->isIncludeFractionPlaceholder()Z

    move-result p1

    if-eqz p1, :cond_25

    add-int/lit8 v0, v0, 0x2

    goto :goto_25

    :cond_24
    add-int/2addr v0, v1

    :cond_25
    :goto_25
    return v0
.end method

.method private getPlainStringSize(ILorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;)I
    .registers 4

    .line 445
    invoke-direct {p0, p1, p2}, Lorg/apache/commons/text/numbers/ParsedDecimal;->getDigitStringSize(ILorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;)I

    move-result v0

    .line 448
    invoke-interface {p2}, Lorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;->isGroupThousands()Z

    move-result p2

    if-eqz p2, :cond_11

    if-lez p1, :cond_11

    add-int/lit8 p1, p1, -0x1

    .line 449
    div-int/lit8 p1, p1, 0x3

    add-int/2addr v0, p1

    :cond_11
    return v0
.end method

.method private outputString()Ljava/lang/String;
    .registers 3

    .line 496
    iget-object v0, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->outputChars:[C

    invoke-static {v0}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 497
    iput-object v1, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->outputChars:[C

    return-object v0
.end method

.method private static parseExponent([CI)I
    .registers 5

    .line 215
    aget-char v0, p0, p1

    const/16 v1, 0x2d

    const/4 v2, 0x0

    if-ne v0, v1, :cond_9

    const/4 v0, 0x1

    goto :goto_a

    :cond_9
    move v0, v2

    :goto_a
    if-eqz v0, :cond_d

    goto :goto_19

    .line 221
    :cond_d
    :goto_d
    array-length v1, p0

    if-ge p1, v1, :cond_1c

    mul-int/lit8 v2, v2, 0xa

    .line 222
    aget-char v1, p0, p1

    invoke-static {v1}, Lorg/apache/commons/text/numbers/ParsedDecimal;->digitValue(C)I

    move-result v1

    add-int/2addr v2, v1

    :goto_19
    add-int/lit8 p1, p1, 0x1

    goto :goto_d

    :cond_1c
    if-eqz v0, :cond_1f

    neg-int v2, v2

    :cond_1f
    return v2
.end method

.method private prepareOutput(I)V
    .registers 2

    .line 506
    new-array p1, p1, [C

    iput-object p1, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->outputChars:[C

    const/4 p1, 0x0

    .line 507
    iput p1, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->outputIdx:I

    return-void
.end method

.method private requiresGroupingSeparatorAfterPosition(I)Z
    .registers 3

    const/4 v0, 0x1

    if-le p1, v0, :cond_8

    .line 518
    rem-int/lit8 p1, p1, 0x3

    if-ne p1, v0, :cond_8

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method private roundUp(I)V
    .registers 7

    .line 550
    iget v0, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->digitCount:I

    sub-int/2addr v0, p1

    const/4 v1, 0x1

    sub-int/2addr p1, v1

    :goto_5
    if-ltz p1, :cond_18

    .line 553
    iget-object v2, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->digits:[I

    aget v3, v2, p1

    add-int/2addr v3, v1

    const/16 v4, 0xa

    if-ge v3, v4, :cond_13

    .line 557
    aput v3, v2, p1

    goto :goto_18

    :cond_13
    add-int/lit8 v0, v0, 0x1

    add-int/lit8 p1, p1, -0x1

    goto :goto_5

    :cond_18
    :goto_18
    if-gez p1, :cond_21

    .line 567
    iget p1, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->exponent:I

    add-int/2addr p1, v0

    invoke-direct {p0, v1, p1}, Lorg/apache/commons/text/numbers/ParsedDecimal;->setSingleDigitValue(II)V

    goto :goto_27

    .line 570
    :cond_21
    iget p1, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->digitCount:I

    sub-int/2addr p1, v0

    invoke-direct {p0, p1}, Lorg/apache/commons/text/numbers/ParsedDecimal;->truncate(I)V

    :goto_27
    return-void
.end method

.method private setSingleDigitValue(II)V
    .registers 5

    .line 581
    iget-object v0, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->digits:[I

    const/4 v1, 0x0

    aput p1, v0, v1

    const/4 p1, 0x1

    .line 582
    iput p1, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->digitCount:I

    .line 583
    iput p2, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->exponent:I

    return-void
.end method

.method private shouldIncludeExponent(ILorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;)Z
    .registers 3

    if-nez p1, :cond_b

    .line 594
    invoke-interface {p2}, Lorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;->isAlwaysIncludeExponent()Z

    move-result p1

    if-eqz p1, :cond_9

    goto :goto_b

    :cond_9
    const/4 p1, 0x0

    goto :goto_c

    :cond_b
    :goto_b
    const/4 p1, 0x1

    :goto_c
    return p1
.end method

.method private shouldIncludeMinus(Lorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;)Z
    .registers 3

    .line 604
    iget-boolean v0, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->negative:Z

    if-eqz v0, :cond_12

    invoke-interface {p1}, Lorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;->isSignedZero()Z

    move-result p1

    if-nez p1, :cond_10

    invoke-virtual {p0}, Lorg/apache/commons/text/numbers/ParsedDecimal;->isZero()Z

    move-result p1

    if-nez p1, :cond_12

    :cond_10
    const/4 p1, 0x1

    goto :goto_13

    :cond_12
    const/4 p1, 0x0

    :goto_13
    return p1
.end method

.method private shouldRoundUp(I)Z
    .registers 6

    .line 622
    iget-object v0, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->digits:[I

    aget v1, v0, p1

    const/4 v2, 0x1

    const/4 v3, 0x5

    if-gt v1, v3, :cond_18

    if-ne v1, v3, :cond_17

    .line 624
    iget v1, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->digitCount:I

    sub-int/2addr v1, v2

    if-lt p1, v1, :cond_18

    sub-int/2addr p1, v2

    aget p1, v0, p1

    rem-int/lit8 p1, p1, 0x2

    if-eqz p1, :cond_17

    goto :goto_18

    :cond_17
    const/4 v2, 0x0

    :cond_18
    :goto_18
    return v2
.end method

.method private toScientificString(ILorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;)Ljava/lang/String;
    .registers 11

    .line 697
    iget v0, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->digitCount:I

    iget v1, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->exponent:I

    add-int/2addr v0, v1

    sub-int/2addr v0, p1

    .line 698
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v1

    .line 699
    invoke-direct {p0, v0, p2}, Lorg/apache/commons/text/numbers/ParsedDecimal;->shouldIncludeExponent(ILorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;)Z

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-gez v0, :cond_14

    move v0, v4

    goto :goto_15

    :cond_14
    move v0, v3

    .line 704
    :goto_15
    invoke-direct {p0, p1, p2}, Lorg/apache/commons/text/numbers/ParsedDecimal;->getDigitStringSize(ILorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;)I

    move-result v5

    if-eqz v2, :cond_33

    if-lez v1, :cond_28

    int-to-double v6, v1

    .line 708
    invoke-static {v6, v7}, Ljava/lang/Math;->log10(D)D

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Math;->floor(D)D

    move-result-wide v6

    double-to-int v6, v6

    add-int/2addr v4, v6

    .line 711
    :cond_28
    invoke-interface {p2}, Lorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;->getExponentSeparatorChars()[C

    move-result-object v6

    array-length v6, v6

    add-int/2addr v6, v4

    add-int/2addr v5, v6

    if-eqz v0, :cond_33

    add-int/lit8 v5, v5, 0x1

    .line 717
    :cond_33
    invoke-direct {p0, v5}, Lorg/apache/commons/text/numbers/ParsedDecimal;->prepareOutput(I)V

    .line 720
    invoke-direct {p0, p1, p2}, Lorg/apache/commons/text/numbers/ParsedDecimal;->appendWhole(ILorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;)I

    move-result p1

    .line 721
    invoke-direct {p0, v3, p1, p2}, Lorg/apache/commons/text/numbers/ParsedDecimal;->appendFraction(IILorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;)V

    if-eqz v2, :cond_68

    .line 725
    invoke-interface {p2}, Lorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;->getExponentSeparatorChars()[C

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/apache/commons/text/numbers/ParsedDecimal;->append([C)V

    if-eqz v0, :cond_4f

    .line 728
    invoke-interface {p2}, Lorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;->getMinusSign()C

    move-result p1

    invoke-direct {p0, p1}, Lorg/apache/commons/text/numbers/ParsedDecimal;->append(C)V

    .line 734
    :cond_4f
    invoke-interface {p2}, Lorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;->getDigits()[C

    move-result-object p1

    add-int/lit8 p2, v5, -0x1

    .line 736
    :goto_55
    iget v0, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->outputIdx:I

    if-lt p2, v0, :cond_66

    .line 737
    iget-object v0, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->outputChars:[C

    rem-int/lit8 v2, v1, 0xa

    aget-char v2, p1, v2

    aput-char v2, v0, p2

    .line 738
    div-int/lit8 v1, v1, 0xa

    add-int/lit8 p2, p2, -0x1

    goto :goto_55

    .line 740
    :cond_66
    iput v5, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->outputIdx:I

    .line 743
    :cond_68
    invoke-direct {p0}, Lorg/apache/commons/text/numbers/ParsedDecimal;->outputString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private truncate(I)V
    .registers 4

    add-int/lit8 v0, p1, -0x1

    :goto_2
    if-lez v0, :cond_f

    .line 756
    iget-object v1, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->digits:[I

    aget v1, v1, v0

    if-nez v1, :cond_f

    add-int/lit8 p1, p1, -0x1

    add-int/lit8 v0, v0, -0x1

    goto :goto_2

    .line 760
    :cond_f
    iget v0, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->exponent:I

    iget v1, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->digitCount:I

    sub-int/2addr v1, p1

    add-int/2addr v0, v1

    iput v0, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->exponent:I

    .line 761
    iput p1, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->digitCount:I

    return-void
.end method


# virtual methods
.method public getExponent()I
    .registers 2

    .line 433
    iget v0, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->exponent:I

    return v0
.end method

.method public getScientificExponent()I
    .registers 3

    .line 462
    iget v0, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->digitCount:I

    iget v1, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->exponent:I

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, -0x1

    return v0
.end method

.method isZero()Z
    .registers 3

    .line 471
    iget-object v0, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->digits:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    if-nez v0, :cond_8

    const/4 v1, 0x1

    :cond_8
    return v1
.end method

.method public maxPrecision(I)V
    .registers 3

    if-lez p1, :cond_13

    .line 482
    iget v0, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->digitCount:I

    if-ge p1, v0, :cond_13

    .line 483
    invoke-direct {p0, p1}, Lorg/apache/commons/text/numbers/ParsedDecimal;->shouldRoundUp(I)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 484
    invoke-direct {p0, p1}, Lorg/apache/commons/text/numbers/ParsedDecimal;->roundUp(I)V

    goto :goto_13

    .line 486
    :cond_10
    invoke-direct {p0, p1}, Lorg/apache/commons/text/numbers/ParsedDecimal;->truncate(I)V

    :cond_13
    :goto_13
    return-void
.end method

.method public round(I)V
    .registers 4

    .line 528
    iget v0, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->exponent:I

    if-le p1, v0, :cond_1f

    .line 529
    iget v1, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->digitCount:I

    add-int/2addr v1, v0

    if-ge p1, v1, :cond_e

    sub-int/2addr v1, p1

    .line 533
    invoke-virtual {p0, v1}, Lorg/apache/commons/text/numbers/ParsedDecimal;->maxPrecision(I)V

    goto :goto_1f

    :cond_e
    const/4 v0, 0x0

    if-ne p1, v1, :cond_1c

    .line 534
    invoke-direct {p0, v0}, Lorg/apache/commons/text/numbers/ParsedDecimal;->shouldRoundUp(I)Z

    move-result v1

    if-eqz v1, :cond_1c

    const/4 v0, 0x1

    .line 536
    invoke-direct {p0, v0, p1}, Lorg/apache/commons/text/numbers/ParsedDecimal;->setSingleDigitValue(II)V

    goto :goto_1f

    .line 539
    :cond_1c
    invoke-direct {p0, v0, v0}, Lorg/apache/commons/text/numbers/ParsedDecimal;->setSingleDigitValue(II)V

    :cond_1f
    :goto_1f
    return-void
.end method

.method public toEngineeringString(Lorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;)Ljava/lang/String;
    .registers 4

    .line 642
    invoke-virtual {p0}, Lorg/apache/commons/text/numbers/ParsedDecimal;->getScientificExponent()I

    move-result v0

    const/4 v1, 0x3

    invoke-static {v0, v1}, Ljava/lang/Math;->floorMod(II)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    .line 643
    invoke-direct {p0, v0, p1}, Lorg/apache/commons/text/numbers/ParsedDecimal;->toScientificString(ILorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public toPlainString(Lorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;)Ljava/lang/String;
    .registers 5

    .line 657
    iget v0, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->digitCount:I

    iget v1, p0, Lorg/apache/commons/text/numbers/ParsedDecimal;->exponent:I

    add-int/2addr v0, v1

    const/4 v1, 0x1

    if-ge v0, v1, :cond_d

    .line 659
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v1

    goto :goto_e

    :cond_d
    const/4 v1, 0x0

    .line 662
    :goto_e
    invoke-direct {p0, v0, p1}, Lorg/apache/commons/text/numbers/ParsedDecimal;->getPlainStringSize(ILorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;)I

    move-result v2

    invoke-direct {p0, v2}, Lorg/apache/commons/text/numbers/ParsedDecimal;->prepareOutput(I)V

    .line 664
    invoke-interface {p1}, Lorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;->isGroupThousands()Z

    move-result v2

    if-eqz v2, :cond_20

    .line 665
    invoke-direct {p0, v0, p1}, Lorg/apache/commons/text/numbers/ParsedDecimal;->appendWholeGrouped(ILorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;)I

    move-result v0

    goto :goto_24

    .line 666
    :cond_20
    invoke-direct {p0, v0, p1}, Lorg/apache/commons/text/numbers/ParsedDecimal;->appendWhole(ILorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;)I

    move-result v0

    .line 668
    :goto_24
    invoke-direct {p0, v1, v0, p1}, Lorg/apache/commons/text/numbers/ParsedDecimal;->appendFraction(IILorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;)V

    .line 670
    invoke-direct {p0}, Lorg/apache/commons/text/numbers/ParsedDecimal;->outputString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public toScientificString(Lorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;)Ljava/lang/String;
    .registers 3

    const/4 v0, 0x1

    .line 685
    invoke-direct {p0, v0, p1}, Lorg/apache/commons/text/numbers/ParsedDecimal;->toScientificString(ILorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.commons.text.numbers.ParsedDecimal.FormatOptions (org.apache.commons.text.numbers.ParsedDecimal$FormatOptions)
.class interface abstract Lorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;
.super Ljava/lang/Object;
.source "ParsedDecimal.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/text/numbers/ParsedDecimal;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "FormatOptions"
.end annotation


# virtual methods
.method public abstract getDecimalSeparator()C
.end method

.method public abstract getDigits()[C
.end method

.method public abstract getExponentSeparatorChars()[C
.end method

.method public abstract getGroupingSeparator()C
.end method

.method public abstract getMinusSign()C
.end method

.method public abstract isAlwaysIncludeExponent()Z
.end method

.method public abstract isGroupThousands()Z
.end method

.method public abstract isIncludeFractionPlaceholder()Z
.end method

.method public abstract isSignedZero()Z
.end method
