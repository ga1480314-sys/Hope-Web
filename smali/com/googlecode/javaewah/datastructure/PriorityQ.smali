###### Class com.googlecode.javaewah.datastructure.PriorityQ (com.googlecode.javaewah.datastructure.PriorityQ)
.class public final Lcom/googlecode/javaewah/datastructure/PriorityQ;
.super Ljava/lang/Object;
.source "PriorityQ.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field final a:[Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[TT;"
        }
    .end annotation
.end field

.field final comp:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "TT;>;"
        }
    .end annotation
.end field

.field lastIndex:I


# direct methods
.method public constructor <init>(ILjava/util/Comparator;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Comparator<",
            "TT;>;)V"
        }
    .end annotation

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    add-int/lit8 p1, p1, 0x1

    .line 27
    new-array p1, p1, [Ljava/lang/Object;

    iput-object p1, p0, Lcom/googlecode/javaewah/datastructure/PriorityQ;->a:[Ljava/lang/Object;

    const/4 p1, 0x0

    .line 28
    iput p1, p0, Lcom/googlecode/javaewah/datastructure/PriorityQ;->lastIndex:I

    .line 29
    iput-object p2, p0, Lcom/googlecode/javaewah/datastructure/PriorityQ;->comp:Ljava/util/Comparator;

    return-void
.end method

.method private compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    .line 40
    iget-object v0, p0, Lcom/googlecode/javaewah/datastructure/PriorityQ;->comp:Ljava/util/Comparator;

    invoke-interface {v0, p1, p2}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method private percolateDown(I)V
    .registers 7

    .line 78
    iget-object v0, p0, Lcom/googlecode/javaewah/datastructure/PriorityQ;->a:[Ljava/lang/Object;

    aget-object v0, v0, p1

    :goto_4
    mul-int/lit8 v1, p1, 0x2

    add-int/lit8 v2, v1, 0x1

    .line 84
    iget v3, p0, Lcom/googlecode/javaewah/datastructure/PriorityQ;->lastIndex:I

    if-gt v2, v3, :cond_2f

    .line 85
    iget-object v3, p0, Lcom/googlecode/javaewah/datastructure/PriorityQ;->a:[Ljava/lang/Object;

    aget-object v3, v3, v1

    invoke-direct {p0, v3, v0}, Lcom/googlecode/javaewah/datastructure/PriorityQ;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v3

    if-gez v3, :cond_23

    .line 87
    iget-object v3, p0, Lcom/googlecode/javaewah/datastructure/PriorityQ;->a:[Ljava/lang/Object;

    aget-object v4, v3, v2

    aget-object v3, v3, v1

    invoke-direct {p0, v4, v3}, Lcom/googlecode/javaewah/datastructure/PriorityQ;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v3

    if-gez v3, :cond_3d

    goto :goto_2d

    .line 89
    :cond_23
    iget-object v1, p0, Lcom/googlecode/javaewah/datastructure/PriorityQ;->a:[Ljava/lang/Object;

    aget-object v1, v1, v2

    invoke-direct {p0, v1, v0}, Lcom/googlecode/javaewah/datastructure/PriorityQ;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v1

    if-gez v1, :cond_3c

    :goto_2d
    move v1, v2

    goto :goto_3d

    :cond_2f
    if-gt v1, v3, :cond_3c

    .line 92
    iget-object v2, p0, Lcom/googlecode/javaewah/datastructure/PriorityQ;->a:[Ljava/lang/Object;

    aget-object v2, v2, v1

    .line 93
    invoke-direct {p0, v2, v0}, Lcom/googlecode/javaewah/datastructure/PriorityQ;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v2

    if-gez v2, :cond_3c

    goto :goto_3d

    :cond_3c
    move v1, p1

    :cond_3d
    :goto_3d
    if-eq p1, v1, :cond_47

    .line 101
    iget-object v2, p0, Lcom/googlecode/javaewah/datastructure/PriorityQ;->a:[Ljava/lang/Object;

    aget-object v3, v2, v1

    aput-object v3, v2, p1

    move p1, v1

    goto :goto_4

    .line 106
    :cond_47
    iget-object p1, p0, Lcom/googlecode/javaewah/datastructure/PriorityQ;->a:[Ljava/lang/Object;

    aput-object v0, p1, v1

    return-void
.end method


# virtual methods
.method public buildHeap()V
    .registers 2

    .line 65
    iget v0, p0, Lcom/googlecode/javaewah/datastructure/PriorityQ;->lastIndex:I

    div-int/lit8 v0, v0, 0x2

    :goto_4
    if-lez v0, :cond_c

    .line 66
    invoke-direct {p0, v0}, Lcom/googlecode/javaewah/datastructure/PriorityQ;->percolateDown(I)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_4

    :cond_c
    return-void
.end method

.method public isEmpty()Z
    .registers 2

    .line 130
    iget v0, p0, Lcom/googlecode/javaewah/datastructure/PriorityQ;->lastIndex:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public peek()Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 58
    iget-object v0, p0, Lcom/googlecode/javaewah/datastructure/PriorityQ;->a:[Ljava/lang/Object;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    return-object v0
.end method

.method public percolateDown()V
    .registers 2

    const/4 v0, 0x1

    .line 74
    invoke-direct {p0, v0}, Lcom/googlecode/javaewah/datastructure/PriorityQ;->percolateDown(I)V

    return-void
.end method

.method public poll()Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 118
    iget-object v0, p0, Lcom/googlecode/javaewah/datastructure/PriorityQ;->a:[Ljava/lang/Object;

    const/4 v1, 0x1

    aget-object v2, v0, v1

    .line 119
    iget v3, p0, Lcom/googlecode/javaewah/datastructure/PriorityQ;->lastIndex:I

    add-int/lit8 v4, v3, -0x1

    iput v4, p0, Lcom/googlecode/javaewah/datastructure/PriorityQ;->lastIndex:I

    aget-object v3, v0, v3

    aput-object v3, v0, v1

    .line 120
    invoke-direct {p0, v1}, Lcom/googlecode/javaewah/datastructure/PriorityQ;->percolateDown(I)V

    return-object v2
.end method

.method public size()I
    .registers 2

    .line 36
    iget v0, p0, Lcom/googlecode/javaewah/datastructure/PriorityQ;->lastIndex:I

    return v0
.end method

.method public toss(Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 49
    iget-object v0, p0, Lcom/googlecode/javaewah/datastructure/PriorityQ;->a:[Ljava/lang/Object;

    iget v1, p0, Lcom/googlecode/javaewah/datastructure/PriorityQ;->lastIndex:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/googlecode/javaewah/datastructure/PriorityQ;->lastIndex:I

    aput-object p1, v0, v1

    return-void
.end method
