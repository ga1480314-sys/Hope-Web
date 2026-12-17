###### Class com.googlecode.javaewah.symmetric.RunningBitmapMerge (com.googlecode.javaewah.symmetric.RunningBitmapMerge)
.class public Lcom/googlecode/javaewah/symmetric/RunningBitmapMerge;
.super Ljava/lang/Object;
.source "RunningBitmapMerge.java"

# interfaces
.implements Lcom/googlecode/javaewah/symmetric/BitmapSymmetricAlgorithm;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public varargs symmetric(Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;Lcom/googlecode/javaewah/BitmapStorage;[Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V
    .registers 10

    .line 28
    invoke-interface {p2}, Lcom/googlecode/javaewah/BitmapStorage;->clear()V

    .line 29
    new-instance v0, Lcom/googlecode/javaewah/datastructure/PriorityQ;

    array-length v1, p3

    new-instance v2, Lcom/googlecode/javaewah/symmetric/RunningBitmapMerge$1;

    invoke-direct {v2, p0}, Lcom/googlecode/javaewah/symmetric/RunningBitmapMerge$1;-><init>(Lcom/googlecode/javaewah/symmetric/RunningBitmapMerge;)V

    invoke-direct {v0, v1, v2}, Lcom/googlecode/javaewah/datastructure/PriorityQ;-><init>(ILjava/util/Comparator;)V

    .line 38
    array-length v1, p3

    invoke-virtual {p1, v1}, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->resize(I)V

    const/4 v1, 0x0

    move v2, v1

    .line 40
    :goto_14
    array-length v3, p3

    if-ge v2, v3, :cond_37

    .line 41
    new-instance v3, Lcom/googlecode/javaewah/symmetric/EWAHPointer;

    new-instance v4, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    aget-object v5, p3, v2

    invoke-direct {v4, v5}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;-><init>(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V

    invoke-direct {v3, v1, v4, v2}, Lcom/googlecode/javaewah/symmetric/EWAHPointer;-><init>(ILcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;I)V

    .line 42
    invoke-virtual {v3}, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->hasNoData()Z

    move-result v4

    if-eqz v4, :cond_2a

    goto :goto_34

    .line 44
    :cond_2a
    iget-object v4, p1, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->rw:[Lcom/googlecode/javaewah/symmetric/EWAHPointer;

    aput-object v3, v4, v2

    .line 45
    invoke-virtual {v3, p1}, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->callbackUpdate(Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;)V

    .line 46
    invoke-virtual {v0, v3}, Lcom/googlecode/javaewah/datastructure/PriorityQ;->toss(Ljava/lang/Object;)V

    :goto_34
    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    .line 48
    :cond_37
    invoke-virtual {v0}, Lcom/googlecode/javaewah/datastructure/PriorityQ;->buildHeap()V

    .line 51
    invoke-virtual {v0}, Lcom/googlecode/javaewah/datastructure/PriorityQ;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_41

    return-void

    .line 55
    :cond_41
    :goto_41
    invoke-virtual {v0}, Lcom/googlecode/javaewah/datastructure/PriorityQ;->peek()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/googlecode/javaewah/symmetric/EWAHPointer;

    invoke-virtual {p3}, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->endOfRun()I

    move-result p3

    .line 57
    invoke-virtual {p1, p2, v1, p3}, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->dispatch(Lcom/googlecode/javaewah/BitmapStorage;II)V

    .line 60
    :cond_4e
    :goto_4e
    invoke-virtual {v0}, Lcom/googlecode/javaewah/datastructure/PriorityQ;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/googlecode/javaewah/symmetric/EWAHPointer;

    invoke-virtual {v1}, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->endOfRun()I

    move-result v1

    if-ne v1, p3, :cond_7a

    .line 61
    invoke-virtual {v0}, Lcom/googlecode/javaewah/datastructure/PriorityQ;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/googlecode/javaewah/symmetric/EWAHPointer;

    .line 62
    invoke-virtual {v1}, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->parseNextRun()V

    .line 63
    invoke-virtual {v1, p1}, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->callbackUpdate(Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;)V

    .line 64
    invoke-virtual {v1}, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->hasNoData()Z

    move-result v1

    if-eqz v1, :cond_76

    .line 65
    invoke-virtual {v0}, Lcom/googlecode/javaewah/datastructure/PriorityQ;->poll()Ljava/lang/Object;

    .line 66
    invoke-virtual {v0}, Lcom/googlecode/javaewah/datastructure/PriorityQ;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4e

    return-void

    .line 69
    :cond_76
    invoke-virtual {v0}, Lcom/googlecode/javaewah/datastructure/PriorityQ;->percolateDown()V

    goto :goto_4e

    :cond_7a
    move v1, p3

    goto :goto_41
.end method

###### Class com.googlecode.javaewah.symmetric.RunningBitmapMerge.AnonymousClass1 (com.googlecode.javaewah.symmetric.RunningBitmapMerge$1)
.class Lcom/googlecode/javaewah/symmetric/RunningBitmapMerge$1;
.super Ljava/lang/Object;
.source "RunningBitmapMerge.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/googlecode/javaewah/symmetric/RunningBitmapMerge;->symmetric(Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;Lcom/googlecode/javaewah/BitmapStorage;[Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/googlecode/javaewah/symmetric/EWAHPointer;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/googlecode/javaewah/symmetric/RunningBitmapMerge;


# direct methods
.method constructor <init>(Lcom/googlecode/javaewah/symmetric/RunningBitmapMerge;)V
    .registers 2

    .line 30
    iput-object p1, p0, Lcom/googlecode/javaewah/symmetric/RunningBitmapMerge$1;->this$0:Lcom/googlecode/javaewah/symmetric/RunningBitmapMerge;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/googlecode/javaewah/symmetric/EWAHPointer;Lcom/googlecode/javaewah/symmetric/EWAHPointer;)I
    .registers 3

    .line 34
    invoke-virtual {p1, p2}, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->compareTo(Lcom/googlecode/javaewah/symmetric/EWAHPointer;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 30
    check-cast p1, Lcom/googlecode/javaewah/symmetric/EWAHPointer;

    check-cast p2, Lcom/googlecode/javaewah/symmetric/EWAHPointer;

    invoke-virtual {p0, p1, p2}, Lcom/googlecode/javaewah/symmetric/RunningBitmapMerge$1;->compare(Lcom/googlecode/javaewah/symmetric/EWAHPointer;Lcom/googlecode/javaewah/symmetric/EWAHPointer;)I

    move-result p1

    return p1
.end method
