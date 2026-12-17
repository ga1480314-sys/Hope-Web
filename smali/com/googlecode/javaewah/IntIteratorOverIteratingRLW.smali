###### Class com.googlecode.javaewah.IntIteratorOverIteratingRLW (com.googlecode.javaewah.IntIteratorOverIteratingRLW)
.class public Lcom/googlecode/javaewah/IntIteratorOverIteratingRLW;
.super Ljava/lang/Object;
.source "IntIteratorOverIteratingRLW.java"

# interfaces
.implements Lcom/googlecode/javaewah/IntIterator;


# instance fields
.field private hasNext:Z

.field private literalPosition:I

.field final parent:Lcom/googlecode/javaewah/IteratingRLW;

.field private position:I

.field private runningLength:I

.field private word:J

.field private wordLength:I

.field private wordPosition:I


# direct methods
.method public constructor <init>(Lcom/googlecode/javaewah/IteratingRLW;)V
    .registers 2

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, Lcom/googlecode/javaewah/IntIteratorOverIteratingRLW;->parent:Lcom/googlecode/javaewah/IteratingRLW;

    const/4 p1, 0x0

    .line 28
    iput p1, p0, Lcom/googlecode/javaewah/IntIteratorOverIteratingRLW;->position:I

    .line 29
    invoke-direct {p0}, Lcom/googlecode/javaewah/IntIteratorOverIteratingRLW;->setupForCurrentRunningLengthWord()V

    .line 30
    invoke-direct {p0}, Lcom/googlecode/javaewah/IntIteratorOverIteratingRLW;->moveToNext()Z

    move-result p1

    iput-boolean p1, p0, Lcom/googlecode/javaewah/IntIteratorOverIteratingRLW;->hasNext:Z

    return-void
.end method

.method private literalHasNext()Z
    .registers 7

    .line 81
    :goto_0
    iget-wide v0, p0, Lcom/googlecode/javaewah/IntIteratorOverIteratingRLW;->word:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_23

    iget v4, p0, Lcom/googlecode/javaewah/IntIteratorOverIteratingRLW;->wordPosition:I

    iget v5, p0, Lcom/googlecode/javaewah/IntIteratorOverIteratingRLW;->wordLength:I

    if-ge v4, v5, :cond_23

    .line 82
    iget-object v0, p0, Lcom/googlecode/javaewah/IntIteratorOverIteratingRLW;->parent:Lcom/googlecode/javaewah/IteratingRLW;

    add-int/lit8 v1, v4, 0x1

    iput v1, p0, Lcom/googlecode/javaewah/IntIteratorOverIteratingRLW;->wordPosition:I

    invoke-interface {v0, v4}, Lcom/googlecode/javaewah/IteratingRLW;->getLiteralWordAt(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/googlecode/javaewah/IntIteratorOverIteratingRLW;->word:J

    .line 83
    iget v0, p0, Lcom/googlecode/javaewah/IntIteratorOverIteratingRLW;->position:I

    iput v0, p0, Lcom/googlecode/javaewah/IntIteratorOverIteratingRLW;->literalPosition:I

    add-int/lit8 v0, v0, 0x40

    .line 84
    iput v0, p0, Lcom/googlecode/javaewah/IntIteratorOverIteratingRLW;->position:I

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

.method private moveToNext()Z
    .registers 2

    .line 38
    :goto_0
    invoke-direct {p0}, Lcom/googlecode/javaewah/IntIteratorOverIteratingRLW;->runningHasNext()Z

    move-result v0

    if-nez v0, :cond_1a

    invoke-direct {p0}, Lcom/googlecode/javaewah/IntIteratorOverIteratingRLW;->literalHasNext()Z

    move-result v0

    if-nez v0, :cond_1a

    .line 39
    iget-object v0, p0, Lcom/googlecode/javaewah/IntIteratorOverIteratingRLW;->parent:Lcom/googlecode/javaewah/IteratingRLW;

    invoke-interface {v0}, Lcom/googlecode/javaewah/IteratingRLW;->next()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 40
    invoke-direct {p0}, Lcom/googlecode/javaewah/IntIteratorOverIteratingRLW;->setupForCurrentRunningLengthWord()V

    goto :goto_0

    :cond_18
    const/4 v0, 0x0

    return v0

    :cond_1a
    const/4 v0, 0x1

    return v0
.end method

.method private runningHasNext()Z
    .registers 3

    .line 77
    iget v0, p0, Lcom/googlecode/javaewah/IntIteratorOverIteratingRLW;->position:I

    iget v1, p0, Lcom/googlecode/javaewah/IntIteratorOverIteratingRLW;->runningLength:I

    if-ge v0, v1, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method private setupForCurrentRunningLengthWord()V
    .registers 3

    .line 67
    iget-object v0, p0, Lcom/googlecode/javaewah/IntIteratorOverIteratingRLW;->parent:Lcom/googlecode/javaewah/IteratingRLW;

    invoke-interface {v0}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v0

    long-to-int v0, v0

    mul-int/lit8 v0, v0, 0x40

    iget v1, p0, Lcom/googlecode/javaewah/IntIteratorOverIteratingRLW;->position:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/googlecode/javaewah/IntIteratorOverIteratingRLW;->runningLength:I

    .line 69
    iget-object v0, p0, Lcom/googlecode/javaewah/IntIteratorOverIteratingRLW;->parent:Lcom/googlecode/javaewah/IteratingRLW;

    invoke-interface {v0}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningBit()Z

    move-result v0

    if-nez v0, :cond_1a

    .line 70
    iget v0, p0, Lcom/googlecode/javaewah/IntIteratorOverIteratingRLW;->runningLength:I

    iput v0, p0, Lcom/googlecode/javaewah/IntIteratorOverIteratingRLW;->position:I

    :cond_1a
    const/4 v0, 0x0

    .line 72
    iput v0, p0, Lcom/googlecode/javaewah/IntIteratorOverIteratingRLW;->wordPosition:I

    .line 73
    iget-object v0, p0, Lcom/googlecode/javaewah/IntIteratorOverIteratingRLW;->parent:Lcom/googlecode/javaewah/IteratingRLW;

    invoke-interface {v0}, Lcom/googlecode/javaewah/IteratingRLW;->getNumberOfLiteralWords()I

    move-result v0

    iput v0, p0, Lcom/googlecode/javaewah/IntIteratorOverIteratingRLW;->wordLength:I

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 2

    .line 49
    iget-boolean v0, p0, Lcom/googlecode/javaewah/IntIteratorOverIteratingRLW;->hasNext:Z

    return v0
.end method

.method public final next()I
    .registers 6

    .line 55
    invoke-direct {p0}, Lcom/googlecode/javaewah/IntIteratorOverIteratingRLW;->runningHasNext()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 56
    iget v0, p0, Lcom/googlecode/javaewah/IntIteratorOverIteratingRLW;->position:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/googlecode/javaewah/IntIteratorOverIteratingRLW;->position:I

    goto :goto_22

    .line 58
    :cond_d
    iget-wide v0, p0, Lcom/googlecode/javaewah/IntIteratorOverIteratingRLW;->word:J

    neg-long v2, v0

    and-long/2addr v0, v2

    .line 59
    iget v2, p0, Lcom/googlecode/javaewah/IntIteratorOverIteratingRLW;->literalPosition:I

    const-wide/16 v3, 0x1

    sub-long v3, v0, v3

    invoke-static {v3, v4}, Ljava/lang/Long;->bitCount(J)I

    move-result v3

    add-int/2addr v2, v3

    .line 60
    iget-wide v3, p0, Lcom/googlecode/javaewah/IntIteratorOverIteratingRLW;->word:J

    xor-long/2addr v0, v3

    iput-wide v0, p0, Lcom/googlecode/javaewah/IntIteratorOverIteratingRLW;->word:J

    move v0, v2

    .line 62
    :goto_22
    invoke-direct {p0}, Lcom/googlecode/javaewah/IntIteratorOverIteratingRLW;->moveToNext()Z

    move-result v1

    iput-boolean v1, p0, Lcom/googlecode/javaewah/IntIteratorOverIteratingRLW;->hasNext:Z

    return v0
.end method
