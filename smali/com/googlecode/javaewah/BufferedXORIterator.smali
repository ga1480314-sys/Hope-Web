###### Class com.googlecode.javaewah.BufferedXORIterator (com.googlecode.javaewah.BufferedXORIterator)
.class Lcom/googlecode/javaewah/BufferedXORIterator;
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

.field hardbitmap:[J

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
.method constructor <init>(Ljava/util/LinkedList;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/LinkedList<",
            "Lcom/googlecode/javaewah/IteratingRLW;",
            ">;I)V"
        }
    .end annotation

    .line 521
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 517
    new-instance v0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-direct {v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;-><init>()V

    iput-object v0, p0, Lcom/googlecode/javaewah/BufferedXORIterator;->buffer:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    .line 522
    iput-object p1, p0, Lcom/googlecode/javaewah/BufferedXORIterator;->ll:Ljava/util/LinkedList;

    .line 523
    new-array p1, p2, [J

    iput-object p1, p0, Lcom/googlecode/javaewah/BufferedXORIterator;->hardbitmap:[J

    return-void
.end method


# virtual methods
.method public clone()Lcom/googlecode/javaewah/BufferedXORIterator;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 528
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/googlecode/javaewah/BufferedXORIterator;

    .line 529
    iget-object v1, p0, Lcom/googlecode/javaewah/BufferedXORIterator;->buffer:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {v1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->clone()Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object v1

    iput-object v1, v0, Lcom/googlecode/javaewah/BufferedXORIterator;->buffer:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    .line 530
    iget-object v1, p0, Lcom/googlecode/javaewah/BufferedXORIterator;->hardbitmap:[J

    invoke-virtual {v1}, [J->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [J

    iput-object v1, v0, Lcom/googlecode/javaewah/BufferedXORIterator;->hardbitmap:[J

    .line 531
    iget-object v1, p0, Lcom/googlecode/javaewah/BufferedXORIterator;->ll:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/LinkedList;

    iput-object v1, v0, Lcom/googlecode/javaewah/BufferedXORIterator;->ll:Ljava/util/LinkedList;

    return-object v0
.end method

.method public bridge synthetic clone()Lcom/googlecode/javaewah/CloneableIterator;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 516
    invoke-virtual {p0}, Lcom/googlecode/javaewah/BufferedXORIterator;->clone()Lcom/googlecode/javaewah/BufferedXORIterator;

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

    .line 516
    invoke-virtual {p0}, Lcom/googlecode/javaewah/BufferedXORIterator;->clone()Lcom/googlecode/javaewah/BufferedXORIterator;

    move-result-object v0

    return-object v0
.end method

.method public hasNext()Z
    .registers 2

    .line 537
    iget-object v0, p0, Lcom/googlecode/javaewah/BufferedXORIterator;->ll:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public next()Lcom/googlecode/javaewah/EWAHIterator;
    .registers 10

    .line 542
    iget-object v0, p0, Lcom/googlecode/javaewah/BufferedXORIterator;->buffer:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->clear()V

    .line 544
    iget-object v0, p0, Lcom/googlecode/javaewah/BufferedXORIterator;->ll:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-wide/16 v1, 0x0

    move-wide v3, v1

    .line 545
    :cond_e
    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_33

    .line 546
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/googlecode/javaewah/IteratingRLW;

    .line 547
    invoke-interface {v5}, Lcom/googlecode/javaewah/IteratingRLW;->size()J

    move-result-wide v6

    cmp-long v6, v6, v1

    if-lez v6, :cond_2f

    .line 548
    iget-object v6, p0, Lcom/googlecode/javaewah/BufferedXORIterator;->hardbitmap:[J

    invoke-static {v6, v5}, Lcom/googlecode/javaewah/IteratorAggregation;->inplacexor([JLcom/googlecode/javaewah/IteratingRLW;)I

    move-result v5

    int-to-long v5, v5

    cmp-long v7, v5, v3

    if-lez v7, :cond_e

    move-wide v3, v5

    goto :goto_e

    .line 552
    :cond_2f
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_e

    :cond_33
    const/4 v0, 0x0

    :goto_34
    int-to-long v5, v0

    cmp-long v5, v5, v3

    if-gez v5, :cond_45

    .line 555
    iget-object v5, p0, Lcom/googlecode/javaewah/BufferedXORIterator;->buffer:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    iget-object v6, p0, Lcom/googlecode/javaewah/BufferedXORIterator;->hardbitmap:[J

    aget-wide v7, v6, v0

    invoke-virtual {v5, v7, v8}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->addWord(J)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_34

    .line 556
    :cond_45
    iget-object v0, p0, Lcom/googlecode/javaewah/BufferedXORIterator;->hardbitmap:[J

    invoke-static {v0, v1, v2}, Ljava/util/Arrays;->fill([JJ)V

    .line 557
    iget-object v0, p0, Lcom/googlecode/javaewah/BufferedXORIterator;->buffer:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->getEWAHIterator()Lcom/googlecode/javaewah/EWAHIterator;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .registers 2

    .line 516
    invoke-virtual {p0}, Lcom/googlecode/javaewah/BufferedXORIterator;->next()Lcom/googlecode/javaewah/EWAHIterator;

    move-result-object v0

    return-object v0
.end method
