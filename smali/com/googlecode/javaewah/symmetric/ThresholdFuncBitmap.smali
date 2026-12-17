###### Class com.googlecode.javaewah.symmetric.ThresholdFuncBitmap (com.googlecode.javaewah.symmetric.ThresholdFuncBitmap)
.class public final Lcom/googlecode/javaewah/symmetric/ThresholdFuncBitmap;
.super Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;
.source "ThresholdFuncBitmap.java"


# static fields
.field private static final zeroes64:[I


# instance fields
.field private final bufCounters:[I

.field private bufferUsed:I

.field private buffers:[J

.field private final min:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x40

    new-array v0, v0, [I

    .line 28
    sput-object v0, Lcom/googlecode/javaewah/symmetric/ThresholdFuncBitmap;->zeroes64:[I

    return-void
.end method

.method public constructor <init>(I)V
    .registers 3

    .line 36
    invoke-direct {p0}, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;-><init>()V

    const/16 v0, 0x40

    new-array v0, v0, [I

    .line 27
    iput-object v0, p0, Lcom/googlecode/javaewah/symmetric/ThresholdFuncBitmap;->bufCounters:[I

    .line 37
    iput p1, p0, Lcom/googlecode/javaewah/symmetric/ThresholdFuncBitmap;->min:I

    const/16 p1, 0x10

    new-array p1, p1, [J

    .line 38
    iput-object p1, p0, Lcom/googlecode/javaewah/symmetric/ThresholdFuncBitmap;->buffers:[J

    const/4 p1, 0x0

    .line 39
    iput p1, p0, Lcom/googlecode/javaewah/symmetric/ThresholdFuncBitmap;->bufferUsed:I

    return-void
.end method

.method private andLiterals(Lcom/googlecode/javaewah/BitmapStorage;II)V
    .registers 11

    const/4 v0, 0x0

    :goto_1
    if-ge v0, p3, :cond_2e

    .line 123
    invoke-virtual {p0}, Lcom/googlecode/javaewah/symmetric/ThresholdFuncBitmap;->getLiterals()Ljava/lang/Iterable;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const-wide/16 v2, -0x1

    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_28

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/googlecode/javaewah/symmetric/EWAHPointer;

    .line 124
    iget-object v5, v4, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->iterator:Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    add-int v6, v0, p2

    invoke-virtual {v4}, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->beginOfRun()I

    move-result v4

    sub-int/2addr v6, v4

    invoke-virtual {v5, v6}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getLiteralWordAt(I)J

    move-result-wide v4

    and-long/2addr v2, v4

    goto :goto_d

    .line 126
    :cond_28
    invoke-interface {p1, v2, v3}, Lcom/googlecode/javaewah/BitmapStorage;->addWord(J)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2e
    return-void
.end method

.method private generalLiterals(ILcom/googlecode/javaewah/BitmapStorage;II)V
    .registers 14

    .line 132
    iget v0, p0, Lcom/googlecode/javaewah/symmetric/ThresholdFuncBitmap;->bufferUsed:I

    iget-object v1, p0, Lcom/googlecode/javaewah/symmetric/ThresholdFuncBitmap;->buffers:[J

    array-length v2, v1

    if-le v0, v2, :cond_f

    mul-int/lit8 v0, v0, 0x2

    .line 133
    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v0

    iput-object v0, p0, Lcom/googlecode/javaewah/symmetric/ThresholdFuncBitmap;->buffers:[J

    :cond_f
    const/4 v0, 0x0

    move v1, v0

    :goto_11
    if-ge v1, p4, :cond_4b

    .line 136
    invoke-virtual {p0}, Lcom/googlecode/javaewah/symmetric/ThresholdFuncBitmap;->getLiterals()Ljava/lang/Iterable;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v3, v0

    :goto_1c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/googlecode/javaewah/symmetric/EWAHPointer;

    .line 137
    iget-object v5, p0, Lcom/googlecode/javaewah/symmetric/ThresholdFuncBitmap;->buffers:[J

    add-int/lit8 v6, v3, 0x1

    iget-object v7, v4, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->iterator:Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    add-int v8, v1, p3

    invoke-virtual {v4}, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->beginOfRun()I

    move-result v4

    sub-int/2addr v8, v4

    invoke-virtual {v7, v8}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getLiteralWordAt(I)J

    move-result-wide v7

    aput-wide v7, v5, v3

    move v3, v6

    goto :goto_1c

    .line 139
    :cond_3d
    iget-object v2, p0, Lcom/googlecode/javaewah/symmetric/ThresholdFuncBitmap;->buffers:[J

    iget v3, p0, Lcom/googlecode/javaewah/symmetric/ThresholdFuncBitmap;->bufferUsed:I

    invoke-direct {p0, p1, v2, v3}, Lcom/googlecode/javaewah/symmetric/ThresholdFuncBitmap;->threshold4(I[JI)J

    move-result-wide v2

    invoke-interface {p2, v2, v3}, Lcom/googlecode/javaewah/BitmapStorage;->addWord(J)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    :cond_4b
    return-void
.end method

.method private orLiterals(Lcom/googlecode/javaewah/BitmapStorage;II)V
    .registers 11

    const/4 v0, 0x0

    :goto_1
    if-ge v0, p3, :cond_2e

    .line 113
    invoke-virtual {p0}, Lcom/googlecode/javaewah/symmetric/ThresholdFuncBitmap;->getLiterals()Ljava/lang/Iterable;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const-wide/16 v2, 0x0

    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_28

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/googlecode/javaewah/symmetric/EWAHPointer;

    .line 114
    iget-object v5, v4, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->iterator:Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    add-int v6, v0, p2

    invoke-virtual {v4}, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->beginOfRun()I

    move-result v4

    sub-int/2addr v6, v4

    invoke-virtual {v5, v6}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getLiteralWordAt(I)J

    move-result-wide v4

    or-long/2addr v2, v4

    goto :goto_d

    .line 116
    :cond_28
    invoke-interface {p1, v2, v3}, Lcom/googlecode/javaewah/BitmapStorage;->addWord(J)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2e
    return-void
.end method

.method private threshold2buf(I[JI)J
    .registers 20

    move-object/from16 v0, p0

    .line 66
    iget-object v1, v0, Lcom/googlecode/javaewah/symmetric/ThresholdFuncBitmap;->bufCounters:[I

    .line 67
    sget-object v2, Lcom/googlecode/javaewah/symmetric/ThresholdFuncBitmap;->zeroes64:[I

    const/4 v3, 0x0

    const/16 v4, 0x40

    invoke-static {v2, v3, v1, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move v2, v3

    :goto_d
    const-wide/16 v5, 0x1

    const-wide/16 v7, 0x0

    move/from16 v9, p3

    if-ge v2, v9, :cond_2e

    .line 69
    aget-wide v10, p2, v2

    :goto_17
    cmp-long v12, v10, v7

    if-eqz v12, :cond_2b

    neg-long v12, v10

    and-long/2addr v12, v10

    sub-long v14, v12, v5

    .line 72
    invoke-static {v14, v15}, Ljava/lang/Long;->bitCount(J)I

    move-result v14

    aget v15, v1, v14

    add-int/lit8 v15, v15, 0x1

    aput v15, v1, v14

    xor-long/2addr v10, v12

    goto :goto_17

    :cond_2b
    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    :cond_2e
    :goto_2e
    if-ge v3, v4, :cond_3c

    .line 77
    aget v2, v1, v3

    move/from16 v9, p1

    if-lt v2, v9, :cond_39

    shl-long v10, v5, v3

    or-long/2addr v7, v10

    :cond_39
    add-int/lit8 v3, v3, 0x1

    goto :goto_2e

    :cond_3c
    return-wide v7
.end method

.method private static threshold3(I[JI)J
    .registers 14

    .line 84
    array-length v0, p1

    if-nez v0, :cond_6

    const-wide/16 p0, 0x0

    return-wide p0

    .line 86
    :cond_6
    new-array v0, p0, [J

    const/4 v1, 0x0

    .line 87
    aget-wide v2, p1, v1

    aput-wide v2, v0, v1

    const/4 v2, 0x1

    move v3, v2

    :goto_f
    if-ge v3, p2, :cond_30

    .line 89
    aget-wide v4, p1, v3

    add-int/lit8 v6, p0, -0x1

    .line 90
    invoke-static {v6, v3}, Ljava/lang/Math;->min(II)I

    move-result v6

    :goto_19
    if-lt v6, v2, :cond_28

    .line 92
    aget-wide v7, v0, v6

    add-int/lit8 v9, v6, -0x1

    aget-wide v9, v0, v9

    and-long/2addr v9, v4

    or-long/2addr v7, v9

    aput-wide v7, v0, v6

    add-int/lit8 v6, v6, -0x1

    goto :goto_19

    .line 94
    :cond_28
    aget-wide v6, v0, v1

    or-long/2addr v4, v6

    aput-wide v4, v0, v1

    add-int/lit8 v3, v3, 0x1

    goto :goto_f

    :cond_30
    sub-int/2addr p0, v2

    .line 96
    aget-wide p0, v0, p0

    return-wide p0
.end method

.method private threshold4(I[JI)J
    .registers 8

    const/16 v0, 0x80

    if-lt p1, v0, :cond_9

    .line 101
    invoke-direct {p0, p1, p2, p3}, Lcom/googlecode/javaewah/symmetric/ThresholdFuncBitmap;->threshold2buf(I[JI)J

    move-result-wide p1

    return-wide p1

    :cond_9
    const/4 v0, 0x0

    move v1, v0

    :goto_b
    if-ge v0, p3, :cond_17

    .line 104
    aget-wide v2, p2, v0

    invoke-static {v2, v3}, Ljava/lang/Long;->bitCount(J)I

    move-result v2

    add-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    :cond_17
    mul-int/lit8 v1, v1, 0x2

    mul-int v0, p3, p1

    if-lt v1, v0, :cond_22

    .line 106
    invoke-static {p1, p2, p3}, Lcom/googlecode/javaewah/symmetric/ThresholdFuncBitmap;->threshold3(I[JI)J

    move-result-wide p1

    return-wide p1

    .line 107
    :cond_22
    invoke-direct {p0, p1, p2, p3}, Lcom/googlecode/javaewah/symmetric/ThresholdFuncBitmap;->threshold2buf(I[JI)J

    move-result-wide p1

    return-wide p1
.end method


# virtual methods
.method public dispatch(Lcom/googlecode/javaewah/BitmapStorage;II)V
    .registers 7

    sub-int/2addr p3, p2

    .line 45
    iget v0, p0, Lcom/googlecode/javaewah/symmetric/ThresholdFuncBitmap;->hammingWeight:I

    iget v1, p0, Lcom/googlecode/javaewah/symmetric/ThresholdFuncBitmap;->min:I

    const/4 v2, 0x1

    if-lt v0, v1, :cond_d

    int-to-long p2, p3

    .line 46
    invoke-interface {p1, v2, p2, p3}, Lcom/googlecode/javaewah/BitmapStorage;->addStreamOfEmptyWords(ZJ)V

    goto :goto_34

    .line 47
    :cond_d
    iget v0, p0, Lcom/googlecode/javaewah/symmetric/ThresholdFuncBitmap;->litWeight:I

    iget v1, p0, Lcom/googlecode/javaewah/symmetric/ThresholdFuncBitmap;->hammingWeight:I

    add-int/2addr v0, v1

    iget v1, p0, Lcom/googlecode/javaewah/symmetric/ThresholdFuncBitmap;->min:I

    if-ge v0, v1, :cond_1c

    const/4 p2, 0x0

    int-to-long v0, p3

    .line 48
    invoke-interface {p1, p2, v0, v1}, Lcom/googlecode/javaewah/BitmapStorage;->addStreamOfEmptyWords(ZJ)V

    goto :goto_34

    .line 50
    :cond_1c
    iget v0, p0, Lcom/googlecode/javaewah/symmetric/ThresholdFuncBitmap;->hammingWeight:I

    sub-int/2addr v1, v0

    if-ne v1, v2, :cond_25

    .line 52
    invoke-direct {p0, p1, p2, p3}, Lcom/googlecode/javaewah/symmetric/ThresholdFuncBitmap;->orLiterals(Lcom/googlecode/javaewah/BitmapStorage;II)V

    return-void

    .line 55
    :cond_25
    invoke-virtual {p0}, Lcom/googlecode/javaewah/symmetric/ThresholdFuncBitmap;->getNumberOfLiterals()I

    move-result v0

    iput v0, p0, Lcom/googlecode/javaewah/symmetric/ThresholdFuncBitmap;->bufferUsed:I

    if-ne v0, v1, :cond_31

    .line 57
    invoke-direct {p0, p1, p2, p3}, Lcom/googlecode/javaewah/symmetric/ThresholdFuncBitmap;->andLiterals(Lcom/googlecode/javaewah/BitmapStorage;II)V

    goto :goto_34

    .line 59
    :cond_31
    invoke-direct {p0, v1, p1, p2, p3}, Lcom/googlecode/javaewah/symmetric/ThresholdFuncBitmap;->generalLiterals(ILcom/googlecode/javaewah/BitmapStorage;II)V

    :goto_34
    return-void
.end method
