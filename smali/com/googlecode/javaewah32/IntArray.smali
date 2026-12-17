###### Class com.googlecode.javaewah32.IntArray (com.googlecode.javaewah32.IntArray)
.class Lcom/googlecode/javaewah32/IntArray;
.super Ljava/lang/Object;
.source "IntArray.java"

# interfaces
.implements Lcom/googlecode/javaewah32/Buffer32;
.implements Ljava/lang/Cloneable;


# static fields
.field private static final DEFAULT_BUFFER_SIZE:I = 0x4


# instance fields
.field private actualSizeInWords:I

.field private buffer:[I


# direct methods
.method public constructor <init>()V
    .registers 2

    const/4 v0, 0x4

    .line 22
    invoke-direct {p0, v0}, Lcom/googlecode/javaewah32/IntArray;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .registers 4

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 224
    iput v0, p0, Lcom/googlecode/javaewah32/IntArray;->actualSizeInWords:I

    const/4 v1, 0x0

    .line 229
    iput-object v1, p0, Lcom/googlecode/javaewah32/IntArray;->buffer:[I

    if-ge p1, v0, :cond_c

    move p1, v0

    .line 33
    :cond_c
    new-array p1, p1, [I

    iput-object p1, p0, Lcom/googlecode/javaewah32/IntArray;->buffer:[I

    return-void
.end method

.method private newSizeInWords(I)I
    .registers 3

    .line 209
    iget v0, p0, Lcom/googlecode/javaewah32/IntArray;->actualSizeInWords:I

    add-int/2addr v0, p1

    .line 210
    iget-object p1, p0, Lcom/googlecode/javaewah32/IntArray;->buffer:[I

    array-length p1, p1

    if-lt v0, p1, :cond_1b

    const p1, 0x8000

    if-ge v0, p1, :cond_10

    mul-int/lit8 v0, v0, 0x2

    goto :goto_1b

    :cond_10
    mul-int/lit8 p1, v0, 0x3

    .line 213
    div-int/lit8 p1, p1, 0x2

    if-ge p1, v0, :cond_1a

    const v0, 0x7fffffff

    goto :goto_1b

    :cond_1a
    move v0, p1

    :cond_1b
    :goto_1b
    return v0
.end method

.method private resizeBuffer(I)V
    .registers 5

    .line 196
    invoke-direct {p0, p1}, Lcom/googlecode/javaewah32/IntArray;->newSizeInWords(I)I

    move-result p1

    .line 197
    iget-object v0, p0, Lcom/googlecode/javaewah32/IntArray;->buffer:[I

    array-length v1, v0

    if-lt p1, v1, :cond_12

    .line 199
    new-array p1, p1, [I

    iput-object p1, p0, Lcom/googlecode/javaewah32/IntArray;->buffer:[I

    .line 200
    array-length v1, v0

    const/4 v2, 0x0

    invoke-static {v0, v2, p1, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_12
    return-void
.end method


# virtual methods
.method public andLastWord(I)V
    .registers 3

    .line 128
    iget v0, p0, Lcom/googlecode/javaewah32/IntArray;->actualSizeInWords:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0, p1}, Lcom/googlecode/javaewah32/IntArray;->andWord(II)V

    return-void
.end method

.method public andWord(II)V
    .registers 5

    .line 118
    iget-object v0, p0, Lcom/googlecode/javaewah32/IntArray;->buffer:[I

    aget v1, v0, p1

    and-int/2addr p2, v1

    aput p2, v0, p1

    return-void
.end method

.method public clear()V
    .registers 3

    const/4 v0, 0x1

    .line 58
    iput v0, p0, Lcom/googlecode/javaewah32/IntArray;->actualSizeInWords:I

    .line 59
    iget-object v0, p0, Lcom/googlecode/javaewah32/IntArray;->buffer:[I

    const/4 v1, 0x0

    aput v1, v0, v1

    return-void
.end method

.method public bridge synthetic clone()Lcom/googlecode/javaewah32/Buffer32;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 16
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/IntArray;->clone()Lcom/googlecode/javaewah32/IntArray;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lcom/googlecode/javaewah32/IntArray;
    .registers 4

    const/4 v0, 0x0

    .line 155
    :try_start_1
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/googlecode/javaewah32/IntArray;
    :try_end_7
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_1 .. :try_end_7} :catch_18

    .line 156
    :try_start_7
    iget-object v0, p0, Lcom/googlecode/javaewah32/IntArray;->buffer:[I

    invoke-virtual {v0}, [I->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    iput-object v0, v1, Lcom/googlecode/javaewah32/IntArray;->buffer:[I

    .line 157
    iget v0, p0, Lcom/googlecode/javaewah32/IntArray;->actualSizeInWords:I

    iput v0, v1, Lcom/googlecode/javaewah32/IntArray;->actualSizeInWords:I
    :try_end_15
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_7 .. :try_end_15} :catch_16

    goto :goto_1f

    :catch_16
    move-exception v0

    goto :goto_1c

    :catch_18
    move-exception v1

    move-object v2, v1

    move-object v1, v0

    move-object v0, v2

    .line 159
    :goto_1c
    invoke-virtual {v0}, Ljava/lang/CloneNotSupportedException;->printStackTrace()V

    :goto_1f
    return-object v1
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 16
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/IntArray;->clone()Lcom/googlecode/javaewah32/IntArray;

    move-result-object v0

    return-object v0
.end method

.method public collapse(II)V
    .registers 6

    .line 145
    iget-object v0, p0, Lcom/googlecode/javaewah32/IntArray;->buffer:[I

    add-int v1, p1, p2

    iget v2, p0, Lcom/googlecode/javaewah32/IntArray;->actualSizeInWords:I

    sub-int/2addr v2, p1

    sub-int/2addr v2, p2

    invoke-static {v0, v1, v0, p1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 p1, 0x0

    :goto_c
    if-ge p1, p2, :cond_14

    .line 147
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/IntArray;->removeLastWord()V

    add-int/lit8 p1, p1, 0x1

    goto :goto_c

    :cond_14
    return-void
.end method

.method public ensureCapacity(I)V
    .registers 3

    .line 43
    iget v0, p0, Lcom/googlecode/javaewah32/IntArray;->actualSizeInWords:I

    sub-int/2addr p1, v0

    invoke-direct {p0, p1}, Lcom/googlecode/javaewah32/IntArray;->resizeBuffer(I)V

    return-void
.end method

.method public expand(II)V
    .registers 6

    .line 138
    invoke-direct {p0, p2}, Lcom/googlecode/javaewah32/IntArray;->resizeBuffer(I)V

    .line 139
    iget-object v0, p0, Lcom/googlecode/javaewah32/IntArray;->buffer:[I

    add-int v1, p1, p2

    iget v2, p0, Lcom/googlecode/javaewah32/IntArray;->actualSizeInWords:I

    sub-int/2addr v2, p1

    invoke-static {v0, p1, v0, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 140
    iget p1, p0, Lcom/googlecode/javaewah32/IntArray;->actualSizeInWords:I

    add-int/2addr p1, p2

    iput p1, p0, Lcom/googlecode/javaewah32/IntArray;->actualSizeInWords:I

    return-void
.end method

.method public getLastWord()I
    .registers 2

    .line 53
    iget v0, p0, Lcom/googlecode/javaewah32/IntArray;->actualSizeInWords:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lcom/googlecode/javaewah32/IntArray;->getWord(I)I

    move-result v0

    return v0
.end method

.method public getWord(I)I
    .registers 3

    .line 48
    iget-object v0, p0, Lcom/googlecode/javaewah32/IntArray;->buffer:[I

    aget p1, v0, p1

    return p1
.end method

.method public negateWord(I)V
    .registers 4

    .line 113
    iget-object v0, p0, Lcom/googlecode/javaewah32/IntArray;->buffer:[I

    aget v1, v0, p1

    not-int v1, v1

    aput v1, v0, p1

    return-void
.end method

.method public negative_push_back(Lcom/googlecode/javaewah32/Buffer32;II)V
    .registers 8

    .line 99
    invoke-direct {p0, p3}, Lcom/googlecode/javaewah32/IntArray;->resizeBuffer(I)V

    const/4 v0, 0x0

    :goto_4
    if-ge v0, p3, :cond_17

    .line 101
    iget-object v1, p0, Lcom/googlecode/javaewah32/IntArray;->buffer:[I

    iget v2, p0, Lcom/googlecode/javaewah32/IntArray;->actualSizeInWords:I

    add-int/2addr v2, v0

    add-int v3, p2, v0

    invoke-interface {p1, v3}, Lcom/googlecode/javaewah32/Buffer32;->getWord(I)I

    move-result v3

    not-int v3, v3

    aput v3, v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 103
    :cond_17
    iget p1, p0, Lcom/googlecode/javaewah32/IntArray;->actualSizeInWords:I

    add-int/2addr p1, p3

    iput p1, p0, Lcom/googlecode/javaewah32/IntArray;->actualSizeInWords:I

    return-void
.end method

.method public orLastWord(I)V
    .registers 3

    .line 133
    iget v0, p0, Lcom/googlecode/javaewah32/IntArray;->actualSizeInWords:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0, p1}, Lcom/googlecode/javaewah32/IntArray;->orWord(II)V

    return-void
.end method

.method public orWord(II)V
    .registers 5

    .line 123
    iget-object v0, p0, Lcom/googlecode/javaewah32/IntArray;->buffer:[I

    aget v1, v0, p1

    or-int/2addr p2, v1

    aput p2, v0, p1

    return-void
.end method

.method public push_back(I)V
    .registers 5

    const/4 v0, 0x1

    .line 79
    invoke-direct {p0, v0}, Lcom/googlecode/javaewah32/IntArray;->resizeBuffer(I)V

    .line 80
    iget-object v0, p0, Lcom/googlecode/javaewah32/IntArray;->buffer:[I

    iget v1, p0, Lcom/googlecode/javaewah32/IntArray;->actualSizeInWords:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/googlecode/javaewah32/IntArray;->actualSizeInWords:I

    aput p1, v0, v1

    return-void
.end method

.method public push_back(Lcom/googlecode/javaewah32/Buffer32;II)V
    .registers 8

    .line 85
    invoke-direct {p0, p3}, Lcom/googlecode/javaewah32/IntArray;->resizeBuffer(I)V

    .line 86
    instance-of v0, p1, Lcom/googlecode/javaewah32/IntArray;

    if-eqz v0, :cond_13

    .line 87
    check-cast p1, Lcom/googlecode/javaewah32/IntArray;

    iget-object p1, p1, Lcom/googlecode/javaewah32/IntArray;->buffer:[I

    .line 88
    iget-object v0, p0, Lcom/googlecode/javaewah32/IntArray;->buffer:[I

    iget v1, p0, Lcom/googlecode/javaewah32/IntArray;->actualSizeInWords:I

    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_26

    :cond_13
    const/4 v0, 0x0

    :goto_14
    if-ge v0, p3, :cond_26

    .line 91
    iget-object v1, p0, Lcom/googlecode/javaewah32/IntArray;->buffer:[I

    iget v2, p0, Lcom/googlecode/javaewah32/IntArray;->actualSizeInWords:I

    add-int/2addr v2, v0

    add-int v3, p2, v0

    invoke-interface {p1, v3}, Lcom/googlecode/javaewah32/Buffer32;->getWord(I)I

    move-result v3

    aput v3, v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_14

    .line 94
    :cond_26
    :goto_26
    iget p1, p0, Lcom/googlecode/javaewah32/IntArray;->actualSizeInWords:I

    add-int/2addr p1, p3

    iput p1, p0, Lcom/googlecode/javaewah32/IntArray;->actualSizeInWords:I

    return-void
.end method

.method public removeLastWord()V
    .registers 3

    .line 108
    iget v0, p0, Lcom/googlecode/javaewah32/IntArray;->actualSizeInWords:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/googlecode/javaewah32/IntArray;->actualSizeInWords:I

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/googlecode/javaewah32/IntArray;->setWord(II)V

    return-void
.end method

.method public setLastWord(I)V
    .registers 3

    .line 74
    iget v0, p0, Lcom/googlecode/javaewah32/IntArray;->actualSizeInWords:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0, p1}, Lcom/googlecode/javaewah32/IntArray;->setWord(II)V

    return-void
.end method

.method public setWord(II)V
    .registers 4

    .line 69
    iget-object v0, p0, Lcom/googlecode/javaewah32/IntArray;->buffer:[I

    aput p2, v0, p1

    return-void
.end method

.method public sizeInWords()I
    .registers 2

    .line 38
    iget v0, p0, Lcom/googlecode/javaewah32/IntArray;->actualSizeInWords:I

    return v0
.end method

.method public swap(Lcom/googlecode/javaewah32/Buffer32;)V
    .registers 6

    .line 167
    instance-of v0, p1, Lcom/googlecode/javaewah32/IntArray;

    if-eqz v0, :cond_17

    .line 168
    iget-object v0, p0, Lcom/googlecode/javaewah32/IntArray;->buffer:[I

    .line 169
    check-cast p1, Lcom/googlecode/javaewah32/IntArray;

    iget-object v1, p1, Lcom/googlecode/javaewah32/IntArray;->buffer:[I

    iput-object v1, p0, Lcom/googlecode/javaewah32/IntArray;->buffer:[I

    .line 170
    iput-object v0, p1, Lcom/googlecode/javaewah32/IntArray;->buffer:[I

    .line 172
    iget v0, p0, Lcom/googlecode/javaewah32/IntArray;->actualSizeInWords:I

    .line 173
    iget v1, p1, Lcom/googlecode/javaewah32/IntArray;->actualSizeInWords:I

    iput v1, p0, Lcom/googlecode/javaewah32/IntArray;->actualSizeInWords:I

    .line 174
    iput v0, p1, Lcom/googlecode/javaewah32/IntArray;->actualSizeInWords:I

    goto :goto_43

    .line 176
    :cond_17
    invoke-interface {p1}, Lcom/googlecode/javaewah32/Buffer32;->sizeInWords()I

    move-result v0

    new-array v0, v0, [I

    const/4 v1, 0x0

    move v2, v1

    .line 177
    :goto_1f
    invoke-interface {p1}, Lcom/googlecode/javaewah32/Buffer32;->sizeInWords()I

    move-result v3

    if-ge v2, v3, :cond_2e

    .line 178
    invoke-interface {p1, v2}, Lcom/googlecode/javaewah32/Buffer32;->getWord(I)I

    move-result v3

    aput v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1f

    .line 180
    :cond_2e
    invoke-interface {p1}, Lcom/googlecode/javaewah32/Buffer32;->sizeInWords()I

    move-result v2

    .line 182
    invoke-interface {p1}, Lcom/googlecode/javaewah32/Buffer32;->clear()V

    .line 183
    invoke-interface {p1}, Lcom/googlecode/javaewah32/Buffer32;->removeLastWord()V

    .line 184
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/IntArray;->sizeInWords()I

    move-result v3

    invoke-interface {p1, p0, v1, v3}, Lcom/googlecode/javaewah32/Buffer32;->push_back(Lcom/googlecode/javaewah32/Buffer32;II)V

    .line 186
    iput-object v0, p0, Lcom/googlecode/javaewah32/IntArray;->buffer:[I

    .line 187
    iput v2, p0, Lcom/googlecode/javaewah32/IntArray;->actualSizeInWords:I

    :goto_43
    return-void
.end method

.method public trim()V
    .registers 3

    .line 64
    iget-object v0, p0, Lcom/googlecode/javaewah32/IntArray;->buffer:[I

    iget v1, p0, Lcom/googlecode/javaewah32/IntArray;->actualSizeInWords:I

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    iput-object v0, p0, Lcom/googlecode/javaewah32/IntArray;->buffer:[I

    return-void
.end method
