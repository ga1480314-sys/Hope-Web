###### Class com.googlecode.javaewah.LongBufferWrapper (com.googlecode.javaewah.LongBufferWrapper)
.class final Lcom/googlecode/javaewah/LongBufferWrapper;
.super Ljava/lang/Object;
.source "LongBufferWrapper.java"

# interfaces
.implements Lcom/googlecode/javaewah/Buffer;
.implements Ljava/lang/Cloneable;


# instance fields
.field private actualSizeInWords:I

.field private buffer:Ljava/nio/LongBuffer;


# direct methods
.method public constructor <init>(Ljava/nio/LongBuffer;)V
    .registers 3

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 159
    iput v0, p0, Lcom/googlecode/javaewah/LongBufferWrapper;->actualSizeInWords:I

    .line 19
    iput-object p1, p0, Lcom/googlecode/javaewah/LongBufferWrapper;->buffer:Ljava/nio/LongBuffer;

    return-void
.end method

.method public constructor <init>(Ljava/nio/LongBuffer;I)V
    .registers 3

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-object p1, p0, Lcom/googlecode/javaewah/LongBufferWrapper;->buffer:Ljava/nio/LongBuffer;

    .line 24
    iput p2, p0, Lcom/googlecode/javaewah/LongBufferWrapper;->actualSizeInWords:I

    return-void
.end method


# virtual methods
.method public andLastWord(J)V
    .registers 4

    .line 110
    iget v0, p0, Lcom/googlecode/javaewah/LongBufferWrapper;->actualSizeInWords:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0, p1, p2}, Lcom/googlecode/javaewah/LongBufferWrapper;->andWord(IJ)V

    return-void
.end method

.method public andWord(IJ)V
    .registers 6

    .line 100
    invoke-virtual {p0, p1}, Lcom/googlecode/javaewah/LongBufferWrapper;->getWord(I)J

    move-result-wide v0

    and-long/2addr p2, v0

    invoke-virtual {p0, p1, p2, p3}, Lcom/googlecode/javaewah/LongBufferWrapper;->setWord(IJ)V

    return-void
.end method

.method public clear()V
    .registers 4

    const/4 v0, 0x1

    .line 51
    iput v0, p0, Lcom/googlecode/javaewah/LongBufferWrapper;->actualSizeInWords:I

    const/4 v0, 0x0

    const-wide/16 v1, 0x0

    .line 52
    invoke-virtual {p0, v0, v1, v2}, Lcom/googlecode/javaewah/LongBufferWrapper;->setWord(IJ)V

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
    invoke-virtual {p0}, Lcom/googlecode/javaewah/LongBufferWrapper;->clone()Lcom/googlecode/javaewah/LongBufferWrapper;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lcom/googlecode/javaewah/LongBufferWrapper;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 138
    new-instance v0, Lcom/googlecode/javaewah/LongBufferWrapper;

    iget-object v1, p0, Lcom/googlecode/javaewah/LongBufferWrapper;->buffer:Ljava/nio/LongBuffer;

    iget v2, p0, Lcom/googlecode/javaewah/LongBufferWrapper;->actualSizeInWords:I

    invoke-direct {v0, v1, v2}, Lcom/googlecode/javaewah/LongBufferWrapper;-><init>(Ljava/nio/LongBuffer;I)V

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 16
    invoke-virtual {p0}, Lcom/googlecode/javaewah/LongBufferWrapper;->clone()Lcom/googlecode/javaewah/LongBufferWrapper;

    move-result-object v0

    return-object v0
.end method

.method public collapse(II)V
    .registers 8

    const/4 v0, 0x0

    move v1, v0

    .line 128
    :goto_2
    iget v2, p0, Lcom/googlecode/javaewah/LongBufferWrapper;->actualSizeInWords:I

    sub-int/2addr v2, p1

    sub-int/2addr v2, p2

    if-ge v1, v2, :cond_17

    add-int v2, p1, v1

    add-int v3, p1, p2

    add-int/2addr v3, v1

    .line 129
    invoke-virtual {p0, v3}, Lcom/googlecode/javaewah/LongBufferWrapper;->getWord(I)J

    move-result-wide v3

    invoke-virtual {p0, v2, v3, v4}, Lcom/googlecode/javaewah/LongBufferWrapper;->setWord(IJ)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_17
    :goto_17
    if-ge v0, p2, :cond_1f

    .line 132
    invoke-virtual {p0}, Lcom/googlecode/javaewah/LongBufferWrapper;->removeLastWord()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_17

    :cond_1f
    return-void
.end method

.method public ensureCapacity(I)V
    .registers 5

    .line 34
    iget-object v0, p0, Lcom/googlecode/javaewah/LongBufferWrapper;->buffer:Ljava/nio/LongBuffer;

    invoke-virtual {v0}, Ljava/nio/LongBuffer;->capacity()I

    move-result v0

    if-gt p1, v0, :cond_9

    return-void

    .line 35
    :cond_9
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Cannot increase buffer capacity. Current capacity: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/googlecode/javaewah/LongBufferWrapper;->buffer:Ljava/nio/LongBuffer;

    invoke-virtual {v2}, Ljava/nio/LongBuffer;->capacity()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ". New capacity: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public expand(II)V
    .registers 7

    .line 120
    iget v0, p0, Lcom/googlecode/javaewah/LongBufferWrapper;->actualSizeInWords:I

    sub-int/2addr v0, p1

    add-int/lit8 v0, v0, -0x1

    :goto_5
    if-ltz v0, :cond_16

    add-int v1, p1, p2

    add-int/2addr v1, v0

    add-int v2, p1, v0

    .line 121
    invoke-virtual {p0, v2}, Lcom/googlecode/javaewah/LongBufferWrapper;->getWord(I)J

    move-result-wide v2

    invoke-virtual {p0, v1, v2, v3}, Lcom/googlecode/javaewah/LongBufferWrapper;->setWord(IJ)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_5

    .line 123
    :cond_16
    iget p1, p0, Lcom/googlecode/javaewah/LongBufferWrapper;->actualSizeInWords:I

    add-int/2addr p1, p2

    iput p1, p0, Lcom/googlecode/javaewah/LongBufferWrapper;->actualSizeInWords:I

    return-void
.end method

.method public getLastWord()J
    .registers 3

    .line 46
    iget v0, p0, Lcom/googlecode/javaewah/LongBufferWrapper;->actualSizeInWords:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lcom/googlecode/javaewah/LongBufferWrapper;->getWord(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public getWord(I)J
    .registers 4

    .line 41
    iget-object v0, p0, Lcom/googlecode/javaewah/LongBufferWrapper;->buffer:Ljava/nio/LongBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/LongBuffer;->get(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public negateWord(I)V
    .registers 4

    .line 95
    invoke-virtual {p0, p1}, Lcom/googlecode/javaewah/LongBufferWrapper;->getWord(I)J

    move-result-wide v0

    not-long v0, v0

    invoke-virtual {p0, p1, v0, v1}, Lcom/googlecode/javaewah/LongBufferWrapper;->setWord(IJ)V

    return-void
.end method

.method public negative_push_back(Lcom/googlecode/javaewah/Buffer;II)V
    .registers 7

    const/4 v0, 0x0

    :goto_1
    if-ge v0, p3, :cond_10

    add-int v1, p2, v0

    .line 84
    invoke-interface {p1, v1}, Lcom/googlecode/javaewah/Buffer;->getWord(I)J

    move-result-wide v1

    not-long v1, v1

    invoke-virtual {p0, v1, v2}, Lcom/googlecode/javaewah/LongBufferWrapper;->push_back(J)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_10
    return-void
.end method

.method public orLastWord(J)V
    .registers 4

    .line 115
    iget v0, p0, Lcom/googlecode/javaewah/LongBufferWrapper;->actualSizeInWords:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0, p1, p2}, Lcom/googlecode/javaewah/LongBufferWrapper;->orWord(IJ)V

    return-void
.end method

.method public orWord(IJ)V
    .registers 6

    .line 105
    invoke-virtual {p0, p1}, Lcom/googlecode/javaewah/LongBufferWrapper;->getWord(I)J

    move-result-wide v0

    or-long/2addr p2, v0

    invoke-virtual {p0, p1, p2, p3}, Lcom/googlecode/javaewah/LongBufferWrapper;->setWord(IJ)V

    return-void
.end method

.method public push_back(J)V
    .registers 5

    .line 71
    iget v0, p0, Lcom/googlecode/javaewah/LongBufferWrapper;->actualSizeInWords:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/googlecode/javaewah/LongBufferWrapper;->actualSizeInWords:I

    invoke-virtual {p0, v0, p1, p2}, Lcom/googlecode/javaewah/LongBufferWrapper;->setWord(IJ)V

    return-void
.end method

.method public push_back(Lcom/googlecode/javaewah/Buffer;II)V
    .registers 7

    const/4 v0, 0x0

    :goto_1
    if-ge v0, p3, :cond_f

    add-int v1, p2, v0

    .line 77
    invoke-interface {p1, v1}, Lcom/googlecode/javaewah/Buffer;->getWord(I)J

    move-result-wide v1

    invoke-virtual {p0, v1, v2}, Lcom/googlecode/javaewah/LongBufferWrapper;->push_back(J)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_f
    return-void
.end method

.method public removeLastWord()V
    .registers 4

    .line 90
    iget v0, p0, Lcom/googlecode/javaewah/LongBufferWrapper;->actualSizeInWords:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/googlecode/javaewah/LongBufferWrapper;->actualSizeInWords:I

    const-wide/16 v1, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lcom/googlecode/javaewah/LongBufferWrapper;->setWord(IJ)V

    return-void
.end method

.method public setLastWord(J)V
    .registers 4

    .line 66
    iget v0, p0, Lcom/googlecode/javaewah/LongBufferWrapper;->actualSizeInWords:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0, p1, p2}, Lcom/googlecode/javaewah/LongBufferWrapper;->setWord(IJ)V

    return-void
.end method

.method public setWord(IJ)V
    .registers 5

    .line 61
    iget-object v0, p0, Lcom/googlecode/javaewah/LongBufferWrapper;->buffer:Ljava/nio/LongBuffer;

    invoke-virtual {v0, p1, p2, p3}, Ljava/nio/LongBuffer;->put(IJ)Ljava/nio/LongBuffer;

    return-void
.end method

.method public sizeInWords()I
    .registers 2

    .line 29
    iget v0, p0, Lcom/googlecode/javaewah/LongBufferWrapper;->actualSizeInWords:I

    return v0
.end method

.method public swap(Lcom/googlecode/javaewah/Buffer;)V
    .registers 5

    .line 143
    instance-of v0, p1, Lcom/googlecode/javaewah/LongBufferWrapper;

    if-eqz v0, :cond_17

    .line 144
    check-cast p1, Lcom/googlecode/javaewah/LongBufferWrapper;

    .line 145
    iget-object v0, p0, Lcom/googlecode/javaewah/LongBufferWrapper;->buffer:Ljava/nio/LongBuffer;

    .line 146
    iget v1, p0, Lcom/googlecode/javaewah/LongBufferWrapper;->actualSizeInWords:I

    .line 147
    iget v2, p1, Lcom/googlecode/javaewah/LongBufferWrapper;->actualSizeInWords:I

    iput v2, p0, Lcom/googlecode/javaewah/LongBufferWrapper;->actualSizeInWords:I

    .line 148
    iget-object v2, p1, Lcom/googlecode/javaewah/LongBufferWrapper;->buffer:Ljava/nio/LongBuffer;

    iput-object v2, p0, Lcom/googlecode/javaewah/LongBufferWrapper;->buffer:Ljava/nio/LongBuffer;

    .line 149
    iput v1, p1, Lcom/googlecode/javaewah/LongBufferWrapper;->actualSizeInWords:I

    .line 150
    iput-object v0, p1, Lcom/googlecode/javaewah/LongBufferWrapper;->buffer:Ljava/nio/LongBuffer;

    goto :goto_1a

    .line 152
    :cond_17
    invoke-interface {p1, p0}, Lcom/googlecode/javaewah/Buffer;->swap(Lcom/googlecode/javaewah/Buffer;)V

    :goto_1a
    return-void
.end method

.method public trim()V
    .registers 1

    return-void
.end method
