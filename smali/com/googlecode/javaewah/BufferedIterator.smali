###### Class com.googlecode.javaewah.BufferedIterator (com.googlecode.javaewah.BufferedIterator)
.class public Lcom/googlecode/javaewah/BufferedIterator;
.super Ljava/lang/Object;
.source "BufferedIterator.java"

# interfaces
.implements Lcom/googlecode/javaewah/IteratingRLW;
.implements Ljava/lang/Cloneable;


# instance fields
.field private iteratingBrlw:Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

.field private masterIterator:Lcom/googlecode/javaewah/CloneableIterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/googlecode/javaewah/CloneableIterator<",
            "Lcom/googlecode/javaewah/EWAHIterator;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/googlecode/javaewah/CloneableIterator;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/googlecode/javaewah/CloneableIterator<",
            "Lcom/googlecode/javaewah/EWAHIterator;",
            ">;)V"
        }
    .end annotation

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object p1, p0, Lcom/googlecode/javaewah/BufferedIterator;->masterIterator:Lcom/googlecode/javaewah/CloneableIterator;

    .line 22
    invoke-interface {p1}, Lcom/googlecode/javaewah/CloneableIterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_1a

    .line 23
    new-instance p1, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    iget-object v0, p0, Lcom/googlecode/javaewah/BufferedIterator;->masterIterator:Lcom/googlecode/javaewah/CloneableIterator;

    invoke-interface {v0}, Lcom/googlecode/javaewah/CloneableIterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/googlecode/javaewah/EWAHIterator;

    invoke-direct {p1, v0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;-><init>(Lcom/googlecode/javaewah/EWAHIterator;)V

    iput-object p1, p0, Lcom/googlecode/javaewah/BufferedIterator;->iteratingBrlw:Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    :cond_1a
    return-void
.end method


# virtual methods
.method public clone()Lcom/googlecode/javaewah/BufferedIterator;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 139
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/googlecode/javaewah/BufferedIterator;

    .line 140
    iget-object v1, p0, Lcom/googlecode/javaewah/BufferedIterator;->iteratingBrlw:Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    invoke-virtual {v1}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->clone()Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    move-result-object v1

    iput-object v1, v0, Lcom/googlecode/javaewah/BufferedIterator;->iteratingBrlw:Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    .line 141
    iget-object v1, p0, Lcom/googlecode/javaewah/BufferedIterator;->masterIterator:Lcom/googlecode/javaewah/CloneableIterator;

    invoke-interface {v1}, Lcom/googlecode/javaewah/CloneableIterator;->clone()Lcom/googlecode/javaewah/CloneableIterator;

    move-result-object v1

    iput-object v1, v0, Lcom/googlecode/javaewah/BufferedIterator;->masterIterator:Lcom/googlecode/javaewah/CloneableIterator;

    return-object v0
.end method

.method public bridge synthetic clone()Lcom/googlecode/javaewah/IteratingRLW;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 13
    invoke-virtual {p0}, Lcom/googlecode/javaewah/BufferedIterator;->clone()Lcom/googlecode/javaewah/BufferedIterator;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 13
    invoke-virtual {p0}, Lcom/googlecode/javaewah/BufferedIterator;->clone()Lcom/googlecode/javaewah/BufferedIterator;

    move-result-object v0

    return-object v0
.end method

.method public discardFirstWords(J)V
    .registers 8

    :cond_0
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-lez v2, :cond_54

    .line 36
    iget-object v2, p0, Lcom/googlecode/javaewah/BufferedIterator;->iteratingBrlw:Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    invoke-virtual {v2}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v2

    cmp-long v2, v2, p1

    if-lez v2, :cond_16

    .line 37
    iget-object v0, p0, Lcom/googlecode/javaewah/BufferedIterator;->iteratingBrlw:Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    invoke-virtual {v0, p1, p2}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->discardFirstWords(J)V

    return-void

    .line 40
    :cond_16
    iget-object v2, p0, Lcom/googlecode/javaewah/BufferedIterator;->iteratingBrlw:Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    invoke-virtual {v2}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->discardFirstWords(J)V

    .line 41
    iget-object v2, p0, Lcom/googlecode/javaewah/BufferedIterator;->iteratingBrlw:Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    invoke-virtual {v2}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v2

    sub-long/2addr p1, v2

    .line 42
    iget-object v2, p0, Lcom/googlecode/javaewah/BufferedIterator;->iteratingBrlw:Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    invoke-virtual {v2}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getNumberOfLiteralWords()I

    move-result v2

    int-to-long v2, v2

    cmp-long v2, p1, v2

    if-lez v2, :cond_39

    .line 43
    iget-object v2, p0, Lcom/googlecode/javaewah/BufferedIterator;->iteratingBrlw:Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    invoke-virtual {v2}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getNumberOfLiteralWords()I

    move-result v2

    int-to-long v2, v2

    goto :goto_3a

    :cond_39
    move-wide v2, p1

    .line 46
    :goto_3a
    iget-object v4, p0, Lcom/googlecode/javaewah/BufferedIterator;->iteratingBrlw:Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    invoke-virtual {v4, v2, v3}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->discardFirstWords(J)V

    sub-long/2addr p1, v2

    cmp-long v2, p1, v0

    if-gtz v2, :cond_4e

    .line 48
    iget-object v2, p0, Lcom/googlecode/javaewah/BufferedIterator;->iteratingBrlw:Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    invoke-virtual {v2}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->size()J

    move-result-wide v2

    cmp-long v0, v2, v0

    if-nez v0, :cond_0

    .line 49
    :cond_4e
    invoke-virtual {p0}, Lcom/googlecode/javaewah/BufferedIterator;->next()Z

    move-result v0

    if-nez v0, :cond_0

    :cond_54
    return-void
.end method

.method public discardLiteralWords(J)V
    .registers 4

    .line 57
    iget-object v0, p0, Lcom/googlecode/javaewah/BufferedIterator;->iteratingBrlw:Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    invoke-virtual {v0, p1, p2}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->discardLiteralWords(J)V

    .line 58
    iget-object p1, p0, Lcom/googlecode/javaewah/BufferedIterator;->iteratingBrlw:Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    invoke-virtual {p1}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getNumberOfLiteralWords()I

    move-result p1

    if-nez p1, :cond_10

    .line 59
    invoke-virtual {p0}, Lcom/googlecode/javaewah/BufferedIterator;->next()Z

    :cond_10
    return-void
.end method

.method public discardRunningWords()V
    .registers 2

    .line 64
    iget-object v0, p0, Lcom/googlecode/javaewah/BufferedIterator;->iteratingBrlw:Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->discardRunningWords()V

    .line 65
    iget-object v0, p0, Lcom/googlecode/javaewah/BufferedIterator;->iteratingBrlw:Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getNumberOfLiteralWords()I

    move-result v0

    if-nez v0, :cond_10

    .line 66
    invoke-virtual {p0}, Lcom/googlecode/javaewah/BufferedIterator;->next()Z

    :cond_10
    return-void
.end method

.method public getLiteralWordAt(I)J
    .registers 4

    .line 94
    iget-object v0, p0, Lcom/googlecode/javaewah/BufferedIterator;->iteratingBrlw:Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    invoke-virtual {v0, p1}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getLiteralWordAt(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public getNumberOfLiteralWords()I
    .registers 2

    .line 104
    iget-object v0, p0, Lcom/googlecode/javaewah/BufferedIterator;->iteratingBrlw:Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getNumberOfLiteralWords()I

    move-result v0

    return v0
.end method

.method public getRunningBit()Z
    .registers 2

    .line 114
    iget-object v0, p0, Lcom/googlecode/javaewah/BufferedIterator;->iteratingBrlw:Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningBit()Z

    move-result v0

    return v0
.end method

.method public getRunningLength()J
    .registers 3

    .line 124
    iget-object v0, p0, Lcom/googlecode/javaewah/BufferedIterator;->iteratingBrlw:Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v0

    return-wide v0
.end method

.method public next()Z
    .registers 3

    .line 76
    iget-object v0, p0, Lcom/googlecode/javaewah/BufferedIterator;->iteratingBrlw:Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->next()Z

    move-result v0

    if-nez v0, :cond_21

    .line 77
    iget-object v0, p0, Lcom/googlecode/javaewah/BufferedIterator;->masterIterator:Lcom/googlecode/javaewah/CloneableIterator;

    invoke-interface {v0}, Lcom/googlecode/javaewah/CloneableIterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_12

    const/4 v0, 0x0

    return v0

    .line 80
    :cond_12
    new-instance v0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    iget-object v1, p0, Lcom/googlecode/javaewah/BufferedIterator;->masterIterator:Lcom/googlecode/javaewah/CloneableIterator;

    invoke-interface {v1}, Lcom/googlecode/javaewah/CloneableIterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/googlecode/javaewah/EWAHIterator;

    invoke-direct {v0, v1}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;-><init>(Lcom/googlecode/javaewah/EWAHIterator;)V

    iput-object v0, p0, Lcom/googlecode/javaewah/BufferedIterator;->iteratingBrlw:Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    :cond_21
    const/4 v0, 0x1

    return v0
.end method

.method public size()J
    .registers 3

    .line 134
    iget-object v0, p0, Lcom/googlecode/javaewah/BufferedIterator;->iteratingBrlw:Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->size()J

    move-result-wide v0

    return-wide v0
.end method
