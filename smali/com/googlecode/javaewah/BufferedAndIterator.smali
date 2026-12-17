###### Class com.googlecode.javaewah.BufferedAndIterator (com.googlecode.javaewah.BufferedAndIterator)
.class Lcom/googlecode/javaewah/BufferedAndIterator;
.super Ljava/lang/Object;
.source "IteratorAggregation.java"

# interfaces
.implements Lcom/googlecode/javaewah/CloneableIterator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/googlecode/javaewah/CloneableIterator<",
        "Lcom/googlecode/javaewah/EWAHIterator;",
        ">;"
    }
.end annotation


# instance fields
.field buffer:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

.field final bufferSize:I

.field ll:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/googlecode/javaewah/IteratingRLW;",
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
            "Lcom/googlecode/javaewah/IteratingRLW;",
            ">;I)V"
        }
    .end annotation

    .line 566
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 562
    new-instance v0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-direct {v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;-><init>()V

    iput-object v0, p0, Lcom/googlecode/javaewah/BufferedAndIterator;->buffer:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    .line 567
    iput-object p1, p0, Lcom/googlecode/javaewah/BufferedAndIterator;->ll:Ljava/util/LinkedList;

    .line 568
    iput p2, p0, Lcom/googlecode/javaewah/BufferedAndIterator;->bufferSize:I

    return-void
.end method


# virtual methods
.method public clone()Lcom/googlecode/javaewah/BufferedAndIterator;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 578
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/googlecode/javaewah/BufferedAndIterator;

    .line 579
    iget-object v1, p0, Lcom/googlecode/javaewah/BufferedAndIterator;->buffer:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {v1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->clone()Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object v1

    iput-object v1, v0, Lcom/googlecode/javaewah/BufferedAndIterator;->buffer:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    .line 580
    iget-object v1, p0, Lcom/googlecode/javaewah/BufferedAndIterator;->ll:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/LinkedList;

    iput-object v1, v0, Lcom/googlecode/javaewah/BufferedAndIterator;->ll:Ljava/util/LinkedList;

    return-object v0
.end method

.method public bridge synthetic clone()Lcom/googlecode/javaewah/CloneableIterator;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 561
    invoke-virtual {p0}, Lcom/googlecode/javaewah/BufferedAndIterator;->clone()Lcom/googlecode/javaewah/BufferedAndIterator;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 561
    invoke-virtual {p0}, Lcom/googlecode/javaewah/BufferedAndIterator;->clone()Lcom/googlecode/javaewah/BufferedAndIterator;

    move-result-object v0

    return-object v0
.end method

.method public hasNext()Z
    .registers 2

    .line 573
    iget-object v0, p0, Lcom/googlecode/javaewah/BufferedAndIterator;->ll:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public next()Lcom/googlecode/javaewah/EWAHIterator;
    .registers 6

    .line 586
    iget-object v0, p0, Lcom/googlecode/javaewah/BufferedAndIterator;->buffer:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->clear()V

    .line 587
    iget-object v0, p0, Lcom/googlecode/javaewah/BufferedAndIterator;->buffer:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    iget v1, p0, Lcom/googlecode/javaewah/BufferedAndIterator;->bufferSize:I

    iget-object v2, p0, Lcom/googlecode/javaewah/BufferedAndIterator;->ll:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->size()I

    move-result v2

    mul-int/2addr v1, v2

    iget-object v2, p0, Lcom/googlecode/javaewah/BufferedAndIterator;->ll:Ljava/util/LinkedList;

    const/4 v3, 0x0

    .line 588
    invoke-virtual {v2, v3}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/googlecode/javaewah/IteratingRLW;

    iget-object v3, p0, Lcom/googlecode/javaewah/BufferedAndIterator;->ll:Ljava/util/LinkedList;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/googlecode/javaewah/IteratingRLW;

    .line 587
    invoke-static {v0, v1, v2, v3}, Lcom/googlecode/javaewah/IteratorAggregation;->andToContainer(Lcom/googlecode/javaewah/BitmapStorage;ILcom/googlecode/javaewah/IteratingRLW;Lcom/googlecode/javaewah/IteratingRLW;)V

    .line 589
    iget-object v0, p0, Lcom/googlecode/javaewah/BufferedAndIterator;->ll:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    const/4 v1, 0x2

    if-le v0, v1, :cond_65

    .line 590
    iget-object v0, p0, Lcom/googlecode/javaewah/BufferedAndIterator;->ll:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 591
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 592
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 593
    new-instance v1, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-direct {v1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;-><init>()V

    .line 594
    :goto_3f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_65

    iget-object v2, p0, Lcom/googlecode/javaewah/BufferedAndIterator;->buffer:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {v2}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBytes()I

    move-result v2

    if-lez v2, :cond_65

    .line 595
    iget-object v2, p0, Lcom/googlecode/javaewah/BufferedAndIterator;->buffer:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {v2}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->getIteratingRLW()Lcom/googlecode/javaewah/IteratingRLW;

    move-result-object v2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/googlecode/javaewah/IteratingRLW;

    invoke-static {v1, v2, v3}, Lcom/googlecode/javaewah/IteratorAggregation;->andToContainer(Lcom/googlecode/javaewah/BitmapStorage;Lcom/googlecode/javaewah/IteratingRLW;Lcom/googlecode/javaewah/IteratingRLW;)V

    .line 596
    iget-object v2, p0, Lcom/googlecode/javaewah/BufferedAndIterator;->buffer:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {v2, v1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->swap(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V

    .line 597
    invoke-virtual {v1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->clear()V

    goto :goto_3f

    .line 600
    :cond_65
    iget-object v0, p0, Lcom/googlecode/javaewah/BufferedAndIterator;->ll:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_86

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/googlecode/javaewah/IteratingRLW;

    .line 601
    invoke-interface {v1}, Lcom/googlecode/javaewah/IteratingRLW;->size()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-nez v1, :cond_6b

    .line 602
    iget-object v0, p0, Lcom/googlecode/javaewah/BufferedAndIterator;->ll:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    .line 606
    :cond_86
    iget-object v0, p0, Lcom/googlecode/javaewah/BufferedAndIterator;->buffer:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->getEWAHIterator()Lcom/googlecode/javaewah/EWAHIterator;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .registers 2

    .line 561
    invoke-virtual {p0}, Lcom/googlecode/javaewah/BufferedAndIterator;->next()Lcom/googlecode/javaewah/EWAHIterator;

    move-result-object v0

    return-object v0
.end method
