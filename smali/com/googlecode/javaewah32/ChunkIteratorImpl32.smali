###### Class com.googlecode.javaewah32.ChunkIteratorImpl32 (com.googlecode.javaewah32.ChunkIteratorImpl32)
.class final Lcom/googlecode/javaewah32/ChunkIteratorImpl32;
.super Ljava/lang/Object;
.source "ChunkIteratorImpl32.java"

# interfaces
.implements Lcom/googlecode/javaewah/ChunkIterator;


# instance fields
.field private final buffer:Lcom/googlecode/javaewah32/Buffer32;

.field private final ewahIter:Lcom/googlecode/javaewah32/EWAHIterator32;

.field private hasNext:Z

.field private nextBit:Ljava/lang/Boolean;

.field private nextLength:I

.field private position:I

.field private runningBit:Z

.field private runningLength:I

.field private final sizeInBits:I

.field private word:I

.field private wordLength:I

.field private wordMask:I

.field private wordPosition:I


# direct methods
.method constructor <init>(Lcom/googlecode/javaewah32/EWAHIterator32;I)V
    .registers 3

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-object p1, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->ewahIter:Lcom/googlecode/javaewah32/EWAHIterator32;

    .line 37
    iput p2, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->sizeInBits:I

    .line 38
    invoke-virtual {p1}, Lcom/googlecode/javaewah32/EWAHIterator32;->buffer()Lcom/googlecode/javaewah32/Buffer32;

    move-result-object p1

    iput-object p1, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    .line 39
    invoke-direct {p0}, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->moveToNextRLW()Z

    move-result p1

    iput-boolean p1, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->hasNext:Z

    return-void
.end method

.method private currentWordBit()Z
    .registers 3

    .line 145
    iget v0, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->word:I

    iget v1, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->wordMask:I

    and-int/2addr v0, v1

    if-eqz v0, :cond_9

    const/4 v0, 0x1

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    return v0
.end method

.method private hasNextRLW()Z
    .registers 2

    .line 106
    iget-object v0, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->ewahIter:Lcom/googlecode/javaewah32/EWAHIterator32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/EWAHIterator32;->hasNext()Z

    move-result v0

    return v0
.end method

.method private literalHasNext()Z
    .registers 5

    .line 98
    :goto_0
    iget v0, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->word:I

    const/4 v1, 0x1

    if-nez v0, :cond_1e

    iget v2, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->wordMask:I

    if-nez v2, :cond_1e

    iget v2, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->wordPosition:I

    iget v3, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->wordLength:I

    if-ge v2, v3, :cond_1e

    .line 99
    iget-object v0, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->wordPosition:I

    invoke-interface {v0, v2}, Lcom/googlecode/javaewah32/Buffer32;->getWord(I)I

    move-result v0

    iput v0, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->word:I

    .line 100
    iput v1, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->wordMask:I

    goto :goto_0

    :cond_1e
    if-nez v0, :cond_2a

    .line 102
    iget v0, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->wordMask:I

    if-nez v0, :cond_2a

    invoke-direct {p0}, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->hasNextRLW()Z

    move-result v0

    if-nez v0, :cond_31

    :cond_2a
    iget v0, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->position:I

    iget v2, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->sizeInBits:I

    if-ge v0, v2, :cond_31

    goto :goto_32

    :cond_31
    const/4 v1, 0x0

    :goto_32
    return v1
.end method

.method private movePosition(I)V
    .registers 3

    .line 141
    iget v0, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->position:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->position:I

    return-void
.end method

.method private moveToNextRLW()Z
    .registers 3

    .line 75
    :goto_0
    invoke-direct {p0}, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->runningHasNext()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_25

    invoke-direct {p0}, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->literalHasNext()Z

    move-result v0

    if-nez v0, :cond_25

    .line 76
    invoke-direct {p0}, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->hasNextRLW()Z

    move-result v0

    if-nez v0, :cond_1a

    .line 77
    iget-object v0, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->nextBit:Ljava/lang/Boolean;

    if-eqz v0, :cond_18

    goto :goto_19

    :cond_18
    const/4 v1, 0x0

    :goto_19
    return v1

    .line 79
    :cond_1a
    invoke-direct {p0}, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->nextRLW()Lcom/googlecode/javaewah32/RunningLengthWord32;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->setRLW(Lcom/googlecode/javaewah32/RunningLengthWord32;)V

    .line 80
    invoke-direct {p0}, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->updateNext()V

    goto :goto_0

    :cond_25
    return v1
.end method

.method private nextRLW()Lcom/googlecode/javaewah32/RunningLengthWord32;
    .registers 2

    .line 110
    iget-object v0, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->ewahIter:Lcom/googlecode/javaewah32/EWAHIterator32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/EWAHIterator32;->next()Lcom/googlecode/javaewah32/RunningLengthWord32;

    move-result-object v0

    return-object v0
.end method

.method private runningHasNext()Z
    .registers 3

    .line 94
    iget v0, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->position:I

    iget v1, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->runningLength:I

    if-ge v0, v1, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method private runningOffset()I
    .registers 3

    .line 137
    iget v0, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->runningLength:I

    iget v1, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->position:I

    sub-int/2addr v0, v1

    return v0
.end method

.method private setRLW(Lcom/googlecode/javaewah32/RunningLengthWord32;)V
    .registers 5

    .line 86
    iget v0, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->sizeInBits:I

    iget v1, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->position:I

    .line 87
    invoke-virtual {p1}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningLength()I

    move-result v2

    mul-int/lit8 v2, v2, 0x20

    add-int/2addr v1, v2

    .line 86
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->runningLength:I

    .line 88
    invoke-virtual {p1}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningBit()Z

    move-result v0

    iput-boolean v0, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->runningBit:Z

    .line 89
    iget-object v0, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->ewahIter:Lcom/googlecode/javaewah32/EWAHIterator32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/EWAHIterator32;->literalWords()I

    move-result v0

    iput v0, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->wordPosition:I

    .line 90
    invoke-virtual {p1}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getNumberOfLiteralWords()I

    move-result p1

    add-int/2addr v0, p1

    iput v0, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->wordLength:I

    return-void
.end method

.method private shiftWordMask()V
    .registers 4

    .line 149
    iget v0, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->word:I

    iget v1, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->wordMask:I

    not-int v2, v1

    and-int/2addr v0, v2

    iput v0, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->word:I

    shl-int/lit8 v0, v1, 0x1

    .line 150
    iput v0, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->wordMask:I

    return-void
.end method

.method private updateNext()V
    .registers 3

    .line 114
    invoke-direct {p0}, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->runningHasNext()Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 115
    iget-object v0, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->nextBit:Ljava/lang/Boolean;

    if-eqz v0, :cond_12

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iget-boolean v1, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->runningBit:Z

    if-ne v0, v1, :cond_57

    .line 116
    :cond_12
    iget-boolean v0, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->runningBit:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->nextBit:Ljava/lang/Boolean;

    .line 117
    invoke-direct {p0}, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->runningOffset()I

    move-result v0

    .line 118
    iget v1, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->nextLength:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->nextLength:I

    .line 119
    invoke-direct {p0, v0}, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->movePosition(I)V

    .line 120
    invoke-direct {p0}, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->updateNext()V

    goto :goto_57

    .line 122
    :cond_2a
    invoke-direct {p0}, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->literalHasNext()Z

    move-result v0

    if-eqz v0, :cond_54

    .line 123
    invoke-direct {p0}, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->currentWordBit()Z

    move-result v0

    .line 124
    iget-object v1, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->nextBit:Ljava/lang/Boolean;

    if-eqz v1, :cond_3e

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-ne v1, v0, :cond_57

    .line 125
    :cond_3e
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->nextBit:Ljava/lang/Boolean;

    .line 126
    iget v0, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->nextLength:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->nextLength:I

    .line 127
    invoke-direct {p0, v1}, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->movePosition(I)V

    .line 128
    invoke-direct {p0}, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->shiftWordMask()V

    .line 129
    invoke-direct {p0}, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->updateNext()V

    goto :goto_57

    .line 132
    :cond_54
    invoke-direct {p0}, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->moveToNextRLW()Z

    :cond_57
    :goto_57
    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 2

    .line 44
    iget-boolean v0, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->hasNext:Z

    return v0
.end method

.method public move()V
    .registers 2

    .line 59
    iget v0, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->nextLength:I

    invoke-virtual {p0, v0}, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->move(I)V

    return-void
.end method

.method public move(I)V
    .registers 3

    .line 64
    iget v0, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->nextLength:I

    sub-int/2addr v0, p1

    iput v0, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->nextLength:I

    if-gtz v0, :cond_19

    :cond_7
    const/4 p1, 0x0

    .line 67
    iput-object p1, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->nextBit:Ljava/lang/Boolean;

    .line 68
    invoke-direct {p0}, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->updateNext()V

    .line 69
    invoke-direct {p0}, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->moveToNextRLW()Z

    move-result p1

    iput-boolean p1, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->hasNext:Z

    .line 70
    iget v0, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->nextLength:I

    if-gtz v0, :cond_19

    if-nez p1, :cond_7

    :cond_19
    return-void
.end method

.method public nextBit()Z
    .registers 2

    .line 49
    iget-object v0, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->nextBit:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public nextLength()I
    .registers 2

    .line 54
    iget v0, p0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;->nextLength:I

    return v0
.end method
