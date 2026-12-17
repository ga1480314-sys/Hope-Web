###### Class com.googlecode.javaewah32.symmetric.ThresholdFuncBitmap32 (com.googlecode.javaewah32.symmetric.ThresholdFuncBitmap32)
.class public final Lcom/googlecode/javaewah32/symmetric/ThresholdFuncBitmap32;
.super Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;
.source "ThresholdFuncBitmap32.java"


# static fields
.field private static final zeroes64:[I


# instance fields
.field private final bufcounters:[I

.field private bufferUsed:I

.field private buffers:[I

.field private final min:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x40

    new-array v0, v0, [I

    .line 28
    sput-object v0, Lcom/googlecode/javaewah32/symmetric/ThresholdFuncBitmap32;->zeroes64:[I

    return-void
.end method

.method public constructor <init>(I)V
    .registers 3

    .line 36
    invoke-direct {p0}, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;-><init>()V

    const/16 v0, 0x40

    new-array v0, v0, [I

    .line 27
    iput-object v0, p0, Lcom/googlecode/javaewah32/symmetric/ThresholdFuncBitmap32;->bufcounters:[I

    .line 37
    iput p1, p0, Lcom/googlecode/javaewah32/symmetric/ThresholdFuncBitmap32;->min:I

    const/16 p1, 0x10

    new-array p1, p1, [I

    .line 38
    iput-object p1, p0, Lcom/googlecode/javaewah32/symmetric/ThresholdFuncBitmap32;->buffers:[I

    const/4 p1, 0x0

    .line 39
    iput p1, p0, Lcom/googlecode/javaewah32/symmetric/ThresholdFuncBitmap32;->bufferUsed:I

    return-void
.end method

.method private andLiterals(Lcom/googlecode/javaewah32/BitmapStorage32;II)V
    .registers 10

    const/4 v0, 0x0

    :goto_1
    if-ge v0, p3, :cond_2d

    .line 127
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/symmetric/ThresholdFuncBitmap32;->getLiterals()Ljava/lang/Iterable;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, -0x1

    :goto_c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_27

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;

    .line 128
    iget-object v4, v3, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->iterator:Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    add-int v5, v0, p2

    invoke-virtual {v3}, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->beginOfRun()I

    move-result v3

    sub-int/2addr v5, v3

    invoke-virtual {v4, v5}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getLiteralWordAt(I)I

    move-result v3

    and-int/2addr v2, v3

    goto :goto_c

    .line 130
    :cond_27
    invoke-interface {p1, v2}, Lcom/googlecode/javaewah32/BitmapStorage32;->addWord(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2d
    return-void
.end method

.method private generalLiterals(ILcom/googlecode/javaewah32/BitmapStorage32;II)V
    .registers 14

    .line 136
    iget v0, p0, Lcom/googlecode/javaewah32/symmetric/ThresholdFuncBitmap32;->bufferUsed:I

    iget-object v1, p0, Lcom/googlecode/javaewah32/symmetric/ThresholdFuncBitmap32;->buffers:[I

    array-length v2, v1

    if-le v0, v2, :cond_f

    mul-int/lit8 v0, v0, 0x2

    .line 137
    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    iput-object v0, p0, Lcom/googlecode/javaewah32/symmetric/ThresholdFuncBitmap32;->buffers:[I

    :cond_f
    const/4 v0, 0x0

    move v1, v0

    :goto_11
    if-ge v1, p4, :cond_4b

    .line 140
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/symmetric/ThresholdFuncBitmap32;->getLiterals()Ljava/lang/Iterable;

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

    check-cast v4, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;

    .line 141
    iget-object v5, p0, Lcom/googlecode/javaewah32/symmetric/ThresholdFuncBitmap32;->buffers:[I

    add-int/lit8 v6, v3, 0x1

    iget-object v7, v4, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->iterator:Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    add-int v8, v1, p3

    invoke-virtual {v4}, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->beginOfRun()I

    move-result v4

    sub-int/2addr v8, v4

    invoke-virtual {v7, v8}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getLiteralWordAt(I)I

    move-result v4

    aput v4, v5, v3

    move v3, v6

    goto :goto_1c

    .line 143
    :cond_3d
    iget-object v2, p0, Lcom/googlecode/javaewah32/symmetric/ThresholdFuncBitmap32;->buffers:[I

    iget v3, p0, Lcom/googlecode/javaewah32/symmetric/ThresholdFuncBitmap32;->bufferUsed:I

    invoke-direct {p0, p1, v2, v3}, Lcom/googlecode/javaewah32/symmetric/ThresholdFuncBitmap32;->threshold4(I[II)I

    move-result v2

    invoke-interface {p2, v2}, Lcom/googlecode/javaewah32/BitmapStorage32;->addWord(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    :cond_4b
    return-void
.end method

.method private orLiterals(Lcom/googlecode/javaewah32/BitmapStorage32;II)V
    .registers 11

    const/4 v0, 0x0

    move v1, v0

    :goto_2
    if-ge v1, p3, :cond_2e

    .line 117
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/symmetric/ThresholdFuncBitmap32;->getLiterals()Ljava/lang/Iterable;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v3, v0

    :goto_d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_28

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;

    .line 118
    iget-object v5, v4, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->iterator:Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    add-int v6, v1, p2

    invoke-virtual {v4}, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->beginOfRun()I

    move-result v4

    sub-int/2addr v6, v4

    invoke-virtual {v5, v6}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getLiteralWordAt(I)I

    move-result v4

    or-int/2addr v3, v4

    goto :goto_d

    .line 120
    :cond_28
    invoke-interface {p1, v3}, Lcom/googlecode/javaewah32/BitmapStorage32;->addWord(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_2e
    return-void
.end method

.method private threshold2buf(I[II)I
    .registers 12

    .line 68
    iget-object v0, p0, Lcom/googlecode/javaewah32/symmetric/ThresholdFuncBitmap32;->bufcounters:[I

    .line 69
    sget-object v1, Lcom/googlecode/javaewah32/symmetric/ThresholdFuncBitmap32;->zeroes64:[I

    const/4 v2, 0x0

    const/16 v3, 0x40

    invoke-static {v1, v2, v0, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move v1, v2

    :goto_b
    if-ge v1, p3, :cond_24

    .line 71
    aget v4, p2, v1

    :goto_f
    if-eqz v4, :cond_21

    neg-int v5, v4

    and-int/2addr v5, v4

    add-int/lit8 v6, v5, -0x1

    .line 74
    invoke-static {v6}, Ljava/lang/Integer;->bitCount(I)I

    move-result v6

    aget v7, v0, v6

    add-int/lit8 v7, v7, 0x1

    aput v7, v0, v6

    xor-int/2addr v4, v5

    goto :goto_f

    :cond_21
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    :cond_24
    move p2, v2

    :goto_25
    if-ge v2, v3, :cond_34

    .line 79
    aget p3, v0, v2

    if-lt p3, p1, :cond_31

    int-to-long p2, p2

    const-wide/16 v4, 0x1

    shl-long/2addr v4, v2

    or-long/2addr p2, v4

    long-to-int p2, p2

    :cond_31
    add-int/lit8 v2, v2, 0x1

    goto :goto_25

    :cond_34
    return p2
.end method

.method private static threshold3(I[II)I
    .registers 11

    .line 86
    array-length v0, p1

    const/4 v1, 0x0

    if-nez v0, :cond_5

    return v1

    .line 88
    :cond_5
    new-array v0, p0, [I

    .line 89
    aget v2, p1, v1

    aput v2, v0, v1

    const/4 v2, 0x1

    move v3, v2

    :goto_d
    if-ge v3, p2, :cond_2e

    .line 91
    aget v4, p1, v3

    add-int/lit8 v5, p0, -0x1

    .line 92
    invoke-static {v5, v3}, Ljava/lang/Math;->min(II)I

    move-result v5

    :goto_17
    if-lt v5, v2, :cond_26

    .line 94
    aget v6, v0, v5

    add-int/lit8 v7, v5, -0x1

    aget v7, v0, v7

    and-int/2addr v7, v4

    or-int/2addr v6, v7

    aput v6, v0, v5

    add-int/lit8 v5, v5, -0x1

    goto :goto_17

    .line 96
    :cond_26
    aget v5, v0, v1

    or-int/2addr v4, v5

    aput v4, v0, v1

    add-int/lit8 v3, v3, 0x1

    goto :goto_d

    :cond_2e
    sub-int/2addr p0, v2

    .line 98
    aget p0, v0, p0

    return p0
.end method

.method private threshold4(I[II)I
    .registers 7

    const/16 v0, 0x80

    if-lt p1, v0, :cond_9

    .line 103
    invoke-direct {p0, p1, p2, p3}, Lcom/googlecode/javaewah32/symmetric/ThresholdFuncBitmap32;->threshold2buf(I[II)I

    move-result p1

    return p1

    :cond_9
    const/4 v0, 0x0

    move v1, v0

    :goto_b
    if-ge v0, p3, :cond_17

    .line 106
    aget v2, p2, v0

    invoke-static {v2}, Ljava/lang/Integer;->bitCount(I)I

    move-result v2

    add-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    :cond_17
    mul-int/lit8 v1, v1, 0x2

    mul-int v0, p3, p1

    if-lt v1, v0, :cond_22

    .line 109
    invoke-static {p1, p2, p3}, Lcom/googlecode/javaewah32/symmetric/ThresholdFuncBitmap32;->threshold3(I[II)I

    move-result p1

    return p1

    .line 111
    :cond_22
    invoke-direct {p0, p1, p2, p3}, Lcom/googlecode/javaewah32/symmetric/ThresholdFuncBitmap32;->threshold2buf(I[II)I

    move-result p1

    return p1
.end method


# virtual methods
.method public dispatch(Lcom/googlecode/javaewah32/BitmapStorage32;II)V
    .registers 7

    sub-int/2addr p3, p2

    .line 45
    iget v0, p0, Lcom/googlecode/javaewah32/symmetric/ThresholdFuncBitmap32;->hammingWeight:I

    iget v1, p0, Lcom/googlecode/javaewah32/symmetric/ThresholdFuncBitmap32;->min:I

    const/4 v2, 0x1

    if-lt v0, v1, :cond_c

    .line 46
    invoke-interface {p1, v2, p3}, Lcom/googlecode/javaewah32/BitmapStorage32;->addStreamOfEmptyWords(ZI)V

    goto :goto_32

    .line 47
    :cond_c
    iget v0, p0, Lcom/googlecode/javaewah32/symmetric/ThresholdFuncBitmap32;->litWeight:I

    iget v1, p0, Lcom/googlecode/javaewah32/symmetric/ThresholdFuncBitmap32;->hammingWeight:I

    add-int/2addr v0, v1

    iget v1, p0, Lcom/googlecode/javaewah32/symmetric/ThresholdFuncBitmap32;->min:I

    if-ge v0, v1, :cond_1a

    const/4 p2, 0x0

    .line 48
    invoke-interface {p1, p2, p3}, Lcom/googlecode/javaewah32/BitmapStorage32;->addStreamOfEmptyWords(ZI)V

    goto :goto_32

    .line 50
    :cond_1a
    iget v0, p0, Lcom/googlecode/javaewah32/symmetric/ThresholdFuncBitmap32;->hammingWeight:I

    sub-int/2addr v1, v0

    if-ne v1, v2, :cond_23

    .line 52
    invoke-direct {p0, p1, p2, p3}, Lcom/googlecode/javaewah32/symmetric/ThresholdFuncBitmap32;->orLiterals(Lcom/googlecode/javaewah32/BitmapStorage32;II)V

    return-void

    .line 55
    :cond_23
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/symmetric/ThresholdFuncBitmap32;->getNumberOfLiterals()I

    move-result v0

    iput v0, p0, Lcom/googlecode/javaewah32/symmetric/ThresholdFuncBitmap32;->bufferUsed:I

    if-ne v0, v1, :cond_2f

    .line 57
    invoke-direct {p0, p1, p2, p3}, Lcom/googlecode/javaewah32/symmetric/ThresholdFuncBitmap32;->andLiterals(Lcom/googlecode/javaewah32/BitmapStorage32;II)V

    goto :goto_32

    .line 59
    :cond_2f
    invoke-direct {p0, v1, p1, p2, p3}, Lcom/googlecode/javaewah32/symmetric/ThresholdFuncBitmap32;->generalLiterals(ILcom/googlecode/javaewah32/BitmapStorage32;II)V

    :goto_32
    return-void
.end method
