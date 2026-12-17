###### Class com.googlecode.javaewah32.IteratingBufferedRunningLengthWord32 (com.googlecode.javaewah32.IteratingBufferedRunningLengthWord32)
.class public final Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;
.super Ljava/lang/Object;
.source "IteratingBufferedRunningLengthWord32.java"

# interfaces
.implements Lcom/googlecode/javaewah32/IteratingRLW32;
.implements Ljava/lang/Cloneable;


# instance fields
.field private brlw:Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;

.field private final buffer:Lcom/googlecode/javaewah32/Buffer32;

.field private iterator:Lcom/googlecode/javaewah32/EWAHIterator32;

.field private literalWordStartPosition:I


# direct methods
.method public constructor <init>(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)V
    .registers 2

    .line 40
    invoke-static {p1}, Lcom/googlecode/javaewah32/EWAHIterator32;->getEWAHIterator(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)Lcom/googlecode/javaewah32/EWAHIterator32;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;-><init>(Lcom/googlecode/javaewah32/EWAHIterator32;)V

    return-void
.end method

.method public constructor <init>(Lcom/googlecode/javaewah32/EWAHIterator32;)V
    .registers 3

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->iterator:Lcom/googlecode/javaewah32/EWAHIterator32;

    .line 26
    new-instance p1, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;

    iget-object v0, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->iterator:Lcom/googlecode/javaewah32/EWAHIterator32;

    .line 27
    invoke-virtual {v0}, Lcom/googlecode/javaewah32/EWAHIterator32;->next()Lcom/googlecode/javaewah32/RunningLengthWord32;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;-><init>(Lcom/googlecode/javaewah32/RunningLengthWord32;)V

    iput-object p1, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->brlw:Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;

    .line 28
    iget-object p1, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->iterator:Lcom/googlecode/javaewah32/EWAHIterator32;

    invoke-virtual {p1}, Lcom/googlecode/javaewah32/EWAHIterator32;->literalWords()I

    move-result p1

    iget-object v0, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->brlw:Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;

    iget v0, v0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->literalWordOffset:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->literalWordStartPosition:I

    .line 30
    iget-object p1, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->iterator:Lcom/googlecode/javaewah32/EWAHIterator32;

    invoke-virtual {p1}, Lcom/googlecode/javaewah32/EWAHIterator32;->buffer()Lcom/googlecode/javaewah32/Buffer32;

    move-result-object p1

    iput-object p1, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    return-void
.end method

.method protected static discharge(Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;Lcom/googlecode/javaewah32/EWAHIterator32;Lcom/googlecode/javaewah32/BitmapStorage32;)V
    .registers 6

    .line 290
    :goto_0
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->getRunningLength()I

    move-result v0

    .line 292
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->getRunningBit()Z

    move-result v1

    .line 291
    invoke-interface {p2, v1, v0}, Lcom/googlecode/javaewah32/BitmapStorage32;->addStreamOfEmptyWords(ZI)V

    .line 294
    invoke-virtual {p1}, Lcom/googlecode/javaewah32/EWAHIterator32;->buffer()Lcom/googlecode/javaewah32/Buffer32;

    move-result-object v0

    .line 295
    invoke-virtual {p1}, Lcom/googlecode/javaewah32/EWAHIterator32;->literalWords()I

    move-result v1

    iget v2, p0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->literalWordOffset:I

    add-int/2addr v1, v2

    .line 297
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->getNumberOfLiteralWords()I

    move-result p0

    .line 294
    invoke-interface {p2, v0, v1, p0}, Lcom/googlecode/javaewah32/BitmapStorage32;->addStreamOfLiteralWords(Lcom/googlecode/javaewah32/Buffer32;II)V

    .line 299
    invoke-virtual {p1}, Lcom/googlecode/javaewah32/EWAHIterator32;->hasNext()Z

    move-result p0

    if-nez p0, :cond_24

    return-void

    .line 301
    :cond_24
    new-instance p0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;

    .line 302
    invoke-virtual {p1}, Lcom/googlecode/javaewah32/EWAHIterator32;->next()Lcom/googlecode/javaewah32/RunningLengthWord32;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;-><init>(Lcom/googlecode/javaewah32/RunningLengthWord32;)V

    goto :goto_0
.end method


# virtual methods
.method public clone()Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 310
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    .line 311
    iget-object v1, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->brlw:Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;

    invoke-virtual {v1}, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->clone()Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;

    move-result-object v1

    iput-object v1, v0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->brlw:Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;

    .line 312
    iget-object v1, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->iterator:Lcom/googlecode/javaewah32/EWAHIterator32;

    invoke-virtual {v1}, Lcom/googlecode/javaewah32/EWAHIterator32;->clone()Lcom/googlecode/javaewah32/EWAHIterator32;

    move-result-object v1

    iput-object v1, v0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->iterator:Lcom/googlecode/javaewah32/EWAHIterator32;

    return-object v0
.end method

.method public bridge synthetic clone()Lcom/googlecode/javaewah32/IteratingRLW32;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 16
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->clone()Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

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

    .line 16
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->clone()Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    move-result-object v0

    return-object v0
.end method

.method public discardFirstWords(I)V
    .registers 5

    :cond_0
    :goto_0
    if-lez p1, :cond_5a

    .line 51
    iget-object v0, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->brlw:Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;

    iget v0, v0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->RunningLength:I

    if-le v0, p1, :cond_10

    .line 52
    iget-object v0, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->brlw:Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;

    iget v1, v0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->RunningLength:I

    sub-int/2addr v1, p1

    iput v1, v0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->RunningLength:I

    return-void

    .line 55
    :cond_10
    iget-object v0, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->brlw:Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;

    iget v0, v0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->RunningLength:I

    sub-int/2addr p1, v0

    .line 56
    iget-object v0, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->brlw:Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;

    const/4 v1, 0x0

    iput v1, v0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->RunningLength:I

    .line 57
    iget-object v0, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->brlw:Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;

    iget v0, v0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->NumberOfLiteralWords:I

    if-le p1, v0, :cond_25

    iget-object v0, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->brlw:Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;

    iget v0, v0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->NumberOfLiteralWords:I

    goto :goto_26

    :cond_25
    move v0, p1

    .line 60
    :goto_26
    iget v1, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->literalWordStartPosition:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->literalWordStartPosition:I

    .line 61
    iget-object v1, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->brlw:Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;

    iget v2, v1, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->NumberOfLiteralWords:I

    sub-int/2addr v2, v0

    iput v2, v1, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->NumberOfLiteralWords:I

    sub-int/2addr p1, v0

    if-gtz p1, :cond_3d

    .line 63
    iget-object v0, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->brlw:Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 64
    :cond_3d
    iget-object v0, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->iterator:Lcom/googlecode/javaewah32/EWAHIterator32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/EWAHIterator32;->hasNext()Z

    move-result v0

    if-nez v0, :cond_46

    goto :goto_5a

    .line 67
    :cond_46
    iget-object v0, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->brlw:Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;

    iget-object v1, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->iterator:Lcom/googlecode/javaewah32/EWAHIterator32;

    invoke-virtual {v1}, Lcom/googlecode/javaewah32/EWAHIterator32;->next()Lcom/googlecode/javaewah32/RunningLengthWord32;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->reset(Lcom/googlecode/javaewah32/RunningLengthWord32;)V

    .line 68
    iget-object v0, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->iterator:Lcom/googlecode/javaewah32/EWAHIterator32;

    .line 69
    invoke-virtual {v0}, Lcom/googlecode/javaewah32/EWAHIterator32;->literalWords()I

    move-result v0

    iput v0, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->literalWordStartPosition:I

    goto :goto_0

    :cond_5a
    :goto_5a
    return-void
.end method

.method public discardLiteralWords(I)V
    .registers 4

    .line 76
    iget v0, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->literalWordStartPosition:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->literalWordStartPosition:I

    .line 77
    iget-object v0, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->brlw:Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;

    iget v1, v0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->NumberOfLiteralWords:I

    sub-int/2addr v1, p1

    iput v1, v0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->NumberOfLiteralWords:I

    .line 78
    iget-object p1, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->brlw:Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;

    iget p1, p1, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->NumberOfLiteralWords:I

    if-nez p1, :cond_2e

    .line 79
    iget-object p1, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->iterator:Lcom/googlecode/javaewah32/EWAHIterator32;

    invoke-virtual {p1}, Lcom/googlecode/javaewah32/EWAHIterator32;->hasNext()Z

    move-result p1

    if-nez p1, :cond_1b

    return-void

    .line 82
    :cond_1b
    iget-object p1, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->brlw:Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;

    iget-object v0, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->iterator:Lcom/googlecode/javaewah32/EWAHIterator32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/EWAHIterator32;->next()Lcom/googlecode/javaewah32/RunningLengthWord32;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->reset(Lcom/googlecode/javaewah32/RunningLengthWord32;)V

    .line 83
    iget-object p1, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->iterator:Lcom/googlecode/javaewah32/EWAHIterator32;

    invoke-virtual {p1}, Lcom/googlecode/javaewah32/EWAHIterator32;->literalWords()I

    move-result p1

    iput p1, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->literalWordStartPosition:I

    :cond_2e
    return-void
.end method

.method public discardRunningWords()V
    .registers 3

    .line 90
    iget-object v0, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->brlw:Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;

    const/4 v1, 0x0

    iput v1, v0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->RunningLength:I

    .line 91
    iget-object v0, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->brlw:Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v0

    if-nez v0, :cond_10

    .line 92
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->next()Z

    :cond_10
    return-void
.end method

.method public discharge(Lcom/googlecode/javaewah32/BitmapStorage32;I)I
    .registers 7

    const/4 v0, 0x0

    move v1, v0

    .line 105
    :cond_2
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result v2

    add-int/2addr v2, v1

    if-le v2, p2, :cond_1a

    sub-int v0, p2, v1

    .line 107
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningBit()Z

    move-result v1

    invoke-interface {p1, v1, v0}, Lcom/googlecode/javaewah32/BitmapStorage32;->addStreamOfEmptyWords(ZI)V

    .line 108
    iget-object p1, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->brlw:Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;

    iget v1, p1, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->RunningLength:I

    sub-int/2addr v1, v0

    iput v1, p1, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->RunningLength:I

    return p2

    .line 111
    :cond_1a
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningBit()Z

    move-result v2

    invoke-virtual {p0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result v3

    invoke-interface {p1, v2, v3}, Lcom/googlecode/javaewah32/BitmapStorage32;->addStreamOfEmptyWords(ZI)V

    .line 112
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result v2

    add-int/2addr v1, v2

    .line 113
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v2

    add-int/2addr v2, v1

    if-le v2, p2, :cond_47

    sub-int v1, p2, v1

    .line 115
    invoke-virtual {p0, v1, p1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->writeLiteralWords(ILcom/googlecode/javaewah32/BitmapStorage32;)V

    .line 116
    iget-object p1, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->brlw:Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;

    iput v0, p1, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->RunningLength:I

    .line 117
    iget-object p1, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->brlw:Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;

    iget v0, p1, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->NumberOfLiteralWords:I

    sub-int/2addr v0, v1

    iput v0, p1, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->NumberOfLiteralWords:I

    .line 118
    iget p1, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->literalWordStartPosition:I

    add-int/2addr p1, v1

    iput p1, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->literalWordStartPosition:I

    return p2

    .line 121
    :cond_47
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v2

    invoke-virtual {p0, v2, p1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->writeLiteralWords(ILcom/googlecode/javaewah32/BitmapStorage32;)V

    .line 122
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v2

    add-int/2addr v1, v2

    .line 123
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->next()Z

    move-result v2

    if-nez v2, :cond_2

    return v1
.end method

.method public discharge(Lcom/googlecode/javaewah32/BitmapStorage32;)V
    .registers 5

    .line 195
    iget-object v0, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->brlw:Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;

    iget v1, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->literalWordStartPosition:I

    iget-object v2, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->iterator:Lcom/googlecode/javaewah32/EWAHIterator32;

    .line 196
    invoke-virtual {v2}, Lcom/googlecode/javaewah32/EWAHIterator32;->literalWords()I

    move-result v2

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->literalWordOffset:I

    .line 197
    iget-object v0, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->brlw:Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;

    iget-object v1, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->iterator:Lcom/googlecode/javaewah32/EWAHIterator32;

    invoke-static {v0, v1, p1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->discharge(Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;Lcom/googlecode/javaewah32/EWAHIterator32;Lcom/googlecode/javaewah32/BitmapStorage32;)V

    return-void
.end method

.method public dischargeAsEmpty(Lcom/googlecode/javaewah32/BitmapStorage32;)V
    .registers 4

    .line 182
    :goto_0
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->size()I

    move-result v0

    if-lez v0, :cond_16

    const/4 v0, 0x0

    .line 183
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->size()I

    move-result v1

    invoke-interface {p1, v0, v1}, Lcom/googlecode/javaewah32/BitmapStorage32;->addStreamOfEmptyWords(ZI)V

    .line 184
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->size()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->discardFirstWords(I)V

    goto :goto_0

    :cond_16
    return-void
.end method

.method public dischargeNegated(Lcom/googlecode/javaewah32/BitmapStorage32;I)I
    .registers 7

    const/4 v0, 0x0

    :goto_1
    if-ge v0, p2, :cond_30

    .line 138
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->size()I

    move-result v1

    if-lez v1, :cond_30

    .line 140
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result v1

    add-int v2, v0, v1

    if-le v2, p2, :cond_13

    sub-int v1, p2, v0

    .line 144
    :cond_13
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningBit()Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    invoke-interface {p1, v2, v1}, Lcom/googlecode/javaewah32/BitmapStorage32;->addStreamOfEmptyWords(ZI)V

    add-int/2addr v0, v1

    .line 146
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v2

    add-int v3, v2, v0

    if-le v3, p2, :cond_27

    sub-int v2, p2, v0

    .line 150
    :cond_27
    invoke-virtual {p0, v2, p1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->writeNegatedLiteralWords(ILcom/googlecode/javaewah32/BitmapStorage32;)V

    add-int/2addr v1, v2

    .line 151
    invoke-virtual {p0, v1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->discardFirstWords(I)V

    add-int/2addr v0, v2

    goto :goto_1

    :cond_30
    return v0
.end method

.method public getLiteralWordAt(I)I
    .registers 4

    .line 208
    iget-object v0, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    iget v1, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->literalWordStartPosition:I

    add-int/2addr v1, p1

    invoke-interface {v0, v1}, Lcom/googlecode/javaewah32/Buffer32;->getWord(I)I

    move-result p1

    return p1
.end method

.method public getNumberOfLiteralWords()I
    .registers 2

    .line 218
    iget-object v0, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->brlw:Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;

    iget v0, v0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->NumberOfLiteralWords:I

    return v0
.end method

.method public getRunningBit()Z
    .registers 2

    .line 228
    iget-object v0, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->brlw:Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;

    iget-boolean v0, v0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->RunningBit:Z

    return v0
.end method

.method public getRunningLength()I
    .registers 2

    .line 238
    iget-object v0, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->brlw:Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;

    iget v0, v0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->RunningLength:I

    return v0
.end method

.method public next()Z
    .registers 3

    .line 164
    iget-object v0, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->iterator:Lcom/googlecode/javaewah32/EWAHIterator32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/EWAHIterator32;->hasNext()Z

    move-result v0

    if-nez v0, :cond_12

    .line 165
    iget-object v0, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->brlw:Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;

    const/4 v1, 0x0

    iput v1, v0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->NumberOfLiteralWords:I

    .line 166
    iget-object v0, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->brlw:Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;

    iput v1, v0, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->RunningLength:I

    return v1

    .line 169
    :cond_12
    iget-object v0, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->brlw:Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;

    iget-object v1, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->iterator:Lcom/googlecode/javaewah32/EWAHIterator32;

    invoke-virtual {v1}, Lcom/googlecode/javaewah32/EWAHIterator32;->next()Lcom/googlecode/javaewah32/RunningLengthWord32;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->reset(Lcom/googlecode/javaewah32/RunningLengthWord32;)V

    .line 170
    iget-object v0, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->iterator:Lcom/googlecode/javaewah32/EWAHIterator32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/EWAHIterator32;->literalWords()I

    move-result v0

    iput v0, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->literalWordStartPosition:I

    const/4 v0, 0x1

    return v0
.end method

.method public size()I
    .registers 2

    .line 248
    iget-object v0, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->brlw:Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/BufferedRunningLengthWord32;->size()I

    move-result v0

    return v0
.end method

.method public writeLiteralWords(ILcom/googlecode/javaewah32/BitmapStorage32;)V
    .registers 5

    .line 259
    iget-object v0, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    iget v1, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->literalWordStartPosition:I

    invoke-interface {p2, v0, v1, p1}, Lcom/googlecode/javaewah32/BitmapStorage32;->addStreamOfLiteralWords(Lcom/googlecode/javaewah32/Buffer32;II)V

    return-void
.end method

.method public writeNegatedLiteralWords(ILcom/googlecode/javaewah32/BitmapStorage32;)V
    .registers 5

    .line 272
    iget-object v0, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    iget v1, p0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->literalWordStartPosition:I

    invoke-interface {p2, v0, v1, p1}, Lcom/googlecode/javaewah32/BitmapStorage32;->addStreamOfNegatedLiteralWords(Lcom/googlecode/javaewah32/Buffer32;II)V

    return-void
.end method
