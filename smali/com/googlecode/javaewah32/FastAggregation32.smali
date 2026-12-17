###### Class com.googlecode.javaewah32.FastAggregation32 (com.googlecode.javaewah32.FastAggregation32)
.class public final Lcom/googlecode/javaewah32/FastAggregation32;
.super Ljava/lang/Object;
.source "FastAggregation32.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static varargs bufferedand(I[Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;
    .registers 3

    .line 39
    new-instance v0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-direct {v0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;-><init>()V

    .line 40
    invoke-static {v0, p0, p1}, Lcom/googlecode/javaewah32/FastAggregation32;->bufferedandWithContainer(Lcom/googlecode/javaewah32/BitmapStorage32;I[Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)V

    return-object v0
.end method

.method public static varargs bufferedandWithContainer(Lcom/googlecode/javaewah32/BitmapStorage32;I[Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)V
    .registers 9

    .line 59
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 60
    array-length v1, p2

    const/4 v2, 0x0

    move v3, v2

    :goto_8
    if-ge v3, v1, :cond_17

    aget-object v4, p2, v3

    .line 61
    new-instance v5, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    invoke-direct {v5, v4}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;-><init>(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)V

    invoke-virtual {v0, v5}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    .line 63
    :cond_17
    array-length p2, p2

    mul-int/2addr p1, p2

    new-array p1, p1, [I

    .line 65
    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_1f
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_34

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/googlecode/javaewah32/IteratingRLW32;

    .line 66
    invoke-interface {v1}, Lcom/googlecode/javaewah32/IteratingRLW32;->size()I

    move-result v1

    if-nez v1, :cond_1f

    .line 67
    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    .line 71
    :cond_34
    :goto_34
    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_7e

    const/4 p2, -0x1

    .line 72
    invoke-static {p1, p2}, Ljava/util/Arrays;->fill([II)V

    .line 74
    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const v1, 0x7fffffff

    :cond_45
    :goto_45
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_59

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/googlecode/javaewah32/IteratingRLW32;

    .line 75
    invoke-static {p1, v3}, Lcom/googlecode/javaewah32/IteratorAggregation32;->inplaceand([ILcom/googlecode/javaewah32/IteratingRLW32;)I

    move-result v3

    if-ge v3, v1, :cond_45

    move v1, v3

    goto :goto_45

    :cond_59
    move p2, v2

    :goto_5a
    if-ge p2, v1, :cond_64

    .line 81
    aget v3, p1, p2

    invoke-interface {p0, v3}, Lcom/googlecode/javaewah32/BitmapStorage32;->addWord(I)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_5a

    .line 82
    :cond_64
    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_68
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_34

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/googlecode/javaewah32/IteratingRLW32;

    .line 83
    invoke-interface {v1}, Lcom/googlecode/javaewah32/IteratingRLW32;->size()I

    move-result v1

    if-nez v1, :cond_68

    .line 84
    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    goto :goto_34

    :cond_7e
    return-void
.end method

.method public static varargs bufferedor(I[Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;
    .registers 3

    .line 100
    new-instance v0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-direct {v0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;-><init>()V

    .line 101
    invoke-static {v0, p0, p1}, Lcom/googlecode/javaewah32/FastAggregation32;->bufferedorWithContainer(Lcom/googlecode/javaewah32/BitmapStorage32;I[Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)V

    return-object v0
.end method

.method public static varargs bufferedorWithContainer(Lcom/googlecode/javaewah32/BitmapStorage32;I[Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)V
    .registers 10

    .line 117
    invoke-virtual {p2}, [Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->clone()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    .line 118
    new-instance v0, Lcom/googlecode/javaewah32/FastAggregation32$1;

    invoke-direct {v0}, Lcom/googlecode/javaewah32/FastAggregation32$1;-><init>()V

    invoke-static {p2, v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 126
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 127
    array-length v1, p2

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_17
    if-ge v3, v1, :cond_30

    aget-object v5, p2, v3

    .line 128
    invoke-virtual {v5}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits()I

    move-result v6

    if-le v6, v4, :cond_25

    .line 129
    invoke-virtual {v5}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits()I

    move-result v4

    .line 130
    :cond_25
    new-instance v6, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    invoke-direct {v6, v5}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;-><init>(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)V

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_17

    .line 132
    :cond_30
    new-array p1, p1, [I

    .line 133
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p2

    :goto_36
    if-lez p2, :cond_69

    move v1, v2

    move v3, v1

    :goto_3a
    if-ge v1, p2, :cond_5a

    .line 137
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    invoke-virtual {v5}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->size()I

    move-result v5

    if-lez v5, :cond_56

    .line 140
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/googlecode/javaewah32/IteratingRLW32;

    .line 139
    invoke-static {p1, v5}, Lcom/googlecode/javaewah32/IteratorAggregation32;->inplaceor([ILcom/googlecode/javaewah32/IteratingRLW32;)I

    move-result v5

    if-le v5, v3, :cond_57

    move v3, v5

    goto :goto_57

    :cond_56
    move p2, v1

    :cond_57
    :goto_57
    add-int/lit8 v1, v1, 0x1

    goto :goto_3a

    :cond_5a
    move v1, v2

    :goto_5b
    if-ge v1, v3, :cond_65

    .line 147
    aget v5, p1, v1

    invoke-interface {p0, v5}, Lcom/googlecode/javaewah32/BitmapStorage32;->addWord(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_5b

    .line 148
    :cond_65
    invoke-static {p1, v2}, Ljava/util/Arrays;->fill([II)V

    goto :goto_36

    .line 151
    :cond_69
    invoke-interface {p0, v4}, Lcom/googlecode/javaewah32/BitmapStorage32;->setSizeInBitsWithinLastWord(I)V

    return-void
.end method

.method public static varargs bufferedxor(I[Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;
    .registers 3

    .line 164
    new-instance v0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-direct {v0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;-><init>()V

    .line 165
    invoke-static {v0, p0, p1}, Lcom/googlecode/javaewah32/FastAggregation32;->bufferedxorWithContainer(Lcom/googlecode/javaewah32/BitmapStorage32;I[Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)V

    return-object v0
.end method

.method public static varargs bufferedxorWithContainer(Lcom/googlecode/javaewah32/BitmapStorage32;I[Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)V
    .registers 10

    .line 181
    invoke-virtual {p2}, [Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->clone()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    .line 182
    new-instance v0, Lcom/googlecode/javaewah32/FastAggregation32$2;

    invoke-direct {v0}, Lcom/googlecode/javaewah32/FastAggregation32$2;-><init>()V

    invoke-static {p2, v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 190
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 191
    array-length v1, p2

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_17
    if-ge v3, v1, :cond_30

    aget-object v5, p2, v3

    .line 192
    invoke-virtual {v5}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits()I

    move-result v6

    if-le v6, v4, :cond_25

    .line 193
    invoke-virtual {v5}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits()I

    move-result v4

    .line 194
    :cond_25
    new-instance v6, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    invoke-direct {v6, v5}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;-><init>(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)V

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_17

    .line 196
    :cond_30
    new-array p1, p1, [I

    .line 197
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p2

    :goto_36
    if-lez p2, :cond_69

    move v1, v2

    move v3, v1

    :goto_3a
    if-ge v1, p2, :cond_5a

    .line 201
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    invoke-virtual {v5}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->size()I

    move-result v5

    if-lez v5, :cond_56

    .line 204
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/googlecode/javaewah32/IteratingRLW32;

    .line 203
    invoke-static {p1, v5}, Lcom/googlecode/javaewah32/IteratorAggregation32;->inplacexor([ILcom/googlecode/javaewah32/IteratingRLW32;)I

    move-result v5

    if-le v5, v3, :cond_57

    move v3, v5

    goto :goto_57

    :cond_56
    move p2, v1

    :cond_57
    :goto_57
    add-int/lit8 v1, v1, 0x1

    goto :goto_3a

    :cond_5a
    move v1, v2

    :goto_5b
    if-ge v1, v3, :cond_65

    .line 211
    aget v5, p1, v1

    invoke-interface {p0, v5}, Lcom/googlecode/javaewah32/BitmapStorage32;->addWord(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_5b

    .line 212
    :cond_65
    invoke-static {p1, v2}, Ljava/util/Arrays;->fill([II)V

    goto :goto_36

    .line 214
    :cond_69
    invoke-interface {p0, v4}, Lcom/googlecode/javaewah32/BitmapStorage32;->setSizeInBitsWithinLastWord(I)V

    return-void
.end method

.method public static or(Ljava/util/Iterator;)Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;",
            ">;)",
            "Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;"
        }
    .end annotation

    .line 311
    new-instance v0, Ljava/util/PriorityQueue;

    new-instance v1, Lcom/googlecode/javaewah32/FastAggregation32$6;

    invoke-direct {v1}, Lcom/googlecode/javaewah32/FastAggregation32$6;-><init>()V

    const/16 v2, 0x20

    invoke-direct {v0, v2, v1}, Ljava/util/PriorityQueue;-><init>(ILjava/util/Comparator;)V

    .line 320
    :goto_c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 321
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-virtual {v0, v1}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    goto :goto_c

    .line 322
    :cond_1c
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_28

    new-instance p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-direct {p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;-><init>()V

    return-object p0

    .line 323
    :cond_28
    :goto_28
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->size()I

    move-result p0

    const/4 v1, 0x1

    if-le p0, v1, :cond_43

    .line 324
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    .line 325
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    .line 326
    invoke-virtual {p0, v1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->or(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    goto :goto_28

    .line 328
    :cond_43
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    return-object p0
.end method

.method public static varargs or([Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;
    .registers 4

    .line 259
    new-instance v0, Ljava/util/PriorityQueue;

    array-length v1, p0

    new-instance v2, Lcom/googlecode/javaewah32/FastAggregation32$4;

    invoke-direct {v2}, Lcom/googlecode/javaewah32/FastAggregation32$4;-><init>()V

    invoke-direct {v0, v1, v2}, Ljava/util/PriorityQueue;-><init>(ILjava/util/Comparator;)V

    .line 268
    invoke-static {v0, p0}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 269
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_1a

    new-instance p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-direct {p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;-><init>()V

    return-object p0

    .line 270
    :cond_1a
    :goto_1a
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->size()I

    move-result p0

    const/4 v1, 0x1

    if-le p0, v1, :cond_35

    .line 271
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    .line 272
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    .line 273
    invoke-virtual {p0, v1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->or(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    goto :goto_1a

    .line 275
    :cond_35
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    return-object p0
.end method

.method public static varargs orToContainer(Lcom/googlecode/javaewah32/BitmapStorage32;[Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)V
    .registers 6

    .line 229
    array-length v0, p1

    const/4 v1, 0x2

    if-lt v0, v1, :cond_3c

    .line 232
    new-instance v0, Ljava/util/PriorityQueue;

    array-length v2, p1

    new-instance v3, Lcom/googlecode/javaewah32/FastAggregation32$3;

    invoke-direct {v3}, Lcom/googlecode/javaewah32/FastAggregation32$3;-><init>()V

    invoke-direct {v0, v2, v3}, Ljava/util/PriorityQueue;-><init>(ILjava/util/Comparator;)V

    .line 243
    invoke-static {v0, p1}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 244
    :goto_12
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->size()I

    move-result p1

    if-le p1, v1, :cond_2c

    .line 245
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    .line 246
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    .line 247
    invoke-virtual {p1, v2}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->or(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    goto :goto_12

    .line 249
    :cond_2c
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-virtual {p1, v0, p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->orToContainer(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;Lcom/googlecode/javaewah32/BitmapStorage32;)V

    return-void

    .line 230
    :cond_3c
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "We need at least two bitmaps"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static xor(Ljava/util/Iterator;)Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;",
            ">;)",
            "Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;"
        }
    .end annotation

    .line 338
    new-instance v0, Ljava/util/PriorityQueue;

    new-instance v1, Lcom/googlecode/javaewah32/FastAggregation32$7;

    invoke-direct {v1}, Lcom/googlecode/javaewah32/FastAggregation32$7;-><init>()V

    const/16 v2, 0x20

    invoke-direct {v0, v2, v1}, Ljava/util/PriorityQueue;-><init>(ILjava/util/Comparator;)V

    .line 347
    :goto_c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 348
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-virtual {v0, v1}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    goto :goto_c

    .line 349
    :cond_1c
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_28

    new-instance p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-direct {p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;-><init>()V

    return-object p0

    .line 350
    :cond_28
    :goto_28
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->size()I

    move-result p0

    const/4 v1, 0x1

    if-le p0, v1, :cond_43

    .line 351
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    .line 352
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    .line 353
    invoke-virtual {p0, v1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->xor(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    goto :goto_28

    .line 355
    :cond_43
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    return-object p0
.end method

.method public static varargs xor([Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;
    .registers 4

    .line 285
    new-instance v0, Ljava/util/PriorityQueue;

    array-length v1, p0

    new-instance v2, Lcom/googlecode/javaewah32/FastAggregation32$5;

    invoke-direct {v2}, Lcom/googlecode/javaewah32/FastAggregation32$5;-><init>()V

    invoke-direct {v0, v1, v2}, Ljava/util/PriorityQueue;-><init>(ILjava/util/Comparator;)V

    .line 294
    invoke-static {v0, p0}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 295
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_1a

    new-instance p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-direct {p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;-><init>()V

    return-object p0

    .line 296
    :cond_1a
    :goto_1a
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->size()I

    move-result p0

    const/4 v1, 0x1

    if-le p0, v1, :cond_35

    .line 297
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    .line 298
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    .line 299
    invoke-virtual {p0, v1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->xor(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    goto :goto_1a

    .line 301
    :cond_35
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    return-object p0
.end method

.method public static varargs xorToContainer(Lcom/googlecode/javaewah32/BitmapStorage32;[Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)V
    .registers 6

    .line 371
    array-length v0, p1

    const/4 v1, 0x2

    if-lt v0, v1, :cond_3c

    .line 374
    new-instance v0, Ljava/util/PriorityQueue;

    array-length v2, p1

    new-instance v3, Lcom/googlecode/javaewah32/FastAggregation32$8;

    invoke-direct {v3}, Lcom/googlecode/javaewah32/FastAggregation32$8;-><init>()V

    invoke-direct {v0, v2, v3}, Ljava/util/PriorityQueue;-><init>(ILjava/util/Comparator;)V

    .line 385
    invoke-static {v0, p1}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 386
    :goto_12
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->size()I

    move-result p1

    if-le p1, v1, :cond_2c

    .line 387
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    .line 388
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    .line 389
    invoke-virtual {p1, v2}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->xor(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    goto :goto_12

    .line 391
    :cond_2c
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-virtual {p1, v0, p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->xorToContainer(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;Lcom/googlecode/javaewah32/BitmapStorage32;)V

    return-void

    .line 372
    :cond_3c
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "We need at least two bitmaps"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

###### Class com.googlecode.javaewah32.FastAggregation32.AnonymousClass1 (com.googlecode.javaewah32.FastAggregation32$1)
.class Lcom/googlecode/javaewah32/FastAggregation32$1;
.super Ljava/lang/Object;
.source "FastAggregation32.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/googlecode/javaewah32/FastAggregation32;->bufferedorWithContainer(Lcom/googlecode/javaewah32/BitmapStorage32;I[Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 118
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)I
    .registers 3

    .line 122
    invoke-virtual {p2}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits()I

    move-result p2

    invoke-virtual {p1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits()I

    move-result p1

    sub-int/2addr p2, p1

    return p2
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 118
    check-cast p1, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    check-cast p2, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-virtual {p0, p1, p2}, Lcom/googlecode/javaewah32/FastAggregation32$1;->compare(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)I

    move-result p1

    return p1
.end method

###### Class com.googlecode.javaewah32.FastAggregation32.AnonymousClass2 (com.googlecode.javaewah32.FastAggregation32$2)
.class Lcom/googlecode/javaewah32/FastAggregation32$2;
.super Ljava/lang/Object;
.source "FastAggregation32.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/googlecode/javaewah32/FastAggregation32;->bufferedxorWithContainer(Lcom/googlecode/javaewah32/BitmapStorage32;I[Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 182
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)I
    .registers 3

    .line 186
    invoke-virtual {p2}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits()I

    move-result p2

    invoke-virtual {p1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits()I

    move-result p1

    sub-int/2addr p2, p1

    return p2
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 182
    check-cast p1, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    check-cast p2, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-virtual {p0, p1, p2}, Lcom/googlecode/javaewah32/FastAggregation32$2;->compare(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)I

    move-result p1

    return p1
.end method

###### Class com.googlecode.javaewah32.FastAggregation32.AnonymousClass3 (com.googlecode.javaewah32.FastAggregation32$3)
.class Lcom/googlecode/javaewah32/FastAggregation32$3;
.super Ljava/lang/Object;
.source "FastAggregation32.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/googlecode/javaewah32/FastAggregation32;->orToContainer(Lcom/googlecode/javaewah32/BitmapStorage32;[Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 234
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)I
    .registers 3

    .line 238
    invoke-virtual {p1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBytes()I

    move-result p1

    .line 239
    invoke-virtual {p2}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBytes()I

    move-result p2

    sub-int/2addr p1, p2

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 234
    check-cast p1, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    check-cast p2, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-virtual {p0, p1, p2}, Lcom/googlecode/javaewah32/FastAggregation32$3;->compare(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)I

    move-result p1

    return p1
.end method

###### Class com.googlecode.javaewah32.FastAggregation32.AnonymousClass4 (com.googlecode.javaewah32.FastAggregation32$4)
.class Lcom/googlecode/javaewah32/FastAggregation32$4;
.super Ljava/lang/Object;
.source "FastAggregation32.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/googlecode/javaewah32/FastAggregation32;->or([Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 260
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)I
    .registers 3

    .line 263
    invoke-virtual {p1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBytes()I

    move-result p1

    .line 264
    invoke-virtual {p2}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBytes()I

    move-result p2

    sub-int/2addr p1, p2

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 260
    check-cast p1, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    check-cast p2, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-virtual {p0, p1, p2}, Lcom/googlecode/javaewah32/FastAggregation32$4;->compare(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)I

    move-result p1

    return p1
.end method

###### Class com.googlecode.javaewah32.FastAggregation32.AnonymousClass5 (com.googlecode.javaewah32.FastAggregation32$5)
.class Lcom/googlecode/javaewah32/FastAggregation32$5;
.super Ljava/lang/Object;
.source "FastAggregation32.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/googlecode/javaewah32/FastAggregation32;->xor([Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 286
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)I
    .registers 3

    .line 289
    invoke-virtual {p1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBytes()I

    move-result p1

    .line 290
    invoke-virtual {p2}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBytes()I

    move-result p2

    sub-int/2addr p1, p2

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 286
    check-cast p1, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    check-cast p2, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-virtual {p0, p1, p2}, Lcom/googlecode/javaewah32/FastAggregation32$5;->compare(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)I

    move-result p1

    return p1
.end method

###### Class com.googlecode.javaewah32.FastAggregation32.AnonymousClass6 (com.googlecode.javaewah32.FastAggregation32$6)
.class Lcom/googlecode/javaewah32/FastAggregation32$6;
.super Ljava/lang/Object;
.source "FastAggregation32.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/googlecode/javaewah32/FastAggregation32;->or(Ljava/util/Iterator;)Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 312
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)I
    .registers 3

    .line 315
    invoke-virtual {p1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBytes()I

    move-result p1

    .line 316
    invoke-virtual {p2}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBytes()I

    move-result p2

    sub-int/2addr p1, p2

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 312
    check-cast p1, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    check-cast p2, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-virtual {p0, p1, p2}, Lcom/googlecode/javaewah32/FastAggregation32$6;->compare(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)I

    move-result p1

    return p1
.end method

###### Class com.googlecode.javaewah32.FastAggregation32.AnonymousClass7 (com.googlecode.javaewah32.FastAggregation32$7)
.class Lcom/googlecode/javaewah32/FastAggregation32$7;
.super Ljava/lang/Object;
.source "FastAggregation32.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/googlecode/javaewah32/FastAggregation32;->xor(Ljava/util/Iterator;)Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 339
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)I
    .registers 3

    .line 342
    invoke-virtual {p1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBytes()I

    move-result p1

    .line 343
    invoke-virtual {p2}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBytes()I

    move-result p2

    sub-int/2addr p1, p2

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 339
    check-cast p1, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    check-cast p2, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-virtual {p0, p1, p2}, Lcom/googlecode/javaewah32/FastAggregation32$7;->compare(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)I

    move-result p1

    return p1
.end method

###### Class com.googlecode.javaewah32.FastAggregation32.AnonymousClass8 (com.googlecode.javaewah32.FastAggregation32$8)
.class Lcom/googlecode/javaewah32/FastAggregation32$8;
.super Ljava/lang/Object;
.source "FastAggregation32.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/googlecode/javaewah32/FastAggregation32;->xorToContainer(Lcom/googlecode/javaewah32/BitmapStorage32;[Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 376
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)I
    .registers 3

    .line 380
    invoke-virtual {p1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBytes()I

    move-result p1

    .line 381
    invoke-virtual {p2}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBytes()I

    move-result p2

    sub-int/2addr p1, p2

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 376
    check-cast p1, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    check-cast p2, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-virtual {p0, p1, p2}, Lcom/googlecode/javaewah32/FastAggregation32$8;->compare(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)I

    move-result p1

    return p1
.end method
