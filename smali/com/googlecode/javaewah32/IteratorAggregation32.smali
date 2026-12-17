###### Class com.googlecode.javaewah32.IteratorAggregation32 (com.googlecode.javaewah32.IteratorAggregation32)
.class public final Lcom/googlecode/javaewah32/IteratorAggregation32;
.super Ljava/lang/Object;
.source "IteratorAggregation32.java"


# static fields
.field public static final DEFAULT_MAX_BUF_SIZE:I = 0x10000


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static andToContainer(Lcom/googlecode/javaewah32/BitmapStorage32;ILcom/googlecode/javaewah32/IteratingRLW32;Lcom/googlecode/javaewah32/IteratingRLW32;)V
    .registers 8

    .line 256
    :goto_0
    invoke-interface {p2}, Lcom/googlecode/javaewah32/IteratingRLW32;->size()I

    move-result v0

    if-lez v0, :cond_92

    invoke-interface {p3}, Lcom/googlecode/javaewah32/IteratingRLW32;->size()I

    move-result v0

    if-lez v0, :cond_92

    add-int/lit8 v0, p1, -0x1

    if-lez p1, :cond_92

    .line 258
    :goto_10
    invoke-interface {p2}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result p1

    const/4 v1, 0x0

    if-gtz p1, :cond_46

    .line 259
    invoke-interface {p3}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result p1

    if-lez p1, :cond_1e

    goto :goto_46

    .line 287
    :cond_1e
    invoke-interface {p2}, Lcom/googlecode/javaewah32/IteratingRLW32;->getNumberOfLiteralWords()I

    move-result p1

    .line 288
    invoke-interface {p3}, Lcom/googlecode/javaewah32/IteratingRLW32;->getNumberOfLiteralWords()I

    move-result v2

    .line 286
    invoke-static {p1, v2}, Ljava/lang/Math;->min(II)I

    move-result p1

    if-lez p1, :cond_44

    sub-int/2addr v0, p1

    :goto_2d
    if-ge v1, p1, :cond_3e

    .line 292
    invoke-interface {p2, v1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getLiteralWordAt(I)I

    move-result v2

    .line 293
    invoke-interface {p3, v1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getLiteralWordAt(I)I

    move-result v3

    and-int/2addr v2, v3

    .line 292
    invoke-interface {p0, v2}, Lcom/googlecode/javaewah32/BitmapStorage32;->addWord(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2d

    .line 294
    :cond_3e
    invoke-interface {p2, p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->discardFirstWords(I)V

    .line 295
    invoke-interface {p3, p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->discardFirstWords(I)V

    :cond_44
    move p1, v0

    goto :goto_0

    .line 261
    :cond_46
    :goto_46
    invoke-interface {p2}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result p1

    .line 262
    invoke-interface {p3}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result v2

    if-ge p1, v2, :cond_52

    const/4 p1, 0x1

    goto :goto_53

    :cond_52
    move p1, v1

    :goto_53
    if-eqz p1, :cond_57

    move-object v2, p2

    goto :goto_58

    :cond_57
    move-object v2, p3

    :goto_58
    if-eqz p1, :cond_5c

    move-object p1, p3

    goto :goto_5d

    :cond_5c
    move-object p1, p2

    .line 267
    :goto_5d
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningBit()Z

    move-result v3

    if-nez v3, :cond_79

    .line 269
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result v3

    .line 268
    invoke-interface {p0, v1, v3}, Lcom/googlecode/javaewah32/BitmapStorage32;->addStreamOfEmptyWords(ZI)V

    .line 271
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result v1

    .line 270
    invoke-interface {v2, v1}, Lcom/googlecode/javaewah32/IteratingRLW32;->discardFirstWords(I)V

    .line 273
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result v1

    .line 272
    invoke-interface {p1, v1}, Lcom/googlecode/javaewah32/IteratingRLW32;->discardFirstWords(I)V

    goto :goto_10

    .line 277
    :cond_79
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result v3

    .line 275
    invoke-static {p0, v2, v3}, Lcom/googlecode/javaewah32/IteratorAggregation32;->discharge(Lcom/googlecode/javaewah32/BitmapStorage32;Lcom/googlecode/javaewah32/IteratingRLW32;I)I

    move-result v2

    .line 279
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result v3

    sub-int/2addr v3, v2

    .line 278
    invoke-interface {p0, v1, v3}, Lcom/googlecode/javaewah32/BitmapStorage32;->addStreamOfEmptyWords(ZI)V

    .line 283
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result v1

    .line 282
    invoke-interface {p1, v1}, Lcom/googlecode/javaewah32/IteratingRLW32;->discardFirstWords(I)V

    goto/16 :goto_10

    :cond_92
    return-void
.end method

.method static andToContainer(Lcom/googlecode/javaewah32/BitmapStorage32;Lcom/googlecode/javaewah32/IteratingRLW32;Lcom/googlecode/javaewah32/IteratingRLW32;)V
    .registers 7

    .line 302
    :cond_0
    :goto_0
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->size()I

    move-result v0

    if-lez v0, :cond_8b

    invoke-interface {p2}, Lcom/googlecode/javaewah32/IteratingRLW32;->size()I

    move-result v0

    if-lez v0, :cond_8b

    .line 303
    :goto_c
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result v0

    const/4 v1, 0x0

    if-gtz v0, :cond_40

    .line 304
    invoke-interface {p2}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result v0

    if-lez v0, :cond_1a

    goto :goto_40

    .line 332
    :cond_1a
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getNumberOfLiteralWords()I

    move-result v0

    .line 333
    invoke-interface {p2}, Lcom/googlecode/javaewah32/IteratingRLW32;->getNumberOfLiteralWords()I

    move-result v2

    .line 331
    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    if-lez v0, :cond_0

    :goto_28
    if-ge v1, v0, :cond_39

    .line 336
    invoke-interface {p1, v1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getLiteralWordAt(I)I

    move-result v2

    .line 337
    invoke-interface {p2, v1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getLiteralWordAt(I)I

    move-result v3

    and-int/2addr v2, v3

    .line 336
    invoke-interface {p0, v2}, Lcom/googlecode/javaewah32/BitmapStorage32;->addWord(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_28

    .line 338
    :cond_39
    invoke-interface {p1, v0}, Lcom/googlecode/javaewah32/IteratingRLW32;->discardFirstWords(I)V

    .line 339
    invoke-interface {p2, v0}, Lcom/googlecode/javaewah32/IteratingRLW32;->discardFirstWords(I)V

    goto :goto_0

    .line 306
    :cond_40
    :goto_40
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result v0

    .line 307
    invoke-interface {p2}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result v2

    if-ge v0, v2, :cond_4c

    const/4 v0, 0x1

    goto :goto_4d

    :cond_4c
    move v0, v1

    :goto_4d
    if-eqz v0, :cond_51

    move-object v2, p1

    goto :goto_52

    :cond_51
    move-object v2, p2

    :goto_52
    if-eqz v0, :cond_56

    move-object v0, p2

    goto :goto_57

    :cond_56
    move-object v0, p1

    .line 312
    :goto_57
    invoke-interface {v0}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningBit()Z

    move-result v3

    if-nez v3, :cond_73

    .line 314
    invoke-interface {v0}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result v3

    .line 313
    invoke-interface {p0, v1, v3}, Lcom/googlecode/javaewah32/BitmapStorage32;->addStreamOfEmptyWords(ZI)V

    .line 316
    invoke-interface {v0}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result v1

    .line 315
    invoke-interface {v2, v1}, Lcom/googlecode/javaewah32/IteratingRLW32;->discardFirstWords(I)V

    .line 318
    invoke-interface {v0}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result v1

    .line 317
    invoke-interface {v0, v1}, Lcom/googlecode/javaewah32/IteratingRLW32;->discardFirstWords(I)V

    goto :goto_c

    .line 322
    :cond_73
    invoke-interface {v0}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result v3

    .line 320
    invoke-static {p0, v2, v3}, Lcom/googlecode/javaewah32/IteratorAggregation32;->discharge(Lcom/googlecode/javaewah32/BitmapStorage32;Lcom/googlecode/javaewah32/IteratingRLW32;I)I

    move-result v2

    .line 324
    invoke-interface {v0}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result v3

    sub-int/2addr v3, v2

    .line 323
    invoke-interface {p0, v1, v3}, Lcom/googlecode/javaewah32/BitmapStorage32;->addStreamOfEmptyWords(ZI)V

    .line 328
    invoke-interface {v0}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result v1

    .line 327
    invoke-interface {v0, v1}, Lcom/googlecode/javaewah32/IteratingRLW32;->discardFirstWords(I)V

    goto :goto_c

    :cond_8b
    return-void
.end method

.method public static varargs bufferedand(I[Lcom/googlecode/javaewah32/IteratingRLW32;)Lcom/googlecode/javaewah32/IteratingRLW32;
    .registers 4

    .line 103
    array-length v0, p1

    if-eqz v0, :cond_1e

    .line 106
    array-length v0, p1

    const/4 v1, 0x1

    if-ne v0, v1, :cond_b

    const/4 p0, 0x0

    .line 107
    aget-object p0, p1, p0

    return-object p0

    .line 108
    :cond_b
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 109
    invoke-static {v0, p1}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 110
    new-instance p1, Lcom/googlecode/javaewah32/BufferedIterator32;

    new-instance v1, Lcom/googlecode/javaewah32/AndIt;

    invoke-direct {v1, v0, p0}, Lcom/googlecode/javaewah32/AndIt;-><init>(Ljava/util/LinkedList;I)V

    invoke-direct {p1, v1}, Lcom/googlecode/javaewah32/BufferedIterator32;-><init>(Lcom/googlecode/javaewah/CloneableIterator;)V

    return-object p1

    .line 104
    :cond_1e
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Need at least one iterator"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static varargs bufferedand([Lcom/googlecode/javaewah32/IteratingRLW32;)Lcom/googlecode/javaewah32/IteratingRLW32;
    .registers 2

    const/high16 v0, 0x10000

    .line 90
    invoke-static {v0, p0}, Lcom/googlecode/javaewah32/IteratorAggregation32;->bufferedand(I[Lcom/googlecode/javaewah32/IteratingRLW32;)Lcom/googlecode/javaewah32/IteratingRLW32;

    move-result-object p0

    return-object p0
.end method

.method public static varargs bufferedor(I[Lcom/googlecode/javaewah32/IteratingRLW32;)Lcom/googlecode/javaewah32/IteratingRLW32;
    .registers 4

    .line 133
    array-length v0, p1

    if-eqz v0, :cond_1e

    .line 136
    array-length v0, p1

    const/4 v1, 0x1

    if-ne v0, v1, :cond_b

    const/4 p0, 0x0

    .line 137
    aget-object p0, p1, p0

    return-object p0

    .line 139
    :cond_b
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 140
    invoke-static {v0, p1}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 141
    new-instance p1, Lcom/googlecode/javaewah32/BufferedIterator32;

    new-instance v1, Lcom/googlecode/javaewah32/ORIt;

    invoke-direct {v1, v0, p0}, Lcom/googlecode/javaewah32/ORIt;-><init>(Ljava/util/LinkedList;I)V

    invoke-direct {p1, v1}, Lcom/googlecode/javaewah32/BufferedIterator32;-><init>(Lcom/googlecode/javaewah/CloneableIterator;)V

    return-object p1

    .line 134
    :cond_1e
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Need at least one iterator"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static varargs bufferedor([Lcom/googlecode/javaewah32/IteratingRLW32;)Lcom/googlecode/javaewah32/IteratingRLW32;
    .registers 2

    const/high16 v0, 0x10000

    .line 120
    invoke-static {v0, p0}, Lcom/googlecode/javaewah32/IteratorAggregation32;->bufferedor(I[Lcom/googlecode/javaewah32/IteratingRLW32;)Lcom/googlecode/javaewah32/IteratingRLW32;

    move-result-object p0

    return-object p0
.end method

.method public static varargs bufferedxor(I[Lcom/googlecode/javaewah32/IteratingRLW32;)Lcom/googlecode/javaewah32/IteratingRLW32;
    .registers 4

    .line 164
    array-length v0, p1

    if-eqz v0, :cond_1e

    .line 167
    array-length v0, p1

    const/4 v1, 0x1

    if-ne v0, v1, :cond_b

    const/4 p0, 0x0

    .line 168
    aget-object p0, p1, p0

    return-object p0

    .line 170
    :cond_b
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 171
    invoke-static {v0, p1}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 172
    new-instance p1, Lcom/googlecode/javaewah32/BufferedIterator32;

    new-instance v1, Lcom/googlecode/javaewah32/XORIt;

    invoke-direct {v1, v0, p0}, Lcom/googlecode/javaewah32/XORIt;-><init>(Ljava/util/LinkedList;I)V

    invoke-direct {p1, v1}, Lcom/googlecode/javaewah32/BufferedIterator32;-><init>(Lcom/googlecode/javaewah/CloneableIterator;)V

    return-object p1

    .line 165
    :cond_1e
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Need at least one iterator"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static varargs bufferedxor([Lcom/googlecode/javaewah32/IteratingRLW32;)Lcom/googlecode/javaewah32/IteratingRLW32;
    .registers 2

    const/high16 v0, 0x10000

    .line 151
    invoke-static {v0, p0}, Lcom/googlecode/javaewah32/IteratorAggregation32;->bufferedxor(I[Lcom/googlecode/javaewah32/IteratingRLW32;)Lcom/googlecode/javaewah32/IteratingRLW32;

    move-result-object p0

    return-object p0
.end method

.method protected static discharge(Lcom/googlecode/javaewah32/BitmapStorage32;Lcom/googlecode/javaewah32/IteratingRLW32;I)I
    .registers 9

    const/4 v0, 0x0

    move v1, v0

    .line 201
    :goto_2
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->size()I

    move-result v2

    if-lez v2, :cond_3b

    if-ge v1, p2, :cond_3b

    .line 202
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result v2

    if-lez v2, :cond_1e

    add-int v3, v2, v1

    if-le v3, p2, :cond_16

    sub-int v2, p2, v1

    .line 207
    :cond_16
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningBit()Z

    move-result v3

    .line 206
    invoke-interface {p0, v3, v2}, Lcom/googlecode/javaewah32/BitmapStorage32;->addStreamOfEmptyWords(ZI)V

    add-int/2addr v1, v2

    .line 210
    :cond_1e
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getNumberOfLiteralWords()I

    move-result v3

    add-int v4, v3, v1

    if-le v4, p2, :cond_28

    sub-int v3, p2, v1

    :cond_28
    move v4, v0

    :goto_29
    if-ge v4, v3, :cond_35

    .line 214
    invoke-interface {p1, v4}, Lcom/googlecode/javaewah32/IteratingRLW32;->getLiteralWordAt(I)I

    move-result v5

    invoke-interface {p0, v5}, Lcom/googlecode/javaewah32/BitmapStorage32;->addWord(I)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_29

    :cond_35
    add-int/2addr v1, v3

    add-int/2addr v3, v2

    .line 217
    invoke-interface {p1, v3}, Lcom/googlecode/javaewah32/IteratingRLW32;->discardFirstWords(I)V

    goto :goto_2

    :cond_3b
    return v1
.end method

.method protected static dischargeAsEmpty(Lcom/googlecode/javaewah32/BitmapStorage32;Lcom/googlecode/javaewah32/IteratingRLW32;)V
    .registers 4

    .line 183
    :goto_0
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->size()I

    move-result v0

    if-lez v0, :cond_12

    const/4 v0, 0x0

    .line 184
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->size()I

    move-result v1

    invoke-interface {p0, v0, v1}, Lcom/googlecode/javaewah32/BitmapStorage32;->addStreamOfEmptyWords(ZI)V

    .line 185
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->next()Z

    goto :goto_0

    :cond_12
    return-void
.end method

.method protected static dischargeNegated(Lcom/googlecode/javaewah32/BitmapStorage32;Lcom/googlecode/javaewah32/IteratingRLW32;I)I
    .registers 9

    const/4 v0, 0x0

    move v1, v0

    .line 233
    :goto_2
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->size()I

    move-result v2

    if-lez v2, :cond_3b

    if-ge v1, p2, :cond_3b

    .line 234
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result v2

    if-lez v2, :cond_1e

    add-int v3, v2, v1

    if-le v3, p2, :cond_16

    sub-int v2, p2, v1

    .line 238
    :cond_16
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningBit()Z

    move-result v3

    invoke-interface {p0, v3, v2}, Lcom/googlecode/javaewah32/BitmapStorage32;->addStreamOfEmptyWords(ZI)V

    add-int/2addr v1, v2

    .line 241
    :cond_1e
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getNumberOfLiteralWords()I

    move-result v3

    add-int v4, v3, v1

    if-le v4, p2, :cond_28

    sub-int v3, p2, v1

    :cond_28
    move v4, v0

    :goto_29
    if-ge v4, v3, :cond_35

    .line 245
    invoke-interface {p1, v4}, Lcom/googlecode/javaewah32/IteratingRLW32;->getLiteralWordAt(I)I

    move-result v5

    invoke-interface {p0, v5}, Lcom/googlecode/javaewah32/BitmapStorage32;->addWord(I)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_29

    :cond_35
    add-int/2addr v1, v3

    add-int/2addr v3, v2

    .line 248
    invoke-interface {p1, v3}, Lcom/googlecode/javaewah32/IteratingRLW32;->discardFirstWords(I)V

    goto :goto_2

    :cond_3b
    return v1
.end method

.method protected static inplaceand([ILcom/googlecode/javaewah32/IteratingRLW32;)I
    .registers 9

    const/4 v0, 0x0

    move v1, v0

    .line 484
    :cond_2
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->size()I

    move-result v2

    if-lez v2, :cond_7e

    add-int/2addr v2, v1

    .line 485
    array-length v3, p0

    if-ge v2, v3, :cond_3e

    .line 486
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result v2

    .line 487
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningBit()Z

    move-result v3

    if-nez v3, :cond_20

    move v3, v1

    :goto_17
    add-int v4, v1, v2

    if-ge v3, v4, :cond_20

    .line 489
    aput v0, p0, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_17

    :cond_20
    add-int/2addr v1, v2

    .line 492
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getNumberOfLiteralWords()I

    move-result v2

    move v3, v0

    :goto_26
    if-ge v3, v2, :cond_37

    add-int/lit8 v4, v1, 0x1

    .line 494
    aget v5, p0, v1

    invoke-interface {p1, v3}, Lcom/googlecode/javaewah32/IteratingRLW32;->getLiteralWordAt(I)I

    move-result v6

    and-int/2addr v5, v6

    aput v5, p0, v1

    add-int/lit8 v3, v3, 0x1

    move v1, v4

    goto :goto_26

    .line 495
    :cond_37
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->next()Z

    move-result v2

    if-nez v2, :cond_2

    return v1

    .line 499
    :cond_3e
    array-length v2, p0

    sub-int/2addr v2, v1

    .line 500
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result v3

    add-int/2addr v3, v1

    .line 501
    array-length v4, p0

    if-le v3, v4, :cond_5b

    .line 502
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningBit()Z

    move-result v3

    if-nez v3, :cond_56

    .line 503
    :goto_4e
    array-length v3, p0

    if-ge v1, v3, :cond_56

    .line 504
    aput v0, p0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_4e

    .line 506
    :cond_56
    invoke-interface {p1, v2}, Lcom/googlecode/javaewah32/IteratingRLW32;->discardFirstWords(I)V

    .line 507
    array-length p0, p0

    return p0

    .line 509
    :cond_5b
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningBit()Z

    move-result v4

    if-nez v4, :cond_68

    :goto_61
    if-ge v1, v3, :cond_68

    .line 511
    aput v0, p0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_61

    .line 513
    :cond_68
    :goto_68
    array-length v1, p0

    if-ge v3, v1, :cond_7a

    add-int/lit8 v1, v3, 0x1

    .line 514
    aget v4, p0, v3

    invoke-interface {p1, v0}, Lcom/googlecode/javaewah32/IteratingRLW32;->getLiteralWordAt(I)I

    move-result v5

    and-int/2addr v4, v5

    aput v4, p0, v3

    add-int/lit8 v0, v0, 0x1

    move v3, v1

    goto :goto_68

    .line 515
    :cond_7a
    invoke-interface {p1, v2}, Lcom/googlecode/javaewah32/IteratingRLW32;->discardFirstWords(I)V

    return v3

    :cond_7e
    return v1
.end method

.method protected static inplaceor([ILcom/googlecode/javaewah32/IteratingRLW32;)I
    .registers 9

    const/4 v0, 0x0

    move v1, v0

    .line 405
    :cond_2
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->size()I

    move-result v2

    if-lez v2, :cond_72

    add-int/2addr v2, v1

    .line 406
    array-length v3, p0

    const/4 v4, -0x1

    if-ge v2, v3, :cond_3a

    .line 407
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result v2

    .line 408
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningBit()Z

    move-result v3

    if-eqz v3, :cond_1c

    add-int v3, v1, v2

    .line 409
    invoke-static {p0, v1, v3, v4}, Ljava/util/Arrays;->fill([IIII)V

    :cond_1c
    add-int/2addr v1, v2

    .line 412
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getNumberOfLiteralWords()I

    move-result v2

    move v3, v0

    :goto_22
    if-ge v3, v2, :cond_33

    add-int/lit8 v4, v1, 0x1

    .line 414
    aget v5, p0, v1

    invoke-interface {p1, v3}, Lcom/googlecode/javaewah32/IteratingRLW32;->getLiteralWordAt(I)I

    move-result v6

    or-int/2addr v5, v6

    aput v5, p0, v1

    add-int/lit8 v3, v3, 0x1

    move v1, v4

    goto :goto_22

    .line 415
    :cond_33
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->next()Z

    move-result v2

    if-nez v2, :cond_2

    return v1

    .line 419
    :cond_3a
    array-length v2, p0

    sub-int/2addr v2, v1

    .line 420
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result v3

    add-int/2addr v3, v1

    .line 421
    array-length v5, p0

    if-le v3, v5, :cond_53

    .line 422
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningBit()Z

    move-result v0

    if-eqz v0, :cond_4e

    .line 423
    array-length v0, p0

    invoke-static {p0, v1, v0, v4}, Ljava/util/Arrays;->fill([IIII)V

    .line 425
    :cond_4e
    invoke-interface {p1, v2}, Lcom/googlecode/javaewah32/IteratingRLW32;->discardFirstWords(I)V

    .line 426
    array-length p0, p0

    return p0

    .line 428
    :cond_53
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningBit()Z

    move-result v5

    if-eqz v5, :cond_5c

    .line 429
    invoke-static {p0, v1, v3, v4}, Ljava/util/Arrays;->fill([IIII)V

    .line 431
    :cond_5c
    :goto_5c
    array-length v1, p0

    if-ge v3, v1, :cond_6e

    add-int/lit8 v1, v3, 0x1

    .line 432
    aget v4, p0, v3

    invoke-interface {p1, v0}, Lcom/googlecode/javaewah32/IteratingRLW32;->getLiteralWordAt(I)I

    move-result v5

    or-int/2addr v4, v5

    aput v4, p0, v3

    add-int/lit8 v0, v0, 0x1

    move v3, v1

    goto :goto_5c

    .line 433
    :cond_6e
    invoke-interface {p1, v2}, Lcom/googlecode/javaewah32/IteratingRLW32;->discardFirstWords(I)V

    return v3

    :cond_72
    return v1
.end method

.method protected static inplacexor([ILcom/googlecode/javaewah32/IteratingRLW32;)I
    .registers 9

    const/4 v0, 0x0

    move v1, v0

    .line 443
    :cond_2
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->size()I

    move-result v2

    if-lez v2, :cond_87

    add-int/2addr v2, v1

    .line 444
    array-length v3, p0

    if-ge v2, v3, :cond_41

    .line 445
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result v2

    .line 446
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningBit()Z

    move-result v3

    if-eqz v3, :cond_23

    move v3, v1

    :goto_17
    add-int v4, v1, v2

    if-ge v3, v4, :cond_23

    .line 448
    aget v4, p0, v3

    not-int v4, v4

    aput v4, p0, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_17

    :cond_23
    add-int/2addr v1, v2

    .line 451
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getNumberOfLiteralWords()I

    move-result v2

    move v3, v0

    :goto_29
    if-ge v3, v2, :cond_3a

    add-int/lit8 v4, v1, 0x1

    .line 453
    aget v5, p0, v1

    invoke-interface {p1, v3}, Lcom/googlecode/javaewah32/IteratingRLW32;->getLiteralWordAt(I)I

    move-result v6

    xor-int/2addr v5, v6

    aput v5, p0, v1

    add-int/lit8 v3, v3, 0x1

    move v1, v4

    goto :goto_29

    .line 454
    :cond_3a
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->next()Z

    move-result v2

    if-nez v2, :cond_2

    return v1

    .line 458
    :cond_41
    array-length v2, p0

    sub-int/2addr v2, v1

    .line 459
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result v3

    add-int/2addr v3, v1

    .line 460
    array-length v4, p0

    if-le v3, v4, :cond_61

    .line 461
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningBit()Z

    move-result v0

    if-eqz v0, :cond_5c

    .line 462
    :goto_51
    array-length v0, p0

    if-ge v1, v0, :cond_5c

    .line 463
    aget v0, p0, v1

    not-int v0, v0

    aput v0, p0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_51

    .line 465
    :cond_5c
    invoke-interface {p1, v2}, Lcom/googlecode/javaewah32/IteratingRLW32;->discardFirstWords(I)V

    .line 466
    array-length p0, p0

    return p0

    .line 468
    :cond_61
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningBit()Z

    move-result v4

    if-eqz v4, :cond_71

    :goto_67
    if-ge v1, v3, :cond_71

    .line 470
    aget v4, p0, v1

    not-int v4, v4

    aput v4, p0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_67

    .line 472
    :cond_71
    :goto_71
    array-length v1, p0

    if-ge v3, v1, :cond_83

    add-int/lit8 v1, v3, 0x1

    .line 473
    aget v4, p0, v3

    invoke-interface {p1, v0}, Lcom/googlecode/javaewah32/IteratingRLW32;->getLiteralWordAt(I)I

    move-result v5

    xor-int/2addr v4, v5

    aput v4, p0, v3

    add-int/lit8 v0, v0, 0x1

    move v3, v1

    goto :goto_71

    .line 474
    :cond_83
    invoke-interface {p1, v2}, Lcom/googlecode/javaewah32/IteratingRLW32;->discardFirstWords(I)V

    return v3

    :cond_87
    return v1
.end method

.method public static not(Lcom/googlecode/javaewah32/IteratingRLW32;)Lcom/googlecode/javaewah32/IteratingRLW32;
    .registers 2

    .line 28
    new-instance v0, Lcom/googlecode/javaewah32/IteratorAggregation32$1;

    invoke-direct {v0, p0}, Lcom/googlecode/javaewah32/IteratorAggregation32$1;-><init>(Lcom/googlecode/javaewah32/IteratingRLW32;)V

    return-object v0
.end method

.method public static xorToContainer(Lcom/googlecode/javaewah32/BitmapStorage32;ILcom/googlecode/javaewah32/IteratingRLW32;Lcom/googlecode/javaewah32/IteratingRLW32;)V
    .registers 9

    .line 356
    :goto_0
    invoke-interface {p2}, Lcom/googlecode/javaewah32/IteratingRLW32;->size()I

    move-result v0

    if-lez v0, :cond_95

    invoke-interface {p3}, Lcom/googlecode/javaewah32/IteratingRLW32;->size()I

    move-result v0

    if-lez v0, :cond_95

    add-int/lit8 v0, p1, -0x1

    if-lez p1, :cond_95

    .line 358
    :goto_10
    invoke-interface {p2}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result p1

    const/4 v1, 0x0

    if-gtz p1, :cond_46

    .line 359
    invoke-interface {p3}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result p1

    if-lez p1, :cond_1e

    goto :goto_46

    .line 389
    :cond_1e
    invoke-interface {p2}, Lcom/googlecode/javaewah32/IteratingRLW32;->getNumberOfLiteralWords()I

    move-result p1

    .line 390
    invoke-interface {p3}, Lcom/googlecode/javaewah32/IteratingRLW32;->getNumberOfLiteralWords()I

    move-result v2

    .line 388
    invoke-static {p1, v2}, Ljava/lang/Math;->min(II)I

    move-result p1

    if-lez p1, :cond_44

    sub-int/2addr v0, p1

    :goto_2d
    if-ge v1, p1, :cond_3e

    .line 394
    invoke-interface {p2, v1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getLiteralWordAt(I)I

    move-result v2

    .line 395
    invoke-interface {p3, v1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getLiteralWordAt(I)I

    move-result v3

    xor-int/2addr v2, v3

    .line 394
    invoke-interface {p0, v2}, Lcom/googlecode/javaewah32/BitmapStorage32;->addWord(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2d

    .line 396
    :cond_3e
    invoke-interface {p2, p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->discardFirstWords(I)V

    .line 397
    invoke-interface {p3, p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->discardFirstWords(I)V

    :cond_44
    move p1, v0

    goto :goto_0

    .line 361
    :cond_46
    :goto_46
    invoke-interface {p2}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result p1

    .line 362
    invoke-interface {p3}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result v2

    const/4 v3, 0x1

    if-ge p1, v2, :cond_53

    move p1, v3

    goto :goto_54

    :cond_53
    move p1, v1

    :goto_54
    if-eqz p1, :cond_58

    move-object v2, p2

    goto :goto_59

    :cond_58
    move-object v2, p3

    :goto_59
    if-eqz p1, :cond_5d

    move-object p1, p3

    goto :goto_5e

    :cond_5d
    move-object p1, p2

    .line 367
    :goto_5e
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningBit()Z

    move-result v4

    if-nez v4, :cond_7c

    .line 369
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result v3

    .line 368
    invoke-static {p0, v2, v3}, Lcom/googlecode/javaewah32/IteratorAggregation32;->discharge(Lcom/googlecode/javaewah32/BitmapStorage32;Lcom/googlecode/javaewah32/IteratingRLW32;I)I

    move-result v2

    .line 371
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result v3

    sub-int/2addr v3, v2

    .line 370
    invoke-interface {p0, v1, v3}, Lcom/googlecode/javaewah32/BitmapStorage32;->addStreamOfEmptyWords(ZI)V

    .line 375
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result v1

    .line 374
    invoke-interface {p1, v1}, Lcom/googlecode/javaewah32/IteratingRLW32;->discardFirstWords(I)V

    goto :goto_10

    .line 379
    :cond_7c
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result v1

    .line 377
    invoke-static {p0, v2, v1}, Lcom/googlecode/javaewah32/IteratorAggregation32;->dischargeNegated(Lcom/googlecode/javaewah32/BitmapStorage32;Lcom/googlecode/javaewah32/IteratingRLW32;I)I

    move-result v1

    .line 381
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result v2

    sub-int/2addr v2, v1

    .line 380
    invoke-interface {p0, v3, v2}, Lcom/googlecode/javaewah32/BitmapStorage32;->addStreamOfEmptyWords(ZI)V

    .line 385
    invoke-interface {p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result v1

    .line 384
    invoke-interface {p1, v1}, Lcom/googlecode/javaewah32/IteratingRLW32;->discardFirstWords(I)V

    goto/16 :goto_10

    :cond_95
    return-void
.end method

###### Class com.googlecode.javaewah32.IteratorAggregation32.AnonymousClass1 (com.googlecode.javaewah32.IteratorAggregation32$1)
.class Lcom/googlecode/javaewah32/IteratorAggregation32$1;
.super Ljava/lang/Object;
.source "IteratorAggregation32.java"

# interfaces
.implements Lcom/googlecode/javaewah32/IteratingRLW32;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/googlecode/javaewah32/IteratorAggregation32;->not(Lcom/googlecode/javaewah32/IteratingRLW32;)Lcom/googlecode/javaewah32/IteratingRLW32;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$x:Lcom/googlecode/javaewah32/IteratingRLW32;


# direct methods
.method constructor <init>(Lcom/googlecode/javaewah32/IteratingRLW32;)V
    .registers 2

    .line 28
    iput-object p1, p0, Lcom/googlecode/javaewah32/IteratorAggregation32$1;->val$x:Lcom/googlecode/javaewah32/IteratingRLW32;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public clone()Lcom/googlecode/javaewah32/IteratingRLW32;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 73
    new-instance v0, Ljava/lang/CloneNotSupportedException;

    invoke-direct {v0}, Ljava/lang/CloneNotSupportedException;-><init>()V

    throw v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 28
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/IteratorAggregation32$1;->clone()Lcom/googlecode/javaewah32/IteratingRLW32;

    move-result-object v0

    return-object v0
.end method

.method public discardFirstWords(I)V
    .registers 3

    .line 62
    iget-object v0, p0, Lcom/googlecode/javaewah32/IteratorAggregation32$1;->val$x:Lcom/googlecode/javaewah32/IteratingRLW32;

    invoke-interface {v0, p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->discardFirstWords(I)V

    return-void
.end method

.method public discardLiteralWords(I)V
    .registers 3

    .line 78
    iget-object v0, p0, Lcom/googlecode/javaewah32/IteratorAggregation32$1;->val$x:Lcom/googlecode/javaewah32/IteratingRLW32;

    invoke-interface {v0, p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->discardLiteralWords(I)V

    return-void
.end method

.method public discardRunningWords()V
    .registers 2

    .line 67
    iget-object v0, p0, Lcom/googlecode/javaewah32/IteratorAggregation32$1;->val$x:Lcom/googlecode/javaewah32/IteratingRLW32;

    invoke-interface {v0}, Lcom/googlecode/javaewah32/IteratingRLW32;->discardRunningWords()V

    return-void
.end method

.method public getLiteralWordAt(I)I
    .registers 3

    .line 37
    iget-object v0, p0, Lcom/googlecode/javaewah32/IteratorAggregation32$1;->val$x:Lcom/googlecode/javaewah32/IteratingRLW32;

    invoke-interface {v0, p1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getLiteralWordAt(I)I

    move-result p1

    not-int p1, p1

    return p1
.end method

.method public getNumberOfLiteralWords()I
    .registers 2

    .line 42
    iget-object v0, p0, Lcom/googlecode/javaewah32/IteratorAggregation32$1;->val$x:Lcom/googlecode/javaewah32/IteratingRLW32;

    invoke-interface {v0}, Lcom/googlecode/javaewah32/IteratingRLW32;->getNumberOfLiteralWords()I

    move-result v0

    return v0
.end method

.method public getRunningBit()Z
    .registers 2

    .line 47
    iget-object v0, p0, Lcom/googlecode/javaewah32/IteratorAggregation32$1;->val$x:Lcom/googlecode/javaewah32/IteratingRLW32;

    invoke-interface {v0}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningBit()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public getRunningLength()I
    .registers 2

    .line 57
    iget-object v0, p0, Lcom/googlecode/javaewah32/IteratorAggregation32$1;->val$x:Lcom/googlecode/javaewah32/IteratingRLW32;

    invoke-interface {v0}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result v0

    return v0
.end method

.method public next()Z
    .registers 2

    .line 32
    iget-object v0, p0, Lcom/googlecode/javaewah32/IteratorAggregation32$1;->val$x:Lcom/googlecode/javaewah32/IteratingRLW32;

    invoke-interface {v0}, Lcom/googlecode/javaewah32/IteratingRLW32;->next()Z

    move-result v0

    return v0
.end method

.method public size()I
    .registers 2

    .line 52
    iget-object v0, p0, Lcom/googlecode/javaewah32/IteratorAggregation32$1;->val$x:Lcom/googlecode/javaewah32/IteratingRLW32;

    invoke-interface {v0}, Lcom/googlecode/javaewah32/IteratingRLW32;->size()I

    move-result v0

    return v0
.end method
