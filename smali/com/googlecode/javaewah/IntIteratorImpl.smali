###### Class com.googlecode.javaewah.IntIteratorImpl (com.googlecode.javaewah.IntIteratorImpl)
.class final Lcom/googlecode/javaewah/IntIteratorImpl;
.super Ljava/lang/Object;
.source "IntIteratorImpl.java"

# interfaces
.implements Lcom/googlecode/javaewah/IntIterator;


# instance fields
.field private final buffer:Lcom/googlecode/javaewah/Buffer;

.field private final ewahIter:Lcom/googlecode/javaewah/EWAHIterator;

.field private hasNext:Z

.field private literalPosition:I

.field private position:I

.field private runningLength:I

.field private word:J

.field private wordLength:I

.field private wordPosition:I


# direct methods
.method constructor <init>(Lcom/googlecode/javaewah/EWAHIterator;)V
    .registers 2

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/googlecode/javaewah/IntIteratorImpl;->ewahIter:Lcom/googlecode/javaewah/EWAHIterator;

    .line 32
    invoke-virtual {p1}, Lcom/googlecode/javaewah/EWAHIterator;->buffer()Lcom/googlecode/javaewah/Buffer;

    move-result-object p1

    iput-object p1, p0, Lcom/googlecode/javaewah/IntIteratorImpl;->buffer:Lcom/googlecode/javaewah/Buffer;

    .line 33
    invoke-virtual {p0}, Lcom/googlecode/javaewah/IntIteratorImpl;->moveToNext()Z

    move-result p1

    iput-boolean p1, p0, Lcom/googlecode/javaewah/IntIteratorImpl;->hasNext:Z

    return-void
.end method

.method private literalHasNext()Z
    .registers 7

    .line 80
    :goto_0
    iget-wide v0, p0, Lcom/googlecode/javaewah/IntIteratorImpl;->word:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_23

    iget v4, p0, Lcom/googlecode/javaewah/IntIteratorImpl;->wordPosition:I

    iget v5, p0, Lcom/googlecode/javaewah/IntIteratorImpl;->wordLength:I

    if-ge v4, v5, :cond_23

    .line 81
    iget-object v0, p0, Lcom/googlecode/javaewah/IntIteratorImpl;->buffer:Lcom/googlecode/javaewah/Buffer;

    add-int/lit8 v1, v4, 0x1

    iput v1, p0, Lcom/googlecode/javaewah/IntIteratorImpl;->wordPosition:I

    invoke-interface {v0, v4}, Lcom/googlecode/javaewah/Buffer;->getWord(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/googlecode/javaewah/IntIteratorImpl;->word:J

    .line 82
    iget v0, p0, Lcom/googlecode/javaewah/IntIteratorImpl;->position:I

    iput v0, p0, Lcom/googlecode/javaewah/IntIteratorImpl;->literalPosition:I

    add-int/lit8 v0, v0, 0x40

    .line 83
    iput v0, p0, Lcom/googlecode/javaewah/IntIteratorImpl;->position:I

    goto :goto_0

    :cond_23
    cmp-long v0, v0, v2

    if-eqz v0, :cond_29

    const/4 v0, 0x1

    goto :goto_2a

    :cond_29
    const/4 v0, 0x0

    :goto_2a
    return v0
.end method

.method private runningHasNext()Z
    .registers 3

    .line 76
    iget v0, p0, Lcom/googlecode/javaewah/IntIteratorImpl;->position:I

    iget v1, p0, Lcom/googlecode/javaewah/IntIteratorImpl;->runningLength:I

    if-ge v0, v1, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method private setRunningLengthWord(Lcom/googlecode/javaewah/RunningLengthWord;)V
    .registers 4

    .line 66
    invoke-virtual {p1}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningLength()J

    move-result-wide v0

    long-to-int v0, v0

    mul-int/lit8 v0, v0, 0x40

    iget v1, p0, Lcom/googlecode/javaewah/IntIteratorImpl;->position:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/googlecode/javaewah/IntIteratorImpl;->runningLength:I

    .line 67
    invoke-virtual {p1}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningBit()Z

    move-result v0

    if-nez v0, :cond_16

    .line 68
    iget v0, p0, Lcom/googlecode/javaewah/IntIteratorImpl;->runningLength:I

    iput v0, p0, Lcom/googlecode/javaewah/IntIteratorImpl;->position:I

    .line 71
    :cond_16
    iget-object v0, p0, Lcom/googlecode/javaewah/IntIteratorImpl;->ewahIter:Lcom/googlecode/javaewah/EWAHIterator;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/EWAHIterator;->literalWords()I

    move-result v0

    iput v0, p0, Lcom/googlecode/javaewah/IntIteratorImpl;->wordPosition:I

    .line 72
    invoke-virtual {p1}, Lcom/googlecode/javaewah/RunningLengthWord;->getNumberOfLiteralWords()I

    move-result p1

    add-int/2addr v0, p1

    iput v0, p0, Lcom/googlecode/javaewah/IntIteratorImpl;->wordLength:I

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 2

    .line 48
    iget-boolean v0, p0, Lcom/googlecode/javaewah/IntIteratorImpl;->hasNext:Z

    return v0
.end method

.method public moveToNext()Z
    .registers 2

    .line 37
    :goto_0
    invoke-direct {p0}, Lcom/googlecode/javaewah/IntIteratorImpl;->runningHasNext()Z

    move-result v0

    if-nez v0, :cond_20

    invoke-direct {p0}, Lcom/googlecode/javaewah/IntIteratorImpl;->literalHasNext()Z

    move-result v0

    if-nez v0, :cond_20

    .line 38
    iget-object v0, p0, Lcom/googlecode/javaewah/IntIteratorImpl;->ewahIter:Lcom/googlecode/javaewah/EWAHIterator;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/EWAHIterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_16

    const/4 v0, 0x0

    return v0

    .line 41
    :cond_16
    iget-object v0, p0, Lcom/googlecode/javaewah/IntIteratorImpl;->ewahIter:Lcom/googlecode/javaewah/EWAHIterator;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/EWAHIterator;->next()Lcom/googlecode/javaewah/RunningLengthWord;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/googlecode/javaewah/IntIteratorImpl;->setRunningLengthWord(Lcom/googlecode/javaewah/RunningLengthWord;)V

    goto :goto_0

    :cond_20
    const/4 v0, 0x1

    return v0
.end method

.method public next()I
    .registers 6

    .line 54
    invoke-direct {p0}, Lcom/googlecode/javaewah/IntIteratorImpl;->runningHasNext()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 55
    iget v0, p0, Lcom/googlecode/javaewah/IntIteratorImpl;->position:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/googlecode/javaewah/IntIteratorImpl;->position:I

    goto :goto_22

    .line 57
    :cond_d
    iget-wide v0, p0, Lcom/googlecode/javaewah/IntIteratorImpl;->word:J

    neg-long v2, v0

    and-long/2addr v0, v2

    .line 58
    iget v2, p0, Lcom/googlecode/javaewah/IntIteratorImpl;->literalPosition:I

    const-wide/16 v3, 0x1

    sub-long v3, v0, v3

    invoke-static {v3, v4}, Ljava/lang/Long;->bitCount(J)I

    move-result v3

    add-int/2addr v2, v3

    .line 59
    iget-wide v3, p0, Lcom/googlecode/javaewah/IntIteratorImpl;->word:J

    xor-long/2addr v0, v3

    iput-wide v0, p0, Lcom/googlecode/javaewah/IntIteratorImpl;->word:J

    move v0, v2

    .line 61
    :goto_22
    invoke-virtual {p0}, Lcom/googlecode/javaewah/IntIteratorImpl;->moveToNext()Z

    move-result v1

    iput-boolean v1, p0, Lcom/googlecode/javaewah/IntIteratorImpl;->hasNext:Z

    return v0
.end method
