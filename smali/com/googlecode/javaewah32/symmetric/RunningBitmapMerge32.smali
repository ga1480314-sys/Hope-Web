###### Class com.googlecode.javaewah32.symmetric.RunningBitmapMerge32 (com.googlecode.javaewah32.symmetric.RunningBitmapMerge32)
.class public Lcom/googlecode/javaewah32/symmetric/RunningBitmapMerge32;
.super Ljava/lang/Object;
.source "RunningBitmapMerge32.java"

# interfaces
.implements Lcom/googlecode/javaewah32/symmetric/BitmapSymmetricAlgorithm32;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public varargs symmetric(Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;Lcom/googlecode/javaewah32/BitmapStorage32;[Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)V
    .registers 10

    .line 28
    invoke-interface {p2}, Lcom/googlecode/javaewah32/BitmapStorage32;->clear()V

    .line 29
    new-instance v0, Lcom/googlecode/javaewah/datastructure/PriorityQ;

    array-length v1, p3

    new-instance v2, Lcom/googlecode/javaewah32/symmetric/RunningBitmapMerge32$1;

    invoke-direct {v2, p0}, Lcom/googlecode/javaewah32/symmetric/RunningBitmapMerge32$1;-><init>(Lcom/googlecode/javaewah32/symmetric/RunningBitmapMerge32;)V

    invoke-direct {v0, v1, v2}, Lcom/googlecode/javaewah/datastructure/PriorityQ;-><init>(ILjava/util/Comparator;)V

    .line 38
    array-length v1, p3

    invoke-virtual {p1, v1}, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->resize(I)V

    const/4 v1, 0x0

    move v2, v1

    .line 40
    :goto_14
    array-length v3, p3

    if-ge v2, v3, :cond_37

    .line 41
    new-instance v3, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;

    new-instance v4, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    aget-object v5, p3, v2

    invoke-direct {v4, v5}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;-><init>(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)V

    invoke-direct {v3, v1, v4, v2}, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;-><init>(ILcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;I)V

    .line 44
    invoke-virtual {v3}, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->hasNoData()Z

    move-result v4

    if-eqz v4, :cond_2a

    goto :goto_34

    .line 46
    :cond_2a
    iget-object v4, p1, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->rw:[Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;

    aput-object v3, v4, v2

    .line 47
    invoke-virtual {v3, p1}, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->callbackUpdate(Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;)V

    .line 48
    invoke-virtual {v0, v3}, Lcom/googlecode/javaewah/datastructure/PriorityQ;->toss(Ljava/lang/Object;)V

    :goto_34
    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    .line 50
    :cond_37
    invoke-virtual {v0}, Lcom/googlecode/javaewah/datastructure/PriorityQ;->buildHeap()V

    .line 53
    invoke-virtual {v0}, Lcom/googlecode/javaewah/datastructure/PriorityQ;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_41

    return-void

    .line 57
    :cond_41
    :goto_41
    invoke-virtual {v0}, Lcom/googlecode/javaewah/datastructure/PriorityQ;->peek()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;

    invoke-virtual {p3}, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->endOfRun()I

    move-result p3

    .line 59
    invoke-virtual {p1, p2, v1, p3}, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->dispatch(Lcom/googlecode/javaewah32/BitmapStorage32;II)V

    .line 62
    :cond_4e
    :goto_4e
    invoke-virtual {v0}, Lcom/googlecode/javaewah/datastructure/PriorityQ;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;

    invoke-virtual {v1}, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->endOfRun()I

    move-result v1

    if-ne v1, p3, :cond_7a

    .line 63
    invoke-virtual {v0}, Lcom/googlecode/javaewah/datastructure/PriorityQ;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;

    .line 64
    invoke-virtual {v1}, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->parseNextRun()V

    .line 65
    invoke-virtual {v1, p1}, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->callbackUpdate(Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;)V

    .line 66
    invoke-virtual {v1}, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->hasNoData()Z

    move-result v1

    if-eqz v1, :cond_76

    .line 67
    invoke-virtual {v0}, Lcom/googlecode/javaewah/datastructure/PriorityQ;->poll()Ljava/lang/Object;

    .line 68
    invoke-virtual {v0}, Lcom/googlecode/javaewah/datastructure/PriorityQ;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4e

    return-void

    .line 71
    :cond_76
    invoke-virtual {v0}, Lcom/googlecode/javaewah/datastructure/PriorityQ;->percolateDown()V

    goto :goto_4e

    :cond_7a
    move v1, p3

    goto :goto_41
.end method

###### Class com.googlecode.javaewah32.symmetric.RunningBitmapMerge32.AnonymousClass1 (com.googlecode.javaewah32.symmetric.RunningBitmapMerge32$1)
.class Lcom/googlecode/javaewah32/symmetric/RunningBitmapMerge32$1;
.super Ljava/lang/Object;
.source "RunningBitmapMerge32.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/googlecode/javaewah32/symmetric/RunningBitmapMerge32;->symmetric(Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;Lcom/googlecode/javaewah32/BitmapStorage32;[Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/googlecode/javaewah32/symmetric/RunningBitmapMerge32;


# direct methods
.method constructor <init>(Lcom/googlecode/javaewah32/symmetric/RunningBitmapMerge32;)V
    .registers 2

    .line 30
    iput-object p1, p0, Lcom/googlecode/javaewah32/symmetric/RunningBitmapMerge32$1;->this$0:Lcom/googlecode/javaewah32/symmetric/RunningBitmapMerge32;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;)I
    .registers 3

    .line 34
    invoke-virtual {p1, p2}, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->compareTo(Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 30
    check-cast p1, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;

    check-cast p2, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;

    invoke-virtual {p0, p1, p2}, Lcom/googlecode/javaewah32/symmetric/RunningBitmapMerge32$1;->compare(Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;)I

    move-result p1

    return p1
.end method
