###### Class com.googlecode.javaewah32.IntBufferWrapper (com.googlecode.javaewah32.IntBufferWrapper)
.class final Lcom/googlecode/javaewah32/IntBufferWrapper;
.super Ljava/lang/Object;
.source "IntBufferWrapper.java"

# interfaces
.implements Lcom/googlecode/javaewah32/Buffer32;
.implements Ljava/lang/Cloneable;


# instance fields
.field private actualSizeInWords:I

.field private buffer:Ljava/nio/IntBuffer;


# direct methods
.method public constructor <init>(Ljava/nio/IntBuffer;)V
    .registers 3

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 162
    iput v0, p0, Lcom/googlecode/javaewah32/IntBufferWrapper;->actualSizeInWords:I

    .line 21
    iput-object p1, p0, Lcom/googlecode/javaewah32/IntBufferWrapper;->buffer:Ljava/nio/IntBuffer;

    return-void
.end method

.method public constructor <init>(Ljava/nio/IntBuffer;I)V
    .registers 3

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Lcom/googlecode/javaewah32/IntBufferWrapper;->buffer:Ljava/nio/IntBuffer;

    .line 26
    iput p2, p0, Lcom/googlecode/javaewah32/IntBufferWrapper;->actualSizeInWords:I

    return-void
.end method


# virtual methods
.method public andLastWord(I)V
    .registers 3

    .line 113
    iget v0, p0, Lcom/googlecode/javaewah32/IntBufferWrapper;->actualSizeInWords:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0, p1}, Lcom/googlecode/javaewah32/IntBufferWrapper;->andWord(II)V

    return-void
.end method

.method public andWord(II)V
    .registers 4

    .line 103
    invoke-virtual {p0, p1}, Lcom/googlecode/javaewah32/IntBufferWrapper;->getWord(I)I

    move-result v0

    and-int/2addr p2, v0

    invoke-virtual {p0, p1, p2}, Lcom/googlecode/javaewah32/IntBufferWrapper;->setWord(II)V

    return-void
.end method

.method public clear()V
    .registers 2

    const/4 v0, 0x1

    .line 54
    iput v0, p0, Lcom/googlecode/javaewah32/IntBufferWrapper;->actualSizeInWords:I

    const/4 v0, 0x0

    .line 55
    invoke-virtual {p0, v0, v0}, Lcom/googlecode/javaewah32/IntBufferWrapper;->setWord(II)V

    return-void
.end method

.method public bridge synthetic clone()Lcom/googlecode/javaewah32/Buffer32;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 18
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/IntBufferWrapper;->clone()Lcom/googlecode/javaewah32/IntBufferWrapper;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lcom/googlecode/javaewah32/IntBufferWrapper;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 141
    new-instance v0, Lcom/googlecode/javaewah32/IntBufferWrapper;

    iget-object v1, p0, Lcom/googlecode/javaewah32/IntBufferWrapper;->buffer:Ljava/nio/IntBuffer;

    iget v2, p0, Lcom/googlecode/javaewah32/IntBufferWrapper;->actualSizeInWords:I

    invoke-direct {v0, v1, v2}, Lcom/googlecode/javaewah32/IntBufferWrapper;-><init>(Ljava/nio/IntBuffer;I)V

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 18
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/IntBufferWrapper;->clone()Lcom/googlecode/javaewah32/IntBufferWrapper;

    move-result-object v0

    return-object v0
.end method

.method public collapse(II)V
    .registers 7

    const/4 v0, 0x0

    move v1, v0

    .line 131
    :goto_2
    iget v2, p0, Lcom/googlecode/javaewah32/IntBufferWrapper;->actualSizeInWords:I

    sub-int/2addr v2, p1

    sub-int/2addr v2, p2

    if-ge v1, v2, :cond_17

    add-int v2, p1, v1

    add-int v3, p1, p2

    add-int/2addr v3, v1

    .line 132
    invoke-virtual {p0, v3}, Lcom/googlecode/javaewah32/IntBufferWrapper;->getWord(I)I

    move-result v3

    invoke-virtual {p0, v2, v3}, Lcom/googlecode/javaewah32/IntBufferWrapper;->setWord(II)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_17
    :goto_17
    if-ge v0, p2, :cond_1f

    .line 135
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/IntBufferWrapper;->removeLastWord()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_17

    :cond_1f
    return-void
.end method

.method public ensureCapacity(I)V
    .registers 5

    .line 37
    iget-object v0, p0, Lcom/googlecode/javaewah32/IntBufferWrapper;->buffer:Ljava/nio/IntBuffer;

    invoke-virtual {v0}, Ljava/nio/IntBuffer;->capacity()I

    move-result v0

    if-gt p1, v0, :cond_9

    return-void

    .line 38
    :cond_9
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Cannot increase buffer capacity. Current capacity: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/googlecode/javaewah32/IntBufferWrapper;->buffer:Ljava/nio/IntBuffer;

    invoke-virtual {v2}, Ljava/nio/IntBuffer;->capacity()I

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
    .registers 6

    .line 123
    iget v0, p0, Lcom/googlecode/javaewah32/IntBufferWrapper;->actualSizeInWords:I

    sub-int/2addr v0, p1

    add-int/lit8 v0, v0, -0x1

    :goto_5
    if-ltz v0, :cond_16

    add-int v1, p1, p2

    add-int/2addr v1, v0

    add-int v2, p1, v0

    .line 124
    invoke-virtual {p0, v2}, Lcom/googlecode/javaewah32/IntBufferWrapper;->getWord(I)I

    move-result v2

    invoke-virtual {p0, v1, v2}, Lcom/googlecode/javaewah32/IntBufferWrapper;->setWord(II)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_5

    .line 126
    :cond_16
    iget p1, p0, Lcom/googlecode/javaewah32/IntBufferWrapper;->actualSizeInWords:I

    add-int/2addr p1, p2

    iput p1, p0, Lcom/googlecode/javaewah32/IntBufferWrapper;->actualSizeInWords:I

    return-void
.end method

.method public getLastWord()I
    .registers 2

    .line 49
    iget v0, p0, Lcom/googlecode/javaewah32/IntBufferWrapper;->actualSizeInWords:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lcom/googlecode/javaewah32/IntBufferWrapper;->getWord(I)I

    move-result v0

    return v0
.end method

.method public getWord(I)I
    .registers 3

    .line 44
    iget-object v0, p0, Lcom/googlecode/javaewah32/IntBufferWrapper;->buffer:Ljava/nio/IntBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/IntBuffer;->get(I)I

    move-result p1

    return p1
.end method

.method public negateWord(I)V
    .registers 3

    .line 98
    invoke-virtual {p0, p1}, Lcom/googlecode/javaewah32/IntBufferWrapper;->getWord(I)I

    move-result v0

    not-int v0, v0

    invoke-virtual {p0, p1, v0}, Lcom/googlecode/javaewah32/IntBufferWrapper;->setWord(II)V

    return-void
.end method

.method public negative_push_back(Lcom/googlecode/javaewah32/Buffer32;II)V
    .registers 6

    const/4 v0, 0x0

    :goto_1
    if-ge v0, p3, :cond_10

    add-int v1, p2, v0

    .line 87
    invoke-interface {p1, v1}, Lcom/googlecode/javaewah32/Buffer32;->getWord(I)I

    move-result v1

    not-int v1, v1

    invoke-virtual {p0, v1}, Lcom/googlecode/javaewah32/IntBufferWrapper;->push_back(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_10
    return-void
.end method

.method public orLastWord(I)V
    .registers 3

    .line 118
    iget v0, p0, Lcom/googlecode/javaewah32/IntBufferWrapper;->actualSizeInWords:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0, p1}, Lcom/googlecode/javaewah32/IntBufferWrapper;->orWord(II)V

    return-void
.end method

.method public orWord(II)V
    .registers 4

    .line 108
    invoke-virtual {p0, p1}, Lcom/googlecode/javaewah32/IntBufferWrapper;->getWord(I)I

    move-result v0

    or-int/2addr p2, v0

    invoke-virtual {p0, p1, p2}, Lcom/googlecode/javaewah32/IntBufferWrapper;->setWord(II)V

    return-void
.end method

.method public push_back(I)V
    .registers 4

    .line 74
    iget v0, p0, Lcom/googlecode/javaewah32/IntBufferWrapper;->actualSizeInWords:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/googlecode/javaewah32/IntBufferWrapper;->actualSizeInWords:I

    invoke-virtual {p0, v0, p1}, Lcom/googlecode/javaewah32/IntBufferWrapper;->setWord(II)V

    return-void
.end method

.method public push_back(Lcom/googlecode/javaewah32/Buffer32;II)V
    .registers 6

    const/4 v0, 0x0

    :goto_1
    if-ge v0, p3, :cond_f

    add-int v1, p2, v0

    .line 80
    invoke-interface {p1, v1}, Lcom/googlecode/javaewah32/Buffer32;->getWord(I)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/googlecode/javaewah32/IntBufferWrapper;->push_back(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_f
    return-void
.end method

.method public removeLastWord()V
    .registers 3

    .line 93
    iget v0, p0, Lcom/googlecode/javaewah32/IntBufferWrapper;->actualSizeInWords:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/googlecode/javaewah32/IntBufferWrapper;->actualSizeInWords:I

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/googlecode/javaewah32/IntBufferWrapper;->setWord(II)V

    return-void
.end method

.method public setLastWord(I)V
    .registers 3

    .line 69
    iget v0, p0, Lcom/googlecode/javaewah32/IntBufferWrapper;->actualSizeInWords:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0, p1}, Lcom/googlecode/javaewah32/IntBufferWrapper;->setWord(II)V

    return-void
.end method

.method public setWord(II)V
    .registers 4

    .line 64
    iget-object v0, p0, Lcom/googlecode/javaewah32/IntBufferWrapper;->buffer:Ljava/nio/IntBuffer;

    invoke-virtual {v0, p1, p2}, Ljava/nio/IntBuffer;->put(II)Ljava/nio/IntBuffer;

    return-void
.end method

.method public sizeInWords()I
    .registers 2

    .line 32
    iget v0, p0, Lcom/googlecode/javaewah32/IntBufferWrapper;->actualSizeInWords:I

    return v0
.end method

.method public swap(Lcom/googlecode/javaewah32/Buffer32;)V
    .registers 5

    .line 146
    instance-of v0, p1, Lcom/googlecode/javaewah32/IntBufferWrapper;

    if-eqz v0, :cond_17

    .line 147
    check-cast p1, Lcom/googlecode/javaewah32/IntBufferWrapper;

    .line 148
    iget-object v0, p0, Lcom/googlecode/javaewah32/IntBufferWrapper;->buffer:Ljava/nio/IntBuffer;

    .line 149
    iget v1, p0, Lcom/googlecode/javaewah32/IntBufferWrapper;->actualSizeInWords:I

    .line 150
    iget v2, p1, Lcom/googlecode/javaewah32/IntBufferWrapper;->actualSizeInWords:I

    iput v2, p0, Lcom/googlecode/javaewah32/IntBufferWrapper;->actualSizeInWords:I

    .line 151
    iget-object v2, p1, Lcom/googlecode/javaewah32/IntBufferWrapper;->buffer:Ljava/nio/IntBuffer;

    iput-object v2, p0, Lcom/googlecode/javaewah32/IntBufferWrapper;->buffer:Ljava/nio/IntBuffer;

    .line 152
    iput v1, p1, Lcom/googlecode/javaewah32/IntBufferWrapper;->actualSizeInWords:I

    .line 153
    iput-object v0, p1, Lcom/googlecode/javaewah32/IntBufferWrapper;->buffer:Ljava/nio/IntBuffer;

    goto :goto_1a

    .line 155
    :cond_17
    invoke-interface {p1, p0}, Lcom/googlecode/javaewah32/Buffer32;->swap(Lcom/googlecode/javaewah32/Buffer32;)V

    :goto_1a
    return-void
.end method

.method public trim()V
    .registers 1

    return-void
.end method
