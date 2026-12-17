###### Class com.googlecode.javaewah32.AndIt (com.googlecode.javaewah32.AndIt)
.class Lcom/googlecode/javaewah32/AndIt;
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

.field final bufferSize:I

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
.method public constructor <init>(Ljava/util/LinkedList;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/LinkedList<",
            "Lcom/googlecode/javaewah32/IteratingRLW32;",
            ">;I)V"
        }
    .end annotation

    .line 628
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 624
    new-instance v0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-direct {v0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;-><init>()V

    iput-object v0, p0, Lcom/googlecode/javaewah32/AndIt;->buffer:Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    .line 629
    iput-object p1, p0, Lcom/googlecode/javaewah32/AndIt;->ll:Ljava/util/LinkedList;

    .line 630
    iput p2, p0, Lcom/googlecode/javaewah32/AndIt;->bufferSize:I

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

    .line 623
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/AndIt;->clone()Lcom/googlecode/javaewah32/AndIt;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lcom/googlecode/javaewah32/AndIt;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 640
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/googlecode/javaewah32/AndIt;

    .line 641
    iget-object v1, p0, Lcom/googlecode/javaewah32/AndIt;->buffer:Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-virtual {v1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->clone()Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    move-result-object v1

    iput-object v1, v0, Lcom/googlecode/javaewah32/AndIt;->buffer:Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    .line 642
    iget-object v1, p0, Lcom/googlecode/javaewah32/AndIt;->ll:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/LinkedList;

    iput-object v1, v0, Lcom/googlecode/javaewah32/AndIt;->ll:Ljava/util/LinkedList;

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 623
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/AndIt;->clone()Lcom/googlecode/javaewah32/AndIt;

    move-result-object v0

    return-object v0
.end method

.method public hasNext()Z
    .registers 2

    .line 635
    iget-object v0, p0, Lcom/googlecode/javaewah32/AndIt;->ll:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public next()Lcom/googlecode/javaewah32/EWAHIterator32;
    .registers 6

    .line 648
    iget-object v0, p0, Lcom/googlecode/javaewah32/AndIt;->buffer:Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->clear()V

    .line 649
    iget-object v0, p0, Lcom/googlecode/javaewah32/AndIt;->buffer:Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    iget v1, p0, Lcom/googlecode/javaewah32/AndIt;->bufferSize:I

    iget-object v2, p0, Lcom/googlecode/javaewah32/AndIt;->ll:Ljava/util/LinkedList;

    .line 650
    invoke-virtual {v2}, Ljava/util/LinkedList;->size()I

    move-result v2

    mul-int/2addr v1, v2

    iget-object v2, p0, Lcom/googlecode/javaewah32/AndIt;->ll:Ljava/util/LinkedList;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/googlecode/javaewah32/IteratingRLW32;

    iget-object v3, p0, Lcom/googlecode/javaewah32/AndIt;->ll:Ljava/util/LinkedList;

    const/4 v4, 0x1

    .line 651
    invoke-virtual {v3, v4}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/googlecode/javaewah32/IteratingRLW32;

    .line 649
    invoke-static {v0, v1, v2, v3}, Lcom/googlecode/javaewah32/IteratorAggregation32;->andToContainer(Lcom/googlecode/javaewah32/BitmapStorage32;ILcom/googlecode/javaewah32/IteratingRLW32;Lcom/googlecode/javaewah32/IteratingRLW32;)V

    .line 652
    iget-object v0, p0, Lcom/googlecode/javaewah32/AndIt;->ll:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    const/4 v1, 0x2

    if-le v0, v1, :cond_65

    .line 653
    iget-object v0, p0, Lcom/googlecode/javaewah32/AndIt;->ll:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 654
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 655
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 656
    new-instance v1, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-direct {v1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;-><init>()V

    .line 657
    :goto_3f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_65

    iget-object v2, p0, Lcom/googlecode/javaewah32/AndIt;->buffer:Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-virtual {v2}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBytes()I

    move-result v2

    if-lez v2, :cond_65

    .line 658
    iget-object v2, p0, Lcom/googlecode/javaewah32/AndIt;->buffer:Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    .line 660
    invoke-virtual {v2}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->getIteratingRLW()Lcom/googlecode/javaewah32/IteratingRLW32;

    move-result-object v2

    .line 661
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/googlecode/javaewah32/IteratingRLW32;

    .line 659
    invoke-static {v1, v2, v3}, Lcom/googlecode/javaewah32/IteratorAggregation32;->andToContainer(Lcom/googlecode/javaewah32/BitmapStorage32;Lcom/googlecode/javaewah32/IteratingRLW32;Lcom/googlecode/javaewah32/IteratingRLW32;)V

    .line 662
    iget-object v2, p0, Lcom/googlecode/javaewah32/AndIt;->buffer:Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-virtual {v2, v1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->swap(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)V

    .line 663
    invoke-virtual {v1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->clear()V

    goto :goto_3f

    .line 666
    :cond_65
    iget-object v0, p0, Lcom/googlecode/javaewah32/AndIt;->ll:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_82

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/googlecode/javaewah32/IteratingRLW32;

    .line 667
    invoke-interface {v1}, Lcom/googlecode/javaewah32/IteratingRLW32;->size()I

    move-result v1

    if-nez v1, :cond_6b

    .line 668
    iget-object v0, p0, Lcom/googlecode/javaewah32/AndIt;->ll:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    .line 672
    :cond_82
    iget-object v0, p0, Lcom/googlecode/javaewah32/AndIt;->buffer:Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->getEWAHIterator()Lcom/googlecode/javaewah32/EWAHIterator32;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .registers 2

    .line 623
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/AndIt;->next()Lcom/googlecode/javaewah32/EWAHIterator32;

    move-result-object v0

    return-object v0
.end method
