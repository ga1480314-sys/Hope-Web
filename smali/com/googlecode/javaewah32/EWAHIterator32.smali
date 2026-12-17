###### Class com.googlecode.javaewah32.EWAHIterator32 (com.googlecode.javaewah32.EWAHIterator32)
.class public final Lcom/googlecode/javaewah32/EWAHIterator32;
.super Ljava/lang/Object;
.source "EWAHIterator32.java"

# interfaces
.implements Ljava/lang/Cloneable;


# instance fields
.field private pointer:I

.field final rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

.field private final size:I


# direct methods
.method private constructor <init>(ILcom/googlecode/javaewah32/RunningLengthWord32;I)V
    .registers 4

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput p1, p0, Lcom/googlecode/javaewah32/EWAHIterator32;->pointer:I

    .line 31
    iput-object p2, p0, Lcom/googlecode/javaewah32/EWAHIterator32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    .line 32
    iput p3, p0, Lcom/googlecode/javaewah32/EWAHIterator32;->size:I

    return-void
.end method

.method public constructor <init>(Lcom/googlecode/javaewah32/Buffer32;)V
    .registers 4

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    new-instance v0, Lcom/googlecode/javaewah32/RunningLengthWord32;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/googlecode/javaewah32/RunningLengthWord32;-><init>(Lcom/googlecode/javaewah32/Buffer32;I)V

    iput-object v0, p0, Lcom/googlecode/javaewah32/EWAHIterator32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    .line 25
    invoke-interface {p1}, Lcom/googlecode/javaewah32/Buffer32;->sizeInWords()I

    move-result p1

    iput p1, p0, Lcom/googlecode/javaewah32/EWAHIterator32;->size:I

    .line 26
    iput v1, p0, Lcom/googlecode/javaewah32/EWAHIterator32;->pointer:I

    return-void
.end method

.method public static getEWAHIterator(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)Lcom/googlecode/javaewah32/EWAHIterator32;
    .registers 1

    .line 43
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->getEWAHIterator()Lcom/googlecode/javaewah32/EWAHIterator32;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public buffer()Lcom/googlecode/javaewah32/Buffer32;
    .registers 2

    .line 52
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHIterator32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    iget-object v0, v0, Lcom/googlecode/javaewah32/RunningLengthWord32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    return-object v0
.end method

.method public clone()Lcom/googlecode/javaewah32/EWAHIterator32;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 87
    new-instance v0, Lcom/googlecode/javaewah32/EWAHIterator32;

    iget v1, p0, Lcom/googlecode/javaewah32/EWAHIterator32;->pointer:I

    iget-object v2, p0, Lcom/googlecode/javaewah32/EWAHIterator32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    invoke-virtual {v2}, Lcom/googlecode/javaewah32/RunningLengthWord32;->clone()Lcom/googlecode/javaewah32/RunningLengthWord32;

    move-result-object v2

    iget v3, p0, Lcom/googlecode/javaewah32/EWAHIterator32;->size:I

    invoke-direct {v0, v1, v2, v3}, Lcom/googlecode/javaewah32/EWAHIterator32;-><init>(ILcom/googlecode/javaewah32/RunningLengthWord32;I)V

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 16
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/EWAHIterator32;->clone()Lcom/googlecode/javaewah32/EWAHIterator32;

    move-result-object v0

    return-object v0
.end method

.method public hasNext()Z
    .registers 3

    .line 71
    iget v0, p0, Lcom/googlecode/javaewah32/EWAHIterator32;->pointer:I

    iget v1, p0, Lcom/googlecode/javaewah32/EWAHIterator32;->size:I

    if-ge v0, v1, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public literalWords()I
    .registers 3

    .line 62
    iget v0, p0, Lcom/googlecode/javaewah32/EWAHIterator32;->pointer:I

    iget-object v1, p0, Lcom/googlecode/javaewah32/EWAHIterator32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    invoke-virtual {v1}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v1

    sub-int/2addr v0, v1

    return v0
.end method

.method public next()Lcom/googlecode/javaewah32/RunningLengthWord32;
    .registers 3

    .line 80
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHIterator32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    iget v1, p0, Lcom/googlecode/javaewah32/EWAHIterator32;->pointer:I

    iput v1, v0, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    .line 81
    iget v0, p0, Lcom/googlecode/javaewah32/EWAHIterator32;->pointer:I

    iget-object v1, p0, Lcom/googlecode/javaewah32/EWAHIterator32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    invoke-virtual {v1}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/googlecode/javaewah32/EWAHIterator32;->pointer:I

    .line 82
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHIterator32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    return-object v0
.end method
