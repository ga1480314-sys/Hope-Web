###### Class com.googlecode.javaewah32.IntIteratorOverIteratingRLW32 (com.googlecode.javaewah32.IntIteratorOverIteratingRLW32)
.class public Lcom/googlecode/javaewah32/IntIteratorOverIteratingRLW32;
.super Ljava/lang/Object;
.source "IntIteratorOverIteratingRLW32.java"

# interfaces
.implements Lcom/googlecode/javaewah/IntIterator;


# instance fields
.field private hasNext:Z

.field private literalPosition:I

.field final parent:Lcom/googlecode/javaewah32/IteratingRLW32;

.field private position:I

.field private runningLength:I

.field private word:I

.field private wordLength:I

.field private wordPosition:I


# direct methods
.method public constructor <init>(Lcom/googlecode/javaewah32/IteratingRLW32;)V
    .registers 2

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lcom/googlecode/javaewah32/IntIteratorOverIteratingRLW32;->parent:Lcom/googlecode/javaewah32/IteratingRLW32;

    const/4 p1, 0x0

    .line 30
    iput p1, p0, Lcom/googlecode/javaewah32/IntIteratorOverIteratingRLW32;->position:I

    .line 31
    invoke-direct {p0}, Lcom/googlecode/javaewah32/IntIteratorOverIteratingRLW32;->setupForCurrentRunningLengthWord()V

    .line 32
    invoke-direct {p0}, Lcom/googlecode/javaewah32/IntIteratorOverIteratingRLW32;->moveToNext()Z

    move-result p1

    iput-boolean p1, p0, Lcom/googlecode/javaewah32/IntIteratorOverIteratingRLW32;->hasNext:Z

    return-void
.end method

.method private literalHasNext()Z
    .registers 4

    .line 84
    :goto_0
    iget v0, p0, Lcom/googlecode/javaewah32/IntIteratorOverIteratingRLW32;->word:I

    if-nez v0, :cond_1f

    iget v1, p0, Lcom/googlecode/javaewah32/IntIteratorOverIteratingRLW32;->wordPosition:I

    iget v2, p0, Lcom/googlecode/javaewah32/IntIteratorOverIteratingRLW32;->wordLength:I

    if-ge v1, v2, :cond_1f

    .line 85
    iget-object v0, p0, Lcom/googlecode/javaewah32/IntIteratorOverIteratingRLW32;->parent:Lcom/googlecode/javaewah32/IteratingRLW32;

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/googlecode/javaewah32/IntIteratorOverIteratingRLW32;->wordPosition:I

    invoke-interface {v0, v1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getLiteralWordAt(I)I

    move-result v0

    iput v0, p0, Lcom/googlecode/javaewah32/IntIteratorOverIteratingRLW32;->word:I

    .line 86
    iget v0, p0, Lcom/googlecode/javaewah32/IntIteratorOverIteratingRLW32;->position:I

    iput v0, p0, Lcom/googlecode/javaewah32/IntIteratorOverIteratingRLW32;->literalPosition:I

    add-int/lit8 v0, v0, 0x20

    .line 87
    iput v0, p0, Lcom/googlecode/javaewah32/IntIteratorOverIteratingRLW32;->position:I

    goto :goto_0

    :cond_1f
    if-eqz v0, :cond_23

    const/4 v0, 0x1

    goto :goto_24

    :cond_23
    const/4 v0, 0x0

    :goto_24
    return v0
.end method

.method private moveToNext()Z
    .registers 2

    .line 40
    :goto_0
    invoke-direct {p0}, Lcom/googlecode/javaewah32/IntIteratorOverIteratingRLW32;->runningHasNext()Z

    move-result v0

    if-nez v0, :cond_1a

    invoke-direct {p0}, Lcom/googlecode/javaewah32/IntIteratorOverIteratingRLW32;->literalHasNext()Z

    move-result v0

    if-nez v0, :cond_1a

    .line 41
    iget-object v0, p0, Lcom/googlecode/javaewah32/IntIteratorOverIteratingRLW32;->parent:Lcom/googlecode/javaewah32/IteratingRLW32;

    invoke-interface {v0}, Lcom/googlecode/javaewah32/IteratingRLW32;->next()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 42
    invoke-direct {p0}, Lcom/googlecode/javaewah32/IntIteratorOverIteratingRLW32;->setupForCurrentRunningLengthWord()V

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

    .line 80
    iget v0, p0, Lcom/googlecode/javaewah32/IntIteratorOverIteratingRLW32;->position:I

    iget v1, p0, Lcom/googlecode/javaewah32/IntIteratorOverIteratingRLW32;->runningLength:I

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

    .line 69
    iget-object v0, p0, Lcom/googlecode/javaewah32/IntIteratorOverIteratingRLW32;->parent:Lcom/googlecode/javaewah32/IteratingRLW32;

    .line 70
    invoke-interface {v0}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result v0

    mul-int/lit8 v0, v0, 0x20

    iget v1, p0, Lcom/googlecode/javaewah32/IntIteratorOverIteratingRLW32;->position:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/googlecode/javaewah32/IntIteratorOverIteratingRLW32;->runningLength:I

    .line 72
    iget-object v0, p0, Lcom/googlecode/javaewah32/IntIteratorOverIteratingRLW32;->parent:Lcom/googlecode/javaewah32/IteratingRLW32;

    invoke-interface {v0}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningBit()Z

    move-result v0

    if-nez v0, :cond_19

    .line 73
    iget v0, p0, Lcom/googlecode/javaewah32/IntIteratorOverIteratingRLW32;->runningLength:I

    iput v0, p0, Lcom/googlecode/javaewah32/IntIteratorOverIteratingRLW32;->position:I

    :cond_19
    const/4 v0, 0x0

    .line 75
    iput v0, p0, Lcom/googlecode/javaewah32/IntIteratorOverIteratingRLW32;->wordPosition:I

    .line 76
    iget-object v0, p0, Lcom/googlecode/javaewah32/IntIteratorOverIteratingRLW32;->parent:Lcom/googlecode/javaewah32/IteratingRLW32;

    invoke-interface {v0}, Lcom/googlecode/javaewah32/IteratingRLW32;->getNumberOfLiteralWords()I

    move-result v0

    iput v0, p0, Lcom/googlecode/javaewah32/IntIteratorOverIteratingRLW32;->wordLength:I

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 2

    .line 51
    iget-boolean v0, p0, Lcom/googlecode/javaewah32/IntIteratorOverIteratingRLW32;->hasNext:Z

    return v0
.end method

.method public final next()I
    .registers 4

    .line 57
    invoke-direct {p0}, Lcom/googlecode/javaewah32/IntIteratorOverIteratingRLW32;->runningHasNext()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 58
    iget v0, p0, Lcom/googlecode/javaewah32/IntIteratorOverIteratingRLW32;->position:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/googlecode/javaewah32/IntIteratorOverIteratingRLW32;->position:I

    goto :goto_20

    .line 60
    :cond_d
    iget v0, p0, Lcom/googlecode/javaewah32/IntIteratorOverIteratingRLW32;->word:I

    neg-int v1, v0

    and-int/2addr v0, v1

    .line 61
    iget v1, p0, Lcom/googlecode/javaewah32/IntIteratorOverIteratingRLW32;->literalPosition:I

    add-int/lit8 v2, v0, -0x1

    invoke-static {v2}, Ljava/lang/Integer;->bitCount(I)I

    move-result v2

    add-int/2addr v1, v2

    .line 62
    iget v2, p0, Lcom/googlecode/javaewah32/IntIteratorOverIteratingRLW32;->word:I

    xor-int/2addr v0, v2

    iput v0, p0, Lcom/googlecode/javaewah32/IntIteratorOverIteratingRLW32;->word:I

    move v0, v1

    .line 64
    :goto_20
    invoke-direct {p0}, Lcom/googlecode/javaewah32/IntIteratorOverIteratingRLW32;->moveToNext()Z

    move-result v1

    iput-boolean v1, p0, Lcom/googlecode/javaewah32/IntIteratorOverIteratingRLW32;->hasNext:Z

    return v0
.end method
