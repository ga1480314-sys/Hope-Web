###### Class com.googlecode.javaewah.FastAggregation (com.googlecode.javaewah.FastAggregation)
.class public final Lcom/googlecode/javaewah/FastAggregation;
.super Ljava/lang/Object;
.source "FastAggregation.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static varargs bufferedand(I[Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;
    .registers 3

    .line 39
    new-instance v0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-direct {v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;-><init>()V

    .line 40
    invoke-static {v0, p0, p1}, Lcom/googlecode/javaewah/FastAggregation;->bufferedandWithContainer(Lcom/googlecode/javaewah/BitmapStorage;I[Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V

    return-object v0
.end method

.method public static varargs bufferedandWithContainer(Lcom/googlecode/javaewah/BitmapStorage;I[Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V
    .registers 12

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
    new-instance v5, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    invoke-direct {v5, v4}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;-><init>(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V

    invoke-virtual {v0, v5}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    .line 64
    :cond_17
    array-length p2, p2

    mul-int/2addr p1, p2

    new-array p1, p1, [J

    .line 66
    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_1f
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const-wide/16 v3, 0x0

    if-eqz v1, :cond_38

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/googlecode/javaewah/IteratingRLW;

    .line 67
    invoke-interface {v1}, Lcom/googlecode/javaewah/IteratingRLW;->size()J

    move-result-wide v5

    cmp-long v1, v5, v3

    if-nez v1, :cond_1f

    .line 68
    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    .line 72
    :cond_38
    :goto_38
    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_8b

    const-wide/16 v5, -0x1

    .line 73
    invoke-static {p1, v5, v6}, Ljava/util/Arrays;->fill([JJ)V

    .line 75
    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const-wide/32 v5, 0x7fffffff

    :cond_4a
    :goto_4a
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_61

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/googlecode/javaewah/IteratingRLW;

    .line 76
    invoke-static {p1, v1}, Lcom/googlecode/javaewah/IteratorAggregation;->inplaceand([JLcom/googlecode/javaewah/IteratingRLW;)I

    move-result v1

    int-to-long v7, v1

    cmp-long v1, v7, v5

    if-gez v1, :cond_4a

    move-wide v5, v7

    goto :goto_4a

    :cond_61
    move p2, v2

    :goto_62
    int-to-long v7, p2

    cmp-long v1, v7, v5

    if-gez v1, :cond_6f

    .line 82
    aget-wide v7, p1, p2

    invoke-interface {p0, v7, v8}, Lcom/googlecode/javaewah/BitmapStorage;->addWord(J)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_62

    .line 83
    :cond_6f
    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_73
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_38

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/googlecode/javaewah/IteratingRLW;

    .line 84
    invoke-interface {v1}, Lcom/googlecode/javaewah/IteratingRLW;->size()J

    move-result-wide v5

    cmp-long v1, v5, v3

    if-nez v1, :cond_73

    .line 85
    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    goto :goto_38

    :cond_8b
    return-void
.end method

.method public static varargs bufferedor(I[Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;
    .registers 3

    .line 101
    new-instance v0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-direct {v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;-><init>()V

    .line 102
    invoke-static {v0, p0, p1}, Lcom/googlecode/javaewah/FastAggregation;->bufferedorWithContainer(Lcom/googlecode/javaewah/BitmapStorage;I[Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V

    return-object v0
.end method

.method public static varargs bufferedorWithContainer(Lcom/googlecode/javaewah/BitmapStorage;I[Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V
    .registers 14

    .line 118
    invoke-virtual {p2}, [Lcom/googlecode/javaewah/EWAHCompressedBitmap;->clone()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    .line 119
    new-instance v0, Lcom/googlecode/javaewah/FastAggregation$1;

    invoke-direct {v0}, Lcom/googlecode/javaewah/FastAggregation$1;-><init>()V

    invoke-static {p2, v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 127
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 128
    array-length v1, p2

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_17
    if-ge v3, v1, :cond_30

    aget-object v5, p2, v3

    .line 129
    invoke-virtual {v5}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits()I

    move-result v6

    if-le v6, v4, :cond_25

    .line 130
    invoke-virtual {v5}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits()I

    move-result v4

    .line 131
    :cond_25
    new-instance v6, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    invoke-direct {v6, v5}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;-><init>(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_17

    .line 133
    :cond_30
    new-array p1, p1, [J

    .line 134
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p2

    :goto_36
    if-lez p2, :cond_73

    const-wide/16 v5, 0x0

    move v1, v2

    move-wide v7, v5

    :goto_3c
    if-ge v1, p2, :cond_61

    .line 138
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    invoke-virtual {v3}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->size()J

    move-result-wide v9

    cmp-long v3, v9, v5

    if-lez v3, :cond_5d

    .line 141
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/googlecode/javaewah/IteratingRLW;

    .line 140
    invoke-static {p1, v3}, Lcom/googlecode/javaewah/IteratorAggregation;->inplaceor([JLcom/googlecode/javaewah/IteratingRLW;)I

    move-result v3

    int-to-long v9, v3

    cmp-long v3, v9, v7

    if-lez v3, :cond_5e

    move-wide v7, v9

    goto :goto_5e

    :cond_5d
    move p2, v1

    :cond_5e
    :goto_5e
    add-int/lit8 v1, v1, 0x1

    goto :goto_3c

    :cond_61
    move v1, v2

    :goto_62
    int-to-long v9, v1

    cmp-long v3, v9, v7

    if-gez v3, :cond_6f

    .line 148
    aget-wide v9, p1, v1

    invoke-interface {p0, v9, v10}, Lcom/googlecode/javaewah/BitmapStorage;->addWord(J)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_62

    .line 149
    :cond_6f
    invoke-static {p1, v5, v6}, Ljava/util/Arrays;->fill([JJ)V

    goto :goto_36

    .line 152
    :cond_73
    invoke-interface {p0, v4}, Lcom/googlecode/javaewah/BitmapStorage;->setSizeInBitsWithinLastWord(I)V

    return-void
.end method

.method public static varargs bufferedxor(I[Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;
    .registers 3

    .line 165
    new-instance v0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-direct {v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;-><init>()V

    .line 166
    invoke-static {v0, p0, p1}, Lcom/googlecode/javaewah/FastAggregation;->bufferedxorWithContainer(Lcom/googlecode/javaewah/BitmapStorage;I[Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V

    return-object v0
.end method

.method public static varargs bufferedxorWithContainer(Lcom/googlecode/javaewah/BitmapStorage;I[Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V
    .registers 14

    .line 183
    invoke-virtual {p2}, [Lcom/googlecode/javaewah/EWAHCompressedBitmap;->clone()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    .line 184
    new-instance v0, Lcom/googlecode/javaewah/FastAggregation$2;

    invoke-direct {v0}, Lcom/googlecode/javaewah/FastAggregation$2;-><init>()V

    invoke-static {p2, v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 192
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 193
    array-length v1, p2

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_17
    if-ge v3, v1, :cond_30

    aget-object v5, p2, v3

    .line 194
    invoke-virtual {v5}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits()I

    move-result v6

    if-le v6, v4, :cond_25

    .line 195
    invoke-virtual {v5}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits()I

    move-result v4

    .line 196
    :cond_25
    new-instance v6, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    invoke-direct {v6, v5}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;-><init>(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_17

    .line 198
    :cond_30
    new-array p1, p1, [J

    .line 199
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p2

    :goto_36
    if-lez p2, :cond_73

    const-wide/16 v5, 0x0

    move v1, v2

    move-wide v7, v5

    :goto_3c
    if-ge v1, p2, :cond_61

    .line 203
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    invoke-virtual {v3}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->size()J

    move-result-wide v9

    cmp-long v3, v9, v5

    if-lez v3, :cond_5d

    .line 204
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/googlecode/javaewah/IteratingRLW;

    invoke-static {p1, v3}, Lcom/googlecode/javaewah/IteratorAggregation;->inplacexor([JLcom/googlecode/javaewah/IteratingRLW;)I

    move-result v3

    int-to-long v9, v3

    cmp-long v3, v9, v7

    if-lez v3, :cond_5e

    move-wide v7, v9

    goto :goto_5e

    :cond_5d
    move p2, v1

    :cond_5e
    :goto_5e
    add-int/lit8 v1, v1, 0x1

    goto :goto_3c

    :cond_61
    move v1, v2

    :goto_62
    int-to-long v9, v1

    cmp-long v3, v9, v7

    if-gez v3, :cond_6f

    .line 211
    aget-wide v9, p1, v1

    invoke-interface {p0, v9, v10}, Lcom/googlecode/javaewah/BitmapStorage;->addWord(J)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_62

    .line 212
    :cond_6f
    invoke-static {p1, v5, v6}, Ljava/util/Arrays;->fill([JJ)V

    goto :goto_36

    .line 214
    :cond_73
    invoke-interface {p0, v4}, Lcom/googlecode/javaewah/BitmapStorage;->setSizeInBitsWithinLastWord(I)V

    return-void
.end method

.method public static or(Ljava/util/Iterator;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "Lcom/googlecode/javaewah/EWAHCompressedBitmap;",
            ">;)",
            "Lcom/googlecode/javaewah/EWAHCompressedBitmap;"
        }
    .end annotation

    .line 340
    new-instance v0, Ljava/util/PriorityQueue;

    new-instance v1, Lcom/googlecode/javaewah/FastAggregation$7;

    invoke-direct {v1}, Lcom/googlecode/javaewah/FastAggregation$7;-><init>()V

    const/16 v2, 0x20

    invoke-direct {v0, v2, v1}, Ljava/util/PriorityQueue;-><init>(ILjava/util/Comparator;)V

    .line 349
    :goto_c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 350
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {v0, v1}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    goto :goto_c

    .line 351
    :cond_1c
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_28

    new-instance p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-direct {p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;-><init>()V

    return-object p0

    .line 352
    :cond_28
    :goto_28
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->size()I

    move-result p0

    const/4 v1, 0x1

    if-le p0, v1, :cond_43

    .line 353
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    .line 354
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    .line 355
    invoke-virtual {p0, v1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->or(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    goto :goto_28

    .line 357
    :cond_43
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    return-object p0
.end method

.method public static varargs or([Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;
    .registers 4

    .line 288
    new-instance v0, Ljava/util/PriorityQueue;

    array-length v1, p0

    new-instance v2, Lcom/googlecode/javaewah/FastAggregation$5;

    invoke-direct {v2}, Lcom/googlecode/javaewah/FastAggregation$5;-><init>()V

    invoke-direct {v0, v1, v2}, Ljava/util/PriorityQueue;-><init>(ILjava/util/Comparator;)V

    .line 297
    invoke-static {v0, p0}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 298
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_1a

    new-instance p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-direct {p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;-><init>()V

    return-object p0

    .line 299
    :cond_1a
    :goto_1a
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->size()I

    move-result p0

    const/4 v1, 0x1

    if-le p0, v1, :cond_35

    .line 300
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    .line 301
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    .line 302
    invoke-virtual {p0, v1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->or(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    goto :goto_1a

    .line 304
    :cond_35
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    return-object p0
.end method

.method public static varargs or([Lcom/googlecode/javaewah/LogicalElement;)Lcom/googlecode/javaewah/LogicalElement;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lcom/googlecode/javaewah/LogicalElement;",
            ">([TT;)TT;"
        }
    .end annotation

    .line 229
    new-instance v0, Ljava/util/PriorityQueue;

    array-length v1, p0

    new-instance v2, Lcom/googlecode/javaewah/FastAggregation$3;

    invoke-direct {v2}, Lcom/googlecode/javaewah/FastAggregation$3;-><init>()V

    invoke-direct {v0, v1, v2}, Ljava/util/PriorityQueue;-><init>(ILjava/util/Comparator;)V

    .line 238
    invoke-static {v0, p0}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 239
    :goto_e
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->size()I

    move-result p0

    const/4 v1, 0x1

    if-le p0, v1, :cond_2b

    .line 240
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/googlecode/javaewah/LogicalElement;

    .line 241
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/googlecode/javaewah/LogicalElement;

    .line 242
    invoke-interface {p0, v1}, Lcom/googlecode/javaewah/LogicalElement;->or(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/googlecode/javaewah/LogicalElement;

    invoke-virtual {v0, p0}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    goto :goto_e

    .line 244
    :cond_2b
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/googlecode/javaewah/LogicalElement;

    return-object p0
.end method

.method public static varargs orToContainer(Lcom/googlecode/javaewah/BitmapStorage;[Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V
    .registers 6

    .line 259
    array-length v0, p1

    const/4 v1, 0x2

    if-lt v0, v1, :cond_3c

    .line 262
    new-instance v0, Ljava/util/PriorityQueue;

    array-length v2, p1

    new-instance v3, Lcom/googlecode/javaewah/FastAggregation$4;

    invoke-direct {v3}, Lcom/googlecode/javaewah/FastAggregation$4;-><init>()V

    invoke-direct {v0, v2, v3}, Ljava/util/PriorityQueue;-><init>(ILjava/util/Comparator;)V

    .line 272
    invoke-static {v0, p1}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 273
    :goto_12
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->size()I

    move-result p1

    if-le p1, v1, :cond_2c

    .line 274
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    .line 275
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    .line 276
    invoke-virtual {p1, v2}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->or(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    goto :goto_12

    .line 278
    :cond_2c
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {p1, v0, p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->orToContainer(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lcom/googlecode/javaewah/BitmapStorage;)V

    return-void

    .line 260
    :cond_3c
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "We need at least two bitmaps"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static xor(Ljava/util/Iterator;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "Lcom/googlecode/javaewah/EWAHCompressedBitmap;",
            ">;)",
            "Lcom/googlecode/javaewah/EWAHCompressedBitmap;"
        }
    .end annotation

    .line 367
    new-instance v0, Ljava/util/PriorityQueue;

    new-instance v1, Lcom/googlecode/javaewah/FastAggregation$8;

    invoke-direct {v1}, Lcom/googlecode/javaewah/FastAggregation$8;-><init>()V

    const/16 v2, 0x20

    invoke-direct {v0, v2, v1}, Ljava/util/PriorityQueue;-><init>(ILjava/util/Comparator;)V

    .line 376
    :goto_c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 377
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {v0, v1}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    goto :goto_c

    .line 378
    :cond_1c
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_28

    new-instance p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-direct {p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;-><init>()V

    return-object p0

    .line 379
    :cond_28
    :goto_28
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->size()I

    move-result p0

    const/4 v1, 0x1

    if-le p0, v1, :cond_43

    .line 380
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    .line 381
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    .line 382
    invoke-virtual {p0, v1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->xor(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    goto :goto_28

    .line 384
    :cond_43
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    return-object p0
.end method

.method public static varargs xor([Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;
    .registers 4

    .line 314
    new-instance v0, Ljava/util/PriorityQueue;

    array-length v1, p0

    new-instance v2, Lcom/googlecode/javaewah/FastAggregation$6;

    invoke-direct {v2}, Lcom/googlecode/javaewah/FastAggregation$6;-><init>()V

    invoke-direct {v0, v1, v2}, Ljava/util/PriorityQueue;-><init>(ILjava/util/Comparator;)V

    .line 323
    invoke-static {v0, p0}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 324
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_1a

    new-instance p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-direct {p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;-><init>()V

    return-object p0

    .line 325
    :cond_1a
    :goto_1a
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->size()I

    move-result p0

    const/4 v1, 0x1

    if-le p0, v1, :cond_35

    .line 326
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    .line 327
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    .line 328
    invoke-virtual {p0, v1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->xor(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    goto :goto_1a

    .line 330
    :cond_35
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    return-object p0
.end method

.method public static varargs xor([Lcom/googlecode/javaewah/LogicalElement;)Lcom/googlecode/javaewah/LogicalElement;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lcom/googlecode/javaewah/LogicalElement;",
            ">([TT;)TT;"
        }
    .end annotation

    .line 400
    new-instance v0, Ljava/util/PriorityQueue;

    array-length v1, p0

    new-instance v2, Lcom/googlecode/javaewah/FastAggregation$9;

    invoke-direct {v2}, Lcom/googlecode/javaewah/FastAggregation$9;-><init>()V

    invoke-direct {v0, v1, v2}, Ljava/util/PriorityQueue;-><init>(ILjava/util/Comparator;)V

    .line 410
    invoke-static {v0, p0}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 411
    :goto_e
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->size()I

    move-result p0

    const/4 v1, 0x1

    if-le p0, v1, :cond_2b

    .line 412
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/googlecode/javaewah/LogicalElement;

    .line 413
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/googlecode/javaewah/LogicalElement;

    .line 414
    invoke-interface {p0, v1}, Lcom/googlecode/javaewah/LogicalElement;->xor(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/googlecode/javaewah/LogicalElement;

    invoke-virtual {v0, p0}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    goto :goto_e

    .line 416
    :cond_2b
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/googlecode/javaewah/LogicalElement;

    return-object p0
.end method

.method public static varargs xorToContainer(Lcom/googlecode/javaewah/BitmapStorage;[Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V
    .registers 6

    .line 431
    array-length v0, p1

    const/4 v1, 0x2

    if-lt v0, v1, :cond_3c

    .line 434
    new-instance v0, Ljava/util/PriorityQueue;

    array-length v2, p1

    new-instance v3, Lcom/googlecode/javaewah/FastAggregation$10;

    invoke-direct {v3}, Lcom/googlecode/javaewah/FastAggregation$10;-><init>()V

    invoke-direct {v0, v2, v3}, Ljava/util/PriorityQueue;-><init>(ILjava/util/Comparator;)V

    .line 444
    invoke-static {v0, p1}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 445
    :goto_12
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->size()I

    move-result p1

    if-le p1, v1, :cond_2c

    .line 446
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    .line 447
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    .line 448
    invoke-virtual {p1, v2}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->xor(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    goto :goto_12

    .line 450
    :cond_2c
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {p1, v0, p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->xorToContainer(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lcom/googlecode/javaewah/BitmapStorage;)V

    return-void

    .line 432
    :cond_3c
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "We need at least two bitmaps"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

###### Class com.googlecode.javaewah.FastAggregation.AnonymousClass1 (com.googlecode.javaewah.FastAggregation$1)
.class Lcom/googlecode/javaewah/FastAggregation$1;
.super Ljava/lang/Object;
.source "FastAggregation.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/googlecode/javaewah/FastAggregation;->bufferedorWithContainer(Lcom/googlecode/javaewah/BitmapStorage;I[Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/googlecode/javaewah/EWAHCompressedBitmap;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 119
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lcom/googlecode/javaewah/EWAHCompressedBitmap;)I
    .registers 3

    .line 123
    invoke-virtual {p2}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits()I

    move-result p2

    invoke-virtual {p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits()I

    move-result p1

    sub-int/2addr p2, p1

    return p2
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 119
    check-cast p1, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    check-cast p2, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {p0, p1, p2}, Lcom/googlecode/javaewah/FastAggregation$1;->compare(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lcom/googlecode/javaewah/EWAHCompressedBitmap;)I

    move-result p1

    return p1
.end method

###### Class com.googlecode.javaewah.FastAggregation.AnonymousClass10 (com.googlecode.javaewah.FastAggregation$10)
.class Lcom/googlecode/javaewah/FastAggregation$10;
.super Ljava/lang/Object;
.source "FastAggregation.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/googlecode/javaewah/FastAggregation;->xorToContainer(Lcom/googlecode/javaewah/BitmapStorage;[Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/googlecode/javaewah/EWAHCompressedBitmap;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 435
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lcom/googlecode/javaewah/EWAHCompressedBitmap;)I
    .registers 3

    .line 439
    invoke-virtual {p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBytes()I

    move-result p1

    .line 440
    invoke-virtual {p2}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBytes()I

    move-result p2

    sub-int/2addr p1, p2

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 435
    check-cast p1, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    check-cast p2, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {p0, p1, p2}, Lcom/googlecode/javaewah/FastAggregation$10;->compare(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lcom/googlecode/javaewah/EWAHCompressedBitmap;)I

    move-result p1

    return p1
.end method

###### Class com.googlecode.javaewah.FastAggregation.AnonymousClass2 (com.googlecode.javaewah.FastAggregation$2)
.class Lcom/googlecode/javaewah/FastAggregation$2;
.super Ljava/lang/Object;
.source "FastAggregation.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/googlecode/javaewah/FastAggregation;->bufferedxorWithContainer(Lcom/googlecode/javaewah/BitmapStorage;I[Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/googlecode/javaewah/EWAHCompressedBitmap;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 184
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lcom/googlecode/javaewah/EWAHCompressedBitmap;)I
    .registers 3

    .line 188
    invoke-virtual {p2}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits()I

    move-result p2

    invoke-virtual {p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits()I

    move-result p1

    sub-int/2addr p2, p1

    return p2
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 184
    check-cast p1, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    check-cast p2, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {p0, p1, p2}, Lcom/googlecode/javaewah/FastAggregation$2;->compare(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lcom/googlecode/javaewah/EWAHCompressedBitmap;)I

    move-result p1

    return p1
.end method

###### Class com.googlecode.javaewah.FastAggregation.AnonymousClass3 (com.googlecode.javaewah.FastAggregation$3)
.class Lcom/googlecode/javaewah/FastAggregation$3;
.super Ljava/lang/Object;
.source "FastAggregation.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/googlecode/javaewah/FastAggregation;->or([Lcom/googlecode/javaewah/LogicalElement;)Lcom/googlecode/javaewah/LogicalElement;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "TT;>;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 230
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/googlecode/javaewah/LogicalElement;Lcom/googlecode/javaewah/LogicalElement;)I
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    .line 233
    invoke-interface {p1}, Lcom/googlecode/javaewah/LogicalElement;->sizeInBytes()I

    move-result p1

    .line 234
    invoke-interface {p2}, Lcom/googlecode/javaewah/LogicalElement;->sizeInBytes()I

    move-result p2

    sub-int/2addr p1, p2

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 230
    check-cast p1, Lcom/googlecode/javaewah/LogicalElement;

    check-cast p2, Lcom/googlecode/javaewah/LogicalElement;

    invoke-virtual {p0, p1, p2}, Lcom/googlecode/javaewah/FastAggregation$3;->compare(Lcom/googlecode/javaewah/LogicalElement;Lcom/googlecode/javaewah/LogicalElement;)I

    move-result p1

    return p1
.end method

###### Class com.googlecode.javaewah.FastAggregation.AnonymousClass4 (com.googlecode.javaewah.FastAggregation$4)
.class Lcom/googlecode/javaewah/FastAggregation$4;
.super Ljava/lang/Object;
.source "FastAggregation.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/googlecode/javaewah/FastAggregation;->orToContainer(Lcom/googlecode/javaewah/BitmapStorage;[Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/googlecode/javaewah/EWAHCompressedBitmap;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 263
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lcom/googlecode/javaewah/EWAHCompressedBitmap;)I
    .registers 3

    .line 267
    invoke-virtual {p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBytes()I

    move-result p1

    .line 268
    invoke-virtual {p2}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBytes()I

    move-result p2

    sub-int/2addr p1, p2

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 263
    check-cast p1, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    check-cast p2, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {p0, p1, p2}, Lcom/googlecode/javaewah/FastAggregation$4;->compare(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lcom/googlecode/javaewah/EWAHCompressedBitmap;)I

    move-result p1

    return p1
.end method

###### Class com.googlecode.javaewah.FastAggregation.AnonymousClass5 (com.googlecode.javaewah.FastAggregation$5)
.class Lcom/googlecode/javaewah/FastAggregation$5;
.super Ljava/lang/Object;
.source "FastAggregation.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/googlecode/javaewah/FastAggregation;->or([Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/googlecode/javaewah/EWAHCompressedBitmap;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 289
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lcom/googlecode/javaewah/EWAHCompressedBitmap;)I
    .registers 3

    .line 292
    invoke-virtual {p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBytes()I

    move-result p1

    .line 293
    invoke-virtual {p2}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBytes()I

    move-result p2

    sub-int/2addr p1, p2

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 289
    check-cast p1, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    check-cast p2, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {p0, p1, p2}, Lcom/googlecode/javaewah/FastAggregation$5;->compare(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lcom/googlecode/javaewah/EWAHCompressedBitmap;)I

    move-result p1

    return p1
.end method

###### Class com.googlecode.javaewah.FastAggregation.AnonymousClass6 (com.googlecode.javaewah.FastAggregation$6)
.class Lcom/googlecode/javaewah/FastAggregation$6;
.super Ljava/lang/Object;
.source "FastAggregation.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/googlecode/javaewah/FastAggregation;->xor([Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/googlecode/javaewah/EWAHCompressedBitmap;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 315
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lcom/googlecode/javaewah/EWAHCompressedBitmap;)I
    .registers 3

    .line 318
    invoke-virtual {p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBytes()I

    move-result p1

    .line 319
    invoke-virtual {p2}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBytes()I

    move-result p2

    sub-int/2addr p1, p2

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 315
    check-cast p1, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    check-cast p2, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {p0, p1, p2}, Lcom/googlecode/javaewah/FastAggregation$6;->compare(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lcom/googlecode/javaewah/EWAHCompressedBitmap;)I

    move-result p1

    return p1
.end method

###### Class com.googlecode.javaewah.FastAggregation.AnonymousClass7 (com.googlecode.javaewah.FastAggregation$7)
.class Lcom/googlecode/javaewah/FastAggregation$7;
.super Ljava/lang/Object;
.source "FastAggregation.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/googlecode/javaewah/FastAggregation;->or(Ljava/util/Iterator;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/googlecode/javaewah/EWAHCompressedBitmap;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 341
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lcom/googlecode/javaewah/EWAHCompressedBitmap;)I
    .registers 3

    .line 344
    invoke-virtual {p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBytes()I

    move-result p1

    .line 345
    invoke-virtual {p2}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBytes()I

    move-result p2

    sub-int/2addr p1, p2

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 341
    check-cast p1, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    check-cast p2, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {p0, p1, p2}, Lcom/googlecode/javaewah/FastAggregation$7;->compare(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lcom/googlecode/javaewah/EWAHCompressedBitmap;)I

    move-result p1

    return p1
.end method

###### Class com.googlecode.javaewah.FastAggregation.AnonymousClass8 (com.googlecode.javaewah.FastAggregation$8)
.class Lcom/googlecode/javaewah/FastAggregation$8;
.super Ljava/lang/Object;
.source "FastAggregation.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/googlecode/javaewah/FastAggregation;->xor(Ljava/util/Iterator;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/googlecode/javaewah/EWAHCompressedBitmap;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 368
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lcom/googlecode/javaewah/EWAHCompressedBitmap;)I
    .registers 3

    .line 371
    invoke-virtual {p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBytes()I

    move-result p1

    .line 372
    invoke-virtual {p2}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBytes()I

    move-result p2

    sub-int/2addr p1, p2

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 368
    check-cast p1, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    check-cast p2, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {p0, p1, p2}, Lcom/googlecode/javaewah/FastAggregation$8;->compare(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lcom/googlecode/javaewah/EWAHCompressedBitmap;)I

    move-result p1

    return p1
.end method

###### Class com.googlecode.javaewah.FastAggregation.AnonymousClass9 (com.googlecode.javaewah.FastAggregation$9)
.class Lcom/googlecode/javaewah/FastAggregation$9;
.super Ljava/lang/Object;
.source "FastAggregation.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/googlecode/javaewah/FastAggregation;->xor([Lcom/googlecode/javaewah/LogicalElement;)Lcom/googlecode/javaewah/LogicalElement;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "TT;>;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 401
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/googlecode/javaewah/LogicalElement;Lcom/googlecode/javaewah/LogicalElement;)I
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    .line 405
    invoke-interface {p1}, Lcom/googlecode/javaewah/LogicalElement;->sizeInBytes()I

    move-result p1

    .line 406
    invoke-interface {p2}, Lcom/googlecode/javaewah/LogicalElement;->sizeInBytes()I

    move-result p2

    sub-int/2addr p1, p2

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 401
    check-cast p1, Lcom/googlecode/javaewah/LogicalElement;

    check-cast p2, Lcom/googlecode/javaewah/LogicalElement;

    invoke-virtual {p0, p1, p2}, Lcom/googlecode/javaewah/FastAggregation$9;->compare(Lcom/googlecode/javaewah/LogicalElement;Lcom/googlecode/javaewah/LogicalElement;)I

    move-result p1

    return p1
.end method
