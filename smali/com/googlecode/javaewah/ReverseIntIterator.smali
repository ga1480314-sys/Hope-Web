###### Class com.googlecode.javaewah.ReverseIntIterator (com.googlecode.javaewah.ReverseIntIterator)
.class final Lcom/googlecode/javaewah/ReverseIntIterator;
.super Ljava/lang/Object;
.source "ReverseIntIterator.java"

# interfaces
.implements Lcom/googlecode/javaewah/IntIterator;


# instance fields
.field private final buffer:Lcom/googlecode/javaewah/Buffer;

.field private final ewahIter:Lcom/googlecode/javaewah/ReverseEWAHIterator;

.field private hasNext:Z

.field private literalPosition:I

.field private position:I

.field private runningBit:Z

.field private runningLength:I

.field private final sizeInBits:I

.field private word:J

.field private wordLength:I

.field private wordPosition:I


# direct methods
.method constructor <init>(Lcom/googlecode/javaewah/ReverseEWAHIterator;I)V
    .registers 3

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->ewahIter:Lcom/googlecode/javaewah/ReverseEWAHIterator;

    .line 33
    iput p2, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->sizeInBits:I

    .line 34
    invoke-virtual {p1}, Lcom/googlecode/javaewah/ReverseEWAHIterator;->buffer()Lcom/googlecode/javaewah/Buffer;

    move-result-object p1

    iput-object p1, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->buffer:Lcom/googlecode/javaewah/Buffer;

    add-int/lit8 p2, p2, -0x1

    .line 35
    iput p2, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->runningLength:I

    .line 36
    invoke-direct {p0}, Lcom/googlecode/javaewah/ReverseIntIterator;->moveToPreviousRLW()Z

    move-result p1

    iput-boolean p1, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->hasNext:Z

    return-void
.end method

.method private literalHasNext()Z
    .registers 6

    .line 93
    :goto_0
    iget-wide v0, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->word:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_28

    iget v4, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->wordLength:I

    if-lez v4, :cond_28

    .line 94
    iget-object v0, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->buffer:Lcom/googlecode/javaewah/Buffer;

    iget v1, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->wordPosition:I

    add-int/lit8 v2, v4, -0x1

    iput v2, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->wordLength:I

    add-int/2addr v1, v4

    invoke-interface {v0, v1}, Lcom/googlecode/javaewah/Buffer;->getWord(I)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->reverse(J)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->word:J

    .line 95
    iget v0, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->position:I

    iput v0, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->literalPosition:I

    add-int/lit8 v0, v0, -0x40

    .line 96
    iput v0, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->position:I

    goto :goto_0

    :cond_28
    cmp-long v0, v0, v2

    if-eqz v0, :cond_2e

    const/4 v0, 0x1

    goto :goto_2f

    :cond_2e
    const/4 v0, 0x0

    :goto_2f
    return v0
.end method

.method private moveToPreviousRLW()Z
    .registers 2

    .line 59
    :goto_0
    invoke-direct {p0}, Lcom/googlecode/javaewah/ReverseIntIterator;->literalHasNext()Z

    move-result v0

    if-nez v0, :cond_20

    invoke-direct {p0}, Lcom/googlecode/javaewah/ReverseIntIterator;->runningHasNext()Z

    move-result v0

    if-nez v0, :cond_20

    .line 60
    iget-object v0, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->ewahIter:Lcom/googlecode/javaewah/ReverseEWAHIterator;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/ReverseEWAHIterator;->hasPrevious()Z

    move-result v0

    if-nez v0, :cond_16

    const/4 v0, 0x0

    return v0

    .line 63
    :cond_16
    iget-object v0, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->ewahIter:Lcom/googlecode/javaewah/ReverseEWAHIterator;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/ReverseEWAHIterator;->previous()Lcom/googlecode/javaewah/RunningLengthWord;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/googlecode/javaewah/ReverseIntIterator;->setRLW(Lcom/googlecode/javaewah/RunningLengthWord;)V

    goto :goto_0

    :cond_20
    const/4 v0, 0x1

    return v0
.end method

.method private runningHasNext()Z
    .registers 3

    .line 89
    iget-boolean v0, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->runningBit:Z

    if-eqz v0, :cond_c

    iget v0, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->runningLength:I

    iget v1, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->position:I

    if-ge v0, v1, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method private setRLW(Lcom/googlecode/javaewah/RunningLengthWord;)V
    .registers 9

    .line 69
    invoke-virtual {p1}, Lcom/googlecode/javaewah/RunningLengthWord;->getNumberOfLiteralWords()I

    move-result v0

    iput v0, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->wordLength:I

    .line 70
    iget-object v0, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->ewahIter:Lcom/googlecode/javaewah/ReverseEWAHIterator;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/ReverseEWAHIterator;->position()I

    move-result v0

    iput v0, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->wordPosition:I

    .line 71
    iget v0, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->runningLength:I

    iput v0, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->position:I

    int-to-long v0, v0

    .line 72
    invoke-virtual {p1}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningLength()J

    move-result-wide v2

    iget v4, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->wordLength:I

    int-to-long v5, v4

    add-long/2addr v2, v5

    const-wide/16 v5, 0x40

    mul-long/2addr v2, v5

    sub-long/2addr v0, v2

    long-to-int v0, v0

    iput v0, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->runningLength:I

    .line 73
    iget v1, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->position:I

    iget v2, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->sizeInBits:I

    add-int/lit8 v3, v2, -0x1

    if-ne v1, v3, :cond_51

    .line 74
    rem-int/lit8 v2, v2, 0x40

    if-lez v2, :cond_51

    rsub-int/lit8 v1, v2, 0x40

    add-int/2addr v0, v1

    .line 76
    iput v0, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->runningLength:I

    if-lez v4, :cond_51

    .line 78
    iget-object v0, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->buffer:Lcom/googlecode/javaewah/Buffer;

    iget v3, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->wordPosition:I

    add-int/lit8 v5, v4, -0x1

    iput v5, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->wordLength:I

    add-int/2addr v3, v4

    invoke-interface {v0, v3}, Lcom/googlecode/javaewah/Buffer;->getWord(I)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->reverse(J)J

    move-result-wide v3

    ushr-long v0, v3, v1

    .line 79
    iput-wide v0, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->word:J

    .line 80
    iget v0, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->position:I

    iput v0, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->literalPosition:I

    sub-int/2addr v0, v2

    .line 81
    iput v0, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->position:I

    .line 85
    :cond_51
    invoke-virtual {p1}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningBit()Z

    move-result p1

    iput-boolean p1, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->runningBit:Z

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 2

    .line 41
    iget-boolean v0, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->hasNext:Z

    return v0
.end method

.method public next()I
    .registers 6

    .line 47
    invoke-direct {p0}, Lcom/googlecode/javaewah/ReverseIntIterator;->literalHasNext()Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 48
    iget-wide v0, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->word:J

    neg-long v2, v0

    and-long/2addr v0, v2

    .line 49
    iget v2, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->literalPosition:I

    const-wide/16 v3, 0x1

    sub-long v3, v0, v3

    invoke-static {v3, v4}, Ljava/lang/Long;->bitCount(J)I

    move-result v3

    sub-int/2addr v2, v3

    .line 50
    iget-wide v3, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->word:J

    xor-long/2addr v0, v3

    iput-wide v0, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->word:J

    goto :goto_21

    .line 52
    :cond_1b
    iget v2, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->position:I

    add-int/lit8 v0, v2, -0x1

    iput v0, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->position:I

    .line 54
    :goto_21
    invoke-direct {p0}, Lcom/googlecode/javaewah/ReverseIntIterator;->moveToPreviousRLW()Z

    move-result v0

    iput-boolean v0, p0, Lcom/googlecode/javaewah/ReverseIntIterator;->hasNext:Z

    return v2
.end method
