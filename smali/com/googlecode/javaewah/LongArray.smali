###### Class com.googlecode.javaewah.LongArray (com.googlecode.javaewah.LongArray)
.class final Lcom/googlecode/javaewah/LongArray;
.super Ljava/lang/Object;
.source "LongArray.java"

# interfaces
.implements Lcom/googlecode/javaewah/Buffer;
.implements Ljava/lang/Cloneable;


# static fields
.field private static final DEFAULT_BUFFER_SIZE:I = 0x4


# instance fields
.field private actualSizeInWords:I

.field private buffer:[J


# direct methods
.method public constructor <init>()V
    .registers 2

    const/4 v0, 0x4

    .line 22
    invoke-direct {p0, v0}, Lcom/googlecode/javaewah/LongArray;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .registers 4

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 223
    iput v0, p0, Lcom/googlecode/javaewah/LongArray;->actualSizeInWords:I

    const/4 v1, 0x0

    .line 228
    iput-object v1, p0, Lcom/googlecode/javaewah/LongArray;->buffer:[J

    if-ge p1, v0, :cond_c

    move p1, v0

    .line 33
    :cond_c
    new-array p1, p1, [J

    iput-object p1, p0, Lcom/googlecode/javaewah/LongArray;->buffer:[J

    return-void
.end method

.method private newSizeInWords(I)I
    .registers 3

    .line 208
    iget v0, p0, Lcom/googlecode/javaewah/LongArray;->actualSizeInWords:I

    add-int/2addr v0, p1

    .line 209
    iget-object p1, p0, Lcom/googlecode/javaewah/LongArray;->buffer:[J

    array-length p1, p1

    if-lt v0, p1, :cond_1b

    const p1, 0x8000

    if-ge v0, p1, :cond_10

    mul-int/lit8 v0, v0, 0x2

    goto :goto_1b

    :cond_10
    mul-int/lit8 p1, v0, 0x3

    .line 212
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

    .line 195
    invoke-direct {p0, p1}, Lcom/googlecode/javaewah/LongArray;->newSizeInWords(I)I

    move-result p1

    .line 196
    iget-object v0, p0, Lcom/googlecode/javaewah/LongArray;->buffer:[J

    array-length v1, v0

    if-lt p1, v1, :cond_12

    .line 198
    new-array p1, p1, [J

    iput-object p1, p0, Lcom/googlecode/javaewah/LongArray;->buffer:[J

    .line 199
    array-length v1, v0

    const/4 v2, 0x0

    invoke-static {v0, v2, p1, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_12
    return-void
.end method


# virtual methods
.method public andLastWord(J)V
    .registers 4

    .line 128
    iget v0, p0, Lcom/googlecode/javaewah/LongArray;->actualSizeInWords:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0, p1, p2}, Lcom/googlecode/javaewah/LongArray;->andWord(IJ)V

    return-void
.end method

.method public andWord(IJ)V
    .registers 7

    .line 118
    iget-object v0, p0, Lcom/googlecode/javaewah/LongArray;->buffer:[J

    aget-wide v1, v0, p1

    and-long/2addr p2, v1

    aput-wide p2, v0, p1

    return-void
.end method

.method public clear()V
    .registers 5

    const/4 v0, 0x1

    .line 58
    iput v0, p0, Lcom/googlecode/javaewah/LongArray;->actualSizeInWords:I

    .line 59
    iget-object v0, p0, Lcom/googlecode/javaewah/LongArray;->buffer:[J

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    aput-wide v2, v0, v1

    return-void
.end method

.method public bridge synthetic clone()Lcom/googlecode/javaewah/Buffer;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 16
    invoke-virtual {p0}, Lcom/googlecode/javaewah/LongArray;->clone()Lcom/googlecode/javaewah/LongArray;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lcom/googlecode/javaewah/LongArray;
    .registers 4

    const/4 v0, 0x0

    .line 155
    :try_start_1
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/googlecode/javaewah/LongArray;
    :try_end_7
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_1 .. :try_end_7} :catch_18

    .line 156
    :try_start_7
    iget-object v0, p0, Lcom/googlecode/javaewah/LongArray;->buffer:[J

    invoke-virtual {v0}, [J->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    iput-object v0, v1, Lcom/googlecode/javaewah/LongArray;->buffer:[J

    .line 157
    iget v0, p0, Lcom/googlecode/javaewah/LongArray;->actualSizeInWords:I

    iput v0, v1, Lcom/googlecode/javaewah/LongArray;->actualSizeInWords:I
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
    invoke-virtual {p0}, Lcom/googlecode/javaewah/LongArray;->clone()Lcom/googlecode/javaewah/LongArray;

    move-result-object v0

    return-object v0
.end method

.method public collapse(II)V
    .registers 6

    .line 145
    iget-object v0, p0, Lcom/googlecode/javaewah/LongArray;->buffer:[J

    add-int v1, p1, p2

    iget v2, p0, Lcom/googlecode/javaewah/LongArray;->actualSizeInWords:I

    sub-int/2addr v2, p1

    sub-int/2addr v2, p2

    invoke-static {v0, v1, v0, p1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 p1, 0x0

    :goto_c
    if-ge p1, p2, :cond_14

    .line 147
    invoke-virtual {p0}, Lcom/googlecode/javaewah/LongArray;->removeLastWord()V

    add-int/lit8 p1, p1, 0x1

    goto :goto_c

    :cond_14
    return-void
.end method

.method public ensureCapacity(I)V
    .registers 3

    .line 43
    iget v0, p0, Lcom/googlecode/javaewah/LongArray;->actualSizeInWords:I

    sub-int/2addr p1, v0

    invoke-direct {p0, p1}, Lcom/googlecode/javaewah/LongArray;->resizeBuffer(I)V

    return-void
.end method

.method public expand(II)V
    .registers 6

    .line 138
    invoke-direct {p0, p2}, Lcom/googlecode/javaewah/LongArray;->resizeBuffer(I)V

    .line 139
    iget-object v0, p0, Lcom/googlecode/javaewah/LongArray;->buffer:[J

    add-int v1, p1, p2

    iget v2, p0, Lcom/googlecode/javaewah/LongArray;->actualSizeInWords:I

    sub-int/2addr v2, p1

    invoke-static {v0, p1, v0, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 140
    iget p1, p0, Lcom/googlecode/javaewah/LongArray;->actualSizeInWords:I

    add-int/2addr p1, p2

    iput p1, p0, Lcom/googlecode/javaewah/LongArray;->actualSizeInWords:I

    return-void
.end method

.method public getLastWord()J
    .registers 3

    .line 53
    iget v0, p0, Lcom/googlecode/javaewah/LongArray;->actualSizeInWords:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lcom/googlecode/javaewah/LongArray;->getWord(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public getWord(I)J
    .registers 5

    .line 48
    iget-object v0, p0, Lcom/googlecode/javaewah/LongArray;->buffer:[J

    aget-wide v1, v0, p1

    return-wide v1
.end method

.method public negateWord(I)V
    .registers 5

    .line 113
    iget-object v0, p0, Lcom/googlecode/javaewah/LongArray;->buffer:[J

    aget-wide v1, v0, p1

    not-long v1, v1

    aput-wide v1, v0, p1

    return-void
.end method

.method public negative_push_back(Lcom/googlecode/javaewah/Buffer;II)V
    .registers 9

    .line 99
    invoke-direct {p0, p3}, Lcom/googlecode/javaewah/LongArray;->resizeBuffer(I)V

    const/4 v0, 0x0

    :goto_4
    if-ge v0, p3, :cond_17

    .line 101
    iget-object v1, p0, Lcom/googlecode/javaewah/LongArray;->buffer:[J

    iget v2, p0, Lcom/googlecode/javaewah/LongArray;->actualSizeInWords:I

    add-int/2addr v2, v0

    add-int v3, p2, v0

    invoke-interface {p1, v3}, Lcom/googlecode/javaewah/Buffer;->getWord(I)J

    move-result-wide v3

    not-long v3, v3

    aput-wide v3, v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 103
    :cond_17
    iget p1, p0, Lcom/googlecode/javaewah/LongArray;->actualSizeInWords:I

    add-int/2addr p1, p3

    iput p1, p0, Lcom/googlecode/javaewah/LongArray;->actualSizeInWords:I

    return-void
.end method

.method public orLastWord(J)V
    .registers 4

    .line 133
    iget v0, p0, Lcom/googlecode/javaewah/LongArray;->actualSizeInWords:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0, p1, p2}, Lcom/googlecode/javaewah/LongArray;->orWord(IJ)V

    return-void
.end method

.method public orWord(IJ)V
    .registers 7

    .line 123
    iget-object v0, p0, Lcom/googlecode/javaewah/LongArray;->buffer:[J

    aget-wide v1, v0, p1

    or-long/2addr p2, v1

    aput-wide p2, v0, p1

    return-void
.end method

.method public push_back(J)V
    .registers 6

    const/4 v0, 0x1

    .line 79
    invoke-direct {p0, v0}, Lcom/googlecode/javaewah/LongArray;->resizeBuffer(I)V

    .line 80
    iget-object v0, p0, Lcom/googlecode/javaewah/LongArray;->buffer:[J

    iget v1, p0, Lcom/googlecode/javaewah/LongArray;->actualSizeInWords:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/googlecode/javaewah/LongArray;->actualSizeInWords:I

    aput-wide p1, v0, v1

    return-void
.end method

.method public push_back(Lcom/googlecode/javaewah/Buffer;II)V
    .registers 9

    .line 85
    invoke-direct {p0, p3}, Lcom/googlecode/javaewah/LongArray;->resizeBuffer(I)V

    .line 86
    instance-of v0, p1, Lcom/googlecode/javaewah/LongArray;

    if-eqz v0, :cond_13

    .line 87
    check-cast p1, Lcom/googlecode/javaewah/LongArray;

    iget-object p1, p1, Lcom/googlecode/javaewah/LongArray;->buffer:[J

    .line 88
    iget-object v0, p0, Lcom/googlecode/javaewah/LongArray;->buffer:[J

    iget v1, p0, Lcom/googlecode/javaewah/LongArray;->actualSizeInWords:I

    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_26

    :cond_13
    const/4 v0, 0x0

    :goto_14
    if-ge v0, p3, :cond_26

    .line 91
    iget-object v1, p0, Lcom/googlecode/javaewah/LongArray;->buffer:[J

    iget v2, p0, Lcom/googlecode/javaewah/LongArray;->actualSizeInWords:I

    add-int/2addr v2, v0

    add-int v3, p2, v0

    invoke-interface {p1, v3}, Lcom/googlecode/javaewah/Buffer;->getWord(I)J

    move-result-wide v3

    aput-wide v3, v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_14

    .line 94
    :cond_26
    :goto_26
    iget p1, p0, Lcom/googlecode/javaewah/LongArray;->actualSizeInWords:I

    add-int/2addr p1, p3

    iput p1, p0, Lcom/googlecode/javaewah/LongArray;->actualSizeInWords:I

    return-void
.end method

.method public removeLastWord()V
    .registers 4

    .line 108
    iget v0, p0, Lcom/googlecode/javaewah/LongArray;->actualSizeInWords:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/googlecode/javaewah/LongArray;->actualSizeInWords:I

    const-wide/16 v1, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lcom/googlecode/javaewah/LongArray;->setWord(IJ)V

    return-void
.end method

.method public setLastWord(J)V
    .registers 4

    .line 74
    iget v0, p0, Lcom/googlecode/javaewah/LongArray;->actualSizeInWords:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0, p1, p2}, Lcom/googlecode/javaewah/LongArray;->setWord(IJ)V

    return-void
.end method

.method public setWord(IJ)V
    .registers 5

    .line 69
    iget-object v0, p0, Lcom/googlecode/javaewah/LongArray;->buffer:[J

    aput-wide p2, v0, p1

    return-void
.end method

.method public sizeInWords()I
    .registers 2

    .line 38
    iget v0, p0, Lcom/googlecode/javaewah/LongArray;->actualSizeInWords:I

    return v0
.end method

.method public swap(Lcom/googlecode/javaewah/Buffer;)V
    .registers 7

    .line 166
    instance-of v0, p1, Lcom/googlecode/javaewah/LongArray;

    if-eqz v0, :cond_17

    .line 167
    iget-object v0, p0, Lcom/googlecode/javaewah/LongArray;->buffer:[J

    .line 168
    check-cast p1, Lcom/googlecode/javaewah/LongArray;

    iget-object v1, p1, Lcom/googlecode/javaewah/LongArray;->buffer:[J

    iput-object v1, p0, Lcom/googlecode/javaewah/LongArray;->buffer:[J

    .line 169
    iput-object v0, p1, Lcom/googlecode/javaewah/LongArray;->buffer:[J

    .line 171
    iget v0, p0, Lcom/googlecode/javaewah/LongArray;->actualSizeInWords:I

    .line 172
    iget v1, p1, Lcom/googlecode/javaewah/LongArray;->actualSizeInWords:I

    iput v1, p0, Lcom/googlecode/javaewah/LongArray;->actualSizeInWords:I

    .line 173
    iput v0, p1, Lcom/googlecode/javaewah/LongArray;->actualSizeInWords:I

    goto :goto_43

    .line 175
    :cond_17
    invoke-interface {p1}, Lcom/googlecode/javaewah/Buffer;->sizeInWords()I

    move-result v0

    new-array v0, v0, [J

    const/4 v1, 0x0

    move v2, v1

    .line 176
    :goto_1f
    invoke-interface {p1}, Lcom/googlecode/javaewah/Buffer;->sizeInWords()I

    move-result v3

    if-ge v2, v3, :cond_2e

    .line 177
    invoke-interface {p1, v2}, Lcom/googlecode/javaewah/Buffer;->getWord(I)J

    move-result-wide v3

    aput-wide v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1f

    .line 179
    :cond_2e
    invoke-interface {p1}, Lcom/googlecode/javaewah/Buffer;->sizeInWords()I

    move-result v2

    .line 181
    invoke-interface {p1}, Lcom/googlecode/javaewah/Buffer;->clear()V

    .line 182
    invoke-interface {p1}, Lcom/googlecode/javaewah/Buffer;->removeLastWord()V

    .line 183
    invoke-virtual {p0}, Lcom/googlecode/javaewah/LongArray;->sizeInWords()I

    move-result v3

    invoke-interface {p1, p0, v1, v3}, Lcom/googlecode/javaewah/Buffer;->push_back(Lcom/googlecode/javaewah/Buffer;II)V

    .line 185
    iput-object v0, p0, Lcom/googlecode/javaewah/LongArray;->buffer:[J

    .line 186
    iput v2, p0, Lcom/googlecode/javaewah/LongArray;->actualSizeInWords:I

    :goto_43
    return-void
.end method

.method public trim()V
    .registers 3

    .line 64
    iget-object v0, p0, Lcom/googlecode/javaewah/LongArray;->buffer:[J

    iget v1, p0, Lcom/googlecode/javaewah/LongArray;->actualSizeInWords:I

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v0

    iput-object v0, p0, Lcom/googlecode/javaewah/LongArray;->buffer:[J

    return-void
.end method
