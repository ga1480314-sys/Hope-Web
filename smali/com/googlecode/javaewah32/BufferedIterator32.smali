###### Class com.googlecode.javaewah32.BufferedIterator32 (com.googlecode.javaewah32.BufferedIterator32)
.class public Lcom/googlecode/javaewah32/BufferedIterator32;
.super Ljava/lang/Object;
.source "BufferedIterator32.java"

# interfaces
.implements Lcom/googlecode/javaewah32/IteratingRLW32;
.implements Ljava/lang/Cloneable;


# instance fields
.field private iteratingBrlw:Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

.field private masterIterator:Lcom/googlecode/javaewah/CloneableIterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/googlecode/javaewah/CloneableIterator<",
            "Lcom/googlecode/javaewah32/EWAHIterator32;",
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
            "Lcom/googlecode/javaewah32/EWAHIterator32;",
            ">;)V"
        }
    .end annotation

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-object p1, p0, Lcom/googlecode/javaewah32/BufferedIterator32;->masterIterator:Lcom/googlecode/javaewah/CloneableIterator;

    .line 24
    invoke-interface {p1}, Lcom/googlecode/javaewah/CloneableIterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_1a

    .line 25
    new-instance p1, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    iget-object v0, p0, Lcom/googlecode/javaewah32/BufferedIterator32;->masterIterator:Lcom/googlecode/javaewah/CloneableIterator;

    invoke-interface {v0}, Lcom/googlecode/javaewah/CloneableIterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/googlecode/javaewah32/EWAHIterator32;

    invoke-direct {p1, v0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;-><init>(Lcom/googlecode/javaewah32/EWAHIterator32;)V

    iput-object p1, p0, Lcom/googlecode/javaewah32/BufferedIterator32;->iteratingBrlw:Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    :cond_1a
    return-void
.end method


# virtual methods
.method public clone()Lcom/googlecode/javaewah32/BufferedIterator32;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 143
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/googlecode/javaewah32/BufferedIterator32;

    .line 144
    iget-object v1, p0, Lcom/googlecode/javaewah32/BufferedIterator32;->iteratingBrlw:Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    invoke-virtual {v1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->clone()Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    move-result-object v1

    iput-object v1, v0, Lcom/googlecode/javaewah32/BufferedIterator32;->iteratingBrlw:Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    .line 145
    iget-object v1, p0, Lcom/googlecode/javaewah32/BufferedIterator32;->masterIterator:Lcom/googlecode/javaewah/CloneableIterator;

    invoke-interface {v1}, Lcom/googlecode/javaewah/CloneableIterator;->clone()Lcom/googlecode/javaewah/CloneableIterator;

    move-result-object v1

    iput-object v1, v0, Lcom/googlecode/javaewah32/BufferedIterator32;->masterIterator:Lcom/googlecode/javaewah/CloneableIterator;

    return-object v0
.end method

.method public bridge synthetic clone()Lcom/googlecode/javaewah32/IteratingRLW32;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 15
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/BufferedIterator32;->clone()Lcom/googlecode/javaewah32/BufferedIterator32;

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

    .line 15
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/BufferedIterator32;->clone()Lcom/googlecode/javaewah32/BufferedIterator32;

    move-result-object v0

    return-object v0
.end method

.method public discardFirstWords(I)V
    .registers 4

    :cond_0
    if-lez p1, :cond_46

    .line 38
    iget-object v0, p0, Lcom/googlecode/javaewah32/BufferedIterator32;->iteratingBrlw:Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result v0

    if-le v0, p1, :cond_10

    .line 39
    iget-object v0, p0, Lcom/googlecode/javaewah32/BufferedIterator32;->iteratingBrlw:Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    invoke-virtual {v0, p1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->discardFirstWords(I)V

    return-void

    .line 42
    :cond_10
    iget-object v0, p0, Lcom/googlecode/javaewah32/BufferedIterator32;->iteratingBrlw:Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->discardFirstWords(I)V

    .line 43
    iget-object v0, p0, Lcom/googlecode/javaewah32/BufferedIterator32;->iteratingBrlw:Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result v0

    sub-int/2addr p1, v0

    .line 44
    iget-object v0, p0, Lcom/googlecode/javaewah32/BufferedIterator32;->iteratingBrlw:Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v0

    if-le p1, v0, :cond_2f

    .line 45
    iget-object v0, p0, Lcom/googlecode/javaewah32/BufferedIterator32;->iteratingBrlw:Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v0

    goto :goto_30

    :cond_2f
    move v0, p1

    .line 48
    :goto_30
    iget-object v1, p0, Lcom/googlecode/javaewah32/BufferedIterator32;->iteratingBrlw:Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    invoke-virtual {v1, v0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->discardFirstWords(I)V

    sub-int/2addr p1, v0

    if-gtz p1, :cond_40

    .line 50
    iget-object v0, p0, Lcom/googlecode/javaewah32/BufferedIterator32;->iteratingBrlw:Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 51
    :cond_40
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/BufferedIterator32;->next()Z

    move-result v0

    if-nez v0, :cond_0

    :cond_46
    return-void
.end method

.method public discardLiteralWords(I)V
    .registers 3

    .line 60
    iget-object v0, p0, Lcom/googlecode/javaewah32/BufferedIterator32;->iteratingBrlw:Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    invoke-virtual {v0, p1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->discardLiteralWords(I)V

    .line 61
    iget-object p1, p0, Lcom/googlecode/javaewah32/BufferedIterator32;->iteratingBrlw:Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    invoke-virtual {p1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getNumberOfLiteralWords()I

    move-result p1

    if-nez p1, :cond_10

    .line 62
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/BufferedIterator32;->next()Z

    :cond_10
    return-void
.end method

.method public discardRunningWords()V
    .registers 2

    .line 68
    iget-object v0, p0, Lcom/googlecode/javaewah32/BufferedIterator32;->iteratingBrlw:Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->discardRunningWords()V

    .line 69
    iget-object v0, p0, Lcom/googlecode/javaewah32/BufferedIterator32;->iteratingBrlw:Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v0

    if-nez v0, :cond_10

    .line 70
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/BufferedIterator32;->next()Z

    :cond_10
    return-void
.end method

.method public getLiteralWordAt(I)I
    .registers 3

    .line 98
    iget-object v0, p0, Lcom/googlecode/javaewah32/BufferedIterator32;->iteratingBrlw:Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    invoke-virtual {v0, p1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getLiteralWordAt(I)I

    move-result p1

    return p1
.end method

.method public getNumberOfLiteralWords()I
    .registers 2

    .line 108
    iget-object v0, p0, Lcom/googlecode/javaewah32/BufferedIterator32;->iteratingBrlw:Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v0

    return v0
.end method

.method public getRunningBit()Z
    .registers 2

    .line 118
    iget-object v0, p0, Lcom/googlecode/javaewah32/BufferedIterator32;->iteratingBrlw:Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningBit()Z

    move-result v0

    return v0
.end method

.method public getRunningLength()I
    .registers 2

    .line 128
    iget-object v0, p0, Lcom/googlecode/javaewah32/BufferedIterator32;->iteratingBrlw:Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result v0

    return v0
.end method

.method public next()Z
    .registers 3

    .line 80
    iget-object v0, p0, Lcom/googlecode/javaewah32/BufferedIterator32;->iteratingBrlw:Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->next()Z

    move-result v0

    if-nez v0, :cond_21

    .line 81
    iget-object v0, p0, Lcom/googlecode/javaewah32/BufferedIterator32;->masterIterator:Lcom/googlecode/javaewah/CloneableIterator;

    invoke-interface {v0}, Lcom/googlecode/javaewah/CloneableIterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_12

    const/4 v0, 0x0

    return v0

    .line 84
    :cond_12
    new-instance v0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    iget-object v1, p0, Lcom/googlecode/javaewah32/BufferedIterator32;->masterIterator:Lcom/googlecode/javaewah/CloneableIterator;

    invoke-interface {v1}, Lcom/googlecode/javaewah/CloneableIterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/googlecode/javaewah32/EWAHIterator32;

    invoke-direct {v0, v1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;-><init>(Lcom/googlecode/javaewah32/EWAHIterator32;)V

    iput-object v0, p0, Lcom/googlecode/javaewah32/BufferedIterator32;->iteratingBrlw:Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    :cond_21
    const/4 v0, 0x1

    return v0
.end method

.method public size()I
    .registers 2

    .line 138
    iget-object v0, p0, Lcom/googlecode/javaewah32/BufferedIterator32;->iteratingBrlw:Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->size()I

    move-result v0

    return v0
.end method
