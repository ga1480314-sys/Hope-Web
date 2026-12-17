###### Class com.googlecode.javaewah32.ClearIntIterator32 (com.googlecode.javaewah32.ClearIntIterator32)
.class final Lcom/googlecode/javaewah32/ClearIntIterator32;
.super Ljava/lang/Object;
.source "ClearIntIterator32.java"

# interfaces
.implements Lcom/googlecode/javaewah/IntIterator;


# instance fields
.field private final buffer:Lcom/googlecode/javaewah32/Buffer32;

.field private final ewahIter:Lcom/googlecode/javaewah32/EWAHIterator32;

.field private hasNext:Z

.field private literalPosition:I

.field private position:I

.field private runningLength:I

.field private final sizeInBits:I

.field private word:I

.field private wordLength:I

.field private wordPosition:I


# direct methods
.method constructor <init>(Lcom/googlecode/javaewah32/EWAHIterator32;I)V
    .registers 3

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/googlecode/javaewah32/ClearIntIterator32;->ewahIter:Lcom/googlecode/javaewah32/EWAHIterator32;

    .line 33
    iput p2, p0, Lcom/googlecode/javaewah32/ClearIntIterator32;->sizeInBits:I

    .line 34
    invoke-virtual {p1}, Lcom/googlecode/javaewah32/EWAHIterator32;->buffer()Lcom/googlecode/javaewah32/Buffer32;

    move-result-object p1

    iput-object p1, p0, Lcom/googlecode/javaewah32/ClearIntIterator32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    .line 35
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/ClearIntIterator32;->moveToNext()Z

    move-result p1

    iput-boolean p1, p0, Lcom/googlecode/javaewah32/ClearIntIterator32;->hasNext:Z

    return-void
.end method

.method private literalHasNext()Z
    .registers 4

    .line 84
    :goto_0
    iget v0, p0, Lcom/googlecode/javaewah32/ClearIntIterator32;->word:I

    if-nez v0, :cond_3e

    iget v1, p0, Lcom/googlecode/javaewah32/ClearIntIterator32;->wordPosition:I

    iget v2, p0, Lcom/googlecode/javaewah32/ClearIntIterator32;->wordLength:I

    if-ge v1, v2, :cond_3e

    .line 85
    iget-object v0, p0, Lcom/googlecode/javaewah32/ClearIntIterator32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/googlecode/javaewah32/ClearIntIterator32;->wordPosition:I

    invoke-interface {v0, v1}, Lcom/googlecode/javaewah32/Buffer32;->getWord(I)I

    move-result v0

    not-int v0, v0

    iput v0, p0, Lcom/googlecode/javaewah32/ClearIntIterator32;->word:I

    .line 86
    iget v0, p0, Lcom/googlecode/javaewah32/ClearIntIterator32;->wordPosition:I

    iget v1, p0, Lcom/googlecode/javaewah32/ClearIntIterator32;->wordLength:I

    if-ne v0, v1, :cond_35

    iget-object v0, p0, Lcom/googlecode/javaewah32/ClearIntIterator32;->ewahIter:Lcom/googlecode/javaewah32/EWAHIterator32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/EWAHIterator32;->hasNext()Z

    move-result v0

    if-nez v0, :cond_35

    .line 87
    iget v0, p0, Lcom/googlecode/javaewah32/ClearIntIterator32;->sizeInBits:I

    rem-int/lit8 v0, v0, 0x20

    if-lez v0, :cond_35

    .line 89
    iget v1, p0, Lcom/googlecode/javaewah32/ClearIntIterator32;->word:I

    rsub-int/lit8 v0, v0, 0x20

    const/4 v2, -0x1

    ushr-int v0, v2, v0

    and-int/2addr v0, v1

    iput v0, p0, Lcom/googlecode/javaewah32/ClearIntIterator32;->word:I

    .line 92
    :cond_35
    iget v0, p0, Lcom/googlecode/javaewah32/ClearIntIterator32;->position:I

    iput v0, p0, Lcom/googlecode/javaewah32/ClearIntIterator32;->literalPosition:I

    add-int/lit8 v0, v0, 0x20

    .line 93
    iput v0, p0, Lcom/googlecode/javaewah32/ClearIntIterator32;->position:I

    goto :goto_0

    :cond_3e
    if-eqz v0, :cond_42

    const/4 v0, 0x1

    goto :goto_43

    :cond_42
    const/4 v0, 0x0

    :goto_43
    return v0
.end method

.method private runningHasNext()Z
    .registers 3

    .line 80
    iget v0, p0, Lcom/googlecode/javaewah32/ClearIntIterator32;->position:I

    iget v1, p0, Lcom/googlecode/javaewah32/ClearIntIterator32;->runningLength:I

    if-ge v0, v1, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method private setRunningLengthWord(Lcom/googlecode/javaewah32/RunningLengthWord32;)V
    .registers 5

    .line 68
    iget v0, p0, Lcom/googlecode/javaewah32/ClearIntIterator32;->sizeInBits:I

    .line 69
    invoke-virtual {p1}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningLength()I

    move-result v1

    mul-int/lit8 v1, v1, 0x20

    iget v2, p0, Lcom/googlecode/javaewah32/ClearIntIterator32;->position:I

    add-int/2addr v1, v2

    .line 68
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/googlecode/javaewah32/ClearIntIterator32;->runningLength:I

    .line 70
    invoke-virtual {p1}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningBit()Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 71
    iget v0, p0, Lcom/googlecode/javaewah32/ClearIntIterator32;->runningLength:I

    iput v0, p0, Lcom/googlecode/javaewah32/ClearIntIterator32;->position:I

    .line 74
    :cond_1b
    iget-object v0, p0, Lcom/googlecode/javaewah32/ClearIntIterator32;->ewahIter:Lcom/googlecode/javaewah32/EWAHIterator32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/EWAHIterator32;->literalWords()I

    move-result v0

    iput v0, p0, Lcom/googlecode/javaewah32/ClearIntIterator32;->wordPosition:I

    .line 76
    invoke-virtual {p1}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getNumberOfLiteralWords()I

    move-result p1

    add-int/2addr v0, p1

    iput v0, p0, Lcom/googlecode/javaewah32/ClearIntIterator32;->wordLength:I

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 2

    .line 50
    iget-boolean v0, p0, Lcom/googlecode/javaewah32/ClearIntIterator32;->hasNext:Z

    return v0
.end method

.method public moveToNext()Z
    .registers 2

    .line 39
    :goto_0
    invoke-direct {p0}, Lcom/googlecode/javaewah32/ClearIntIterator32;->runningHasNext()Z

    move-result v0

    if-nez v0, :cond_20

    invoke-direct {p0}, Lcom/googlecode/javaewah32/ClearIntIterator32;->literalHasNext()Z

    move-result v0

    if-nez v0, :cond_20

    .line 40
    iget-object v0, p0, Lcom/googlecode/javaewah32/ClearIntIterator32;->ewahIter:Lcom/googlecode/javaewah32/EWAHIterator32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/EWAHIterator32;->hasNext()Z

    move-result v0

    if-nez v0, :cond_16

    const/4 v0, 0x0

    return v0

    .line 43
    :cond_16
    iget-object v0, p0, Lcom/googlecode/javaewah32/ClearIntIterator32;->ewahIter:Lcom/googlecode/javaewah32/EWAHIterator32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/EWAHIterator32;->next()Lcom/googlecode/javaewah32/RunningLengthWord32;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/googlecode/javaewah32/ClearIntIterator32;->setRunningLengthWord(Lcom/googlecode/javaewah32/RunningLengthWord32;)V

    goto :goto_0

    :cond_20
    const/4 v0, 0x1

    return v0
.end method

.method public next()I
    .registers 4

    .line 56
    invoke-direct {p0}, Lcom/googlecode/javaewah32/ClearIntIterator32;->runningHasNext()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 57
    iget v0, p0, Lcom/googlecode/javaewah32/ClearIntIterator32;->position:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/googlecode/javaewah32/ClearIntIterator32;->position:I

    goto :goto_20

    .line 59
    :cond_d
    iget v0, p0, Lcom/googlecode/javaewah32/ClearIntIterator32;->word:I

    neg-int v1, v0

    and-int/2addr v0, v1

    .line 60
    iget v1, p0, Lcom/googlecode/javaewah32/ClearIntIterator32;->literalPosition:I

    add-int/lit8 v2, v0, -0x1

    invoke-static {v2}, Ljava/lang/Integer;->bitCount(I)I

    move-result v2

    add-int/2addr v1, v2

    .line 61
    iget v2, p0, Lcom/googlecode/javaewah32/ClearIntIterator32;->word:I

    xor-int/2addr v0, v2

    iput v0, p0, Lcom/googlecode/javaewah32/ClearIntIterator32;->word:I

    move v0, v1

    .line 63
    :goto_20
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/ClearIntIterator32;->moveToNext()Z

    move-result v1

    iput-boolean v1, p0, Lcom/googlecode/javaewah32/ClearIntIterator32;->hasNext:Z

    return v0
.end method
