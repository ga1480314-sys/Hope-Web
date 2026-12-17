###### Class com.googlecode.javaewah.IteratingBufferedRunningLengthWord (com.googlecode.javaewah.IteratingBufferedRunningLengthWord)
.class public final Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;
.super Ljava/lang/Object;
.source "IteratingBufferedRunningLengthWord.java"

# interfaces
.implements Lcom/googlecode/javaewah/IteratingRLW;
.implements Ljava/lang/Cloneable;


# instance fields
.field private brlw:Lcom/googlecode/javaewah/BufferedRunningLengthWord;

.field private final buffer:Lcom/googlecode/javaewah/Buffer;

.field private iterator:Lcom/googlecode/javaewah/EWAHIterator;

.field private literalWordStartPosition:I


# direct methods
.method public constructor <init>(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V
    .registers 2

    .line 38
    invoke-static {p1}, Lcom/googlecode/javaewah/EWAHIterator;->getEWAHIterator(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHIterator;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;-><init>(Lcom/googlecode/javaewah/EWAHIterator;)V

    return-void
.end method

.method public constructor <init>(Lcom/googlecode/javaewah/EWAHIterator;)V
    .registers 3

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->iterator:Lcom/googlecode/javaewah/EWAHIterator;

    .line 25
    new-instance p1, Lcom/googlecode/javaewah/BufferedRunningLengthWord;

    iget-object v0, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->iterator:Lcom/googlecode/javaewah/EWAHIterator;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/EWAHIterator;->next()Lcom/googlecode/javaewah/RunningLengthWord;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/googlecode/javaewah/BufferedRunningLengthWord;-><init>(Lcom/googlecode/javaewah/RunningLengthWord;)V

    iput-object p1, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->brlw:Lcom/googlecode/javaewah/BufferedRunningLengthWord;

    .line 26
    iget-object p1, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->iterator:Lcom/googlecode/javaewah/EWAHIterator;

    invoke-virtual {p1}, Lcom/googlecode/javaewah/EWAHIterator;->literalWords()I

    move-result p1

    iget-object v0, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->brlw:Lcom/googlecode/javaewah/BufferedRunningLengthWord;

    iget v0, v0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->literalWordOffset:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->literalWordStartPosition:I

    .line 28
    iget-object p1, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->iterator:Lcom/googlecode/javaewah/EWAHIterator;

    invoke-virtual {p1}, Lcom/googlecode/javaewah/EWAHIterator;->buffer()Lcom/googlecode/javaewah/Buffer;

    move-result-object p1

    iput-object p1, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->buffer:Lcom/googlecode/javaewah/Buffer;

    return-void
.end method

.method private static discharge(Lcom/googlecode/javaewah/BufferedRunningLengthWord;Lcom/googlecode/javaewah/EWAHIterator;Lcom/googlecode/javaewah/BitmapStorage;)V
    .registers 6

    .line 278
    :goto_0
    invoke-virtual {p0}, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v0

    .line 279
    invoke-virtual {p0}, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->getRunningBit()Z

    move-result v2

    invoke-interface {p2, v2, v0, v1}, Lcom/googlecode/javaewah/BitmapStorage;->addStreamOfEmptyWords(ZJ)V

    .line 280
    invoke-virtual {p1}, Lcom/googlecode/javaewah/EWAHIterator;->buffer()Lcom/googlecode/javaewah/Buffer;

    move-result-object v0

    .line 281
    invoke-virtual {p1}, Lcom/googlecode/javaewah/EWAHIterator;->literalWords()I

    move-result v1

    iget v2, p0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->literalWordOffset:I

    add-int/2addr v1, v2

    .line 282
    invoke-virtual {p0}, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->getNumberOfLiteralWords()I

    move-result p0

    .line 280
    invoke-interface {p2, v0, v1, p0}, Lcom/googlecode/javaewah/BitmapStorage;->addStreamOfLiteralWords(Lcom/googlecode/javaewah/Buffer;II)V

    .line 284
    invoke-virtual {p1}, Lcom/googlecode/javaewah/EWAHIterator;->hasNext()Z

    move-result p0

    if-nez p0, :cond_24

    return-void

    .line 286
    :cond_24
    new-instance p0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;

    invoke-virtual {p1}, Lcom/googlecode/javaewah/EWAHIterator;->next()Lcom/googlecode/javaewah/RunningLengthWord;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/googlecode/javaewah/BufferedRunningLengthWord;-><init>(Lcom/googlecode/javaewah/RunningLengthWord;)V

    goto :goto_0
.end method


# virtual methods
.method public clone()Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 292
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    .line 293
    iget-object v1, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->brlw:Lcom/googlecode/javaewah/BufferedRunningLengthWord;

    invoke-virtual {v1}, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->clone()Lcom/googlecode/javaewah/BufferedRunningLengthWord;

    move-result-object v1

    iput-object v1, v0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->brlw:Lcom/googlecode/javaewah/BufferedRunningLengthWord;

    .line 294
    iget-object v1, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->iterator:Lcom/googlecode/javaewah/EWAHIterator;

    invoke-virtual {v1}, Lcom/googlecode/javaewah/EWAHIterator;->clone()Lcom/googlecode/javaewah/EWAHIterator;

    move-result-object v1

    iput-object v1, v0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->iterator:Lcom/googlecode/javaewah/EWAHIterator;

    return-object v0
.end method

.method public bridge synthetic clone()Lcom/googlecode/javaewah/IteratingRLW;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 16
    invoke-virtual {p0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->clone()Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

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
    invoke-virtual {p0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->clone()Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    move-result-object v0

    return-object v0
.end method

.method public discardFirstWords(J)V
    .registers 10

    :cond_0
    :goto_0
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-lez v2, :cond_6a

    .line 50
    iget-object v2, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->brlw:Lcom/googlecode/javaewah/BufferedRunningLengthWord;

    iget-wide v2, v2, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->runningLength:J

    cmp-long v2, v2, p1

    if-lez v2, :cond_16

    .line 51
    iget-object v0, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->brlw:Lcom/googlecode/javaewah/BufferedRunningLengthWord;

    iget-wide v1, v0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->runningLength:J

    sub-long/2addr v1, p1

    iput-wide v1, v0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->runningLength:J

    return-void

    .line 54
    :cond_16
    iget-object v2, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->brlw:Lcom/googlecode/javaewah/BufferedRunningLengthWord;

    iget-wide v2, v2, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->runningLength:J

    sub-long/2addr p1, v2

    .line 55
    iget-object v2, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->brlw:Lcom/googlecode/javaewah/BufferedRunningLengthWord;

    iput-wide v0, v2, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->runningLength:J

    .line 56
    iget-object v2, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->brlw:Lcom/googlecode/javaewah/BufferedRunningLengthWord;

    iget v2, v2, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->numberOfLiteralWords:I

    int-to-long v2, v2

    cmp-long v2, p1, v2

    if-lez v2, :cond_2e

    iget-object v2, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->brlw:Lcom/googlecode/javaewah/BufferedRunningLengthWord;

    iget v2, v2, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->numberOfLiteralWords:I

    int-to-long v2, v2

    goto :goto_2f

    :cond_2e
    move-wide v2, p1

    .line 59
    :goto_2f
    iget v4, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->literalWordStartPosition:I

    long-to-int v5, v2

    add-int/2addr v4, v5

    iput v4, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->literalWordStartPosition:I

    .line 60
    iget-object v4, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->brlw:Lcom/googlecode/javaewah/BufferedRunningLengthWord;

    iget v5, v4, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->numberOfLiteralWords:I

    int-to-long v5, v5

    sub-long/2addr v5, v2

    long-to-int v5, v5

    iput v5, v4, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->numberOfLiteralWords:I

    sub-long/2addr p1, v2

    cmp-long v2, p1, v0

    if-gtz v2, :cond_4d

    .line 62
    iget-object v2, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->brlw:Lcom/googlecode/javaewah/BufferedRunningLengthWord;

    invoke-virtual {v2}, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->size()J

    move-result-wide v2

    cmp-long v0, v2, v0

    if-nez v0, :cond_0

    .line 63
    :cond_4d
    iget-object v0, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->iterator:Lcom/googlecode/javaewah/EWAHIterator;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/EWAHIterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_56

    goto :goto_6a

    .line 66
    :cond_56
    iget-object v0, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->brlw:Lcom/googlecode/javaewah/BufferedRunningLengthWord;

    iget-object v1, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->iterator:Lcom/googlecode/javaewah/EWAHIterator;

    invoke-virtual {v1}, Lcom/googlecode/javaewah/EWAHIterator;->next()Lcom/googlecode/javaewah/RunningLengthWord;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->reset(Lcom/googlecode/javaewah/RunningLengthWord;)V

    .line 67
    iget-object v0, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->iterator:Lcom/googlecode/javaewah/EWAHIterator;

    .line 68
    invoke-virtual {v0}, Lcom/googlecode/javaewah/EWAHIterator;->literalWords()I

    move-result v0

    iput v0, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->literalWordStartPosition:I

    goto :goto_0

    :cond_6a
    :goto_6a
    return-void
.end method

.method public discardLiteralWords(J)V
    .registers 6

    .line 74
    iget v0, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->literalWordStartPosition:I

    int-to-long v0, v0

    add-long/2addr v0, p1

    long-to-int v0, v0

    iput v0, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->literalWordStartPosition:I

    .line 75
    iget-object v0, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->brlw:Lcom/googlecode/javaewah/BufferedRunningLengthWord;

    iget v1, v0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->numberOfLiteralWords:I

    int-to-long v1, v1

    sub-long/2addr v1, p1

    long-to-int p1, v1

    iput p1, v0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->numberOfLiteralWords:I

    .line 76
    iget-object p1, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->brlw:Lcom/googlecode/javaewah/BufferedRunningLengthWord;

    iget p1, p1, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->numberOfLiteralWords:I

    if-nez p1, :cond_32

    .line 77
    iget-object p1, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->iterator:Lcom/googlecode/javaewah/EWAHIterator;

    invoke-virtual {p1}, Lcom/googlecode/javaewah/EWAHIterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_1f

    return-void

    .line 80
    :cond_1f
    iget-object p1, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->brlw:Lcom/googlecode/javaewah/BufferedRunningLengthWord;

    iget-object p2, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->iterator:Lcom/googlecode/javaewah/EWAHIterator;

    invoke-virtual {p2}, Lcom/googlecode/javaewah/EWAHIterator;->next()Lcom/googlecode/javaewah/RunningLengthWord;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->reset(Lcom/googlecode/javaewah/RunningLengthWord;)V

    .line 81
    iget-object p1, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->iterator:Lcom/googlecode/javaewah/EWAHIterator;

    invoke-virtual {p1}, Lcom/googlecode/javaewah/EWAHIterator;->literalWords()I

    move-result p1

    iput p1, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->literalWordStartPosition:I

    :cond_32
    return-void
.end method

.method public discardRunningWords()V
    .registers 4

    .line 86
    iget-object v0, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->brlw:Lcom/googlecode/javaewah/BufferedRunningLengthWord;

    const-wide/16 v1, 0x0

    iput-wide v1, v0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->runningLength:J

    .line 87
    iget-object v0, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->brlw:Lcom/googlecode/javaewah/BufferedRunningLengthWord;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->getNumberOfLiteralWords()I

    move-result v0

    if-nez v0, :cond_11

    .line 88
    invoke-virtual {p0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->next()Z

    :cond_11
    return-void
.end method

.method public discharge(Lcom/googlecode/javaewah/BitmapStorage;J)J
    .registers 11

    const-wide/16 v0, 0x0

    move-wide v2, v0

    .line 120
    :cond_3
    invoke-virtual {p0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v4

    add-long/2addr v4, v2

    cmp-long v4, v4, p2

    if-lez v4, :cond_1f

    sub-long v0, p2, v2

    long-to-int v0, v0

    .line 122
    invoke-virtual {p0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningBit()Z

    move-result v1

    int-to-long v2, v0

    invoke-interface {p1, v1, v2, v3}, Lcom/googlecode/javaewah/BitmapStorage;->addStreamOfEmptyWords(ZJ)V

    .line 123
    iget-object p1, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->brlw:Lcom/googlecode/javaewah/BufferedRunningLengthWord;

    iget-wide v0, p1, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->runningLength:J

    sub-long/2addr v0, v2

    iput-wide v0, p1, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->runningLength:J

    return-wide p2

    .line 126
    :cond_1f
    invoke-virtual {p0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningBit()Z

    move-result v4

    invoke-virtual {p0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v5

    invoke-interface {p1, v4, v5, v6}, Lcom/googlecode/javaewah/BitmapStorage;->addStreamOfEmptyWords(ZJ)V

    .line 127
    invoke-virtual {p0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v4

    add-long/2addr v2, v4

    .line 128
    invoke-virtual {p0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getNumberOfLiteralWords()I

    move-result v4

    int-to-long v4, v4

    add-long/2addr v4, v2

    cmp-long v4, v4, p2

    if-lez v4, :cond_50

    sub-long v2, p2, v2

    long-to-int v2, v2

    .line 130
    invoke-virtual {p0, v2, p1}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->writeLiteralWords(ILcom/googlecode/javaewah/BitmapStorage;)V

    .line 131
    iget-object p1, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->brlw:Lcom/googlecode/javaewah/BufferedRunningLengthWord;

    iput-wide v0, p1, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->runningLength:J

    .line 132
    iget-object p1, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->brlw:Lcom/googlecode/javaewah/BufferedRunningLengthWord;

    iget v0, p1, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->numberOfLiteralWords:I

    sub-int/2addr v0, v2

    iput v0, p1, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->numberOfLiteralWords:I

    .line 133
    iget p1, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->literalWordStartPosition:I

    add-int/2addr p1, v2

    iput p1, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->literalWordStartPosition:I

    return-wide p2

    .line 136
    :cond_50
    invoke-virtual {p0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getNumberOfLiteralWords()I

    move-result v4

    invoke-virtual {p0, v4, p1}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->writeLiteralWords(ILcom/googlecode/javaewah/BitmapStorage;)V

    .line 137
    invoke-virtual {p0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getNumberOfLiteralWords()I

    move-result v4

    int-to-long v4, v4

    add-long/2addr v2, v4

    .line 138
    invoke-virtual {p0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->next()Z

    move-result v4

    if-nez v4, :cond_3

    return-wide v2
.end method

.method public discharge(Lcom/googlecode/javaewah/BitmapStorage;)V
    .registers 5

    .line 189
    iget-object v0, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->brlw:Lcom/googlecode/javaewah/BufferedRunningLengthWord;

    iget v1, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->literalWordStartPosition:I

    iget-object v2, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->iterator:Lcom/googlecode/javaewah/EWAHIterator;

    invoke-virtual {v2}, Lcom/googlecode/javaewah/EWAHIterator;->literalWords()I

    move-result v2

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->literalWordOffset:I

    .line 190
    iget-object v0, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->brlw:Lcom/googlecode/javaewah/BufferedRunningLengthWord;

    iget-object v1, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->iterator:Lcom/googlecode/javaewah/EWAHIterator;

    invoke-static {v0, v1, p1}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->discharge(Lcom/googlecode/javaewah/BufferedRunningLengthWord;Lcom/googlecode/javaewah/EWAHIterator;Lcom/googlecode/javaewah/BitmapStorage;)V

    return-void
.end method

.method public dischargeAsEmpty(Lcom/googlecode/javaewah/BitmapStorage;)V
    .registers 6

    .line 177
    :goto_0
    invoke-virtual {p0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->size()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_1a

    const/4 v0, 0x0

    .line 178
    invoke-virtual {p0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->size()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lcom/googlecode/javaewah/BitmapStorage;->addStreamOfEmptyWords(ZJ)V

    .line 179
    invoke-virtual {p0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->size()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->discardFirstWords(J)V

    goto :goto_0

    :cond_1a
    return-void
.end method

.method public dischargeNegated(Lcom/googlecode/javaewah/BitmapStorage;J)J
    .registers 13

    const-wide/16 v0, 0x0

    move-wide v2, v0

    :goto_3
    cmp-long v4, v2, p2

    if-gez v4, :cond_3c

    .line 152
    invoke-virtual {p0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->size()J

    move-result-wide v4

    cmp-long v4, v4, v0

    if-lez v4, :cond_3c

    .line 154
    invoke-virtual {p0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v4

    add-long v6, v2, v4

    cmp-long v6, v6, p2

    if-lez v6, :cond_1b

    sub-long v4, p2, v2

    .line 158
    :cond_1b
    invoke-virtual {p0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningBit()Z

    move-result v6

    xor-int/lit8 v6, v6, 0x1

    invoke-interface {p1, v6, v4, v5}, Lcom/googlecode/javaewah/BitmapStorage;->addStreamOfEmptyWords(ZJ)V

    add-long/2addr v2, v4

    .line 160
    invoke-virtual {p0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getNumberOfLiteralWords()I

    move-result v6

    int-to-long v7, v6

    add-long/2addr v7, v2

    cmp-long v7, v7, p2

    if-lez v7, :cond_32

    sub-long v6, p2, v2

    long-to-int v6, v6

    .line 164
    :cond_32
    invoke-virtual {p0, v6, p1}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->writeNegatedLiteralWords(ILcom/googlecode/javaewah/BitmapStorage;)V

    int-to-long v6, v6

    add-long/2addr v4, v6

    .line 165
    invoke-virtual {p0, v4, v5}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->discardFirstWords(J)V

    add-long/2addr v2, v6

    goto :goto_3

    :cond_3c
    return-wide v2
.end method

.method public getLiteralWordAt(I)J
    .registers 4

    .line 201
    iget-object v0, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->buffer:Lcom/googlecode/javaewah/Buffer;

    iget v1, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->literalWordStartPosition:I

    add-int/2addr v1, p1

    invoke-interface {v0, v1}, Lcom/googlecode/javaewah/Buffer;->getWord(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public getNumberOfLiteralWords()I
    .registers 2

    .line 211
    iget-object v0, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->brlw:Lcom/googlecode/javaewah/BufferedRunningLengthWord;

    iget v0, v0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->numberOfLiteralWords:I

    return v0
.end method

.method public getRunningBit()Z
    .registers 2

    .line 221
    iget-object v0, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->brlw:Lcom/googlecode/javaewah/BufferedRunningLengthWord;

    iget-boolean v0, v0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->runningBit:Z

    return v0
.end method

.method public getRunningLength()J
    .registers 3

    .line 231
    iget-object v0, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->brlw:Lcom/googlecode/javaewah/BufferedRunningLengthWord;

    iget-wide v0, v0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->runningLength:J

    return-wide v0
.end method

.method public next()Z
    .registers 5

    .line 98
    iget-object v0, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->iterator:Lcom/googlecode/javaewah/EWAHIterator;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/EWAHIterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_14

    .line 99
    iget-object v0, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->brlw:Lcom/googlecode/javaewah/BufferedRunningLengthWord;

    const/4 v1, 0x0

    iput v1, v0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->numberOfLiteralWords:I

    .line 100
    iget-object v0, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->brlw:Lcom/googlecode/javaewah/BufferedRunningLengthWord;

    const-wide/16 v2, 0x0

    iput-wide v2, v0, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->runningLength:J

    return v1

    .line 103
    :cond_14
    iget-object v0, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->brlw:Lcom/googlecode/javaewah/BufferedRunningLengthWord;

    iget-object v1, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->iterator:Lcom/googlecode/javaewah/EWAHIterator;

    invoke-virtual {v1}, Lcom/googlecode/javaewah/EWAHIterator;->next()Lcom/googlecode/javaewah/RunningLengthWord;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->reset(Lcom/googlecode/javaewah/RunningLengthWord;)V

    .line 104
    iget-object v0, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->iterator:Lcom/googlecode/javaewah/EWAHIterator;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/EWAHIterator;->literalWords()I

    move-result v0

    iput v0, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->literalWordStartPosition:I

    const/4 v0, 0x1

    return v0
.end method

.method public size()J
    .registers 3

    .line 241
    iget-object v0, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->brlw:Lcom/googlecode/javaewah/BufferedRunningLengthWord;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/BufferedRunningLengthWord;->size()J

    move-result-wide v0

    return-wide v0
.end method

.method public writeLiteralWords(ILcom/googlecode/javaewah/BitmapStorage;)V
    .registers 5

    .line 252
    iget-object v0, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->buffer:Lcom/googlecode/javaewah/Buffer;

    iget v1, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->literalWordStartPosition:I

    invoke-interface {p2, v0, v1, p1}, Lcom/googlecode/javaewah/BitmapStorage;->addStreamOfLiteralWords(Lcom/googlecode/javaewah/Buffer;II)V

    return-void
.end method

.method public writeNegatedLiteralWords(ILcom/googlecode/javaewah/BitmapStorage;)V
    .registers 5

    .line 263
    iget-object v0, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->buffer:Lcom/googlecode/javaewah/Buffer;

    iget v1, p0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->literalWordStartPosition:I

    invoke-interface {p2, v0, v1, p1}, Lcom/googlecode/javaewah/BitmapStorage;->addStreamOfNegatedLiteralWords(Lcom/googlecode/javaewah/Buffer;II)V

    return-void
.end method
