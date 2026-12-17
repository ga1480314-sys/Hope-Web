###### Class com.googlecode.javaewah32.BufferedRunningLengthWord32 (com.googlecode.javaewah32.BufferedRunningLengthWord32)
.class public final Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;
.super Ljava/lang/Object;
.source "BufferedRunningLengthWord32.java"

# interfaces
.implements Ljava/lang/Cloneable;


# instance fields
.field protected NumberOfLiteralWords:I

.field public RunningBit:Z

.field public RunningLength:I

.field public literalWordOffset:I


# direct methods
.method public constructor <init>(I)V
    .registers 5

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 163
    iput v0, p0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->literalWordOffset:I

    ushr-int/lit8 v1, p1, 0x11

    .line 23
    iput v1, p0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->NumberOfLiteralWords:I

    and-int/lit8 v1, p1, 0x1

    const/4 v2, 0x1

    if-eqz v1, :cond_10

    move v0, v2

    .line 24
    :cond_10
    iput-boolean v0, p0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->RunningBit:Z

    ushr-int/2addr p1, v2

    const v0, 0xffff

    and-int/2addr p1, v0

    .line 25
    iput p1, p0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->RunningLength:I

    return-void
.end method

.method public constructor <init>(Lcom/googlecode/javaewah32/RunningLengthWord32;)V
    .registers 3

    .line 34
    iget-object v0, p1, Lcom/googlecode/javaewah32/RunningLengthWord32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    iget p1, p1, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    invoke-interface {v0, p1}, Lcom/googlecode/javaewah32/Buffer32;->getWord(I)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;-><init>(I)V

    return-void
.end method


# virtual methods
.method public clone()Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 152
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;

    .line 153
    iget v1, p0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->literalWordOffset:I

    iput v1, v0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->literalWordOffset:I

    .line 154
    iget v1, p0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->NumberOfLiteralWords:I

    iput v1, v0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->NumberOfLiteralWords:I

    .line 155
    iget-boolean v1, p0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->RunningBit:Z

    iput-boolean v1, v0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->RunningBit:Z

    .line 156
    iget v1, p0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->RunningLength:I

    iput v1, v0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->RunningLength:I

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 15
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->clone()Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;

    move-result-object v0

    return-object v0
.end method

.method public discardFirstWords(I)V
    .registers 3

    .line 43
    iget v0, p0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->RunningLength:I

    if-lt v0, p1, :cond_8

    sub-int/2addr v0, p1

    .line 44
    iput v0, p0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->RunningLength:I

    return-void

    :cond_8
    sub-int/2addr p1, v0

    const/4 v0, 0x0

    .line 48
    iput v0, p0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->RunningLength:I

    .line 49
    iget v0, p0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->literalWordOffset:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->literalWordOffset:I

    .line 50
    iget v0, p0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->NumberOfLiteralWords:I

    sub-int/2addr v0, p1

    iput v0, p0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->NumberOfLiteralWords:I

    return-void
.end method

.method public getNumberOfLiteralWords()I
    .registers 2

    .line 59
    iget v0, p0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->NumberOfLiteralWords:I

    return v0
.end method

.method public getRunningBit()Z
    .registers 2

    .line 68
    iget-boolean v0, p0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->RunningBit:Z

    return v0
.end method

.method public getRunningLength()I
    .registers 2

    .line 77
    iget v0, p0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->RunningLength:I

    return v0
.end method

.method public reset(I)V
    .registers 5

    ushr-int/lit8 v0, p1, 0x11

    .line 86
    iput v0, p0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->NumberOfLiteralWords:I

    and-int/lit8 v0, p1, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_c

    move v0, v2

    goto :goto_d

    :cond_c
    move v0, v1

    .line 87
    :goto_d
    iput-boolean v0, p0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->RunningBit:Z

    ushr-int/2addr p1, v2

    const v0, 0xffff

    and-int/2addr p1, v0

    .line 88
    iput p1, p0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->RunningLength:I

    .line 89
    iput v1, p0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->literalWordOffset:I

    return-void
.end method

.method public reset(Lcom/googlecode/javaewah32/RunningLengthWord32;)V
    .registers 3

    .line 99
    iget-object v0, p1, Lcom/googlecode/javaewah32/RunningLengthWord32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    iget p1, p1, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    invoke-interface {v0, p1}, Lcom/googlecode/javaewah32/Buffer32;->getWord(I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->reset(I)V

    return-void
.end method

.method public setNumberOfLiteralWords(I)V
    .registers 2

    .line 108
    iput p1, p0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->NumberOfLiteralWords:I

    return-void
.end method

.method public setRunningBit(Z)V
    .registers 2

    .line 117
    iput-boolean p1, p0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->RunningBit:Z

    return-void
.end method

.method public setRunningLength(I)V
    .registers 2

    .line 126
    iput p1, p0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->RunningLength:I

    return-void
.end method

.method public size()I
    .registers 3

    .line 135
    iget v0, p0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->RunningLength:I

    iget v1, p0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->NumberOfLiteralWords:I

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 143
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "running bit = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->getRunningBit()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " running length = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 144
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->getRunningLength()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " number of lit. words "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 145
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
