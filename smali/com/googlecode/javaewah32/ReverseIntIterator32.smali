###### Class com.googlecode.javaewah32.ReverseIntIterator32 (com.googlecode.javaewah32.ReverseIntIterator32)
.class final Lcom/googlecode/javaewah32/ReverseIntIterator32;
.super Ljava/lang/Object;
.source "ReverseIntIterator32.java"

# interfaces
.implements Lcom/googlecode/javaewah/IntIterator;


# instance fields
.field private final buffer:Lcom/googlecode/javaewah32/Buffer32;

.field private final ewahIter:Lcom/googlecode/javaewah32/ReverseEWAHIterator32;

.field private hasNext:Z

.field private literalPosition:I

.field private position:I

.field private runningBit:Z

.field private runningLength:I

.field private final sizeInBits:I

.field private word:I

.field private wordLength:I

.field private wordPosition:I


# direct methods
.method constructor <init>(Lcom/googlecode/javaewah32/ReverseEWAHIterator32;I)V
    .registers 3

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->ewahIter:Lcom/googlecode/javaewah32/ReverseEWAHIterator32;

    .line 35
    iput p2, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->sizeInBits:I

    .line 36
    invoke-virtual {p1}, Lcom/googlecode/javaewah32/ReverseEWAHIterator32;->buffer()Lcom/googlecode/javaewah32/Buffer32;

    move-result-object p1

    iput-object p1, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    add-int/lit8 p2, p2, -0x1

    .line 37
    iput p2, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->runningLength:I

    .line 38
    invoke-direct {p0}, Lcom/googlecode/javaewah32/ReverseIntIterator32;->moveToPreviousRLW()Z

    move-result p1

    iput-boolean p1, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->hasNext:Z

    return-void
.end method

.method private literalHasNext()Z
    .registers 5

    .line 95
    :goto_0
    iget v0, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->word:I

    if-nez v0, :cond_24

    iget v1, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->wordLength:I

    if-lez v1, :cond_24

    .line 96
    iget-object v0, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    iget v2, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->wordPosition:I

    add-int/lit8 v3, v1, -0x1

    iput v3, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->wordLength:I

    add-int/2addr v2, v1

    invoke-interface {v0, v2}, Lcom/googlecode/javaewah32/Buffer32;->getWord(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->reverse(I)I

    move-result v0

    iput v0, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->word:I

    .line 97
    iget v0, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->position:I

    iput v0, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->literalPosition:I

    add-int/lit8 v0, v0, -0x20

    .line 98
    iput v0, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->position:I

    goto :goto_0

    :cond_24
    if-eqz v0, :cond_28

    const/4 v0, 0x1

    goto :goto_29

    :cond_28
    const/4 v0, 0x0

    :goto_29
    return v0
.end method

.method private moveToPreviousRLW()Z
    .registers 2

    .line 61
    :goto_0
    invoke-direct {p0}, Lcom/googlecode/javaewah32/ReverseIntIterator32;->literalHasNext()Z

    move-result v0

    if-nez v0, :cond_20

    invoke-direct {p0}, Lcom/googlecode/javaewah32/ReverseIntIterator32;->runningHasNext()Z

    move-result v0

    if-nez v0, :cond_20

    .line 62
    iget-object v0, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->ewahIter:Lcom/googlecode/javaewah32/ReverseEWAHIterator32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/ReverseEWAHIterator32;->hasPrevious()Z

    move-result v0

    if-nez v0, :cond_16

    const/4 v0, 0x0

    return v0

    .line 65
    :cond_16
    iget-object v0, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->ewahIter:Lcom/googlecode/javaewah32/ReverseEWAHIterator32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/ReverseEWAHIterator32;->previous()Lcom/googlecode/javaewah32/RunningLengthWord32;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/googlecode/javaewah32/ReverseIntIterator32;->setRLW(Lcom/googlecode/javaewah32/RunningLengthWord32;)V

    goto :goto_0

    :cond_20
    const/4 v0, 0x1

    return v0
.end method

.method private runningHasNext()Z
    .registers 3

    .line 91
    iget-boolean v0, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->runningBit:Z

    if-eqz v0, :cond_c

    iget v0, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->runningLength:I

    iget v1, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->position:I

    if-ge v0, v1, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method private setRLW(Lcom/googlecode/javaewah32/RunningLengthWord32;)V
    .registers 8

    .line 71
    invoke-virtual {p1}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v0

    iput v0, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->wordLength:I

    .line 72
    iget-object v0, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->ewahIter:Lcom/googlecode/javaewah32/ReverseEWAHIterator32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/ReverseEWAHIterator32;->position()I

    move-result v0

    iput v0, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->wordPosition:I

    .line 73
    iget v0, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->runningLength:I

    iput v0, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->position:I

    .line 74
    invoke-virtual {p1}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningLength()I

    move-result v1

    iget v2, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->wordLength:I

    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x20

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->runningLength:I

    .line 75
    iget v1, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->position:I

    iget v3, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->sizeInBits:I

    add-int/lit8 v4, v3, -0x1

    if-ne v1, v4, :cond_4c

    .line 76
    rem-int/lit8 v3, v3, 0x20

    if-lez v3, :cond_4c

    rsub-int/lit8 v1, v3, 0x20

    add-int/2addr v0, v1

    .line 78
    iput v0, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->runningLength:I

    if-lez v2, :cond_4c

    .line 80
    iget-object v0, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    iget v4, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->wordPosition:I

    add-int/lit8 v5, v2, -0x1

    iput v5, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->wordLength:I

    add-int/2addr v4, v2

    invoke-interface {v0, v4}, Lcom/googlecode/javaewah32/Buffer32;->getWord(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->reverse(I)I

    move-result v0

    ushr-int/2addr v0, v1

    .line 81
    iput v0, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->word:I

    .line 82
    iget v0, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->position:I

    iput v0, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->literalPosition:I

    sub-int/2addr v0, v3

    .line 83
    iput v0, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->position:I

    .line 87
    :cond_4c
    invoke-virtual {p1}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningBit()Z

    move-result p1

    iput-boolean p1, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->runningBit:Z

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 2

    .line 43
    iget-boolean v0, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->hasNext:Z

    return v0
.end method

.method public next()I
    .registers 4

    .line 49
    invoke-direct {p0}, Lcom/googlecode/javaewah32/ReverseIntIterator32;->literalHasNext()Z

    move-result v0

    if-eqz v0, :cond_19

    .line 50
    iget v0, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->word:I

    neg-int v1, v0

    and-int/2addr v0, v1

    .line 51
    iget v1, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->literalPosition:I

    add-int/lit8 v2, v0, -0x1

    invoke-static {v2}, Ljava/lang/Integer;->bitCount(I)I

    move-result v2

    sub-int/2addr v1, v2

    .line 52
    iget v2, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->word:I

    xor-int/2addr v0, v2

    iput v0, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->word:I

    goto :goto_1f

    .line 54
    :cond_19
    iget v1, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->position:I

    add-int/lit8 v0, v1, -0x1

    iput v0, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->position:I

    .line 56
    :goto_1f
    invoke-direct {p0}, Lcom/googlecode/javaewah32/ReverseIntIterator32;->moveToPreviousRLW()Z

    move-result v0

    iput-boolean v0, p0, Lcom/googlecode/javaewah32/ReverseIntIterator32;->hasNext:Z

    return v1
.end method
