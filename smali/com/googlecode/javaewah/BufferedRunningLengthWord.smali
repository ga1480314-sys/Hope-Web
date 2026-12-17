###### Class com.googlecode.javaewah.BufferedRunningLengthWord (com.googlecode.javaewah.BufferedRunningLengthWord)
.class public final Lcom/googlecode/javaewah/BufferedRunningLengthWord;
.super Ljava/lang/Object;
.source "BufferedRunningLengthWord.java"

# interfaces
.implements Ljava/lang/Cloneable;


# instance fields
.field protected literalWordOffset:I

.field protected numberOfLiteralWords:I

.field protected runningBit:Z

.field protected runningLength:J


# direct methods
.method public constructor <init>(J)V
    .registers 8

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 161
    iput v0, p0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->literalWordOffset:I

    const/16 v1, 0x21

    ushr-long v1, p1, v1

    long-to-int v1, v1

    .line 23
    iput v1, p0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->numberOfLiteralWords:I

    const-wide/16 v1, 0x1

    and-long/2addr v1, p1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    const/4 v2, 0x1

    if-eqz v1, :cond_18

    move v0, v2

    .line 24
    :cond_18
    iput-boolean v0, p0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->runningBit:Z

    ushr-long/2addr p1, v2

    const-wide v0, 0xffffffffL

    and-long/2addr p1, v0

    long-to-int p1, p1

    int-to-long p1, p1

    .line 25
    iput-wide p1, p0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->runningLength:J

    return-void
.end method

.method public constructor <init>(Lcom/googlecode/javaewah/RunningLengthWord;)V
    .registers 4

    .line 34
    iget-object v0, p1, Lcom/googlecode/javaewah/RunningLengthWord;->buffer:Lcom/googlecode/javaewah/Buffer;

    iget p1, p1, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    invoke-interface {v0, p1}, Lcom/googlecode/javaewah/Buffer;->getWord(I)J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/googlecode/javaewah/BufferedRunningLengthWord;-><init>(J)V

    return-void
.end method


# virtual methods
.method public clone()Lcom/googlecode/javaewah/BufferedRunningLengthWord;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 150
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;

    .line 151
    iget v1, p0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->literalWordOffset:I

    iput v1, v0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->literalWordOffset:I

    .line 152
    iget v1, p0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->numberOfLiteralWords:I

    iput v1, v0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->numberOfLiteralWords:I

    .line 153
    iget-boolean v1, p0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->runningBit:Z

    iput-boolean v1, v0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->runningBit:Z

    .line 154
    iget-wide v1, p0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->runningLength:J

    iput-wide v1, v0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->runningLength:J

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
    invoke-virtual {p0}, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->clone()Lcom/googlecode/javaewah/BufferedRunningLengthWord;

    move-result-object v0

    return-object v0
.end method

.method public discardFirstWords(J)V
    .registers 6

    .line 43
    iget-wide v0, p0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->runningLength:J

    cmp-long v2, v0, p1

    if-ltz v2, :cond_a

    sub-long/2addr v0, p1

    .line 44
    iput-wide v0, p0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->runningLength:J

    return-void

    :cond_a
    sub-long/2addr p1, v0

    const-wide/16 v0, 0x0

    .line 48
    iput-wide v0, p0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->runningLength:J

    .line 49
    iget v0, p0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->literalWordOffset:I

    long-to-int p1, p1

    add-int/2addr v0, p1

    iput v0, p0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->literalWordOffset:I

    .line 50
    iget p2, p0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->numberOfLiteralWords:I

    sub-int/2addr p2, p1

    iput p2, p0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->numberOfLiteralWords:I

    return-void
.end method

.method public getNumberOfLiteralWords()I
    .registers 2

    .line 59
    iget v0, p0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->numberOfLiteralWords:I

    return v0
.end method

.method public getRunningBit()Z
    .registers 2

    .line 68
    iget-boolean v0, p0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->runningBit:Z

    return v0
.end method

.method public getRunningLength()J
    .registers 3

    .line 77
    iget-wide v0, p0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->runningLength:J

    return-wide v0
.end method

.method public reset(J)V
    .registers 7

    const/16 v0, 0x21

    ushr-long v0, p1, v0

    long-to-int v0, v0

    .line 86
    iput v0, p0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->numberOfLiteralWords:I

    const-wide/16 v0, 0x1

    and-long/2addr v0, p1

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_14

    move v0, v1

    goto :goto_15

    :cond_14
    move v0, v2

    .line 87
    :goto_15
    iput-boolean v0, p0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->runningBit:Z

    ushr-long/2addr p1, v1

    const-wide v0, 0xffffffffL

    and-long/2addr p1, v0

    long-to-int p1, p1

    int-to-long p1, p1

    .line 88
    iput-wide p1, p0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->runningLength:J

    .line 89
    iput v2, p0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->literalWordOffset:I

    return-void
.end method

.method public reset(Lcom/googlecode/javaewah/RunningLengthWord;)V
    .registers 4

    .line 99
    iget-object v0, p1, Lcom/googlecode/javaewah/RunningLengthWord;->buffer:Lcom/googlecode/javaewah/Buffer;

    iget p1, p1, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    invoke-interface {v0, p1}, Lcom/googlecode/javaewah/Buffer;->getWord(I)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->reset(J)V

    return-void
.end method

.method public setNumberOfLiteralWords(I)V
    .registers 2

    .line 108
    iput p1, p0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->numberOfLiteralWords:I

    return-void
.end method

.method public setRunningBit(Z)V
    .registers 2

    .line 117
    iput-boolean p1, p0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->runningBit:Z

    return-void
.end method

.method public setRunningLength(J)V
    .registers 3

    .line 126
    iput-wide p1, p0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->runningLength:J

    return-void
.end method

.method public size()J
    .registers 5

    .line 135
    iget-wide v0, p0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->runningLength:J

    iget v2, p0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->numberOfLiteralWords:I

    int-to-long v2, v2

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 143
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "running bit = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->getRunningBit()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " running length = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 144
    invoke-virtual {p0}, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " number of lit. words "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 145
    invoke-virtual {p0}, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->getNumberOfLiteralWords()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
