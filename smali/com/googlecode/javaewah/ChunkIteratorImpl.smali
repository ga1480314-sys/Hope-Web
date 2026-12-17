###### Class com.googlecode.javaewah.ChunkIteratorImpl (com.googlecode.javaewah.ChunkIteratorImpl)
.class final Lcom/googlecode/javaewah/ChunkIteratorImpl;
.super Ljava/lang/Object;
.source "ChunkIteratorImpl.java"

# interfaces
.implements Lcom/googlecode/javaewah/ChunkIterator;


# instance fields
.field private final buffer:Lcom/googlecode/javaewah/Buffer;

.field private final ewahIter:Lcom/googlecode/javaewah/EWAHIterator;

.field private hasNext:Z

.field private nextBit:Ljava/lang/Boolean;

.field private nextLength:I

.field private position:I

.field private runningBit:Z

.field private runningLength:I

.field private final sizeInBits:I

.field private word:J

.field private wordLength:I

.field private wordMask:J

.field private wordPosition:I


# direct methods
.method constructor <init>(Lcom/googlecode/javaewah/EWAHIterator;I)V
    .registers 3

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->ewahIter:Lcom/googlecode/javaewah/EWAHIterator;

    .line 35
    iput p2, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->sizeInBits:I

    .line 36
    invoke-virtual {p1}, Lcom/googlecode/javaewah/EWAHIterator;->buffer()Lcom/googlecode/javaewah/Buffer;

    move-result-object p1

    iput-object p1, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->buffer:Lcom/googlecode/javaewah/Buffer;

    .line 37
    invoke-direct {p0}, Lcom/googlecode/javaewah/ChunkIteratorImpl;->moveToNextRLW()Z

    move-result p1

    iput-boolean p1, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->hasNext:Z

    return-void
.end method

.method private currentWordBit()Z
    .registers 5

    .line 143
    iget-wide v0, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->word:J

    iget-wide v2, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->wordMask:J

    and-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_d

    const/4 v0, 0x1

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :goto_e
    return v0
.end method

.method private hasNextRLW()Z
    .registers 2

    .line 104
    iget-object v0, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->ewahIter:Lcom/googlecode/javaewah/EWAHIterator;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/EWAHIterator;->hasNext()Z

    move-result v0

    return v0
.end method

.method private literalHasNext()Z
    .registers 7

    .line 96
    :goto_0
    iget-wide v0, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->word:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_25

    iget-wide v4, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->wordMask:J

    cmp-long v4, v4, v2

    if-nez v4, :cond_25

    iget v4, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->wordPosition:I

    iget v5, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->wordLength:I

    if-ge v4, v5, :cond_25

    .line 97
    iget-object v0, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->buffer:Lcom/googlecode/javaewah/Buffer;

    add-int/lit8 v1, v4, 0x1

    iput v1, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->wordPosition:I

    invoke-interface {v0, v4}, Lcom/googlecode/javaewah/Buffer;->getWord(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->word:J

    const-wide/16 v0, 0x1

    .line 98
    iput-wide v0, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->wordMask:J

    goto :goto_0

    :cond_25
    cmp-long v0, v0, v2

    if-nez v0, :cond_35

    .line 100
    iget-wide v0, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->wordMask:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_35

    invoke-direct {p0}, Lcom/googlecode/javaewah/ChunkIteratorImpl;->hasNextRLW()Z

    move-result v0

    if-nez v0, :cond_3d

    :cond_35
    iget v0, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->position:I

    iget v1, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->sizeInBits:I

    if-ge v0, v1, :cond_3d

    const/4 v0, 0x1

    goto :goto_3e

    :cond_3d
    const/4 v0, 0x0

    :goto_3e
    return v0
.end method

.method private movePosition(I)V
    .registers 3

    .line 139
    iget v0, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->position:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->position:I

    return-void
.end method

.method private moveToNextRLW()Z
    .registers 3

    .line 73
    :goto_0
    invoke-direct {p0}, Lcom/googlecode/javaewah/ChunkIteratorImpl;->runningHasNext()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_25

    invoke-direct {p0}, Lcom/googlecode/javaewah/ChunkIteratorImpl;->literalHasNext()Z

    move-result v0

    if-nez v0, :cond_25

    .line 74
    invoke-direct {p0}, Lcom/googlecode/javaewah/ChunkIteratorImpl;->hasNextRLW()Z

    move-result v0

    if-nez v0, :cond_1a

    .line 75
    iget-object v0, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->nextBit:Ljava/lang/Boolean;

    if-eqz v0, :cond_18

    goto :goto_19

    :cond_18
    const/4 v1, 0x0

    :goto_19
    return v1

    .line 77
    :cond_1a
    invoke-direct {p0}, Lcom/googlecode/javaewah/ChunkIteratorImpl;->nextRLW()Lcom/googlecode/javaewah/RunningLengthWord;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/googlecode/javaewah/ChunkIteratorImpl;->setRLW(Lcom/googlecode/javaewah/RunningLengthWord;)V

    .line 78
    invoke-direct {p0}, Lcom/googlecode/javaewah/ChunkIteratorImpl;->updateNext()V

    goto :goto_0

    :cond_25
    return v1
.end method

.method private nextRLW()Lcom/googlecode/javaewah/RunningLengthWord;
    .registers 2

    .line 108
    iget-object v0, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->ewahIter:Lcom/googlecode/javaewah/EWAHIterator;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/EWAHIterator;->next()Lcom/googlecode/javaewah/RunningLengthWord;

    move-result-object v0

    return-object v0
.end method

.method private runningHasNext()Z
    .registers 3

    .line 92
    iget v0, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->position:I

    iget v1, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->runningLength:I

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

    .line 135
    iget v0, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->runningLength:I

    iget v1, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->position:I

    sub-int/2addr v0, v1

    return v0
.end method

.method private setRLW(Lcom/googlecode/javaewah/RunningLengthWord;)V
    .registers 6

    .line 84
    iget v0, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->sizeInBits:I

    iget v1, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->position:I

    .line 85
    invoke-virtual {p1}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningLength()J

    move-result-wide v2

    long-to-int v2, v2

    mul-int/lit8 v2, v2, 0x40

    add-int/2addr v1, v2

    .line 84
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->runningLength:I

    .line 86
    invoke-virtual {p1}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningBit()Z

    move-result v0

    iput-boolean v0, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->runningBit:Z

    .line 87
    iget-object v0, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->ewahIter:Lcom/googlecode/javaewah/EWAHIterator;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/EWAHIterator;->literalWords()I

    move-result v0

    iput v0, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->wordPosition:I

    .line 88
    invoke-virtual {p1}, Lcom/googlecode/javaewah/RunningLengthWord;->getNumberOfLiteralWords()I

    move-result p1

    add-int/2addr v0, p1

    iput v0, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->wordLength:I

    return-void
.end method

.method private shiftWordMask()V
    .registers 7

    .line 147
    iget-wide v0, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->word:J

    iget-wide v2, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->wordMask:J

    not-long v4, v2

    and-long/2addr v0, v4

    iput-wide v0, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->word:J

    const/4 v0, 0x1

    shl-long v0, v2, v0

    .line 148
    iput-wide v0, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->wordMask:J

    return-void
.end method

.method private updateNext()V
    .registers 3

    .line 112
    invoke-direct {p0}, Lcom/googlecode/javaewah/ChunkIteratorImpl;->runningHasNext()Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 113
    iget-object v0, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->nextBit:Ljava/lang/Boolean;

    if-eqz v0, :cond_12

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iget-boolean v1, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->runningBit:Z

    if-ne v0, v1, :cond_57

    .line 114
    :cond_12
    iget-boolean v0, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->runningBit:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->nextBit:Ljava/lang/Boolean;

    .line 115
    invoke-direct {p0}, Lcom/googlecode/javaewah/ChunkIteratorImpl;->runningOffset()I

    move-result v0

    .line 116
    iget v1, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->nextLength:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->nextLength:I

    .line 117
    invoke-direct {p0, v0}, Lcom/googlecode/javaewah/ChunkIteratorImpl;->movePosition(I)V

    .line 118
    invoke-direct {p0}, Lcom/googlecode/javaewah/ChunkIteratorImpl;->updateNext()V

    goto :goto_57

    .line 120
    :cond_2a
    invoke-direct {p0}, Lcom/googlecode/javaewah/ChunkIteratorImpl;->literalHasNext()Z

    move-result v0

    if-eqz v0, :cond_54

    .line 121
    invoke-direct {p0}, Lcom/googlecode/javaewah/ChunkIteratorImpl;->currentWordBit()Z

    move-result v0

    .line 122
    iget-object v1, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->nextBit:Ljava/lang/Boolean;

    if-eqz v1, :cond_3e

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-ne v1, v0, :cond_57

    .line 123
    :cond_3e
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->nextBit:Ljava/lang/Boolean;

    .line 124
    iget v0, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->nextLength:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->nextLength:I

    .line 125
    invoke-direct {p0, v1}, Lcom/googlecode/javaewah/ChunkIteratorImpl;->movePosition(I)V

    .line 126
    invoke-direct {p0}, Lcom/googlecode/javaewah/ChunkIteratorImpl;->shiftWordMask()V

    .line 127
    invoke-direct {p0}, Lcom/googlecode/javaewah/ChunkIteratorImpl;->updateNext()V

    goto :goto_57

    .line 130
    :cond_54
    invoke-direct {p0}, Lcom/googlecode/javaewah/ChunkIteratorImpl;->moveToNextRLW()Z

    :cond_57
    :goto_57
    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 2

    .line 42
    iget-boolean v0, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->hasNext:Z

    return v0
.end method

.method public move()V
    .registers 2

    .line 57
    iget v0, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->nextLength:I

    invoke-virtual {p0, v0}, Lcom/googlecode/javaewah/ChunkIteratorImpl;->move(I)V

    return-void
.end method

.method public move(I)V
    .registers 3

    .line 62
    iget v0, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->nextLength:I

    sub-int/2addr v0, p1

    iput v0, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->nextLength:I

    if-gtz v0, :cond_19

    :cond_7
    const/4 p1, 0x0

    .line 65
    iput-object p1, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->nextBit:Ljava/lang/Boolean;

    .line 66
    invoke-direct {p0}, Lcom/googlecode/javaewah/ChunkIteratorImpl;->updateNext()V

    .line 67
    invoke-direct {p0}, Lcom/googlecode/javaewah/ChunkIteratorImpl;->moveToNextRLW()Z

    move-result p1

    iput-boolean p1, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->hasNext:Z

    .line 68
    iget v0, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->nextLength:I

    if-gtz v0, :cond_19

    if-nez p1, :cond_7

    :cond_19
    return-void
.end method

.method public nextBit()Z
    .registers 2

    .line 47
    iget-object v0, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->nextBit:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public nextLength()I
    .registers 2

    .line 52
    iget v0, p0, Lcom/googlecode/javaewah/ChunkIteratorImpl;->nextLength:I

    return v0
.end method
