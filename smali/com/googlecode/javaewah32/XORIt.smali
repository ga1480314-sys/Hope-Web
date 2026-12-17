###### Class com.googlecode.javaewah32.XORIt (com.googlecode.javaewah32.XORIt)
.class Lcom/googlecode/javaewah32/XORIt;
.super Ljava/lang/Object;
.source "IteratorAggregation32.java"

# interfaces
.implements Lcom/googlecode/javaewah/CloneableIterator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/googlecode/javaewah/CloneableIterator<",
        "Lcom/googlecode/javaewah32/EWAHIterator32;",
        ">;"
    }
.end annotation


# instance fields
.field buffer:Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

.field hardbitmap:[I

.field ll:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/googlecode/javaewah32/IteratingRLW32;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/util/LinkedList;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/LinkedList<",
            "Lcom/googlecode/javaewah32/IteratingRLW32;",
            ">;I)V"
        }
    .end annotation

    .line 581
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 577
    new-instance v0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-direct {v0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;-><init>()V

    iput-object v0, p0, Lcom/googlecode/javaewah32/XORIt;->buffer:Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    .line 582
    iput-object p1, p0, Lcom/googlecode/javaewah32/XORIt;->ll:Ljava/util/LinkedList;

    .line 583
    new-array p1, p2, [I

    iput-object p1, p0, Lcom/googlecode/javaewah32/XORIt;->hardbitmap:[I

    return-void
.end method


# virtual methods
.method public bridge synthetic clone()Lcom/googlecode/javaewah/CloneableIterator;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 576
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/XORIt;->clone()Lcom/googlecode/javaewah32/XORIt;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lcom/googlecode/javaewah32/XORIt;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 589
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/googlecode/javaewah32/XORIt;

    .line 590
    iget-object v1, p0, Lcom/googlecode/javaewah32/XORIt;->buffer:Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-virtual {v1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->clone()Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    move-result-object v1

    iput-object v1, v0, Lcom/googlecode/javaewah32/XORIt;->buffer:Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    .line 591
    iget-object v1, p0, Lcom/googlecode/javaewah32/XORIt;->hardbitmap:[I

    invoke-virtual {v1}, [I->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    iput-object v1, v0, Lcom/googlecode/javaewah32/XORIt;->hardbitmap:[I

    .line 592
    iget-object v1, p0, Lcom/googlecode/javaewah32/XORIt;->ll:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/LinkedList;

    iput-object v1, v0, Lcom/googlecode/javaewah32/XORIt;->ll:Ljava/util/LinkedList;

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 576
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/XORIt;->clone()Lcom/googlecode/javaewah32/XORIt;

    move-result-object v0

    return-object v0
.end method

.method public hasNext()Z
    .registers 2

    .line 598
    iget-object v0, p0, Lcom/googlecode/javaewah32/XORIt;->ll:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public next()Lcom/googlecode/javaewah32/EWAHIterator32;
    .registers 6

    .line 603
    iget-object v0, p0, Lcom/googlecode/javaewah32/XORIt;->buffer:Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->clear()V

    .line 605
    iget-object v0, p0, Lcom/googlecode/javaewah32/XORIt;->ll:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    .line 606
    :cond_d
    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2d

    .line 607
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/googlecode/javaewah32/IteratingRLW32;

    .line 608
    invoke-interface {v3}, Lcom/googlecode/javaewah32/IteratingRLW32;->size()I

    move-result v4

    if-lez v4, :cond_29

    .line 609
    iget-object v4, p0, Lcom/googlecode/javaewah32/XORIt;->hardbitmap:[I

    invoke-static {v4, v3}, Lcom/googlecode/javaewah32/IteratorAggregation32;->inplacexor([ILcom/googlecode/javaewah32/IteratingRLW32;)I

    move-result v3

    if-le v3, v2, :cond_d

    move v2, v3

    goto :goto_d

    .line 614
    :cond_29
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_d

    :cond_2d
    move v0, v1

    :goto_2e
    if-ge v0, v2, :cond_3c

    .line 617
    iget-object v3, p0, Lcom/googlecode/javaewah32/XORIt;->buffer:Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    iget-object v4, p0, Lcom/googlecode/javaewah32/XORIt;->hardbitmap:[I

    aget v4, v4, v0

    invoke-virtual {v3, v4}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->addWord(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_2e

    .line 618
    :cond_3c
    iget-object v0, p0, Lcom/googlecode/javaewah32/XORIt;->hardbitmap:[I

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    .line 619
    iget-object v0, p0, Lcom/googlecode/javaewah32/XORIt;->buffer:Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->getEWAHIterator()Lcom/googlecode/javaewah32/EWAHIterator32;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .registers 2

    .line 576
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/XORIt;->next()Lcom/googlecode/javaewah32/EWAHIterator32;

    move-result-object v0

    return-object v0
.end method
