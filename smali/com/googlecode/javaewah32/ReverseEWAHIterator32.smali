###### Class com.googlecode.javaewah32.ReverseEWAHIterator32 (com.googlecode.javaewah32.ReverseEWAHIterator32)
.class final Lcom/googlecode/javaewah32/ReverseEWAHIterator32;
.super Ljava/lang/Object;
.source "ReverseEWAHIterator32.java"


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

.field protected rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;


# direct methods
.method public constructor <init>(Lcom/googlecode/javaewah32/Buffer32;)V
    .registers 4

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 25
    iput v0, p0, Lcom/googlecode/javaewah32/ReverseEWAHIterator32;->pointer:I

    .line 26
    new-instance v0, Lcom/googlecode/javaewah32/RunningLengthWord32;

    iget v1, p0, Lcom/googlecode/javaewah32/ReverseEWAHIterator32;->pointer:I

    invoke-direct {v0, p1, v1}, Lcom/googlecode/javaewah32/RunningLengthWord32;-><init>(Lcom/googlecode/javaewah32/Buffer32;I)V

    iput-object v0, p0, Lcom/googlecode/javaewah32/ReverseEWAHIterator32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    .line 27
    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lcom/googlecode/javaewah32/ReverseEWAHIterator32;->positions:Ljava/util/Stack;

    .line 28
    invoke-interface {p1}, Lcom/googlecode/javaewah32/Buffer32;->sizeInWords()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/Stack;->ensureCapacity(I)V

    .line 29
    :goto_1d
    iget v0, p0, Lcom/googlecode/javaewah32/ReverseEWAHIterator32;->pointer:I

    invoke-interface {p1}, Lcom/googlecode/javaewah32/Buffer32;->sizeInWords()I

    move-result v1

    if-ge v0, v1, :cond_44

    .line 30
    iget-object v0, p0, Lcom/googlecode/javaewah32/ReverseEWAHIterator32;->positions:Ljava/util/Stack;

    iget v1, p0, Lcom/googlecode/javaewah32/ReverseEWAHIterator32;->pointer:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 31
    iget-object v0, p0, Lcom/googlecode/javaewah32/ReverseEWAHIterator32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    iget v1, p0, Lcom/googlecode/javaewah32/ReverseEWAHIterator32;->pointer:I

    iput v1, v0, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    .line 32
    iget v0, p0, Lcom/googlecode/javaewah32/ReverseEWAHIterator32;->pointer:I

    iget-object v1, p0, Lcom/googlecode/javaewah32/ReverseEWAHIterator32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    invoke-virtual {v1}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/googlecode/javaewah32/ReverseEWAHIterator32;->pointer:I

    goto :goto_1d

    :cond_44
    return-void
.end method


# virtual methods
.method public buffer()Lcom/googlecode/javaewah32/Buffer32;
    .registers 2

    .line 42
    iget-object v0, p0, Lcom/googlecode/javaewah32/ReverseEWAHIterator32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    iget-object v0, v0, Lcom/googlecode/javaewah32/RunningLengthWord32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    return-object v0
.end method

.method public hasPrevious()Z
    .registers 2

    .line 60
    iget-object v0, p0, Lcom/googlecode/javaewah32/ReverseEWAHIterator32;->positions:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public position()I
    .registers 2

    .line 51
    iget v0, p0, Lcom/googlecode/javaewah32/ReverseEWAHIterator32;->pointer:I

    return v0
.end method

.method public previous()Lcom/googlecode/javaewah32/RunningLengthWord32;
    .registers 3

    .line 69
    iget-object v0, p0, Lcom/googlecode/javaewah32/ReverseEWAHIterator32;->positions:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/googlecode/javaewah32/ReverseEWAHIterator32;->pointer:I

    .line 70
    iget-object v1, p0, Lcom/googlecode/javaewah32/ReverseEWAHIterator32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    iput v0, v1, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    .line 71
    iget-object v0, p0, Lcom/googlecode/javaewah32/ReverseEWAHIterator32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    return-object v0
.end method
