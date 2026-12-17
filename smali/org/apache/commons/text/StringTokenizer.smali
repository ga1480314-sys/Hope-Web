###### Class org.apache.commons.text.StringTokenizer (org.apache.commons.text.StringTokenizer)
.class public Lorg/apache/commons/text/StringTokenizer;
.super Ljava/lang/Object;
.source "StringTokenizer.java"

# interfaces
.implements Ljava/util/ListIterator;
.implements Ljava/lang/Cloneable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/ListIterator<",
        "Ljava/lang/String;",
        ">;",
        "Ljava/lang/Cloneable;"
    }
.end annotation


# static fields
.field private static final CSV_TOKENIZER_PROTOTYPE:Lorg/apache/commons/text/StringTokenizer;

.field private static final TSV_TOKENIZER_PROTOTYPE:Lorg/apache/commons/text/StringTokenizer;


# instance fields
.field private chars:[C

.field private delimMatcher:Lorg/apache/commons/text/matcher/StringMatcher;

.field private emptyAsNull:Z

.field private ignoreEmptyTokens:Z

.field private ignoredMatcher:Lorg/apache/commons/text/matcher/StringMatcher;

.field private quoteMatcher:Lorg/apache/commons/text/matcher/StringMatcher;

.field private tokenPos:I

.field private tokens:[Ljava/lang/String;

.field private trimmerMatcher:Lorg/apache/commons/text/matcher/StringMatcher;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 103
    new-instance v0, Lorg/apache/commons/text/StringTokenizer;

    invoke-direct {v0}, Lorg/apache/commons/text/StringTokenizer;-><init>()V

    sput-object v0, Lorg/apache/commons/text/StringTokenizer;->CSV_TOKENIZER_PROTOTYPE:Lorg/apache/commons/text/StringTokenizer;

    .line 104
    sget-object v1, Lorg/apache/commons/text/matcher/StringMatcherFactory;->INSTANCE:Lorg/apache/commons/text/matcher/StringMatcherFactory;

    invoke-virtual {v1}, Lorg/apache/commons/text/matcher/StringMatcherFactory;->commaMatcher()Lorg/apache/commons/text/matcher/StringMatcher;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/commons/text/StringTokenizer;->setDelimiterMatcher(Lorg/apache/commons/text/matcher/StringMatcher;)Lorg/apache/commons/text/StringTokenizer;

    .line 105
    sget-object v1, Lorg/apache/commons/text/matcher/StringMatcherFactory;->INSTANCE:Lorg/apache/commons/text/matcher/StringMatcherFactory;

    invoke-virtual {v1}, Lorg/apache/commons/text/matcher/StringMatcherFactory;->doubleQuoteMatcher()Lorg/apache/commons/text/matcher/StringMatcher;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/commons/text/StringTokenizer;->setQuoteMatcher(Lorg/apache/commons/text/matcher/StringMatcher;)Lorg/apache/commons/text/StringTokenizer;

    .line 106
    sget-object v1, Lorg/apache/commons/text/matcher/StringMatcherFactory;->INSTANCE:Lorg/apache/commons/text/matcher/StringMatcherFactory;

    invoke-virtual {v1}, Lorg/apache/commons/text/matcher/StringMatcherFactory;->noneMatcher()Lorg/apache/commons/text/matcher/StringMatcher;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/commons/text/StringTokenizer;->setIgnoredMatcher(Lorg/apache/commons/text/matcher/StringMatcher;)Lorg/apache/commons/text/StringTokenizer;

    .line 107
    sget-object v1, Lorg/apache/commons/text/matcher/StringMatcherFactory;->INSTANCE:Lorg/apache/commons/text/matcher/StringMatcherFactory;

    invoke-virtual {v1}, Lorg/apache/commons/text/matcher/StringMatcherFactory;->trimMatcher()Lorg/apache/commons/text/matcher/StringMatcher;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/commons/text/StringTokenizer;->setTrimmerMatcher(Lorg/apache/commons/text/matcher/StringMatcher;)Lorg/apache/commons/text/StringTokenizer;

    const/4 v1, 0x0

    .line 108
    invoke-virtual {v0, v1}, Lorg/apache/commons/text/StringTokenizer;->setEmptyTokenAsNull(Z)Lorg/apache/commons/text/StringTokenizer;

    .line 109
    invoke-virtual {v0, v1}, Lorg/apache/commons/text/StringTokenizer;->setIgnoreEmptyTokens(Z)Lorg/apache/commons/text/StringTokenizer;

    .line 111
    new-instance v0, Lorg/apache/commons/text/StringTokenizer;

    invoke-direct {v0}, Lorg/apache/commons/text/StringTokenizer;-><init>()V

    sput-object v0, Lorg/apache/commons/text/StringTokenizer;->TSV_TOKENIZER_PROTOTYPE:Lorg/apache/commons/text/StringTokenizer;

    .line 112
    sget-object v2, Lorg/apache/commons/text/matcher/StringMatcherFactory;->INSTANCE:Lorg/apache/commons/text/matcher/StringMatcherFactory;

    invoke-virtual {v2}, Lorg/apache/commons/text/matcher/StringMatcherFactory;->tabMatcher()Lorg/apache/commons/text/matcher/StringMatcher;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/apache/commons/text/StringTokenizer;->setDelimiterMatcher(Lorg/apache/commons/text/matcher/StringMatcher;)Lorg/apache/commons/text/StringTokenizer;

    .line 113
    sget-object v2, Lorg/apache/commons/text/matcher/StringMatcherFactory;->INSTANCE:Lorg/apache/commons/text/matcher/StringMatcherFactory;

    invoke-virtual {v2}, Lorg/apache/commons/text/matcher/StringMatcherFactory;->doubleQuoteMatcher()Lorg/apache/commons/text/matcher/StringMatcher;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/apache/commons/text/StringTokenizer;->setQuoteMatcher(Lorg/apache/commons/text/matcher/StringMatcher;)Lorg/apache/commons/text/StringTokenizer;

    .line 114
    sget-object v2, Lorg/apache/commons/text/matcher/StringMatcherFactory;->INSTANCE:Lorg/apache/commons/text/matcher/StringMatcherFactory;

    invoke-virtual {v2}, Lorg/apache/commons/text/matcher/StringMatcherFactory;->noneMatcher()Lorg/apache/commons/text/matcher/StringMatcher;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/apache/commons/text/StringTokenizer;->setIgnoredMatcher(Lorg/apache/commons/text/matcher/StringMatcher;)Lorg/apache/commons/text/StringTokenizer;

    .line 115
    sget-object v2, Lorg/apache/commons/text/matcher/StringMatcherFactory;->INSTANCE:Lorg/apache/commons/text/matcher/StringMatcherFactory;

    invoke-virtual {v2}, Lorg/apache/commons/text/matcher/StringMatcherFactory;->trimMatcher()Lorg/apache/commons/text/matcher/StringMatcher;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/apache/commons/text/StringTokenizer;->setTrimmerMatcher(Lorg/apache/commons/text/matcher/StringMatcher;)Lorg/apache/commons/text/StringTokenizer;

    .line 116
    invoke-virtual {v0, v1}, Lorg/apache/commons/text/StringTokenizer;->setEmptyTokenAsNull(Z)Lorg/apache/commons/text/StringTokenizer;

    .line 117
    invoke-virtual {v0, v1}, Lorg/apache/commons/text/StringTokenizer;->setIgnoreEmptyTokens(Z)Lorg/apache/commons/text/StringTokenizer;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 249
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 225
    sget-object v0, Lorg/apache/commons/text/matcher/StringMatcherFactory;->INSTANCE:Lorg/apache/commons/text/matcher/StringMatcherFactory;

    invoke-virtual {v0}, Lorg/apache/commons/text/matcher/StringMatcherFactory;->splitMatcher()Lorg/apache/commons/text/matcher/StringMatcher;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/commons/text/StringTokenizer;->delimMatcher:Lorg/apache/commons/text/matcher/StringMatcher;

    .line 228
    sget-object v0, Lorg/apache/commons/text/matcher/StringMatcherFactory;->INSTANCE:Lorg/apache/commons/text/matcher/StringMatcherFactory;

    invoke-virtual {v0}, Lorg/apache/commons/text/matcher/StringMatcherFactory;->noneMatcher()Lorg/apache/commons/text/matcher/StringMatcher;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/commons/text/StringTokenizer;->quoteMatcher:Lorg/apache/commons/text/matcher/StringMatcher;

    .line 231
    sget-object v0, Lorg/apache/commons/text/matcher/StringMatcherFactory;->INSTANCE:Lorg/apache/commons/text/matcher/StringMatcherFactory;

    invoke-virtual {v0}, Lorg/apache/commons/text/matcher/StringMatcherFactory;->noneMatcher()Lorg/apache/commons/text/matcher/StringMatcher;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/commons/text/StringTokenizer;->ignoredMatcher:Lorg/apache/commons/text/matcher/StringMatcher;

    .line 234
    sget-object v0, Lorg/apache/commons/text/matcher/StringMatcherFactory;->INSTANCE:Lorg/apache/commons/text/matcher/StringMatcherFactory;

    invoke-virtual {v0}, Lorg/apache/commons/text/matcher/StringMatcherFactory;->noneMatcher()Lorg/apache/commons/text/matcher/StringMatcher;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/commons/text/StringTokenizer;->trimmerMatcher:Lorg/apache/commons/text/matcher/StringMatcher;

    const/4 v0, 0x1

    .line 240
    iput-boolean v0, p0, Lorg/apache/commons/text/StringTokenizer;->ignoreEmptyTokens:Z

    const/4 v0, 0x0

    .line 250
    iput-object v0, p0, Lorg/apache/commons/text/StringTokenizer;->chars:[C

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    .line 340
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 225
    sget-object v0, Lorg/apache/commons/text/matcher/StringMatcherFactory;->INSTANCE:Lorg/apache/commons/text/matcher/StringMatcherFactory;

    invoke-virtual {v0}, Lorg/apache/commons/text/matcher/StringMatcherFactory;->splitMatcher()Lorg/apache/commons/text/matcher/StringMatcher;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/commons/text/StringTokenizer;->delimMatcher:Lorg/apache/commons/text/matcher/StringMatcher;

    .line 228
    sget-object v0, Lorg/apache/commons/text/matcher/StringMatcherFactory;->INSTANCE:Lorg/apache/commons/text/matcher/StringMatcherFactory;

    invoke-virtual {v0}, Lorg/apache/commons/text/matcher/StringMatcherFactory;->noneMatcher()Lorg/apache/commons/text/matcher/StringMatcher;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/commons/text/StringTokenizer;->quoteMatcher:Lorg/apache/commons/text/matcher/StringMatcher;

    .line 231
    sget-object v0, Lorg/apache/commons/text/matcher/StringMatcherFactory;->INSTANCE:Lorg/apache/commons/text/matcher/StringMatcherFactory;

    invoke-virtual {v0}, Lorg/apache/commons/text/matcher/StringMatcherFactory;->noneMatcher()Lorg/apache/commons/text/matcher/StringMatcher;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/commons/text/StringTokenizer;->ignoredMatcher:Lorg/apache/commons/text/matcher/StringMatcher;

    .line 234
    sget-object v0, Lorg/apache/commons/text/matcher/StringMatcherFactory;->INSTANCE:Lorg/apache/commons/text/matcher/StringMatcherFactory;

    invoke-virtual {v0}, Lorg/apache/commons/text/matcher/StringMatcherFactory;->noneMatcher()Lorg/apache/commons/text/matcher/StringMatcher;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/commons/text/StringTokenizer;->trimmerMatcher:Lorg/apache/commons/text/matcher/StringMatcher;

    const/4 v0, 0x1

    .line 240
    iput-boolean v0, p0, Lorg/apache/commons/text/StringTokenizer;->ignoreEmptyTokens:Z

    if-eqz p1, :cond_2d

    .line 341
    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object p1

    goto :goto_2e

    :cond_2d
    const/4 p1, 0x0

    :goto_2e
    iput-object p1, p0, Lorg/apache/commons/text/StringTokenizer;->chars:[C

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;C)V
    .registers 3

    .line 353
    invoke-direct {p0, p1}, Lorg/apache/commons/text/StringTokenizer;-><init>(Ljava/lang/String;)V

    .line 354
    invoke-virtual {p0, p2}, Lorg/apache/commons/text/StringTokenizer;->setDelimiterChar(C)Lorg/apache/commons/text/StringTokenizer;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;CC)V
    .registers 4

    .line 369
    invoke-direct {p0, p1, p2}, Lorg/apache/commons/text/StringTokenizer;-><init>(Ljava/lang/String;C)V

    .line 370
    invoke-virtual {p0, p3}, Lorg/apache/commons/text/StringTokenizer;->setQuoteChar(C)Lorg/apache/commons/text/StringTokenizer;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 382
    invoke-direct {p0, p1}, Lorg/apache/commons/text/StringTokenizer;-><init>(Ljava/lang/String;)V

    .line 383
    invoke-virtual {p0, p2}, Lorg/apache/commons/text/StringTokenizer;->setDelimiterString(Ljava/lang/String;)Lorg/apache/commons/text/StringTokenizer;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lorg/apache/commons/text/matcher/StringMatcher;)V
    .registers 3

    .line 395
    invoke-direct {p0, p1}, Lorg/apache/commons/text/StringTokenizer;-><init>(Ljava/lang/String;)V

    .line 396
    invoke-virtual {p0, p2}, Lorg/apache/commons/text/StringTokenizer;->setDelimiterMatcher(Lorg/apache/commons/text/matcher/StringMatcher;)Lorg/apache/commons/text/StringTokenizer;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lorg/apache/commons/text/matcher/StringMatcher;Lorg/apache/commons/text/matcher/StringMatcher;)V
    .registers 4

    .line 411
    invoke-direct {p0, p1, p2}, Lorg/apache/commons/text/StringTokenizer;-><init>(Ljava/lang/String;Lorg/apache/commons/text/matcher/StringMatcher;)V

    .line 412
    invoke-virtual {p0, p3}, Lorg/apache/commons/text/StringTokenizer;->setQuoteMatcher(Lorg/apache/commons/text/matcher/StringMatcher;)Lorg/apache/commons/text/StringTokenizer;

    return-void
.end method

.method public constructor <init>([C)V
    .registers 3

    .line 259
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 225
    sget-object v0, Lorg/apache/commons/text/matcher/StringMatcherFactory;->INSTANCE:Lorg/apache/commons/text/matcher/StringMatcherFactory;

    invoke-virtual {v0}, Lorg/apache/commons/text/matcher/StringMatcherFactory;->splitMatcher()Lorg/apache/commons/text/matcher/StringMatcher;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/commons/text/StringTokenizer;->delimMatcher:Lorg/apache/commons/text/matcher/StringMatcher;

    .line 228
    sget-object v0, Lorg/apache/commons/text/matcher/StringMatcherFactory;->INSTANCE:Lorg/apache/commons/text/matcher/StringMatcherFactory;

    invoke-virtual {v0}, Lorg/apache/commons/text/matcher/StringMatcherFactory;->noneMatcher()Lorg/apache/commons/text/matcher/StringMatcher;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/commons/text/StringTokenizer;->quoteMatcher:Lorg/apache/commons/text/matcher/StringMatcher;

    .line 231
    sget-object v0, Lorg/apache/commons/text/matcher/StringMatcherFactory;->INSTANCE:Lorg/apache/commons/text/matcher/StringMatcherFactory;

    invoke-virtual {v0}, Lorg/apache/commons/text/matcher/StringMatcherFactory;->noneMatcher()Lorg/apache/commons/text/matcher/StringMatcher;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/commons/text/StringTokenizer;->ignoredMatcher:Lorg/apache/commons/text/matcher/StringMatcher;

    .line 234
    sget-object v0, Lorg/apache/commons/text/matcher/StringMatcherFactory;->INSTANCE:Lorg/apache/commons/text/matcher/StringMatcherFactory;

    invoke-virtual {v0}, Lorg/apache/commons/text/matcher/StringMatcherFactory;->noneMatcher()Lorg/apache/commons/text/matcher/StringMatcher;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/commons/text/StringTokenizer;->trimmerMatcher:Lorg/apache/commons/text/matcher/StringMatcher;

    const/4 v0, 0x1

    .line 240
    iput-boolean v0, p0, Lorg/apache/commons/text/StringTokenizer;->ignoreEmptyTokens:Z

    if-eqz p1, :cond_2f

    .line 260
    invoke-virtual {p1}, [C->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [C

    goto :goto_30

    :cond_2f
    const/4 p1, 0x0

    :goto_30
    iput-object p1, p0, Lorg/apache/commons/text/StringTokenizer;->chars:[C

    return-void
.end method

.method public constructor <init>([CC)V
    .registers 3

    .line 272
    invoke-direct {p0, p1}, Lorg/apache/commons/text/StringTokenizer;-><init>([C)V

    .line 273
    invoke-virtual {p0, p2}, Lorg/apache/commons/text/StringTokenizer;->setDelimiterChar(C)Lorg/apache/commons/text/StringTokenizer;

    return-void
.end method

.method public constructor <init>([CCC)V
    .registers 4

    .line 288
    invoke-direct {p0, p1, p2}, Lorg/apache/commons/text/StringTokenizer;-><init>([CC)V

    .line 289
    invoke-virtual {p0, p3}, Lorg/apache/commons/text/StringTokenizer;->setQuoteChar(C)Lorg/apache/commons/text/StringTokenizer;

    return-void
.end method

.method public constructor <init>([CLjava/lang/String;)V
    .registers 3

    .line 301
    invoke-direct {p0, p1}, Lorg/apache/commons/text/StringTokenizer;-><init>([C)V

    .line 302
    invoke-virtual {p0, p2}, Lorg/apache/commons/text/StringTokenizer;->setDelimiterString(Ljava/lang/String;)Lorg/apache/commons/text/StringTokenizer;

    return-void
.end method

.method public constructor <init>([CLorg/apache/commons/text/matcher/StringMatcher;)V
    .registers 3

    .line 314
    invoke-direct {p0, p1}, Lorg/apache/commons/text/StringTokenizer;-><init>([C)V

    .line 315
    invoke-virtual {p0, p2}, Lorg/apache/commons/text/StringTokenizer;->setDelimiterMatcher(Lorg/apache/commons/text/matcher/StringMatcher;)Lorg/apache/commons/text/StringTokenizer;

    return-void
.end method

.method public constructor <init>([CLorg/apache/commons/text/matcher/StringMatcher;Lorg/apache/commons/text/matcher/StringMatcher;)V
    .registers 4

    .line 330
    invoke-direct {p0, p1, p2}, Lorg/apache/commons/text/StringTokenizer;-><init>([CLorg/apache/commons/text/matcher/StringMatcher;)V

    .line 331
    invoke-virtual {p0, p3}, Lorg/apache/commons/text/StringTokenizer;->setQuoteMatcher(Lorg/apache/commons/text/matcher/StringMatcher;)Lorg/apache/commons/text/StringTokenizer;

    return-void
.end method

.method private addToken(Ljava/util/List;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    if-eqz p2, :cond_8

    .line 437
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 438
    :cond_8
    invoke-virtual {p0}, Lorg/apache/commons/text/StringTokenizer;->isIgnoreEmptyTokens()Z

    move-result v0

    if-eqz v0, :cond_f

    return-void

    .line 441
    :cond_f
    invoke-virtual {p0}, Lorg/apache/commons/text/StringTokenizer;->isEmptyTokenAsNull()Z

    move-result v0

    if-eqz v0, :cond_16

    const/4 p2, 0x0

    .line 445
    :cond_16
    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private checkTokenized()V
    .registers 4

    .line 452
    iget-object v0, p0, Lorg/apache/commons/text/StringTokenizer;->tokens:[Ljava/lang/String;

    if-nez v0, :cond_1e

    .line 454
    iget-object v0, p0, Lorg/apache/commons/text/StringTokenizer;->chars:[C

    const/4 v1, 0x0

    if-nez v0, :cond_f

    const/4 v0, 0x0

    .line 456
    invoke-virtual {p0, v0, v1, v1}, Lorg/apache/commons/text/StringTokenizer;->tokenize([CII)Ljava/util/List;

    move-result-object v0

    goto :goto_14

    .line 458
    :cond_f
    array-length v2, v0

    invoke-virtual {p0, v0, v1, v2}, Lorg/apache/commons/text/StringTokenizer;->tokenize([CII)Ljava/util/List;

    move-result-object v0

    .line 460
    :goto_14
    sget-object v1, Lorg/apache/commons/lang3/ArrayUtils;->EMPTY_STRING_ARRAY:[Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    iput-object v0, p0, Lorg/apache/commons/text/StringTokenizer;->tokens:[Ljava/lang/String;

    :cond_1e
    return-void
.end method

.method private static getCSVClone()Lorg/apache/commons/text/StringTokenizer;
    .registers 1

    .line 126
    sget-object v0, Lorg/apache/commons/text/StringTokenizer;->CSV_TOKENIZER_PROTOTYPE:Lorg/apache/commons/text/StringTokenizer;

    invoke-virtual {v0}, Lorg/apache/commons/text/StringTokenizer;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/commons/text/StringTokenizer;

    return-object v0
.end method

.method public static getCSVInstance()Lorg/apache/commons/text/StringTokenizer;
    .registers 1

    .line 140
    invoke-static {}, Lorg/apache/commons/text/StringTokenizer;->getCSVClone()Lorg/apache/commons/text/StringTokenizer;

    move-result-object v0

    return-object v0
.end method

.method public static getCSVInstance(Ljava/lang/String;)Lorg/apache/commons/text/StringTokenizer;
    .registers 2

    .line 166
    invoke-static {}, Lorg/apache/commons/text/StringTokenizer;->getCSVClone()Lorg/apache/commons/text/StringTokenizer;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/apache/commons/text/StringTokenizer;->reset(Ljava/lang/String;)Lorg/apache/commons/text/StringTokenizer;

    move-result-object p0

    return-object p0
.end method

.method public static getCSVInstance([C)Lorg/apache/commons/text/StringTokenizer;
    .registers 2

    .line 153
    invoke-static {}, Lorg/apache/commons/text/StringTokenizer;->getCSVClone()Lorg/apache/commons/text/StringTokenizer;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/apache/commons/text/StringTokenizer;->reset([C)Lorg/apache/commons/text/StringTokenizer;

    move-result-object p0

    return-object p0
.end method

.method private static getTSVClone()Lorg/apache/commons/text/StringTokenizer;
    .registers 1

    .line 175
    sget-object v0, Lorg/apache/commons/text/StringTokenizer;->TSV_TOKENIZER_PROTOTYPE:Lorg/apache/commons/text/StringTokenizer;

    invoke-virtual {v0}, Lorg/apache/commons/text/StringTokenizer;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/commons/text/StringTokenizer;

    return-object v0
.end method

.method public static getTSVInstance()Lorg/apache/commons/text/StringTokenizer;
    .registers 1

    .line 188
    invoke-static {}, Lorg/apache/commons/text/StringTokenizer;->getTSVClone()Lorg/apache/commons/text/StringTokenizer;

    move-result-object v0

    return-object v0
.end method

.method public static getTSVInstance(Ljava/lang/String;)Lorg/apache/commons/text/StringTokenizer;
    .registers 2

    .line 212
    invoke-static {}, Lorg/apache/commons/text/StringTokenizer;->getTSVClone()Lorg/apache/commons/text/StringTokenizer;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/apache/commons/text/StringTokenizer;->reset(Ljava/lang/String;)Lorg/apache/commons/text/StringTokenizer;

    move-result-object p0

    return-object p0
.end method

.method public static getTSVInstance([C)Lorg/apache/commons/text/StringTokenizer;
    .registers 2

    .line 200
    invoke-static {}, Lorg/apache/commons/text/StringTokenizer;->getTSVClone()Lorg/apache/commons/text/StringTokenizer;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/apache/commons/text/StringTokenizer;->reset([C)Lorg/apache/commons/text/StringTokenizer;

    move-result-object p0

    return-object p0
.end method

.method private isQuote([CIIII)Z
    .registers 10

    const/4 v0, 0x0

    move v1, v0

    :goto_2
    if-ge v1, p5, :cond_15

    add-int v2, p2, v1

    if-ge v2, p3, :cond_14

    .line 635
    aget-char v2, p1, v2

    add-int v3, p4, v1

    aget-char v3, p1, v3

    if-eq v2, v3, :cond_11

    goto :goto_14

    :cond_11
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_14
    :goto_14
    return v0

    :cond_15
    const/4 p1, 0x1

    return p1
.end method

.method private readNextToken([CIILorg/apache/commons/text/TextStringBuilder;Ljava/util/List;)I
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([CII",
            "Lorg/apache/commons/text/TextStringBuilder;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    :goto_0
    if-ge p2, p3, :cond_2f

    .line 736
    invoke-virtual {p0}, Lorg/apache/commons/text/StringTokenizer;->getIgnoredMatcher()Lorg/apache/commons/text/matcher/StringMatcher;

    move-result-object v0

    invoke-interface {v0, p1, p2, p2, p3}, Lorg/apache/commons/text/matcher/StringMatcher;->isMatch([CIII)I

    move-result v0

    .line 737
    invoke-virtual {p0}, Lorg/apache/commons/text/StringTokenizer;->getTrimmerMatcher()Lorg/apache/commons/text/matcher/StringMatcher;

    move-result-object v1

    invoke-interface {v1, p1, p2, p2, p3}, Lorg/apache/commons/text/matcher/StringMatcher;->isMatch([CIII)I

    move-result v1

    .line 736
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    if-eqz v0, :cond_2f

    .line 738
    invoke-virtual {p0}, Lorg/apache/commons/text/StringTokenizer;->getDelimiterMatcher()Lorg/apache/commons/text/matcher/StringMatcher;

    move-result-object v1

    invoke-interface {v1, p1, p2, p2, p3}, Lorg/apache/commons/text/matcher/StringMatcher;->isMatch([CIII)I

    move-result v1

    if-gtz v1, :cond_2f

    .line 739
    invoke-virtual {p0}, Lorg/apache/commons/text/StringTokenizer;->getQuoteMatcher()Lorg/apache/commons/text/matcher/StringMatcher;

    move-result-object v1

    invoke-interface {v1, p1, p2, p2, p3}, Lorg/apache/commons/text/matcher/StringMatcher;->isMatch([CIII)I

    move-result v1

    if-lez v1, :cond_2d

    goto :goto_2f

    :cond_2d
    add-int/2addr p2, v0

    goto :goto_0

    :cond_2f
    :goto_2f
    const-string v0, ""

    if-lt p2, p3, :cond_38

    .line 747
    invoke-direct {p0, p5, v0}, Lorg/apache/commons/text/StringTokenizer;->addToken(Ljava/util/List;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    .line 752
    :cond_38
    invoke-virtual {p0}, Lorg/apache/commons/text/StringTokenizer;->getDelimiterMatcher()Lorg/apache/commons/text/matcher/StringMatcher;

    move-result-object v1

    invoke-interface {v1, p1, p2, p2, p3}, Lorg/apache/commons/text/matcher/StringMatcher;->isMatch([CIII)I

    move-result v1

    if-lez v1, :cond_47

    .line 754
    invoke-direct {p0, p5, v0}, Lorg/apache/commons/text/StringTokenizer;->addToken(Ljava/util/List;Ljava/lang/String;)V

    add-int/2addr p2, v1

    return p2

    .line 759
    :cond_47
    invoke-virtual {p0}, Lorg/apache/commons/text/StringTokenizer;->getQuoteMatcher()Lorg/apache/commons/text/matcher/StringMatcher;

    move-result-object v0

    invoke-interface {v0, p1, p2, p2, p3}, Lorg/apache/commons/text/matcher/StringMatcher;->isMatch([CIII)I

    move-result v7

    if-lez v7, :cond_5e

    add-int v2, p2, v7

    move-object v0, p0

    move-object v1, p1

    move v3, p3

    move-object v4, p4

    move-object v5, p5

    move v6, p2

    .line 761
    invoke-direct/range {v0 .. v7}, Lorg/apache/commons/text/StringTokenizer;->readWithQuotes([CIILorg/apache/commons/text/TextStringBuilder;Ljava/util/List;II)I

    move-result p1

    return p1

    :cond_5e
    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    move-object v5, p5

    .line 763
    invoke-direct/range {v0 .. v7}, Lorg/apache/commons/text/StringTokenizer;->readWithQuotes([CIILorg/apache/commons/text/TextStringBuilder;Ljava/util/List;II)I

    move-result p1

    return p1
.end method

.method private readWithQuotes([CIILorg/apache/commons/text/TextStringBuilder;Ljava/util/List;II)I
    .registers 25
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([CII",
            "Lorg/apache/commons/text/TextStringBuilder;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;II)I"
        }
    .end annotation

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move/from16 v8, p2

    move/from16 v9, p3

    move-object/from16 v10, p4

    move-object/from16 v11, p5

    move/from16 v12, p7

    .line 790
    invoke-virtual/range {p4 .. p4}, Lorg/apache/commons/text/TextStringBuilder;->clear()Lorg/apache/commons/text/TextStringBuilder;

    if-lez v12, :cond_15

    const/4 v0, 0x1

    goto :goto_16

    :cond_15
    const/4 v0, 0x0

    :goto_16
    move v15, v0

    move v5, v8

    const/4 v4, 0x0

    :goto_19
    if-ge v5, v9, :cond_ad

    if-eqz v15, :cond_55

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v5

    move/from16 v3, p3

    move v13, v4

    move/from16 v4, p6

    move v14, v5

    move/from16 v5, p7

    .line 806
    invoke-direct/range {v0 .. v5}, Lorg/apache/commons/text/StringTokenizer;->isQuote([CIIII)Z

    move-result v0

    if-eqz v0, :cond_a0

    add-int v16, v14, v12

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, v16

    move/from16 v3, p3

    move/from16 v4, p6

    move/from16 v5, p7

    .line 807
    invoke-direct/range {v0 .. v5}, Lorg/apache/commons/text/StringTokenizer;->isQuote([CIIII)Z

    move-result v0

    if-eqz v0, :cond_50

    .line 809
    invoke-virtual {v10, v7, v14, v12}, Lorg/apache/commons/text/TextStringBuilder;->append([CII)Lorg/apache/commons/text/TextStringBuilder;

    mul-int/lit8 v0, v12, 0x2

    add-int v5, v14, v0

    .line 811
    invoke-virtual/range {p4 .. p4}, Lorg/apache/commons/text/TextStringBuilder;->size()I

    move-result v4

    goto :goto_19

    :cond_50
    move v4, v13

    move/from16 v5, v16

    const/4 v15, 0x0

    goto :goto_19

    :cond_55
    move v13, v4

    move v14, v5

    .line 825
    invoke-virtual/range {p0 .. p0}, Lorg/apache/commons/text/StringTokenizer;->getDelimiterMatcher()Lorg/apache/commons/text/matcher/StringMatcher;

    move-result-object v0

    invoke-interface {v0, v7, v14, v8, v9}, Lorg/apache/commons/text/matcher/StringMatcher;->isMatch([CIII)I

    move-result v0

    if-lez v0, :cond_6c

    const/4 v1, 0x0

    .line 828
    invoke-virtual {v10, v1, v13}, Lorg/apache/commons/text/TextStringBuilder;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v6, v11, v1}, Lorg/apache/commons/text/StringTokenizer;->addToken(Ljava/util/List;Ljava/lang/String;)V

    add-int v5, v14, v0

    return v5

    :cond_6c
    if-lez v12, :cond_84

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v14

    move/from16 v3, p3

    move/from16 v4, p6

    move/from16 v5, p7

    .line 833
    invoke-direct/range {v0 .. v5}, Lorg/apache/commons/text/StringTokenizer;->isQuote([CIIII)Z

    move-result v0

    if-eqz v0, :cond_84

    add-int v5, v14, v12

    move v4, v13

    const/4 v15, 0x1

    goto :goto_19

    .line 840
    :cond_84
    invoke-virtual/range {p0 .. p0}, Lorg/apache/commons/text/StringTokenizer;->getIgnoredMatcher()Lorg/apache/commons/text/matcher/StringMatcher;

    move-result-object v0

    invoke-interface {v0, v7, v14, v8, v9}, Lorg/apache/commons/text/matcher/StringMatcher;->isMatch([CIII)I

    move-result v0

    if-lez v0, :cond_92

    :goto_8e
    add-int v5, v14, v0

    move v4, v13

    goto :goto_19

    .line 849
    :cond_92
    invoke-virtual/range {p0 .. p0}, Lorg/apache/commons/text/StringTokenizer;->getTrimmerMatcher()Lorg/apache/commons/text/matcher/StringMatcher;

    move-result-object v0

    invoke-interface {v0, v7, v14, v8, v9}, Lorg/apache/commons/text/matcher/StringMatcher;->isMatch([CIII)I

    move-result v0

    if-lez v0, :cond_a0

    .line 851
    invoke-virtual {v10, v7, v14, v0}, Lorg/apache/commons/text/TextStringBuilder;->append([CII)Lorg/apache/commons/text/TextStringBuilder;

    goto :goto_8e

    :cond_a0
    add-int/lit8 v5, v14, 0x1

    .line 857
    aget-char v0, v7, v14

    invoke-virtual {v10, v0}, Lorg/apache/commons/text/TextStringBuilder;->append(C)Lorg/apache/commons/text/TextStringBuilder;

    .line 858
    invoke-virtual/range {p4 .. p4}, Lorg/apache/commons/text/TextStringBuilder;->size()I

    move-result v4

    goto/16 :goto_19

    :cond_ad
    move v13, v4

    const/4 v0, 0x0

    .line 862
    invoke-virtual {v10, v0, v13}, Lorg/apache/commons/text/TextStringBuilder;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v6, v11, v0}, Lorg/apache/commons/text/StringTokenizer;->addToken(Ljava/util/List;Ljava/lang/String;)V

    const/4 v0, -0x1

    return v0
.end method


# virtual methods
.method public bridge synthetic add(Ljava/lang/Object;)V
    .registers 2

    .line 94
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lorg/apache/commons/text/StringTokenizer;->add(Ljava/lang/String;)V

    return-void
.end method

.method public add(Ljava/lang/String;)V
    .registers 3

    .line 425
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "add() is unsupported"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public clone()Ljava/lang/Object;
    .registers 2

    .line 473
    :try_start_0
    invoke-virtual {p0}, Lorg/apache/commons/text/StringTokenizer;->cloneReset()Ljava/lang/Object;

    move-result-object v0
    :try_end_4
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_4} :catch_5

    return-object v0

    :catch_5
    const/4 v0, 0x0

    return-object v0
.end method

.method cloneReset()Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 489
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/commons/text/StringTokenizer;

    .line 490
    iget-object v1, v0, Lorg/apache/commons/text/StringTokenizer;->chars:[C

    if-eqz v1, :cond_12

    .line 491
    invoke-virtual {v1}, [C->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [C

    iput-object v1, v0, Lorg/apache/commons/text/StringTokenizer;->chars:[C

    .line 493
    :cond_12
    invoke-virtual {v0}, Lorg/apache/commons/text/StringTokenizer;->reset()Lorg/apache/commons/text/StringTokenizer;

    return-object v0
.end method

.method public getContent()Ljava/lang/String;
    .registers 3

    .line 503
    iget-object v0, p0, Lorg/apache/commons/text/StringTokenizer;->chars:[C

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    .line 506
    :cond_6
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lorg/apache/commons/text/StringTokenizer;->chars:[C

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>([C)V

    return-object v0
.end method

.method public getDelimiterMatcher()Lorg/apache/commons/text/matcher/StringMatcher;
    .registers 2

    .line 515
    iget-object v0, p0, Lorg/apache/commons/text/StringTokenizer;->delimMatcher:Lorg/apache/commons/text/matcher/StringMatcher;

    return-object v0
.end method

.method public getIgnoredMatcher()Lorg/apache/commons/text/matcher/StringMatcher;
    .registers 2

    .line 528
    iget-object v0, p0, Lorg/apache/commons/text/StringTokenizer;->ignoredMatcher:Lorg/apache/commons/text/matcher/StringMatcher;

    return-object v0
.end method

.method public getQuoteMatcher()Lorg/apache/commons/text/matcher/StringMatcher;
    .registers 2

    .line 541
    iget-object v0, p0, Lorg/apache/commons/text/StringTokenizer;->quoteMatcher:Lorg/apache/commons/text/matcher/StringMatcher;

    return-object v0
.end method

.method public getTokenArray()[Ljava/lang/String;
    .registers 2

    .line 550
    invoke-direct {p0}, Lorg/apache/commons/text/StringTokenizer;->checkTokenized()V

    .line 551
    iget-object v0, p0, Lorg/apache/commons/text/StringTokenizer;->tokens:[Ljava/lang/String;

    invoke-virtual {v0}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method public getTokenList()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 560
    invoke-direct {p0}, Lorg/apache/commons/text/StringTokenizer;->checkTokenized()V

    .line 561
    iget-object v0, p0, Lorg/apache/commons/text/StringTokenizer;->tokens:[Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getTrimmerMatcher()Lorg/apache/commons/text/matcher/StringMatcher;
    .registers 2

    .line 574
    iget-object v0, p0, Lorg/apache/commons/text/StringTokenizer;->trimmerMatcher:Lorg/apache/commons/text/matcher/StringMatcher;

    return-object v0
.end method

.method public hasNext()Z
    .registers 3

    .line 584
    invoke-direct {p0}, Lorg/apache/commons/text/StringTokenizer;->checkTokenized()V

    .line 585
    iget v0, p0, Lorg/apache/commons/text/StringTokenizer;->tokenPos:I

    iget-object v1, p0, Lorg/apache/commons/text/StringTokenizer;->tokens:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method public hasPrevious()Z
    .registers 2

    .line 595
    invoke-direct {p0}, Lorg/apache/commons/text/StringTokenizer;->checkTokenized()V

    .line 596
    iget v0, p0, Lorg/apache/commons/text/StringTokenizer;->tokenPos:I

    if-lez v0, :cond_9

    const/4 v0, 0x1

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    return v0
.end method

.method public isEmptyTokenAsNull()Z
    .registers 2

    .line 605
    iget-boolean v0, p0, Lorg/apache/commons/text/StringTokenizer;->emptyAsNull:Z

    return v0
.end method

.method public isIgnoreEmptyTokens()Z
    .registers 2

    .line 614
    iget-boolean v0, p0, Lorg/apache/commons/text/StringTokenizer;->ignoreEmptyTokens:Z

    return v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .registers 2

    .line 94
    invoke-virtual {p0}, Lorg/apache/commons/text/StringTokenizer;->next()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public next()Ljava/lang/String;
    .registers 4

    .line 651
    invoke-virtual {p0}, Lorg/apache/commons/text/StringTokenizer;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 652
    iget-object v0, p0, Lorg/apache/commons/text/StringTokenizer;->tokens:[Ljava/lang/String;

    iget v1, p0, Lorg/apache/commons/text/StringTokenizer;->tokenPos:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/apache/commons/text/StringTokenizer;->tokenPos:I

    aget-object v0, v0, v1

    return-object v0

    .line 654
    :cond_11
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public nextIndex()I
    .registers 2

    .line 664
    iget v0, p0, Lorg/apache/commons/text/StringTokenizer;->tokenPos:I

    return v0
.end method

.method public nextToken()Ljava/lang/String;
    .registers 4

    .line 674
    invoke-virtual {p0}, Lorg/apache/commons/text/StringTokenizer;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 675
    iget-object v0, p0, Lorg/apache/commons/text/StringTokenizer;->tokens:[Ljava/lang/String;

    iget v1, p0, Lorg/apache/commons/text/StringTokenizer;->tokenPos:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/apache/commons/text/StringTokenizer;->tokenPos:I

    aget-object v0, v0, v1

    return-object v0

    :cond_11
    const/4 v0, 0x0

    return-object v0
.end method

.method public bridge synthetic previous()Ljava/lang/Object;
    .registers 2

    .line 94
    invoke-virtual {p0}, Lorg/apache/commons/text/StringTokenizer;->previous()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public previous()Ljava/lang/String;
    .registers 3

    .line 687
    invoke-virtual {p0}, Lorg/apache/commons/text/StringTokenizer;->hasPrevious()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 688
    iget-object v0, p0, Lorg/apache/commons/text/StringTokenizer;->tokens:[Ljava/lang/String;

    iget v1, p0, Lorg/apache/commons/text/StringTokenizer;->tokenPos:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lorg/apache/commons/text/StringTokenizer;->tokenPos:I

    aget-object v0, v0, v1

    return-object v0

    .line 690
    :cond_11
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public previousIndex()I
    .registers 2

    .line 700
    iget v0, p0, Lorg/apache/commons/text/StringTokenizer;->tokenPos:I

    add-int/lit8 v0, v0, -0x1

    return v0
.end method

.method public previousToken()Ljava/lang/String;
    .registers 3

    .line 709
    invoke-virtual {p0}, Lorg/apache/commons/text/StringTokenizer;->hasPrevious()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 710
    iget-object v0, p0, Lorg/apache/commons/text/StringTokenizer;->tokens:[Ljava/lang/String;

    iget v1, p0, Lorg/apache/commons/text/StringTokenizer;->tokenPos:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lorg/apache/commons/text/StringTokenizer;->tokenPos:I

    aget-object v0, v0, v1

    return-object v0

    :cond_11
    const/4 v0, 0x0

    return-object v0
.end method

.method public remove()V
    .registers 3

    .line 874
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "remove() is unsupported"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public reset()Lorg/apache/commons/text/StringTokenizer;
    .registers 2

    const/4 v0, 0x0

    .line 886
    iput v0, p0, Lorg/apache/commons/text/StringTokenizer;->tokenPos:I

    const/4 v0, 0x0

    .line 887
    iput-object v0, p0, Lorg/apache/commons/text/StringTokenizer;->tokens:[Ljava/lang/String;

    return-object p0
.end method

.method public reset(Ljava/lang/String;)Lorg/apache/commons/text/StringTokenizer;
    .registers 2

    .line 914
    invoke-virtual {p0}, Lorg/apache/commons/text/StringTokenizer;->reset()Lorg/apache/commons/text/StringTokenizer;

    if-eqz p1, :cond_a

    .line 915
    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object p1

    goto :goto_b

    :cond_a
    const/4 p1, 0x0

    :goto_b
    iput-object p1, p0, Lorg/apache/commons/text/StringTokenizer;->chars:[C

    return-object p0
.end method

.method public reset([C)Lorg/apache/commons/text/StringTokenizer;
    .registers 2

    .line 900
    invoke-virtual {p0}, Lorg/apache/commons/text/StringTokenizer;->reset()Lorg/apache/commons/text/StringTokenizer;

    if-eqz p1, :cond_c

    .line 901
    invoke-virtual {p1}, [C->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [C

    goto :goto_d

    :cond_c
    const/4 p1, 0x0

    :goto_d
    iput-object p1, p0, Lorg/apache/commons/text/StringTokenizer;->chars:[C

    return-object p0
.end method

.method public bridge synthetic set(Ljava/lang/Object;)V
    .registers 2

    .line 94
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lorg/apache/commons/text/StringTokenizer;->set(Ljava/lang/String;)V

    return-void
.end method

.method public set(Ljava/lang/String;)V
    .registers 3

    .line 929
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "set() is unsupported"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setDelimiterChar(C)Lorg/apache/commons/text/StringTokenizer;
    .registers 3

    .line 940
    sget-object v0, Lorg/apache/commons/text/matcher/StringMatcherFactory;->INSTANCE:Lorg/apache/commons/text/matcher/StringMatcherFactory;

    invoke-virtual {v0, p1}, Lorg/apache/commons/text/matcher/StringMatcherFactory;->charMatcher(C)Lorg/apache/commons/text/matcher/StringMatcher;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/commons/text/StringTokenizer;->setDelimiterMatcher(Lorg/apache/commons/text/matcher/StringMatcher;)Lorg/apache/commons/text/StringTokenizer;

    move-result-object p1

    return-object p1
.end method

.method public setDelimiterMatcher(Lorg/apache/commons/text/matcher/StringMatcher;)Lorg/apache/commons/text/StringTokenizer;
    .registers 2

    if-nez p1, :cond_8

    .line 954
    sget-object p1, Lorg/apache/commons/text/matcher/StringMatcherFactory;->INSTANCE:Lorg/apache/commons/text/matcher/StringMatcherFactory;

    invoke-virtual {p1}, Lorg/apache/commons/text/matcher/StringMatcherFactory;->noneMatcher()Lorg/apache/commons/text/matcher/StringMatcher;

    move-result-object p1

    :cond_8
    iput-object p1, p0, Lorg/apache/commons/text/StringTokenizer;->delimMatcher:Lorg/apache/commons/text/matcher/StringMatcher;

    return-object p0
.end method

.method public setDelimiterString(Ljava/lang/String;)Lorg/apache/commons/text/StringTokenizer;
    .registers 3

    .line 966
    sget-object v0, Lorg/apache/commons/text/matcher/StringMatcherFactory;->INSTANCE:Lorg/apache/commons/text/matcher/StringMatcherFactory;

    invoke-virtual {v0, p1}, Lorg/apache/commons/text/matcher/StringMatcherFactory;->stringMatcher(Ljava/lang/String;)Lorg/apache/commons/text/matcher/StringMatcher;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/commons/text/StringTokenizer;->setDelimiterMatcher(Lorg/apache/commons/text/matcher/StringMatcher;)Lorg/apache/commons/text/StringTokenizer;

    move-result-object p1

    return-object p1
.end method

.method public setEmptyTokenAsNull(Z)Lorg/apache/commons/text/StringTokenizer;
    .registers 2

    .line 977
    iput-boolean p1, p0, Lorg/apache/commons/text/StringTokenizer;->emptyAsNull:Z

    return-object p0
.end method

.method public setIgnoreEmptyTokens(Z)Lorg/apache/commons/text/StringTokenizer;
    .registers 2

    .line 1020
    iput-boolean p1, p0, Lorg/apache/commons/text/StringTokenizer;->ignoreEmptyTokens:Z

    return-object p0
.end method

.method public setIgnoredChar(C)Lorg/apache/commons/text/StringTokenizer;
    .registers 3

    .line 992
    sget-object v0, Lorg/apache/commons/text/matcher/StringMatcherFactory;->INSTANCE:Lorg/apache/commons/text/matcher/StringMatcherFactory;

    invoke-virtual {v0, p1}, Lorg/apache/commons/text/matcher/StringMatcherFactory;->charMatcher(C)Lorg/apache/commons/text/matcher/StringMatcher;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/commons/text/StringTokenizer;->setIgnoredMatcher(Lorg/apache/commons/text/matcher/StringMatcher;)Lorg/apache/commons/text/StringTokenizer;

    move-result-object p1

    return-object p1
.end method

.method public setIgnoredMatcher(Lorg/apache/commons/text/matcher/StringMatcher;)Lorg/apache/commons/text/StringTokenizer;
    .registers 2

    if-eqz p1, :cond_4

    .line 1007
    iput-object p1, p0, Lorg/apache/commons/text/StringTokenizer;->ignoredMatcher:Lorg/apache/commons/text/matcher/StringMatcher;

    :cond_4
    return-object p0
.end method

.method public setQuoteChar(C)Lorg/apache/commons/text/StringTokenizer;
    .registers 3

    .line 1035
    sget-object v0, Lorg/apache/commons/text/matcher/StringMatcherFactory;->INSTANCE:Lorg/apache/commons/text/matcher/StringMatcherFactory;

    invoke-virtual {v0, p1}, Lorg/apache/commons/text/matcher/StringMatcherFactory;->charMatcher(C)Lorg/apache/commons/text/matcher/StringMatcher;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/commons/text/StringTokenizer;->setQuoteMatcher(Lorg/apache/commons/text/matcher/StringMatcher;)Lorg/apache/commons/text/StringTokenizer;

    move-result-object p1

    return-object p1
.end method

.method public setQuoteMatcher(Lorg/apache/commons/text/matcher/StringMatcher;)Lorg/apache/commons/text/StringTokenizer;
    .registers 2

    if-eqz p1, :cond_4

    .line 1050
    iput-object p1, p0, Lorg/apache/commons/text/StringTokenizer;->quoteMatcher:Lorg/apache/commons/text/matcher/StringMatcher;

    :cond_4
    return-object p0
.end method

.method public setTrimmerMatcher(Lorg/apache/commons/text/matcher/StringMatcher;)Lorg/apache/commons/text/StringTokenizer;
    .registers 2

    if-eqz p1, :cond_4

    .line 1066
    iput-object p1, p0, Lorg/apache/commons/text/StringTokenizer;->trimmerMatcher:Lorg/apache/commons/text/matcher/StringMatcher;

    :cond_4
    return-object p0
.end method

.method public size()I
    .registers 2

    .line 1077
    invoke-direct {p0}, Lorg/apache/commons/text/StringTokenizer;->checkTokenized()V

    .line 1078
    iget-object v0, p0, Lorg/apache/commons/text/StringTokenizer;->tokens:[Ljava/lang/String;

    array-length v0, v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 1133
    iget-object v0, p0, Lorg/apache/commons/text/StringTokenizer;->tokens:[Ljava/lang/String;

    if-nez v0, :cond_7

    const-string v0, "StringTokenizer[not tokenized yet]"

    return-object v0

    .line 1136
    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "StringTokenizer"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/apache/commons/text/StringTokenizer;->getTokenList()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected tokenize([CII)Ljava/util/List;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([CII)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    if-eqz p1, :cond_26

    if-nez p3, :cond_5

    goto :goto_26

    .line 1109
    :cond_5
    new-instance v6, Lorg/apache/commons/text/TextStringBuilder;

    invoke-direct {v6}, Lorg/apache/commons/text/TextStringBuilder;-><init>()V

    .line 1110
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    move v2, p2

    :cond_10
    :goto_10
    if-ltz v2, :cond_25

    if-ge v2, p3, :cond_25

    move-object v0, p0

    move-object v1, p1

    move v3, p3

    move-object v4, v6

    move-object v5, v7

    .line 1116
    invoke-direct/range {v0 .. v5}, Lorg/apache/commons/text/StringTokenizer;->readNextToken([CIILorg/apache/commons/text/TextStringBuilder;Ljava/util/List;)I

    move-result v2

    if-lt v2, p3, :cond_10

    const-string p2, ""

    .line 1120
    invoke-direct {p0, v7, p2}, Lorg/apache/commons/text/StringTokenizer;->addToken(Ljava/util/List;Ljava/lang/String;)V

    goto :goto_10

    :cond_25
    return-object v7

    .line 1107
    :cond_26
    :goto_26
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method
