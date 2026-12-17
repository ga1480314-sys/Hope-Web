###### Class com.googlecode.javaewah.EWAHIterator (com.googlecode.javaewah.EWAHIterator)
.class public final Lcom/googlecode/javaewah/EWAHIterator;
.super Ljava/lang/Object;
.source "EWAHIterator.java"

# interfaces
.implements Ljava/lang/Cloneable;


# instance fields
.field private pointer:I

.field final rlw:Lcom/googlecode/javaewah/RunningLengthWord;

.field private final size:I


# direct methods
.method private constructor <init>(ILcom/googlecode/javaewah/RunningLengthWord;I)V
    .registers 4

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput p1, p0, Lcom/googlecode/javaewah/EWAHIterator;->pointer:I

    .line 30
    iput-object p2, p0, Lcom/googlecode/javaewah/EWAHIterator;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    .line 31
    iput p3, p0, Lcom/googlecode/javaewah/EWAHIterator;->size:I

    return-void
.end method

.method public constructor <init>(Lcom/googlecode/javaewah/Buffer;)V
    .registers 4

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Lcom/googlecode/javaewah/RunningLengthWord;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/googlecode/javaewah/RunningLengthWord;-><init>(Lcom/googlecode/javaewah/Buffer;I)V

    iput-object v0, p0, Lcom/googlecode/javaewah/EWAHIterator;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    .line 24
    invoke-interface {p1}, Lcom/googlecode/javaewah/Buffer;->sizeInWords()I

    move-result p1

    iput p1, p0, Lcom/googlecode/javaewah/EWAHIterator;->size:I

    .line 25
    iput v1, p0, Lcom/googlecode/javaewah/EWAHIterator;->pointer:I

    return-void
.end method

.method public static getEWAHIterator(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHIterator;
    .registers 1

    .line 41
    invoke-virtual {p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->getEWAHIterator()Lcom/googlecode/javaewah/EWAHIterator;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public buffer()Lcom/googlecode/javaewah/Buffer;
    .registers 2

    .line 50
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHIterator;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    iget-object v0, v0, Lcom/googlecode/javaewah/RunningLengthWord;->buffer:Lcom/googlecode/javaewah/Buffer;

    return-object v0
.end method

.method public clone()Lcom/googlecode/javaewah/EWAHIterator;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 85
    new-instance v0, Lcom/googlecode/javaewah/EWAHIterator;

    iget v1, p0, Lcom/googlecode/javaewah/EWAHIterator;->pointer:I

    iget-object v2, p0, Lcom/googlecode/javaewah/EWAHIterator;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    invoke-virtual {v2}, Lcom/googlecode/javaewah/RunningLengthWord;->clone()Lcom/googlecode/javaewah/RunningLengthWord;

    move-result-object v2

    iget v3, p0, Lcom/googlecode/javaewah/EWAHIterator;->size:I

    invoke-direct {v0, v1, v2, v3}, Lcom/googlecode/javaewah/EWAHIterator;-><init>(ILcom/googlecode/javaewah/RunningLengthWord;I)V

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 15
    invoke-virtual {p0}, Lcom/googlecode/javaewah/EWAHIterator;->clone()Lcom/googlecode/javaewah/EWAHIterator;

    move-result-object v0

    return-object v0
.end method

.method public hasNext()Z
    .registers 3

    .line 69
    iget v0, p0, Lcom/googlecode/javaewah/EWAHIterator;->pointer:I

    iget v1, p0, Lcom/googlecode/javaewah/EWAHIterator;->size:I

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

    .line 60
    iget v0, p0, Lcom/googlecode/javaewah/EWAHIterator;->pointer:I

    iget-object v1, p0, Lcom/googlecode/javaewah/EWAHIterator;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    invoke-virtual {v1}, Lcom/googlecode/javaewah/RunningLengthWord;->getNumberOfLiteralWords()I

    move-result v1

    sub-int/2addr v0, v1

    return v0
.end method

.method public next()Lcom/googlecode/javaewah/RunningLengthWord;
    .registers 3

    .line 78
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHIterator;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    iget v1, p0, Lcom/googlecode/javaewah/EWAHIterator;->pointer:I

    iput v1, v0, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    .line 79
    iget v0, p0, Lcom/googlecode/javaewah/EWAHIterator;->pointer:I

    iget-object v1, p0, Lcom/googlecode/javaewah/EWAHIterator;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    invoke-virtual {v1}, Lcom/googlecode/javaewah/RunningLengthWord;->getNumberOfLiteralWords()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/googlecode/javaewah/EWAHIterator;->pointer:I

    .line 80
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHIterator;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    return-object v0
.end method
