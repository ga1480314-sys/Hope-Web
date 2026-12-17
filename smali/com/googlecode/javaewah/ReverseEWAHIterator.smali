###### Class com.googlecode.javaewah.ReverseEWAHIterator (com.googlecode.javaewah.ReverseEWAHIterator)
.class final Lcom/googlecode/javaewah/ReverseEWAHIterator;
.super Ljava/lang/Object;
.source "ReverseEWAHIterator.java"


# instance fields
.field private pointer:I

.field private positions:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field protected rlw:Lcom/googlecode/javaewah/RunningLengthWord;


# direct methods
.method public constructor <init>(Lcom/googlecode/javaewah/Buffer;)V
    .registers 4

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 24
    iput v0, p0, Lcom/googlecode/javaewah/ReverseEWAHIterator;->pointer:I

    .line 25
    new-instance v0, Lcom/googlecode/javaewah/RunningLengthWord;

    iget v1, p0, Lcom/googlecode/javaewah/ReverseEWAHIterator;->pointer:I

    invoke-direct {v0, p1, v1}, Lcom/googlecode/javaewah/RunningLengthWord;-><init>(Lcom/googlecode/javaewah/Buffer;I)V

    iput-object v0, p0, Lcom/googlecode/javaewah/ReverseEWAHIterator;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    .line 26
    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lcom/googlecode/javaewah/ReverseEWAHIterator;->positions:Ljava/util/Stack;

    .line 27
    invoke-interface {p1}, Lcom/googlecode/javaewah/Buffer;->sizeInWords()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/Stack;->ensureCapacity(I)V

    .line 28
    :goto_1d
    iget v0, p0, Lcom/googlecode/javaewah/ReverseEWAHIterator;->pointer:I

    invoke-interface {p1}, Lcom/googlecode/javaewah/Buffer;->sizeInWords()I

    move-result v1

    if-ge v0, v1, :cond_44

    .line 29
    iget-object v0, p0, Lcom/googlecode/javaewah/ReverseEWAHIterator;->positions:Ljava/util/Stack;

    iget v1, p0, Lcom/googlecode/javaewah/ReverseEWAHIterator;->pointer:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 30
    iget-object v0, p0, Lcom/googlecode/javaewah/ReverseEWAHIterator;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    iget v1, p0, Lcom/googlecode/javaewah/ReverseEWAHIterator;->pointer:I

    iput v1, v0, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    .line 31
    iget v0, p0, Lcom/googlecode/javaewah/ReverseEWAHIterator;->pointer:I

    iget-object v1, p0, Lcom/googlecode/javaewah/ReverseEWAHIterator;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    invoke-virtual {v1}, Lcom/googlecode/javaewah/RunningLengthWord;->getNumberOfLiteralWords()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/googlecode/javaewah/ReverseEWAHIterator;->pointer:I

    goto :goto_1d

    :cond_44
    return-void
.end method


# virtual methods
.method public buffer()Lcom/googlecode/javaewah/Buffer;
    .registers 2

    .line 41
    iget-object v0, p0, Lcom/googlecode/javaewah/ReverseEWAHIterator;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    iget-object v0, v0, Lcom/googlecode/javaewah/RunningLengthWord;->buffer:Lcom/googlecode/javaewah/Buffer;

    return-object v0
.end method

.method public hasPrevious()Z
    .registers 2

    .line 59
    iget-object v0, p0, Lcom/googlecode/javaewah/ReverseEWAHIterator;->positions:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public position()I
    .registers 2

    .line 50
    iget v0, p0, Lcom/googlecode/javaewah/ReverseEWAHIterator;->pointer:I

    return v0
.end method

.method public previous()Lcom/googlecode/javaewah/RunningLengthWord;
    .registers 3

    .line 68
    iget-object v0, p0, Lcom/googlecode/javaewah/ReverseEWAHIterator;->positions:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/googlecode/javaewah/ReverseEWAHIterator;->pointer:I

    .line 69
    iget-object v1, p0, Lcom/googlecode/javaewah/ReverseEWAHIterator;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    iput v0, v1, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    .line 70
    iget-object v0, p0, Lcom/googlecode/javaewah/ReverseEWAHIterator;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    return-object v0
.end method
