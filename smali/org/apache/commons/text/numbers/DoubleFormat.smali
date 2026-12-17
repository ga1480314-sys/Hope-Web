###### Class org.apache.commons.text.numbers.DoubleFormat (org.apache.commons.text.numbers.DoubleFormat)
.class public final enum Lorg/apache/commons/text/numbers/DoubleFormat;
.super Ljava/lang/Enum;
.source "DoubleFormat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/commons/text/numbers/DoubleFormat$ScientificDoubleFormat;,
        Lorg/apache/commons/text/numbers/DoubleFormat$PlainDoubleFormat;,
        Lorg/apache/commons/text/numbers/DoubleFormat$MixedDoubleFormat;,
        Lorg/apache/commons/text/numbers/DoubleFormat$EngineeringDoubleFormat;,
        Lorg/apache/commons/text/numbers/DoubleFormat$Builder;,
        Lorg/apache/commons/text/numbers/DoubleFormat$AbstractDoubleFormat;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/apache/commons/text/numbers/DoubleFormat;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/apache/commons/text/numbers/DoubleFormat;

.field public static final enum ENGINEERING:Lorg/apache/commons/text/numbers/DoubleFormat;

.field public static final enum MIXED:Lorg/apache/commons/text/numbers/DoubleFormat;

.field public static final enum PLAIN:Lorg/apache/commons/text/numbers/DoubleFormat;

.field public static final enum SCIENTIFIC:Lorg/apache/commons/text/numbers/DoubleFormat;


# instance fields
.field private final factory:Ljava/util/function/Function;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Function<",
            "Lorg/apache/commons/text/numbers/DoubleFormat$Builder;",
            "Ljava/util/function/DoubleFunction<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 10

    .line 98
    new-instance v0, Lorg/apache/commons/text/numbers/DoubleFormat;

    new-instance v1, Lorg/apache/commons/text/numbers/DoubleFormat$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/apache/commons/text/numbers/DoubleFormat$$ExternalSyntheticLambda0;-><init>()V

    const-string v2, "PLAIN"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lorg/apache/commons/text/numbers/DoubleFormat;-><init>(Ljava/lang/String;ILjava/util/function/Function;)V

    sput-object v0, Lorg/apache/commons/text/numbers/DoubleFormat;->PLAIN:Lorg/apache/commons/text/numbers/DoubleFormat;

    .line 112
    new-instance v1, Lorg/apache/commons/text/numbers/DoubleFormat;

    new-instance v2, Lorg/apache/commons/text/numbers/DoubleFormat$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lorg/apache/commons/text/numbers/DoubleFormat$$ExternalSyntheticLambda1;-><init>()V

    const-string v4, "SCIENTIFIC"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Lorg/apache/commons/text/numbers/DoubleFormat;-><init>(Ljava/lang/String;ILjava/util/function/Function;)V

    sput-object v1, Lorg/apache/commons/text/numbers/DoubleFormat;->SCIENTIFIC:Lorg/apache/commons/text/numbers/DoubleFormat;

    .line 127
    new-instance v2, Lorg/apache/commons/text/numbers/DoubleFormat;

    new-instance v4, Lorg/apache/commons/text/numbers/DoubleFormat$$ExternalSyntheticLambda2;

    invoke-direct {v4}, Lorg/apache/commons/text/numbers/DoubleFormat$$ExternalSyntheticLambda2;-><init>()V

    const-string v6, "ENGINEERING"

    const/4 v7, 0x2

    invoke-direct {v2, v6, v7, v4}, Lorg/apache/commons/text/numbers/DoubleFormat;-><init>(Ljava/lang/String;ILjava/util/function/Function;)V

    sput-object v2, Lorg/apache/commons/text/numbers/DoubleFormat;->ENGINEERING:Lorg/apache/commons/text/numbers/DoubleFormat;

    .line 146
    new-instance v4, Lorg/apache/commons/text/numbers/DoubleFormat;

    new-instance v6, Lorg/apache/commons/text/numbers/DoubleFormat$$ExternalSyntheticLambda3;

    invoke-direct {v6}, Lorg/apache/commons/text/numbers/DoubleFormat$$ExternalSyntheticLambda3;-><init>()V

    const-string v8, "MIXED"

    const/4 v9, 0x3

    invoke-direct {v4, v8, v9, v6}, Lorg/apache/commons/text/numbers/DoubleFormat;-><init>(Ljava/lang/String;ILjava/util/function/Function;)V

    sput-object v4, Lorg/apache/commons/text/numbers/DoubleFormat;->MIXED:Lorg/apache/commons/text/numbers/DoubleFormat;

    const/4 v6, 0x4

    new-array v6, v6, [Lorg/apache/commons/text/numbers/DoubleFormat;

    aput-object v0, v6, v3

    aput-object v1, v6, v5

    aput-object v2, v6, v7

    aput-object v4, v6, v9

    .line 85
    sput-object v6, Lorg/apache/commons/text/numbers/DoubleFormat;->$VALUES:[Lorg/apache/commons/text/numbers/DoubleFormat;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/util/function/Function;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Function<",
            "Lorg/apache/commons/text/numbers/DoubleFormat$Builder;",
            "Ljava/util/function/DoubleFunction<",
            "Ljava/lang/String;",
            ">;>;)V"
        }
    .end annotation

    .line 764
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 765
    iput-object p3, p0, Lorg/apache/commons/text/numbers/DoubleFormat;->factory:Ljava/util/function/Function;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/apache/commons/text/numbers/DoubleFormat;
    .registers 2

    .line 85
    const-class v0, Lorg/apache/commons/text/numbers/DoubleFormat;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/apache/commons/text/numbers/DoubleFormat;

    return-object p0
.end method

.method public static values()[Lorg/apache/commons/text/numbers/DoubleFormat;
    .registers 1

    .line 85
    sget-object v0, Lorg/apache/commons/text/numbers/DoubleFormat;->$VALUES:[Lorg/apache/commons/text/numbers/DoubleFormat;

    invoke-virtual {v0}, [Lorg/apache/commons/text/numbers/DoubleFormat;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/apache/commons/text/numbers/DoubleFormat;

    return-object v0
.end method


# virtual methods
.method public builder()Lorg/apache/commons/text/numbers/DoubleFormat$Builder;
    .registers 4

    .line 773
    new-instance v0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;

    iget-object v1, p0, Lorg/apache/commons/text/numbers/DoubleFormat;->factory:Ljava/util/function/Function;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;-><init>(Ljava/util/function/Function;Lorg/apache/commons/text/numbers/DoubleFormat$1;)V

    return-object v0
.end method

###### Class org.apache.commons.text.numbers.DoubleFormat.AnonymousClass1 (org.apache.commons.text.numbers.DoubleFormat$1)
.class synthetic Lorg/apache/commons/text/numbers/DoubleFormat$1;
.super Ljava/lang/Object;
.source "DoubleFormat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/text/numbers/DoubleFormat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation

###### Class org.apache.commons.text.numbers.DoubleFormat.AbstractDoubleFormat (org.apache.commons.text.numbers.DoubleFormat$AbstractDoubleFormat)
.class abstract Lorg/apache/commons/text/numbers/DoubleFormat$AbstractDoubleFormat;
.super Ljava/lang/Object;
.source "DoubleFormat.java"

# interfaces
.implements Ljava/util/function/DoubleFunction;
.implements Lorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/text/numbers/DoubleFormat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x40a
    name = "AbstractDoubleFormat"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/function/DoubleFunction<",
        "Ljava/lang/String;",
        ">;",
        "Lorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;"
    }
.end annotation


# instance fields
.field private final alwaysIncludeExponent:Z

.field private final decimalSeparator:C

.field private final digits:[C

.field private final exponentSeparatorChars:[C

.field private final fractionPlaceholder:Z

.field private final groupThousands:Z

.field private final groupingSeparator:C

.field private final maxPrecision:I

.field private final minDecimalExponent:I

.field private final minusSign:C

.field private final nan:Ljava/lang/String;

.field private final negativeInfinity:Ljava/lang/String;

.field private final positiveInfinity:Ljava/lang/String;

.field private final signedZero:Z


# direct methods
.method constructor <init>(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)V
    .registers 4

    .line 200
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 201
    invoke-static {p1}, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->access$000(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)I

    move-result v0

    iput v0, p0, Lorg/apache/commons/text/numbers/DoubleFormat$AbstractDoubleFormat;->maxPrecision:I

    .line 202
    invoke-static {p1}, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->access$100(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)I

    move-result v0

    iput v0, p0, Lorg/apache/commons/text/numbers/DoubleFormat$AbstractDoubleFormat;->minDecimalExponent:I

    .line 204
    invoke-static {p1}, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->access$200(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/commons/text/numbers/DoubleFormat$AbstractDoubleFormat;->positiveInfinity:Ljava/lang/String;

    .line 205
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->access$300(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->access$200(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/commons/text/numbers/DoubleFormat$AbstractDoubleFormat;->negativeInfinity:Ljava/lang/String;

    .line 206
    invoke-static {p1}, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->access$400(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/commons/text/numbers/DoubleFormat$AbstractDoubleFormat;->nan:Ljava/lang/String;

    .line 208
    invoke-static {p1}, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->access$500(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/apache/commons/text/numbers/DoubleFormat$AbstractDoubleFormat;->fractionPlaceholder:Z

    .line 209
    invoke-static {p1}, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->access$600(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/apache/commons/text/numbers/DoubleFormat$AbstractDoubleFormat;->signedZero:Z

    .line 210
    invoke-static {p1}, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->access$700(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    iput-object v0, p0, Lorg/apache/commons/text/numbers/DoubleFormat$AbstractDoubleFormat;->digits:[C

    .line 211
    invoke-static {p1}, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->access$800(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)C

    move-result v0

    iput-char v0, p0, Lorg/apache/commons/text/numbers/DoubleFormat$AbstractDoubleFormat;->decimalSeparator:C

    .line 212
    invoke-static {p1}, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->access$900(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)C

    move-result v0

    iput-char v0, p0, Lorg/apache/commons/text/numbers/DoubleFormat$AbstractDoubleFormat;->groupingSeparator:C

    .line 213
    invoke-static {p1}, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->access$1000(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/apache/commons/text/numbers/DoubleFormat$AbstractDoubleFormat;->groupThousands:Z

    .line 214
    invoke-static {p1}, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->access$300(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)C

    move-result v0

    iput-char v0, p0, Lorg/apache/commons/text/numbers/DoubleFormat$AbstractDoubleFormat;->minusSign:C

    .line 215
    invoke-static {p1}, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->access$1100(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    iput-object v0, p0, Lorg/apache/commons/text/numbers/DoubleFormat$AbstractDoubleFormat;->exponentSeparatorChars:[C

    .line 216
    invoke-static {p1}, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->access$1200(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)Z

    move-result p1

    iput-boolean p1, p0, Lorg/apache/commons/text/numbers/DoubleFormat$AbstractDoubleFormat;->alwaysIncludeExponent:Z

    return-void
.end method

.method private applyFinite(D)Ljava/lang/String;
    .registers 5

    .line 238
    invoke-static {p1, p2}, Lorg/apache/commons/text/numbers/ParsedDecimal;->from(D)Lorg/apache/commons/text/numbers/ParsedDecimal;

    move-result-object p1

    .line 240
    invoke-virtual {p1}, Lorg/apache/commons/text/numbers/ParsedDecimal;->getExponent()I

    move-result p2

    iget v0, p0, Lorg/apache/commons/text/numbers/DoubleFormat$AbstractDoubleFormat;->minDecimalExponent:I

    invoke-static {p2, v0}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 241
    iget v0, p0, Lorg/apache/commons/text/numbers/DoubleFormat$AbstractDoubleFormat;->maxPrecision:I

    if-lez v0, :cond_1f

    .line 242
    invoke-virtual {p1}, Lorg/apache/commons/text/numbers/ParsedDecimal;->getScientificExponent()I

    move-result v0

    iget v1, p0, Lorg/apache/commons/text/numbers/DoubleFormat$AbstractDoubleFormat;->maxPrecision:I

    sub-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x1

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 244
    :cond_1f
    invoke-virtual {p1, p2}, Lorg/apache/commons/text/numbers/ParsedDecimal;->round(I)V

    .line 246
    invoke-virtual {p0, p1}, Lorg/apache/commons/text/numbers/DoubleFormat$AbstractDoubleFormat;->applyFiniteInternal(Lorg/apache/commons/text/numbers/ParsedDecimal;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public bridge synthetic apply(D)Ljava/lang/Object;
    .registers 3

    .line 151
    invoke-virtual {p0, p1, p2}, Lorg/apache/commons/text/numbers/DoubleFormat$AbstractDoubleFormat;->apply(D)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public apply(D)Ljava/lang/String;
    .registers 5

    .line 222
    invoke-static {p1, p2}, Ljava/lang/Double;->isFinite(D)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 223
    invoke-direct {p0, p1, p2}, Lorg/apache/commons/text/numbers/DoubleFormat$AbstractDoubleFormat;->applyFinite(D)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 225
    :cond_b
    invoke-static {p1, p2}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v0

    if-eqz v0, :cond_1d

    const-wide/16 v0, 0x0

    cmpl-double p1, p1, v0

    if-lez p1, :cond_1a

    .line 226
    iget-object p1, p0, Lorg/apache/commons/text/numbers/DoubleFormat$AbstractDoubleFormat;->positiveInfinity:Ljava/lang/String;

    goto :goto_1c

    :cond_1a
    iget-object p1, p0, Lorg/apache/commons/text/numbers/DoubleFormat$AbstractDoubleFormat;->negativeInfinity:Ljava/lang/String;

    :goto_1c
    return-object p1

    .line 230
    :cond_1d
    iget-object p1, p0, Lorg/apache/commons/text/numbers/DoubleFormat$AbstractDoubleFormat;->nan:Ljava/lang/String;

    return-object p1
.end method

.method protected abstract applyFiniteInternal(Lorg/apache/commons/text/numbers/ParsedDecimal;)Ljava/lang/String;
.end method

.method public getDecimalSeparator()C
    .registers 2

    .line 259
    iget-char v0, p0, Lorg/apache/commons/text/numbers/DoubleFormat$AbstractDoubleFormat;->decimalSeparator:C

    return v0
.end method

.method public getDigits()[C
    .registers 2

    .line 265
    iget-object v0, p0, Lorg/apache/commons/text/numbers/DoubleFormat$AbstractDoubleFormat;->digits:[C

    return-object v0
.end method

.method public getExponentSeparatorChars()[C
    .registers 2

    .line 271
    iget-object v0, p0, Lorg/apache/commons/text/numbers/DoubleFormat$AbstractDoubleFormat;->exponentSeparatorChars:[C

    return-object v0
.end method

.method public getGroupingSeparator()C
    .registers 2

    .line 277
    iget-char v0, p0, Lorg/apache/commons/text/numbers/DoubleFormat$AbstractDoubleFormat;->groupingSeparator:C

    return v0
.end method

.method public getMinusSign()C
    .registers 2

    .line 283
    iget-char v0, p0, Lorg/apache/commons/text/numbers/DoubleFormat$AbstractDoubleFormat;->minusSign:C

    return v0
.end method

.method public isAlwaysIncludeExponent()Z
    .registers 2

    .line 289
    iget-boolean v0, p0, Lorg/apache/commons/text/numbers/DoubleFormat$AbstractDoubleFormat;->alwaysIncludeExponent:Z

    return v0
.end method

.method public isGroupThousands()Z
    .registers 2

    .line 295
    iget-boolean v0, p0, Lorg/apache/commons/text/numbers/DoubleFormat$AbstractDoubleFormat;->groupThousands:Z

    return v0
.end method

.method public isIncludeFractionPlaceholder()Z
    .registers 2

    .line 301
    iget-boolean v0, p0, Lorg/apache/commons/text/numbers/DoubleFormat$AbstractDoubleFormat;->fractionPlaceholder:Z

    return v0
.end method

.method public isSignedZero()Z
    .registers 2

    .line 307
    iget-boolean v0, p0, Lorg/apache/commons/text/numbers/DoubleFormat$AbstractDoubleFormat;->signedZero:Z

    return v0
.end method

###### Class org.apache.commons.text.numbers.DoubleFormat.Builder (org.apache.commons.text.numbers.DoubleFormat$Builder)
.class public final Lorg/apache/commons/text/numbers/DoubleFormat$Builder;
.super Ljava/lang/Object;
.source "DoubleFormat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/text/numbers/DoubleFormat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# static fields
.field private static final DEFAULT_DECIMAL_DIGITS:Ljava/lang/String; = "0123456789"

.field private static final DEFAULT_PLAIN_FORMAT_MAX_DECIMAL_EXPONENT:I = 0x6

.field private static final DEFAULT_PLAIN_FORMAT_MIN_DECIMAL_EXPONENT:I = -0x3


# instance fields
.field private alwaysIncludeExponent:Z

.field private decimalSeparator:C

.field private digits:Ljava/lang/String;

.field private exponentSeparator:Ljava/lang/String;

.field private final factory:Ljava/util/function/Function;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Function<",
            "Lorg/apache/commons/text/numbers/DoubleFormat$Builder;",
            "Ljava/util/function/DoubleFunction<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private fractionPlaceholder:Z

.field private groupThousands:Z

.field private groupingSeparator:C

.field private infinity:Ljava/lang/String;

.field private maxPrecision:I

.field private minDecimalExponent:I

.field private minusSign:C

.field private nan:Ljava/lang/String;

.field private plainFormatMaxDecimalExponent:I

.field private plainFormatMinDecimalExponent:I

.field private signedZero:Z


# direct methods
.method private constructor <init>(Ljava/util/function/Function;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Function<",
            "Lorg/apache/commons/text/numbers/DoubleFormat$Builder;",
            "Ljava/util/function/DoubleFunction<",
            "Ljava/lang/String;",
            ">;>;)V"
        }
    .end annotation

    .line 378
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 329
    iput v0, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->maxPrecision:I

    const/high16 v1, -0x80000000

    .line 332
    iput v1, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->minDecimalExponent:I

    const/4 v1, 0x6

    .line 335
    iput v1, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->plainFormatMaxDecimalExponent:I

    const/4 v1, -0x3

    .line 338
    iput v1, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->plainFormatMinDecimalExponent:I

    const-string v1, "Infinity"

    .line 341
    iput-object v1, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->infinity:Ljava/lang/String;

    const-string v1, "NaN"

    .line 344
    iput-object v1, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->nan:Ljava/lang/String;

    const/4 v1, 0x1

    .line 347
    iput-boolean v1, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->fractionPlaceholder:Z

    .line 350
    iput-boolean v1, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->signedZero:Z

    const-string v1, "0123456789"

    .line 353
    iput-object v1, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->digits:Ljava/lang/String;

    const/16 v1, 0x2e

    .line 356
    iput-char v1, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->decimalSeparator:C

    const/16 v1, 0x2c

    .line 359
    iput-char v1, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->groupingSeparator:C

    .line 362
    iput-boolean v0, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->groupThousands:Z

    const/16 v1, 0x2d

    .line 365
    iput-char v1, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->minusSign:C

    const-string v1, "E"

    .line 368
    iput-object v1, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->exponentSeparator:Ljava/lang/String;

    .line 371
    iput-boolean v0, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->alwaysIncludeExponent:Z

    .line 379
    iput-object p1, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->factory:Ljava/util/function/Function;

    return-void
.end method

.method synthetic constructor <init>(Ljava/util/function/Function;Lorg/apache/commons/text/numbers/DoubleFormat$1;)V
    .registers 3

    .line 314
    invoke-direct {p0, p1}, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;-><init>(Ljava/util/function/Function;)V

    return-void
.end method

.method static synthetic access$000(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)I
    .registers 1

    .line 314
    iget p0, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->maxPrecision:I

    return p0
.end method

.method static synthetic access$100(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)I
    .registers 1

    .line 314
    iget p0, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->minDecimalExponent:I

    return p0
.end method

.method static synthetic access$1000(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)Z
    .registers 1

    .line 314
    iget-boolean p0, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->groupThousands:Z

    return p0
.end method

.method static synthetic access$1100(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)Ljava/lang/String;
    .registers 1

    .line 314
    iget-object p0, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->exponentSeparator:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1200(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)Z
    .registers 1

    .line 314
    iget-boolean p0, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->alwaysIncludeExponent:Z

    return p0
.end method

.method static synthetic access$1300(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)I
    .registers 1

    .line 314
    iget p0, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->plainFormatMaxDecimalExponent:I

    return p0
.end method

.method static synthetic access$1400(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)I
    .registers 1

    .line 314
    iget p0, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->plainFormatMinDecimalExponent:I

    return p0
.end method

.method static synthetic access$200(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)Ljava/lang/String;
    .registers 1

    .line 314
    iget-object p0, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->infinity:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$300(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)C
    .registers 1

    .line 314
    iget-char p0, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->minusSign:C

    return p0
.end method

.method static synthetic access$400(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)Ljava/lang/String;
    .registers 1

    .line 314
    iget-object p0, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->nan:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$500(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)Z
    .registers 1

    .line 314
    iget-boolean p0, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->fractionPlaceholder:Z

    return p0
.end method

.method static synthetic access$600(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)Z
    .registers 1

    .line 314
    iget-boolean p0, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->signedZero:Z

    return p0
.end method

.method static synthetic access$700(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)Ljava/lang/String;
    .registers 1

    .line 314
    iget-object p0, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->digits:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$800(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)C
    .registers 1

    .line 314
    iget-char p0, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->decimalSeparator:C

    return p0
.end method

.method static synthetic access$900(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)C
    .registers 1

    .line 314
    iget-char p0, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->groupingSeparator:C

    return p0
.end method

.method private getDigitString(Ljava/text/DecimalFormatSymbols;)Ljava/lang/String;
    .registers 7

    .line 503
    invoke-virtual {p1}, Ljava/text/DecimalFormatSymbols;->getZeroDigit()C

    move-result p1

    const-string v0, "0123456789"

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    sub-int/2addr p1, v2

    const/16 v2, 0xa

    new-array v3, v2, [C

    :goto_10
    if-ge v1, v2, :cond_1d

    .line 507
    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    add-int/2addr v4, p1

    int-to-char v4, v4

    aput-char v4, v3, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_10

    .line 510
    :cond_1d
    invoke-static {v3}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public allowSignedZero(Z)Lorg/apache/commons/text/numbers/DoubleFormat$Builder;
    .registers 2

    .line 392
    iput-boolean p1, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->signedZero:Z

    return-object p0
.end method

.method public alwaysIncludeExponent(Z)Lorg/apache/commons/text/numbers/DoubleFormat$Builder;
    .registers 2

    .line 408
    iput-boolean p1, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->alwaysIncludeExponent:Z

    return-object p0
.end method

.method public build()Ljava/util/function/DoubleFunction;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/function/DoubleFunction<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 417
    iget-object v0, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->factory:Ljava/util/function/Function;

    invoke-interface {v0, p0}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/function/DoubleFunction;

    return-object v0
.end method

.method public decimalSeparator(C)Lorg/apache/commons/text/numbers/DoubleFormat$Builder;
    .registers 2

    .line 428
    iput-char p1, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->decimalSeparator:C

    return-object p0
.end method

.method public digits(Ljava/lang/String;)Lorg/apache/commons/text/numbers/DoubleFormat$Builder;
    .registers 4

    const-string v0, "Digits string cannot be null"

    .line 441
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 442
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0xa

    if-ne v0, v1, :cond_10

    .line 447
    iput-object p1, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->digits:Ljava/lang/String;

    return-object p0

    .line 443
    :cond_10
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Digits string must contain exactly 10 characters."

    .line 444
    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public exponentSeparator(Ljava/lang/String;)Lorg/apache/commons/text/numbers/DoubleFormat$Builder;
    .registers 3

    const-string v0, "Exponent separator cannot be null"

    .line 460
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->exponentSeparator:Ljava/lang/String;

    return-object p0
.end method

.method public formatSymbols(Ljava/text/DecimalFormatSymbols;)Lorg/apache/commons/text/numbers/DoubleFormat$Builder;
    .registers 4

    const-string v0, "Decimal format symbols cannot be null"

    .line 484
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 486
    invoke-direct {p0, p1}, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->getDigitString(Ljava/text/DecimalFormatSymbols;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->digits(Ljava/lang/String;)Lorg/apache/commons/text/numbers/DoubleFormat$Builder;

    move-result-object v0

    .line 487
    invoke-virtual {p1}, Ljava/text/DecimalFormatSymbols;->getDecimalSeparator()C

    move-result v1

    invoke-virtual {v0, v1}, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->decimalSeparator(C)Lorg/apache/commons/text/numbers/DoubleFormat$Builder;

    move-result-object v0

    .line 488
    invoke-virtual {p1}, Ljava/text/DecimalFormatSymbols;->getGroupingSeparator()C

    move-result v1

    invoke-virtual {v0, v1}, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->groupingSeparator(C)Lorg/apache/commons/text/numbers/DoubleFormat$Builder;

    move-result-object v0

    .line 489
    invoke-virtual {p1}, Ljava/text/DecimalFormatSymbols;->getMinusSign()C

    move-result v1

    invoke-virtual {v0, v1}, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->minusSign(C)Lorg/apache/commons/text/numbers/DoubleFormat$Builder;

    move-result-object v0

    .line 490
    invoke-virtual {p1}, Ljava/text/DecimalFormatSymbols;->getExponentSeparator()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->exponentSeparator(Ljava/lang/String;)Lorg/apache/commons/text/numbers/DoubleFormat$Builder;

    move-result-object v0

    .line 491
    invoke-virtual {p1}, Ljava/text/DecimalFormatSymbols;->getInfinity()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->infinity(Ljava/lang/String;)Lorg/apache/commons/text/numbers/DoubleFormat$Builder;

    move-result-object v0

    .line 492
    invoke-virtual {p1}, Ljava/text/DecimalFormatSymbols;->getNaN()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->nan(Ljava/lang/String;)Lorg/apache/commons/text/numbers/DoubleFormat$Builder;

    move-result-object p1

    return-object p1
.end method

.method public groupThousands(Z)Lorg/apache/commons/text/numbers/DoubleFormat$Builder;
    .registers 2

    .line 534
    iput-boolean p1, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->groupThousands:Z

    return-object p0
.end method

.method public groupingSeparator(C)Lorg/apache/commons/text/numbers/DoubleFormat$Builder;
    .registers 2

    .line 520
    iput-char p1, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->groupingSeparator:C

    return-object p0
.end method

.method public includeFractionPlaceholder(Z)Lorg/apache/commons/text/numbers/DoubleFormat$Builder;
    .registers 2

    .line 548
    iput-boolean p1, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->fractionPlaceholder:Z

    return-object p0
.end method

.method public infinity(Ljava/lang/String;)Lorg/apache/commons/text/numbers/DoubleFormat$Builder;
    .registers 3

    const-string v0, "Infinity string cannot be null"

    .line 560
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->infinity:Ljava/lang/String;

    return-object p0
.end method

.method public maxPrecision(I)Lorg/apache/commons/text/numbers/DoubleFormat$Builder;
    .registers 2

    .line 571
    iput p1, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->maxPrecision:I

    return-object p0
.end method

.method public minDecimalExponent(I)Lorg/apache/commons/text/numbers/DoubleFormat$Builder;
    .registers 2

    .line 587
    iput p1, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->minDecimalExponent:I

    return-object p0
.end method

.method public minusSign(C)Lorg/apache/commons/text/numbers/DoubleFormat$Builder;
    .registers 2

    .line 597
    iput-char p1, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->minusSign:C

    return-object p0
.end method

.method public nan(Ljava/lang/String;)Lorg/apache/commons/text/numbers/DoubleFormat$Builder;
    .registers 3

    const-string v0, "NaN string cannot be null"

    .line 608
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->nan:Ljava/lang/String;

    return-object p0
.end method

.method public plainFormatMaxDecimalExponent(I)Lorg/apache/commons/text/numbers/DoubleFormat$Builder;
    .registers 2

    .line 631
    iput p1, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->plainFormatMaxDecimalExponent:I

    return-object p0
.end method

.method public plainFormatMinDecimalExponent(I)Lorg/apache/commons/text/numbers/DoubleFormat$Builder;
    .registers 2

    .line 654
    iput p1, p0, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->plainFormatMinDecimalExponent:I

    return-object p0
.end method

###### Class org.apache.commons.text.numbers.DoubleFormat.EngineeringDoubleFormat (org.apache.commons.text.numbers.DoubleFormat$EngineeringDoubleFormat)
.class Lorg/apache/commons/text/numbers/DoubleFormat$EngineeringDoubleFormat;
.super Lorg/apache/commons/text/numbers/DoubleFormat$AbstractDoubleFormat;
.source "DoubleFormat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/text/numbers/DoubleFormat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "EngineeringDoubleFormat"
.end annotation


# direct methods
.method constructor <init>(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)V
    .registers 2

    .line 669
    invoke-direct {p0, p1}, Lorg/apache/commons/text/numbers/DoubleFormat$AbstractDoubleFormat;-><init>(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)V

    return-void
.end method


# virtual methods
.method public applyFiniteInternal(Lorg/apache/commons/text/numbers/ParsedDecimal;)Ljava/lang/String;
    .registers 2

    .line 675
    invoke-virtual {p1, p0}, Lorg/apache/commons/text/numbers/ParsedDecimal;->toEngineeringString(Lorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.commons.text.numbers.DoubleFormat.MixedDoubleFormat (org.apache.commons.text.numbers.DoubleFormat$MixedDoubleFormat)
.class final Lorg/apache/commons/text/numbers/DoubleFormat$MixedDoubleFormat;
.super Lorg/apache/commons/text/numbers/DoubleFormat$AbstractDoubleFormat;
.source "DoubleFormat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/text/numbers/DoubleFormat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "MixedDoubleFormat"
.end annotation


# instance fields
.field private final plainMaxExponent:I

.field private final plainMinExponent:I


# direct methods
.method constructor <init>(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)V
    .registers 3

    .line 697
    invoke-direct {p0, p1}, Lorg/apache/commons/text/numbers/DoubleFormat$AbstractDoubleFormat;-><init>(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)V

    .line 699
    invoke-static {p1}, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->access$1300(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)I

    move-result v0

    iput v0, p0, Lorg/apache/commons/text/numbers/DoubleFormat$MixedDoubleFormat;->plainMaxExponent:I

    .line 700
    invoke-static {p1}, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;->access$1400(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)I

    move-result p1

    iput p1, p0, Lorg/apache/commons/text/numbers/DoubleFormat$MixedDoubleFormat;->plainMinExponent:I

    return-void
.end method


# virtual methods
.method protected applyFiniteInternal(Lorg/apache/commons/text/numbers/ParsedDecimal;)Ljava/lang/String;
    .registers 4

    .line 706
    invoke-virtual {p1}, Lorg/apache/commons/text/numbers/ParsedDecimal;->getScientificExponent()I

    move-result v0

    .line 707
    iget v1, p0, Lorg/apache/commons/text/numbers/DoubleFormat$MixedDoubleFormat;->plainMaxExponent:I

    if-gt v0, v1, :cond_11

    iget v1, p0, Lorg/apache/commons/text/numbers/DoubleFormat$MixedDoubleFormat;->plainMinExponent:I

    if-lt v0, v1, :cond_11

    .line 708
    invoke-virtual {p1, p0}, Lorg/apache/commons/text/numbers/ParsedDecimal;->toPlainString(Lorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 710
    :cond_11
    invoke-virtual {p1, p0}, Lorg/apache/commons/text/numbers/ParsedDecimal;->toScientificString(Lorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.commons.text.numbers.DoubleFormat.PlainDoubleFormat (org.apache.commons.text.numbers.DoubleFormat$PlainDoubleFormat)
.class Lorg/apache/commons/text/numbers/DoubleFormat$PlainDoubleFormat;
.super Lorg/apache/commons/text/numbers/DoubleFormat$AbstractDoubleFormat;
.source "DoubleFormat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/text/numbers/DoubleFormat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PlainDoubleFormat"
.end annotation


# direct methods
.method constructor <init>(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)V
    .registers 2

    .line 725
    invoke-direct {p0, p1}, Lorg/apache/commons/text/numbers/DoubleFormat$AbstractDoubleFormat;-><init>(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)V

    return-void
.end method


# virtual methods
.method protected applyFiniteInternal(Lorg/apache/commons/text/numbers/ParsedDecimal;)Ljava/lang/String;
    .registers 2

    .line 733
    invoke-virtual {p1, p0}, Lorg/apache/commons/text/numbers/ParsedDecimal;->toPlainString(Lorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.commons.text.numbers.DoubleFormat.ScientificDoubleFormat (org.apache.commons.text.numbers.DoubleFormat$ScientificDoubleFormat)
.class Lorg/apache/commons/text/numbers/DoubleFormat$ScientificDoubleFormat;
.super Lorg/apache/commons/text/numbers/DoubleFormat$AbstractDoubleFormat;
.source "DoubleFormat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/text/numbers/DoubleFormat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ScientificDoubleFormat"
.end annotation


# direct methods
.method constructor <init>(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)V
    .registers 2

    .line 747
    invoke-direct {p0, p1}, Lorg/apache/commons/text/numbers/DoubleFormat$AbstractDoubleFormat;-><init>(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)V

    return-void
.end method


# virtual methods
.method public applyFiniteInternal(Lorg/apache/commons/text/numbers/ParsedDecimal;)Ljava/lang/String;
    .registers 2

    .line 753
    invoke-virtual {p1, p0}, Lorg/apache/commons/text/numbers/ParsedDecimal;->toScientificString(Lorg/apache/commons/text/numbers/ParsedDecimal$FormatOptions;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.commons.text.numbers.DoubleFormat$$ExternalSyntheticLambda0 (org.apache.commons.text.numbers.DoubleFormat$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/commons/text/numbers/DoubleFormat$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    new-instance v0, Lorg/apache/commons/text/numbers/DoubleFormat$PlainDoubleFormat;

    check-cast p1, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;

    invoke-direct {v0, p1}, Lorg/apache/commons/text/numbers/DoubleFormat$PlainDoubleFormat;-><init>(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)V

    check-cast v0, Ljava/util/function/DoubleFunction;

    return-object v0
.end method

###### Class org.apache.commons.text.numbers.DoubleFormat$$ExternalSyntheticLambda1 (org.apache.commons.text.numbers.DoubleFormat$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/apache/commons/text/numbers/DoubleFormat$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    new-instance v0, Lorg/apache/commons/text/numbers/DoubleFormat$ScientificDoubleFormat;

    check-cast p1, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;

    invoke-direct {v0, p1}, Lorg/apache/commons/text/numbers/DoubleFormat$ScientificDoubleFormat;-><init>(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)V

    check-cast v0, Ljava/util/function/DoubleFunction;

    return-object v0
.end method

###### Class org.apache.commons.text.numbers.DoubleFormat$$ExternalSyntheticLambda2 (org.apache.commons.text.numbers.DoubleFormat$$ExternalSyntheticLambda2)
.class public final synthetic Lorg/apache/commons/text/numbers/DoubleFormat$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    new-instance v0, Lorg/apache/commons/text/numbers/DoubleFormat$EngineeringDoubleFormat;

    check-cast p1, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;

    invoke-direct {v0, p1}, Lorg/apache/commons/text/numbers/DoubleFormat$EngineeringDoubleFormat;-><init>(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)V

    check-cast v0, Ljava/util/function/DoubleFunction;

    return-object v0
.end method

###### Class org.apache.commons.text.numbers.DoubleFormat$$ExternalSyntheticLambda3 (org.apache.commons.text.numbers.DoubleFormat$$ExternalSyntheticLambda3)
.class public final synthetic Lorg/apache/commons/text/numbers/DoubleFormat$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    new-instance v0, Lorg/apache/commons/text/numbers/DoubleFormat$MixedDoubleFormat;

    check-cast p1, Lorg/apache/commons/text/numbers/DoubleFormat$Builder;

    invoke-direct {v0, p1}, Lorg/apache/commons/text/numbers/DoubleFormat$MixedDoubleFormat;-><init>(Lorg/apache/commons/text/numbers/DoubleFormat$Builder;)V

    check-cast v0, Ljava/util/function/DoubleFunction;

    return-object v0
.end method
