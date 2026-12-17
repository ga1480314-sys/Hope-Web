###### Class org.apache.commons.text.RandomStringGenerator (org.apache.commons.text.RandomStringGenerator)
.class public final Lorg/apache/commons/text/RandomStringGenerator;
.super Ljava/lang/Object;
.source "RandomStringGenerator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/commons/text/RandomStringGenerator$Builder;
    }
.end annotation


# instance fields
.field private final characterList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Character;",
            ">;"
        }
    .end annotation
.end field

.field private final inclusivePredicates:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/apache/commons/text/CharacterPredicate;",
            ">;"
        }
    .end annotation
.end field

.field private final maximumCodePoint:I

.field private final minimumCodePoint:I

.field private final random:Lorg/apache/commons/text/TextRandomProvider;


# direct methods
.method private constructor <init>(IILjava/util/Set;Lorg/apache/commons/text/TextRandomProvider;Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/Set<",
            "Lorg/apache/commons/text/CharacterPredicate;",
            ">;",
            "Lorg/apache/commons/text/TextRandomProvider;",
            "Ljava/util/List<",
            "Ljava/lang/Character;",
            ">;)V"
        }
    .end annotation

    .line 331
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 332
    iput p1, p0, Lorg/apache/commons/text/RandomStringGenerator;->minimumCodePoint:I

    .line 333
    iput p2, p0, Lorg/apache/commons/text/RandomStringGenerator;->maximumCodePoint:I

    .line 334
    iput-object p3, p0, Lorg/apache/commons/text/RandomStringGenerator;->inclusivePredicates:Ljava/util/Set;

    .line 335
    iput-object p4, p0, Lorg/apache/commons/text/RandomStringGenerator;->random:Lorg/apache/commons/text/TextRandomProvider;

    .line 336
    iput-object p5, p0, Lorg/apache/commons/text/RandomStringGenerator;->characterList:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(IILjava/util/Set;Lorg/apache/commons/text/TextRandomProvider;Ljava/util/List;Lorg/apache/commons/text/RandomStringGenerator$1;)V
    .registers 7

    .line 60
    invoke-direct/range {p0 .. p5}, Lorg/apache/commons/text/RandomStringGenerator;-><init>(IILjava/util/Set;Lorg/apache/commons/text/TextRandomProvider;Ljava/util/List;)V

    return-void
.end method

.method private generateRandomNumber(II)I
    .registers 4

    .line 439
    iget-object v0, p0, Lorg/apache/commons/text/RandomStringGenerator;->random:Lorg/apache/commons/text/TextRandomProvider;

    if-eqz v0, :cond_d

    sub-int/2addr p2, p1

    add-int/lit8 p2, p2, 0x1

    .line 440
    invoke-interface {v0, p2}, Lorg/apache/commons/text/TextRandomProvider;->nextInt(I)I

    move-result p2

    add-int/2addr p2, p1

    return p2

    .line 442
    :cond_d
    invoke-static {}, Ljava/util/concurrent/ThreadLocalRandom;->current()Ljava/util/concurrent/ThreadLocalRandom;

    move-result-object v0

    add-int/lit8 p2, p2, 0x1

    invoke-virtual {v0, p1, p2}, Ljava/util/concurrent/ThreadLocalRandom;->nextInt(II)I

    move-result p1

    return p1
.end method

.method private generateRandomNumber(Ljava/util/List;)I
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Character;",
            ">;)I"
        }
    .end annotation

    .line 453
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    .line 454
    iget-object v1, p0, Lorg/apache/commons/text/RandomStringGenerator;->random:Lorg/apache/commons/text/TextRandomProvider;

    const/4 v2, 0x0

    if-eqz v1, :cond_1a

    .line 455
    invoke-interface {v1, v0}, Lorg/apache/commons/text/TextRandomProvider;->nextInt(I)I

    move-result v0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/String;->codePointAt(I)I

    move-result p1

    return p1

    .line 457
    :cond_1a
    invoke-static {}, Ljava/util/concurrent/ThreadLocalRandom;->current()Ljava/util/concurrent/ThreadLocalRandom;

    move-result-object v1

    invoke-virtual {v1, v2, v0}, Ljava/util/concurrent/ThreadLocalRandom;->nextInt(II)I

    move-result v0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/String;->codePointAt(I)I

    move-result p1

    return p1
.end method


# virtual methods
.method public generate(I)Ljava/lang/String;
    .registers 9

    if-nez p1, :cond_5

    const-string p1, ""

    return-object p1

    :cond_5
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-lez p1, :cond_b

    move v2, v0

    goto :goto_c

    :cond_b
    move v2, v1

    :goto_c
    int-to-long v3, p1

    const-string v5, "Length %d is smaller than zero."

    .line 366
    invoke-static {v2, v5, v3, v4}, Lorg/apache/commons/lang3/Validate;->isTrue(ZLjava/lang/String;J)V

    .line 368
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, p1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 373
    :cond_17
    iget-object p1, p0, Lorg/apache/commons/text/RandomStringGenerator;->characterList:Ljava/util/List;

    if-eqz p1, :cond_28

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_28

    .line 374
    iget-object p1, p0, Lorg/apache/commons/text/RandomStringGenerator;->characterList:Ljava/util/List;

    invoke-direct {p0, p1}, Lorg/apache/commons/text/RandomStringGenerator;->generateRandomNumber(Ljava/util/List;)I

    move-result p1

    goto :goto_30

    .line 376
    :cond_28
    iget p1, p0, Lorg/apache/commons/text/RandomStringGenerator;->minimumCodePoint:I

    iget v5, p0, Lorg/apache/commons/text/RandomStringGenerator;->maximumCodePoint:I

    invoke-direct {p0, p1, v5}, Lorg/apache/commons/text/RandomStringGenerator;->generateRandomNumber(II)I

    move-result p1

    .line 378
    :goto_30
    invoke-static {p1}, Ljava/lang/Character;->getType(I)I

    move-result v5

    if-eqz v5, :cond_64

    const/16 v6, 0x12

    if-eq v5, v6, :cond_64

    const/16 v6, 0x13

    if-eq v5, v6, :cond_64

    .line 386
    iget-object v5, p0, Lorg/apache/commons/text/RandomStringGenerator;->inclusivePredicates:Ljava/util/Set;

    if-eqz v5, :cond_5e

    .line 388
    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_46
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5a

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/apache/commons/text/CharacterPredicate;

    .line 389
    invoke-interface {v6, p1}, Lorg/apache/commons/text/CharacterPredicate;->test(I)Z

    move-result v6

    if-eqz v6, :cond_46

    move v5, v0

    goto :goto_5b

    :cond_5a
    move v5, v1

    :goto_5b
    if-nez v5, :cond_5e

    goto :goto_64

    .line 399
    :cond_5e
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->appendCodePoint(I)Ljava/lang/StringBuilder;

    const-wide/16 v5, 0x1

    sub-long/2addr v3, v5

    :cond_64
    :goto_64
    const-wide/16 v5, 0x0

    cmp-long p1, v3, v5

    if-nez p1, :cond_17

    .line 404
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public generate(II)Ljava/lang/String;
    .registers 9

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ltz p1, :cond_6

    move v2, v0

    goto :goto_7

    :cond_6
    move v2, v1

    :goto_7
    const-string v3, "Minimum length %d is smaller than zero."

    int-to-long v4, p1

    .line 422
    invoke-static {v2, v3, v4, v5}, Lorg/apache/commons/lang3/Validate;->isTrue(ZLjava/lang/String;J)V

    if-gt p1, p2, :cond_11

    move v2, v0

    goto :goto_12

    :cond_11
    move v2, v1

    :goto_12
    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    .line 424
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v3, v0

    const-string v0, "Maximum length %d is smaller than minimum length %d."

    .line 423
    invoke-static {v2, v0, v3}, Lorg/apache/commons/lang3/Validate;->isTrue(ZLjava/lang/String;[Ljava/lang/Object;)V

    .line 425
    invoke-direct {p0, p1, p2}, Lorg/apache/commons/text/RandomStringGenerator;->generateRandomNumber(II)I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/apache/commons/text/RandomStringGenerator;->generate(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.commons.text.RandomStringGenerator.AnonymousClass1 (org.apache.commons.text.RandomStringGenerator$1)
.class synthetic Lorg/apache/commons/text/RandomStringGenerator$1;
.super Ljava/lang/Object;
.source "RandomStringGenerator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/text/RandomStringGenerator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation

###### Class org.apache.commons.text.RandomStringGenerator.Builder (org.apache.commons.text.RandomStringGenerator$Builder)
.class public Lorg/apache/commons/text/RandomStringGenerator$Builder;
.super Ljava/lang/Object;
.source "RandomStringGenerator.java"

# interfaces
.implements Lorg/apache/commons/text/Builder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/text/RandomStringGenerator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/apache/commons/text/Builder<",
        "Lorg/apache/commons/text/RandomStringGenerator;",
        ">;"
    }
.end annotation


# static fields
.field public static final DEFAULT_LENGTH:I = 0x0

.field public static final DEFAULT_MAXIMUM_CODE_POINT:I = 0x10ffff

.field public static final DEFAULT_MINIMUM_CODE_POINT:I


# instance fields
.field private characterList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Character;",
            ">;"
        }
    .end annotation
.end field

.field private inclusivePredicates:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/apache/commons/text/CharacterPredicate;",
            ">;"
        }
    .end annotation
.end field

.field private maximumCodePoint:I

.field private minimumCodePoint:I

.field private random:Lorg/apache/commons/text/TextRandomProvider;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 106
    iput v0, p0, Lorg/apache/commons/text/RandomStringGenerator$Builder;->minimumCodePoint:I

    const v0, 0x10ffff

    .line 111
    iput v0, p0, Lorg/apache/commons/text/RandomStringGenerator$Builder;->maximumCodePoint:I

    return-void
.end method


# virtual methods
.method public bridge synthetic build()Ljava/lang/Object;
    .registers 2

    .line 85
    invoke-virtual {p0}, Lorg/apache/commons/text/RandomStringGenerator$Builder;->build()Lorg/apache/commons/text/RandomStringGenerator;

    move-result-object v0

    return-object v0
.end method

.method public build()Lorg/apache/commons/text/RandomStringGenerator;
    .registers 9

    .line 135
    new-instance v7, Lorg/apache/commons/text/RandomStringGenerator;

    iget v1, p0, Lorg/apache/commons/text/RandomStringGenerator$Builder;->minimumCodePoint:I

    iget v2, p0, Lorg/apache/commons/text/RandomStringGenerator$Builder;->maximumCodePoint:I

    iget-object v3, p0, Lorg/apache/commons/text/RandomStringGenerator$Builder;->inclusivePredicates:Ljava/util/Set;

    iget-object v4, p0, Lorg/apache/commons/text/RandomStringGenerator$Builder;->random:Lorg/apache/commons/text/TextRandomProvider;

    iget-object v5, p0, Lorg/apache/commons/text/RandomStringGenerator$Builder;->characterList:Ljava/util/List;

    const/4 v6, 0x0

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lorg/apache/commons/text/RandomStringGenerator;-><init>(IILjava/util/Set;Lorg/apache/commons/text/TextRandomProvider;Ljava/util/List;Lorg/apache/commons/text/RandomStringGenerator$1;)V

    return-object v7
.end method

.method public varargs filteredBy([Lorg/apache/commons/text/CharacterPredicate;)Lorg/apache/commons/text/RandomStringGenerator$Builder;
    .registers 3

    .line 154
    invoke-static {p1}, Lorg/apache/commons/lang3/ArrayUtils;->isEmpty([Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 p1, 0x0

    .line 155
    iput-object p1, p0, Lorg/apache/commons/text/RandomStringGenerator$Builder;->inclusivePredicates:Ljava/util/Set;

    return-object p0

    .line 159
    :cond_a
    iget-object v0, p0, Lorg/apache/commons/text/RandomStringGenerator$Builder;->inclusivePredicates:Ljava/util/Set;

    if-nez v0, :cond_16

    .line 160
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/apache/commons/text/RandomStringGenerator$Builder;->inclusivePredicates:Ljava/util/Set;

    goto :goto_19

    .line 162
    :cond_16
    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 165
    :goto_19
    iget-object v0, p0, Lorg/apache/commons/text/RandomStringGenerator$Builder;->inclusivePredicates:Ljava/util/Set;

    invoke-static {v0, p1}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    return-object p0
.end method

.method public varargs selectFrom([C)Lorg/apache/commons/text/RandomStringGenerator$Builder;
    .registers 6

    .line 186
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/apache/commons/text/RandomStringGenerator$Builder;->characterList:Ljava/util/List;

    .line 187
    array-length v0, p1

    const/4 v1, 0x0

    :goto_9
    if-ge v1, v0, :cond_19

    aget-char v2, p1, v1

    .line 188
    iget-object v3, p0, Lorg/apache/commons/text/RandomStringGenerator$Builder;->characterList:Ljava/util/List;

    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v2

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_19
    return-object p0
.end method

.method public usingRandom(Lorg/apache/commons/text/TextRandomProvider;)Lorg/apache/commons/text/RandomStringGenerator$Builder;
    .registers 2

    .line 223
    iput-object p1, p0, Lorg/apache/commons/text/RandomStringGenerator$Builder;->random:Lorg/apache/commons/text/TextRandomProvider;

    return-object p0
.end method

.method public withinRange(II)Lorg/apache/commons/text/RandomStringGenerator$Builder;
    .registers 9

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-gt p1, p2, :cond_6

    move v2, v0

    goto :goto_7

    :cond_6
    move v2, v1

    :goto_7
    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    .line 280
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v0

    const-string v4, "Minimum code point %d is larger than maximum code point %d"

    .line 279
    invoke-static {v2, v4, v3}, Lorg/apache/commons/lang3/Validate;->isTrue(ZLjava/lang/String;[Ljava/lang/Object;)V

    if-ltz p1, :cond_1f

    move v2, v0

    goto :goto_20

    :cond_1f
    move v2, v1

    :goto_20
    const-string v3, "Minimum code point %d is negative"

    int-to-long v4, p1

    .line 281
    invoke-static {v2, v3, v4, v5}, Lorg/apache/commons/lang3/Validate;->isTrue(ZLjava/lang/String;J)V

    const v2, 0x10ffff

    if-gt p2, v2, :cond_2c

    goto :goto_2d

    :cond_2c
    move v0, v1

    :goto_2d
    const-string v1, "Value %d is larger than Character.MAX_CODE_POINT."

    int-to-long v2, p2

    .line 282
    invoke-static {v0, v1, v2, v3}, Lorg/apache/commons/lang3/Validate;->isTrue(ZLjava/lang/String;J)V

    .line 285
    iput p1, p0, Lorg/apache/commons/text/RandomStringGenerator$Builder;->minimumCodePoint:I

    .line 286
    iput p2, p0, Lorg/apache/commons/text/RandomStringGenerator$Builder;->maximumCodePoint:I

    return-object p0
.end method

.method public varargs withinRange([[C)Lorg/apache/commons/text/RandomStringGenerator$Builder;
    .registers 11

    .line 244
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/apache/commons/text/RandomStringGenerator$Builder;->characterList:Ljava/util/List;

    .line 245
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_a
    if-ge v2, v0, :cond_4b

    aget-object v3, p1, v2

    .line 246
    array-length v4, v3

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-ne v4, v5, :cond_15

    move v4, v6

    goto :goto_16

    :cond_15
    move v4, v1

    :goto_16
    const-string v7, "Each pair must contain minimum and maximum code point"

    new-array v8, v1, [Ljava/lang/Object;

    invoke-static {v4, v7, v8}, Lorg/apache/commons/lang3/Validate;->isTrue(ZLjava/lang/String;[Ljava/lang/Object;)V

    .line 248
    aget-char v4, v3, v1

    .line 249
    aget-char v3, v3, v6

    if-gt v4, v3, :cond_25

    move v7, v6

    goto :goto_26

    :cond_25
    move v7, v1

    :goto_26
    new-array v5, v5, [Ljava/lang/Object;

    .line 251
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v5, v1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v5, v6

    const-string v6, "Minimum code point %d is larger than maximum code point %d"

    .line 250
    invoke-static {v7, v6, v5}, Lorg/apache/commons/lang3/Validate;->isTrue(ZLjava/lang/String;[Ljava/lang/Object;)V

    :goto_39
    if-gt v4, v3, :cond_48

    .line 254
    iget-object v5, p0, Lorg/apache/commons/text/RandomStringGenerator$Builder;->characterList:Ljava/util/List;

    int-to-char v6, v4

    invoke-static {v6}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_39

    :cond_48
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_4b
    return-object p0
.end method
