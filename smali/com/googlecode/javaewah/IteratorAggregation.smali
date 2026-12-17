###### Class com.googlecode.javaewah.IteratorAggregation (com.googlecode.javaewah.IteratorAggregation)
.class public final Lcom/googlecode/javaewah/IteratorAggregation;
.super Ljava/lang/Object;
.source "IteratorAggregation.java"


# static fields
.field public static final DEFAULT_MAX_BUF_SIZE:I = 0x10000


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static andToContainer(Lcom/googlecode/javaewah/BitmapStorage;ILcom/googlecode/javaewah/IteratingRLW;Lcom/googlecode/javaewah/IteratingRLW;)V
    .registers 12

    .line 246
    :goto_0
    invoke-interface {p2}, Lcom/googlecode/javaewah/IteratingRLW;->size()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_9f

    invoke-interface {p3}, Lcom/googlecode/javaewah/IteratingRLW;->size()J

    move-result-wide v0

    cmp-long v0, v0, v2

    if-lez v0, :cond_9f

    add-int/lit8 v0, p1, -0x1

    if-lez p1, :cond_9f

    .line 248
    :goto_16
    invoke-interface {p2}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v4

    cmp-long p1, v4, v2

    const/4 v1, 0x0

    if-gtz p1, :cond_51

    invoke-interface {p3}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v4

    cmp-long p1, v4, v2

    if-lez p1, :cond_28

    goto :goto_51

    .line 262
    :cond_28
    invoke-interface {p2}, Lcom/googlecode/javaewah/IteratingRLW;->getNumberOfLiteralWords()I

    move-result p1

    invoke-interface {p3}, Lcom/googlecode/javaewah/IteratingRLW;->getNumberOfLiteralWords()I

    move-result v2

    invoke-static {p1, v2}, Ljava/lang/Math;->min(II)I

    move-result p1

    if-lez p1, :cond_4f

    sub-int/2addr v0, p1

    :goto_37
    if-ge v1, p1, :cond_48

    .line 266
    invoke-interface {p2, v1}, Lcom/googlecode/javaewah/IteratingRLW;->getLiteralWordAt(I)J

    move-result-wide v2

    invoke-interface {p3, v1}, Lcom/googlecode/javaewah/IteratingRLW;->getLiteralWordAt(I)J

    move-result-wide v4

    and-long/2addr v2, v4

    invoke-interface {p0, v2, v3}, Lcom/googlecode/javaewah/BitmapStorage;->addWord(J)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_37

    :cond_48
    int-to-long v1, p1

    .line 267
    invoke-interface {p2, v1, v2}, Lcom/googlecode/javaewah/IteratingRLW;->discardFirstWords(J)V

    .line 268
    invoke-interface {p3, v1, v2}, Lcom/googlecode/javaewah/IteratingRLW;->discardFirstWords(J)V

    :cond_4f
    move p1, v0

    goto :goto_0

    .line 249
    :cond_51
    :goto_51
    invoke-interface {p2}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v4

    invoke-interface {p3}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v6

    cmp-long p1, v4, v6

    if-gez p1, :cond_5f

    const/4 p1, 0x1

    goto :goto_60

    :cond_5f
    move p1, v1

    :goto_60
    if-eqz p1, :cond_64

    move-object v4, p2

    goto :goto_65

    :cond_64
    move-object v4, p3

    :goto_65
    if-eqz p1, :cond_69

    move-object p1, p3

    goto :goto_6a

    :cond_69
    move-object p1, p2

    .line 252
    :goto_6a
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningBit()Z

    move-result v5

    if-nez v5, :cond_86

    .line 253
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v5

    invoke-interface {p0, v1, v5, v6}, Lcom/googlecode/javaewah/BitmapStorage;->addStreamOfEmptyWords(ZJ)V

    .line 254
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v5

    invoke-interface {v4, v5, v6}, Lcom/googlecode/javaewah/IteratingRLW;->discardFirstWords(J)V

    .line 255
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v4

    invoke-interface {p1, v4, v5}, Lcom/googlecode/javaewah/IteratingRLW;->discardFirstWords(J)V

    goto :goto_16

    .line 257
    :cond_86
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v5

    invoke-static {p0, v4, v5, v6}, Lcom/googlecode/javaewah/IteratorAggregation;->discharge(Lcom/googlecode/javaewah/BitmapStorage;Lcom/googlecode/javaewah/IteratingRLW;J)J

    move-result-wide v4

    .line 258
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v6

    sub-long/2addr v6, v4

    invoke-interface {p0, v1, v6, v7}, Lcom/googlecode/javaewah/BitmapStorage;->addStreamOfEmptyWords(ZJ)V

    .line 259
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v4

    invoke-interface {p1, v4, v5}, Lcom/googlecode/javaewah/IteratingRLW;->discardFirstWords(J)V

    goto/16 :goto_16

    :cond_9f
    return-void
.end method

.method static andToContainer(Lcom/googlecode/javaewah/BitmapStorage;Lcom/googlecode/javaewah/IteratingRLW;Lcom/googlecode/javaewah/IteratingRLW;)V
    .registers 11

    .line 275
    :cond_0
    :goto_0
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->size()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_99

    invoke-interface {p2}, Lcom/googlecode/javaewah/IteratingRLW;->size()J

    move-result-wide v0

    cmp-long v0, v0, v2

    if-lez v0, :cond_99

    .line 276
    :goto_12
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v0

    cmp-long v0, v0, v2

    const/4 v1, 0x0

    if-gtz v0, :cond_4b

    invoke-interface {p2}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v4

    cmp-long v0, v4, v2

    if-lez v0, :cond_24

    goto :goto_4b

    .line 290
    :cond_24
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->getNumberOfLiteralWords()I

    move-result v0

    invoke-interface {p2}, Lcom/googlecode/javaewah/IteratingRLW;->getNumberOfLiteralWords()I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    if-lez v0, :cond_0

    :goto_32
    if-ge v1, v0, :cond_43

    .line 293
    invoke-interface {p1, v1}, Lcom/googlecode/javaewah/IteratingRLW;->getLiteralWordAt(I)J

    move-result-wide v2

    invoke-interface {p2, v1}, Lcom/googlecode/javaewah/IteratingRLW;->getLiteralWordAt(I)J

    move-result-wide v4

    and-long/2addr v2, v4

    invoke-interface {p0, v2, v3}, Lcom/googlecode/javaewah/BitmapStorage;->addWord(J)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_32

    :cond_43
    int-to-long v0, v0

    .line 294
    invoke-interface {p1, v0, v1}, Lcom/googlecode/javaewah/IteratingRLW;->discardFirstWords(J)V

    .line 295
    invoke-interface {p2, v0, v1}, Lcom/googlecode/javaewah/IteratingRLW;->discardFirstWords(J)V

    goto :goto_0

    .line 277
    :cond_4b
    :goto_4b
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v4

    invoke-interface {p2}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v6

    cmp-long v0, v4, v6

    if-gez v0, :cond_59

    const/4 v0, 0x1

    goto :goto_5a

    :cond_59
    move v0, v1

    :goto_5a
    if-eqz v0, :cond_5e

    move-object v4, p1

    goto :goto_5f

    :cond_5e
    move-object v4, p2

    :goto_5f
    if-eqz v0, :cond_63

    move-object v0, p2

    goto :goto_64

    :cond_63
    move-object v0, p1

    .line 280
    :goto_64
    invoke-interface {v0}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningBit()Z

    move-result v5

    if-nez v5, :cond_80

    .line 281
    invoke-interface {v0}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v5

    invoke-interface {p0, v1, v5, v6}, Lcom/googlecode/javaewah/BitmapStorage;->addStreamOfEmptyWords(ZJ)V

    .line 282
    invoke-interface {v0}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v5

    invoke-interface {v4, v5, v6}, Lcom/googlecode/javaewah/IteratingRLW;->discardFirstWords(J)V

    .line 283
    invoke-interface {v0}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v4

    invoke-interface {v0, v4, v5}, Lcom/googlecode/javaewah/IteratingRLW;->discardFirstWords(J)V

    goto :goto_12

    .line 285
    :cond_80
    invoke-interface {v0}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v5

    invoke-static {p0, v4, v5, v6}, Lcom/googlecode/javaewah/IteratorAggregation;->discharge(Lcom/googlecode/javaewah/BitmapStorage;Lcom/googlecode/javaewah/IteratingRLW;J)J

    move-result-wide v4

    .line 286
    invoke-interface {v0}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v6

    sub-long/2addr v6, v4

    invoke-interface {p0, v1, v6, v7}, Lcom/googlecode/javaewah/BitmapStorage;->addStreamOfEmptyWords(ZJ)V

    .line 287
    invoke-interface {v0}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v4

    invoke-interface {v0, v4, v5}, Lcom/googlecode/javaewah/IteratingRLW;->discardFirstWords(J)V

    goto/16 :goto_12

    :cond_99
    return-void
.end method

.method public static varargs bufferedand(I[Lcom/googlecode/javaewah/IteratingRLW;)Lcom/googlecode/javaewah/IteratingRLW;
    .registers 4

    .line 100
    array-length v0, p1

    if-eqz v0, :cond_1e

    .line 102
    array-length v0, p1

    const/4 v1, 0x1

    if-ne v0, v1, :cond_b

    const/4 p0, 0x0

    .line 103
    aget-object p0, p1, p0

    return-object p0

    .line 104
    :cond_b
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 105
    invoke-static {v0, p1}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 106
    new-instance p1, Lcom/googlecode/javaewah/BufferedIterator;

    new-instance v1, Lcom/googlecode/javaewah/BufferedAndIterator;

    invoke-direct {v1, v0, p0}, Lcom/googlecode/javaewah/BufferedAndIterator;-><init>(Ljava/util/LinkedList;I)V

    invoke-direct {p1, v1}, Lcom/googlecode/javaewah/BufferedIterator;-><init>(Lcom/googlecode/javaewah/CloneableIterator;)V

    return-object p1

    .line 101
    :cond_1e
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Need at least one iterator"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static varargs bufferedand([Lcom/googlecode/javaewah/IteratingRLW;)Lcom/googlecode/javaewah/IteratingRLW;
    .registers 2

    const/high16 v0, 0x10000

    .line 88
    invoke-static {v0, p0}, Lcom/googlecode/javaewah/IteratorAggregation;->bufferedand(I[Lcom/googlecode/javaewah/IteratingRLW;)Lcom/googlecode/javaewah/IteratingRLW;

    move-result-object p0

    return-object p0
.end method

.method public static varargs bufferedor(I[Lcom/googlecode/javaewah/IteratingRLW;)Lcom/googlecode/javaewah/IteratingRLW;
    .registers 4

    .line 130
    array-length v0, p1

    if-eqz v0, :cond_1e

    .line 132
    array-length v0, p1

    const/4 v1, 0x1

    if-ne v0, v1, :cond_b

    const/4 p0, 0x0

    .line 133
    aget-object p0, p1, p0

    return-object p0

    .line 135
    :cond_b
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 136
    invoke-static {v0, p1}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 137
    new-instance p1, Lcom/googlecode/javaewah/BufferedIterator;

    new-instance v1, Lcom/googlecode/javaewah/BufferedORIterator;

    invoke-direct {v1, v0, p0}, Lcom/googlecode/javaewah/BufferedORIterator;-><init>(Ljava/util/LinkedList;I)V

    invoke-direct {p1, v1}, Lcom/googlecode/javaewah/BufferedIterator;-><init>(Lcom/googlecode/javaewah/CloneableIterator;)V

    return-object p1

    .line 131
    :cond_1e
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Need at least one iterator"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static varargs bufferedor([Lcom/googlecode/javaewah/IteratingRLW;)Lcom/googlecode/javaewah/IteratingRLW;
    .registers 2

    const/high16 v0, 0x10000

    .line 117
    invoke-static {v0, p0}, Lcom/googlecode/javaewah/IteratorAggregation;->bufferedor(I[Lcom/googlecode/javaewah/IteratingRLW;)Lcom/googlecode/javaewah/IteratingRLW;

    move-result-object p0

    return-object p0
.end method

.method public static varargs bufferedxor(I[Lcom/googlecode/javaewah/IteratingRLW;)Lcom/googlecode/javaewah/IteratingRLW;
    .registers 4

    .line 158
    array-length v0, p1

    if-eqz v0, :cond_1e

    .line 160
    array-length v0, p1

    const/4 v1, 0x1

    if-ne v0, v1, :cond_b

    const/4 p0, 0x0

    .line 161
    aget-object p0, p1, p0

    return-object p0

    .line 163
    :cond_b
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 164
    invoke-static {v0, p1}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 166
    new-instance p1, Lcom/googlecode/javaewah/BufferedIterator;

    new-instance v1, Lcom/googlecode/javaewah/BufferedXORIterator;

    invoke-direct {v1, v0, p0}, Lcom/googlecode/javaewah/BufferedXORIterator;-><init>(Ljava/util/LinkedList;I)V

    invoke-direct {p1, v1}, Lcom/googlecode/javaewah/BufferedIterator;-><init>(Lcom/googlecode/javaewah/CloneableIterator;)V

    return-object p1

    .line 159
    :cond_1e
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Need at least one iterator"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static varargs bufferedxor([Lcom/googlecode/javaewah/IteratingRLW;)Lcom/googlecode/javaewah/IteratingRLW;
    .registers 2

    const/high16 v0, 0x10000

    .line 147
    invoke-static {v0, p0}, Lcom/googlecode/javaewah/IteratorAggregation;->bufferedxor(I[Lcom/googlecode/javaewah/IteratingRLW;)Lcom/googlecode/javaewah/IteratingRLW;

    move-result-object p0

    return-object p0
.end method

.method protected static discharge(Lcom/googlecode/javaewah/BitmapStorage;Lcom/googlecode/javaewah/IteratingRLW;J)J
    .registers 15

    const-wide/16 v0, 0x0

    move-wide v2, v0

    .line 194
    :goto_3
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->size()J

    move-result-wide v4

    cmp-long v4, v4, v0

    if-lez v4, :cond_4a

    cmp-long v4, v2, p2

    if-gez v4, :cond_4a

    .line 195
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v4

    cmp-long v6, v4, v0

    if-lez v6, :cond_27

    add-long v6, v4, v2

    cmp-long v6, v6, p2

    if-lez v6, :cond_1f

    sub-long v4, p2, v2

    .line 199
    :cond_1f
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningBit()Z

    move-result v6

    invoke-interface {p0, v6, v4, v5}, Lcom/googlecode/javaewah/BitmapStorage;->addStreamOfEmptyWords(ZJ)V

    add-long/2addr v2, v4

    .line 202
    :cond_27
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->getNumberOfLiteralWords()I

    move-result v6

    int-to-long v6, v6

    add-long v8, v6, v2

    cmp-long v8, v8, p2

    if-lez v8, :cond_34

    sub-long v6, p2, v2

    :cond_34
    const/4 v8, 0x0

    :goto_35
    int-to-long v9, v8

    cmp-long v9, v9, v6

    if-gez v9, :cond_44

    .line 206
    invoke-interface {p1, v8}, Lcom/googlecode/javaewah/IteratingRLW;->getLiteralWordAt(I)J

    move-result-wide v9

    invoke-interface {p0, v9, v10}, Lcom/googlecode/javaewah/BitmapStorage;->addWord(J)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_35

    :cond_44
    add-long/2addr v2, v6

    add-long/2addr v6, v4

    .line 209
    invoke-interface {p1, v6, v7}, Lcom/googlecode/javaewah/IteratingRLW;->discardFirstWords(J)V

    goto :goto_3

    :cond_4a
    return-wide v2
.end method

.method protected static dischargeAsEmpty(Lcom/googlecode/javaewah/BitmapStorage;Lcom/googlecode/javaewah/IteratingRLW;)V
    .registers 6

    .line 177
    :goto_0
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->size()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_16

    const/4 v0, 0x0

    .line 178
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->size()J

    move-result-wide v1

    invoke-interface {p0, v0, v1, v2}, Lcom/googlecode/javaewah/BitmapStorage;->addStreamOfEmptyWords(ZJ)V

    .line 179
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->next()Z

    goto :goto_0

    :cond_16
    return-void
.end method

.method protected static dischargeNegated(Lcom/googlecode/javaewah/BitmapStorage;Lcom/googlecode/javaewah/IteratingRLW;J)J
    .registers 15

    const-wide/16 v0, 0x0

    move-wide v2, v0

    .line 224
    :goto_3
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->size()J

    move-result-wide v4

    cmp-long v4, v4, v0

    if-lez v4, :cond_4d

    cmp-long v4, v2, p2

    if-gez v4, :cond_4d

    .line 225
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v4

    cmp-long v6, v4, v0

    if-lez v6, :cond_29

    add-long v6, v4, v2

    cmp-long v6, v6, p2

    if-lez v6, :cond_1f

    sub-long v4, p2, v2

    .line 229
    :cond_1f
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningBit()Z

    move-result v6

    xor-int/lit8 v6, v6, 0x1

    invoke-interface {p0, v6, v4, v5}, Lcom/googlecode/javaewah/BitmapStorage;->addStreamOfEmptyWords(ZJ)V

    add-long/2addr v2, v4

    .line 232
    :cond_29
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->getNumberOfLiteralWords()I

    move-result v6

    int-to-long v6, v6

    add-long v8, v6, v2

    cmp-long v8, v8, p2

    if-lez v8, :cond_36

    sub-long v6, p2, v2

    :cond_36
    const/4 v8, 0x0

    :goto_37
    int-to-long v9, v8

    cmp-long v9, v9, v6

    if-gez v9, :cond_47

    .line 236
    invoke-interface {p1, v8}, Lcom/googlecode/javaewah/IteratingRLW;->getLiteralWordAt(I)J

    move-result-wide v9

    not-long v9, v9

    invoke-interface {p0, v9, v10}, Lcom/googlecode/javaewah/BitmapStorage;->addWord(J)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_37

    :cond_47
    add-long/2addr v2, v6

    add-long/2addr v6, v4

    .line 239
    invoke-interface {p1, v6, v7}, Lcom/googlecode/javaewah/IteratingRLW;->discardFirstWords(J)V

    goto :goto_3

    :cond_4d
    return-wide v2
.end method

.method protected static inplaceand([JLcom/googlecode/javaewah/IteratingRLW;)I
    .registers 11

    const/4 v0, 0x0

    move v1, v0

    .line 423
    :cond_2
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->size()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-lez v6, :cond_8a

    int-to-long v6, v1

    add-long/2addr v6, v2

    .line 424
    array-length v2, p0

    int-to-long v2, v2

    cmp-long v2, v6, v2

    if-gez v2, :cond_47

    .line 425
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v2

    long-to-int v2, v2

    .line 426
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningBit()Z

    move-result v3

    if-nez v3, :cond_29

    move v3, v1

    :goto_20
    add-int v6, v1, v2

    if-ge v3, v6, :cond_29

    .line 428
    aput-wide v4, p0, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_20

    :cond_29
    add-int/2addr v1, v2

    .line 431
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->getNumberOfLiteralWords()I

    move-result v2

    move v3, v0

    :goto_2f
    if-ge v3, v2, :cond_40

    add-int/lit8 v4, v1, 0x1

    .line 433
    aget-wide v5, p0, v1

    invoke-interface {p1, v3}, Lcom/googlecode/javaewah/IteratingRLW;->getLiteralWordAt(I)J

    move-result-wide v7

    and-long/2addr v5, v7

    aput-wide v5, p0, v1

    add-int/lit8 v3, v3, 0x1

    move v1, v4

    goto :goto_2f

    .line 434
    :cond_40
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->next()Z

    move-result v2

    if-nez v2, :cond_2

    return v1

    .line 438
    :cond_47
    array-length v2, p0

    sub-int/2addr v2, v1

    .line 439
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v6

    long-to-int v3, v6

    add-int/2addr v3, v1

    .line 440
    array-length v6, p0

    if-le v3, v6, :cond_66

    .line 441
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningBit()Z

    move-result v0

    if-nez v0, :cond_60

    .line 442
    :goto_58
    array-length v0, p0

    if-ge v1, v0, :cond_60

    .line 443
    aput-wide v4, p0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_58

    :cond_60
    int-to-long v0, v2

    .line 445
    invoke-interface {p1, v0, v1}, Lcom/googlecode/javaewah/IteratingRLW;->discardFirstWords(J)V

    .line 446
    array-length p0, p0

    return p0

    .line 448
    :cond_66
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningBit()Z

    move-result v6

    if-nez v6, :cond_73

    :goto_6c
    if-ge v1, v3, :cond_73

    .line 450
    aput-wide v4, p0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_6c

    .line 452
    :cond_73
    :goto_73
    array-length v1, p0

    if-ge v3, v1, :cond_85

    add-int/lit8 v1, v3, 0x1

    .line 453
    aget-wide v4, p0, v3

    invoke-interface {p1, v0}, Lcom/googlecode/javaewah/IteratingRLW;->getLiteralWordAt(I)J

    move-result-wide v6

    and-long/2addr v4, v6

    aput-wide v4, p0, v3

    add-int/lit8 v0, v0, 0x1

    move v3, v1

    goto :goto_73

    :cond_85
    int-to-long v0, v2

    .line 454
    invoke-interface {p1, v0, v1}, Lcom/googlecode/javaewah/IteratingRLW;->discardFirstWords(J)V

    return v3

    :cond_8a
    return v1
.end method

.method protected static inplaceor([JLcom/googlecode/javaewah/IteratingRLW;)I
    .registers 11

    const/4 v0, 0x0

    move v1, v0

    .line 343
    :cond_2
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->size()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-lez v4, :cond_7f

    int-to-long v4, v1

    add-long/2addr v4, v2

    .line 344
    array-length v2, p0

    int-to-long v2, v2

    cmp-long v2, v4, v2

    const-wide/16 v3, -0x1

    if-gez v2, :cond_44

    .line 345
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v5

    long-to-int v2, v5

    .line 346
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningBit()Z

    move-result v5

    if-eqz v5, :cond_26

    add-int v5, v1, v2

    .line 347
    invoke-static {p0, v1, v5, v3, v4}, Ljava/util/Arrays;->fill([JIIJ)V

    :cond_26
    add-int/2addr v1, v2

    .line 349
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->getNumberOfLiteralWords()I

    move-result v2

    move v3, v0

    :goto_2c
    if-ge v3, v2, :cond_3d

    add-int/lit8 v4, v1, 0x1

    .line 352
    aget-wide v5, p0, v1

    invoke-interface {p1, v3}, Lcom/googlecode/javaewah/IteratingRLW;->getLiteralWordAt(I)J

    move-result-wide v7

    or-long/2addr v5, v7

    aput-wide v5, p0, v1

    add-int/lit8 v3, v3, 0x1

    move v1, v4

    goto :goto_2c

    .line 353
    :cond_3d
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->next()Z

    move-result v2

    if-nez v2, :cond_2

    return v1

    .line 357
    :cond_44
    array-length v2, p0

    sub-int/2addr v2, v1

    .line 358
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v5

    long-to-int v5, v5

    add-int/2addr v5, v1

    .line 360
    array-length v6, p0

    if-le v5, v6, :cond_5f

    .line 361
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningBit()Z

    move-result v0

    if-eqz v0, :cond_59

    .line 362
    array-length v0, p0

    invoke-static {p0, v1, v0, v3, v4}, Ljava/util/Arrays;->fill([JIIJ)V

    :cond_59
    int-to-long v0, v2

    .line 364
    invoke-interface {p1, v0, v1}, Lcom/googlecode/javaewah/IteratingRLW;->discardFirstWords(J)V

    .line 365
    array-length p0, p0

    return p0

    .line 367
    :cond_5f
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningBit()Z

    move-result v6

    if-eqz v6, :cond_68

    .line 368
    invoke-static {p0, v1, v5, v3, v4}, Ljava/util/Arrays;->fill([JIIJ)V

    .line 370
    :cond_68
    :goto_68
    array-length v1, p0

    if-ge v5, v1, :cond_7a

    add-int/lit8 v1, v5, 0x1

    .line 371
    aget-wide v3, p0, v5

    invoke-interface {p1, v0}, Lcom/googlecode/javaewah/IteratingRLW;->getLiteralWordAt(I)J

    move-result-wide v6

    or-long/2addr v3, v6

    aput-wide v3, p0, v5

    add-int/lit8 v0, v0, 0x1

    move v5, v1

    goto :goto_68

    :cond_7a
    int-to-long v0, v2

    .line 372
    invoke-interface {p1, v0, v1}, Lcom/googlecode/javaewah/IteratingRLW;->discardFirstWords(J)V

    return v5

    :cond_7f
    return v1
.end method

.method protected static inplacexor([JLcom/googlecode/javaewah/IteratingRLW;)I
    .registers 11

    const/4 v0, 0x0

    move v1, v0

    .line 382
    :cond_2
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->size()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-lez v4, :cond_93

    int-to-long v4, v1

    add-long/2addr v4, v2

    .line 383
    array-length v2, p0

    int-to-long v2, v2

    cmp-long v2, v4, v2

    if-gez v2, :cond_4a

    .line 384
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v2

    long-to-int v2, v2

    .line 385
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningBit()Z

    move-result v3

    if-eqz v3, :cond_2c

    move v3, v1

    :goto_20
    add-int v4, v1, v2

    if-ge v3, v4, :cond_2c

    .line 387
    aget-wide v4, p0, v3

    not-long v4, v4

    aput-wide v4, p0, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_20

    :cond_2c
    add-int/2addr v1, v2

    .line 390
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->getNumberOfLiteralWords()I

    move-result v2

    move v3, v0

    :goto_32
    if-ge v3, v2, :cond_43

    add-int/lit8 v4, v1, 0x1

    .line 392
    aget-wide v5, p0, v1

    invoke-interface {p1, v3}, Lcom/googlecode/javaewah/IteratingRLW;->getLiteralWordAt(I)J

    move-result-wide v7

    xor-long/2addr v5, v7

    aput-wide v5, p0, v1

    add-int/lit8 v3, v3, 0x1

    move v1, v4

    goto :goto_32

    .line 393
    :cond_43
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->next()Z

    move-result v2

    if-nez v2, :cond_2

    return v1

    .line 397
    :cond_4a
    array-length v2, p0

    sub-int/2addr v2, v1

    .line 398
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v3

    long-to-int v3, v3

    add-int/2addr v3, v1

    .line 399
    array-length v4, p0

    if-le v3, v4, :cond_6c

    .line 400
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningBit()Z

    move-result v0

    if-eqz v0, :cond_66

    .line 401
    :goto_5b
    array-length v0, p0

    if-ge v1, v0, :cond_66

    .line 402
    aget-wide v3, p0, v1

    not-long v3, v3

    aput-wide v3, p0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_5b

    :cond_66
    int-to-long v0, v2

    .line 404
    invoke-interface {p1, v0, v1}, Lcom/googlecode/javaewah/IteratingRLW;->discardFirstWords(J)V

    .line 405
    array-length p0, p0

    return p0

    .line 407
    :cond_6c
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningBit()Z

    move-result v4

    if-eqz v4, :cond_7c

    :goto_72
    if-ge v1, v3, :cond_7c

    .line 409
    aget-wide v4, p0, v1

    not-long v4, v4

    aput-wide v4, p0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_72

    .line 411
    :cond_7c
    :goto_7c
    array-length v1, p0

    if-ge v3, v1, :cond_8e

    add-int/lit8 v1, v3, 0x1

    .line 412
    aget-wide v4, p0, v3

    invoke-interface {p1, v0}, Lcom/googlecode/javaewah/IteratingRLW;->getLiteralWordAt(I)J

    move-result-wide v6

    xor-long/2addr v4, v6

    aput-wide v4, p0, v3

    add-int/lit8 v0, v0, 0x1

    move v3, v1

    goto :goto_7c

    :cond_8e
    int-to-long v0, v2

    .line 413
    invoke-interface {p1, v0, v1}, Lcom/googlecode/javaewah/IteratingRLW;->discardFirstWords(J)V

    return v3

    :cond_93
    return v1
.end method

.method public static not(Lcom/googlecode/javaewah/IteratingRLW;)Lcom/googlecode/javaewah/IteratingRLW;
    .registers 2

    .line 26
    new-instance v0, Lcom/googlecode/javaewah/IteratorAggregation$1;

    invoke-direct {v0, p0}, Lcom/googlecode/javaewah/IteratorAggregation$1;-><init>(Lcom/googlecode/javaewah/IteratingRLW;)V

    return-object v0
.end method

.method public static xorToContainer(Lcom/googlecode/javaewah/BitmapStorage;ILcom/googlecode/javaewah/IteratingRLW;Lcom/googlecode/javaewah/IteratingRLW;)V
    .registers 13

    .line 312
    :goto_0
    invoke-interface {p2}, Lcom/googlecode/javaewah/IteratingRLW;->size()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_a2

    invoke-interface {p3}, Lcom/googlecode/javaewah/IteratingRLW;->size()J

    move-result-wide v0

    cmp-long v0, v0, v2

    if-lez v0, :cond_a2

    add-int/lit8 v0, p1, -0x1

    if-lez p1, :cond_a2

    .line 314
    :goto_16
    invoke-interface {p2}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v4

    cmp-long p1, v4, v2

    const/4 v1, 0x0

    if-gtz p1, :cond_51

    invoke-interface {p3}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v4

    cmp-long p1, v4, v2

    if-lez p1, :cond_28

    goto :goto_51

    .line 328
    :cond_28
    invoke-interface {p2}, Lcom/googlecode/javaewah/IteratingRLW;->getNumberOfLiteralWords()I

    move-result p1

    invoke-interface {p3}, Lcom/googlecode/javaewah/IteratingRLW;->getNumberOfLiteralWords()I

    move-result v2

    invoke-static {p1, v2}, Ljava/lang/Math;->min(II)I

    move-result p1

    if-lez p1, :cond_4f

    sub-int/2addr v0, p1

    :goto_37
    if-ge v1, p1, :cond_48

    .line 332
    invoke-interface {p2, v1}, Lcom/googlecode/javaewah/IteratingRLW;->getLiteralWordAt(I)J

    move-result-wide v2

    invoke-interface {p3, v1}, Lcom/googlecode/javaewah/IteratingRLW;->getLiteralWordAt(I)J

    move-result-wide v4

    xor-long/2addr v2, v4

    invoke-interface {p0, v2, v3}, Lcom/googlecode/javaewah/BitmapStorage;->addWord(J)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_37

    :cond_48
    int-to-long v1, p1

    .line 333
    invoke-interface {p2, v1, v2}, Lcom/googlecode/javaewah/IteratingRLW;->discardFirstWords(J)V

    .line 334
    invoke-interface {p3, v1, v2}, Lcom/googlecode/javaewah/IteratingRLW;->discardFirstWords(J)V

    :cond_4f
    move p1, v0

    goto :goto_0

    .line 315
    :cond_51
    :goto_51
    invoke-interface {p2}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v4

    invoke-interface {p3}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v6

    cmp-long p1, v4, v6

    const/4 v4, 0x1

    if-gez p1, :cond_60

    move p1, v4

    goto :goto_61

    :cond_60
    move p1, v1

    :goto_61
    if-eqz p1, :cond_65

    move-object v5, p2

    goto :goto_66

    :cond_65
    move-object v5, p3

    :goto_66
    if-eqz p1, :cond_6a

    move-object p1, p3

    goto :goto_6b

    :cond_6a
    move-object p1, p2

    .line 318
    :goto_6b
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningBit()Z

    move-result v6

    if-nez v6, :cond_89

    .line 319
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v6

    invoke-static {p0, v5, v6, v7}, Lcom/googlecode/javaewah/IteratorAggregation;->discharge(Lcom/googlecode/javaewah/BitmapStorage;Lcom/googlecode/javaewah/IteratingRLW;J)J

    move-result-wide v4

    .line 320
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v6

    sub-long/2addr v6, v4

    invoke-interface {p0, v1, v6, v7}, Lcom/googlecode/javaewah/BitmapStorage;->addStreamOfEmptyWords(ZJ)V

    .line 321
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v4

    invoke-interface {p1, v4, v5}, Lcom/googlecode/javaewah/IteratingRLW;->discardFirstWords(J)V

    goto :goto_16

    .line 323
    :cond_89
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v6

    invoke-static {p0, v5, v6, v7}, Lcom/googlecode/javaewah/IteratorAggregation;->dischargeNegated(Lcom/googlecode/javaewah/BitmapStorage;Lcom/googlecode/javaewah/IteratingRLW;J)J

    move-result-wide v5

    .line 324
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v7

    sub-long/2addr v7, v5

    invoke-interface {p0, v4, v7, v8}, Lcom/googlecode/javaewah/BitmapStorage;->addStreamOfEmptyWords(ZJ)V

    .line 325
    invoke-interface {p1}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v4

    invoke-interface {p1, v4, v5}, Lcom/googlecode/javaewah/IteratingRLW;->discardFirstWords(J)V

    goto/16 :goto_16

    :cond_a2
    return-void
.end method

###### Class com.googlecode.javaewah.IteratorAggregation.AnonymousClass1 (com.googlecode.javaewah.IteratorAggregation$1)
.class Lcom/googlecode/javaewah/IteratorAggregation$1;
.super Ljava/lang/Object;
.source "IteratorAggregation.java"

# interfaces
.implements Lcom/googlecode/javaewah/IteratingRLW;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/googlecode/javaewah/IteratorAggregation;->not(Lcom/googlecode/javaewah/IteratingRLW;)Lcom/googlecode/javaewah/IteratingRLW;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$x:Lcom/googlecode/javaewah/IteratingRLW;


# direct methods
.method constructor <init>(Lcom/googlecode/javaewah/IteratingRLW;)V
    .registers 2

    .line 26
    iput-object p1, p0, Lcom/googlecode/javaewah/IteratorAggregation$1;->val$x:Lcom/googlecode/javaewah/IteratingRLW;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public clone()Lcom/googlecode/javaewah/IteratingRLW;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 71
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

    .line 26
    invoke-virtual {p0}, Lcom/googlecode/javaewah/IteratorAggregation$1;->clone()Lcom/googlecode/javaewah/IteratingRLW;

    move-result-object v0

    return-object v0
.end method

.method public discardFirstWords(J)V
    .registers 4

    .line 60
    iget-object v0, p0, Lcom/googlecode/javaewah/IteratorAggregation$1;->val$x:Lcom/googlecode/javaewah/IteratingRLW;

    invoke-interface {v0, p1, p2}, Lcom/googlecode/javaewah/IteratingRLW;->discardFirstWords(J)V

    return-void
.end method

.method public discardLiteralWords(J)V
    .registers 4

    .line 76
    iget-object v0, p0, Lcom/googlecode/javaewah/IteratorAggregation$1;->val$x:Lcom/googlecode/javaewah/IteratingRLW;

    invoke-interface {v0, p1, p2}, Lcom/googlecode/javaewah/IteratingRLW;->discardLiteralWords(J)V

    return-void
.end method

.method public discardRunningWords()V
    .registers 2

    .line 65
    iget-object v0, p0, Lcom/googlecode/javaewah/IteratorAggregation$1;->val$x:Lcom/googlecode/javaewah/IteratingRLW;

    invoke-interface {v0}, Lcom/googlecode/javaewah/IteratingRLW;->discardRunningWords()V

    return-void
.end method

.method public getLiteralWordAt(I)J
    .registers 4

    .line 35
    iget-object v0, p0, Lcom/googlecode/javaewah/IteratorAggregation$1;->val$x:Lcom/googlecode/javaewah/IteratingRLW;

    invoke-interface {v0, p1}, Lcom/googlecode/javaewah/IteratingRLW;->getLiteralWordAt(I)J

    move-result-wide v0

    not-long v0, v0

    return-wide v0
.end method

.method public getNumberOfLiteralWords()I
    .registers 2

    .line 40
    iget-object v0, p0, Lcom/googlecode/javaewah/IteratorAggregation$1;->val$x:Lcom/googlecode/javaewah/IteratingRLW;

    invoke-interface {v0}, Lcom/googlecode/javaewah/IteratingRLW;->getNumberOfLiteralWords()I

    move-result v0

    return v0
.end method

.method public getRunningBit()Z
    .registers 2

    .line 45
    iget-object v0, p0, Lcom/googlecode/javaewah/IteratorAggregation$1;->val$x:Lcom/googlecode/javaewah/IteratingRLW;

    invoke-interface {v0}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningBit()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public getRunningLength()J
    .registers 3

    .line 55
    iget-object v0, p0, Lcom/googlecode/javaewah/IteratorAggregation$1;->val$x:Lcom/googlecode/javaewah/IteratingRLW;

    invoke-interface {v0}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v0

    return-wide v0
.end method

.method public next()Z
    .registers 2

    .line 30
    iget-object v0, p0, Lcom/googlecode/javaewah/IteratorAggregation$1;->val$x:Lcom/googlecode/javaewah/IteratingRLW;

    invoke-interface {v0}, Lcom/googlecode/javaewah/IteratingRLW;->next()Z

    move-result v0

    return v0
.end method

.method public size()J
    .registers 3

    .line 50
    iget-object v0, p0, Lcom/googlecode/javaewah/IteratorAggregation$1;->val$x:Lcom/googlecode/javaewah/IteratingRLW;

    invoke-interface {v0}, Lcom/googlecode/javaewah/IteratingRLW;->size()J

    move-result-wide v0

    return-wide v0
.end method
