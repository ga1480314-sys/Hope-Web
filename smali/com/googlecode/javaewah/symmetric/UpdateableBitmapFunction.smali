###### Class com.googlecode.javaewah.symmetric.UpdateableBitmapFunction (com.googlecode.javaewah.symmetric.UpdateableBitmapFunction)
.class public abstract Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;
.super Ljava/lang/Object;
.source "UpdateableBitmapFunction.java"


# instance fields
.field b:[Z

.field hammingWeight:I

.field litWeight:I

.field final litwlist:Lcom/googlecode/javaewah/datastructure/BitSet;

.field rw:[Lcom/googlecode/javaewah/symmetric/EWAHPointer;


# direct methods
.method constructor <init>()V
    .registers 3

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    new-array v1, v0, [Lcom/googlecode/javaewah/symmetric/EWAHPointer;

    .line 22
    iput-object v1, p0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->rw:[Lcom/googlecode/javaewah/symmetric/EWAHPointer;

    .line 23
    iput v0, p0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->hammingWeight:I

    .line 24
    iput v0, p0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->litWeight:I

    new-array v1, v0, [Z

    .line 25
    iput-object v1, p0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->b:[Z

    .line 26
    new-instance v1, Lcom/googlecode/javaewah/datastructure/BitSet;

    invoke-direct {v1, v0}, Lcom/googlecode/javaewah/datastructure/BitSet;-><init>(I)V

    iput-object v1, p0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->litwlist:Lcom/googlecode/javaewah/datastructure/BitSet;

    return-void
.end method


# virtual methods
.method public clearLiteral(I)V
    .registers 4

    .line 110
    iget-object v0, p0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->litwlist:Lcom/googlecode/javaewah/datastructure/BitSet;

    invoke-virtual {v0, p1}, Lcom/googlecode/javaewah/datastructure/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 112
    iget-object v0, p0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->litwlist:Lcom/googlecode/javaewah/datastructure/BitSet;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/googlecode/javaewah/datastructure/BitSet;->set(IZ)V

    .line 113
    iget p1, p0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->litWeight:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->litWeight:I

    :cond_14
    return-void
.end method

.method public abstract dispatch(Lcom/googlecode/javaewah/BitmapStorage;II)V
.end method

.method public final fillWithLiterals(Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/googlecode/javaewah/symmetric/EWAHPointer;",
            ">;)V"
        }
    .end annotation

    .line 78
    iget-object v0, p0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->litwlist:Lcom/googlecode/javaewah/datastructure/BitSet;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/googlecode/javaewah/datastructure/BitSet;->nextSetBit(I)I

    move-result v0

    :goto_7
    if-ltz v0, :cond_19

    .line 79
    iget-object v1, p0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->rw:[Lcom/googlecode/javaewah/symmetric/EWAHPointer;

    aget-object v1, v1, v0

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 78
    iget-object v1, p0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->litwlist:Lcom/googlecode/javaewah/datastructure/BitSet;

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v1, v0}, Lcom/googlecode/javaewah/datastructure/BitSet;->nextSetBit(I)I

    move-result v0

    goto :goto_7

    :cond_19
    return-void
.end method

.method public final getLiterals()Ljava/lang/Iterable;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "Lcom/googlecode/javaewah/symmetric/EWAHPointer;",
            ">;"
        }
    .end annotation

    .line 44
    new-instance v0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction$1;

    invoke-direct {v0, p0}, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction$1;-><init>(Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;)V

    return-object v0
.end method

.method public final getNumberOfLiterals()I
    .registers 2

    .line 35
    iget-object v0, p0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->litwlist:Lcom/googlecode/javaewah/datastructure/BitSet;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/datastructure/BitSet;->cardinality()I

    move-result v0

    return v0
.end method

.method public final resize(I)V
    .registers 3

    .line 87
    iget-object v0, p0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->rw:[Lcom/googlecode/javaewah/symmetric/EWAHPointer;

    invoke-static {v0, p1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/googlecode/javaewah/symmetric/EWAHPointer;

    iput-object v0, p0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->rw:[Lcom/googlecode/javaewah/symmetric/EWAHPointer;

    .line 88
    iget-object v0, p0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->litwlist:Lcom/googlecode/javaewah/datastructure/BitSet;

    invoke-virtual {v0, p1}, Lcom/googlecode/javaewah/datastructure/BitSet;->resize(I)V

    .line 89
    iget-object v0, p0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->b:[Z

    invoke-static {v0, p1}, Ljava/util/Arrays;->copyOf([ZI)[Z

    move-result-object p1

    iput-object p1, p0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->b:[Z

    return-void
.end method

.method public setLiteral(I)V
    .registers 4

    .line 96
    iget-object v0, p0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->litwlist:Lcom/googlecode/javaewah/datastructure/BitSet;

    invoke-virtual {v0, p1}, Lcom/googlecode/javaewah/datastructure/BitSet;->get(I)Z

    move-result v0

    if-nez v0, :cond_22

    .line 97
    iget-object v0, p0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->litwlist:Lcom/googlecode/javaewah/datastructure/BitSet;

    invoke-virtual {v0, p1}, Lcom/googlecode/javaewah/datastructure/BitSet;->set(I)V

    .line 98
    iget v0, p0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->litWeight:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->litWeight:I

    .line 99
    iget-object v0, p0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->b:[Z

    aget-boolean v1, v0, p1

    if-eqz v1, :cond_22

    const/4 v1, 0x0

    .line 100
    aput-boolean v1, v0, p1

    .line 101
    iget p1, p0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->hammingWeight:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->hammingWeight:I

    :cond_22
    return-void
.end method

.method public final setOne(I)V
    .registers 4

    .line 133
    iget-object v0, p0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->b:[Z

    aget-boolean v0, v0, p1

    if-nez v0, :cond_13

    .line 134
    invoke-virtual {p0, p1}, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->clearLiteral(I)V

    .line 135
    iget-object v0, p0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->b:[Z

    const/4 v1, 0x1

    aput-boolean v1, v0, p1

    .line 136
    iget p1, p0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->hammingWeight:I

    add-int/2addr p1, v1

    iput p1, p0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->hammingWeight:I

    :cond_13
    return-void
.end method

.method public final setZero(I)V
    .registers 4

    .line 121
    iget-object v0, p0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->b:[Z

    aget-boolean v1, v0, p1

    if-eqz v1, :cond_10

    const/4 v1, 0x0

    .line 122
    aput-boolean v1, v0, p1

    .line 123
    iget p1, p0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->hammingWeight:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->hammingWeight:I

    goto :goto_13

    .line 125
    :cond_10
    invoke-virtual {p0, p1}, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->clearLiteral(I)V

    :goto_13
    return-void
.end method

###### Class com.googlecode.javaewah.symmetric.UpdateableBitmapFunction.AnonymousClass1 (com.googlecode.javaewah.symmetric.UpdateableBitmapFunction$1)
.class Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction$1;
.super Ljava/lang/Object;
.source "UpdateableBitmapFunction.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->getLiterals()Ljava/lang/Iterable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "Lcom/googlecode/javaewah/symmetric/EWAHPointer;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;


# direct methods
.method constructor <init>(Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;)V
    .registers 2

    .line 44
    iput-object p1, p0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction$1;->this$0:Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public iterator()Ljava/util/Iterator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/googlecode/javaewah/symmetric/EWAHPointer;",
            ">;"
        }
    .end annotation

    .line 48
    new-instance v0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction$1$1;

    invoke-direct {v0, p0}, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction$1$1;-><init>(Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction$1;)V

    return-object v0
.end method

###### Class com.googlecode.javaewah.symmetric.UpdateableBitmapFunction.AnonymousClass1.C00151 (com.googlecode.javaewah.symmetric.UpdateableBitmapFunction$1$1)
.class Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction$1$1;
.super Ljava/lang/Object;
.source "UpdateableBitmapFunction.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction$1;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Lcom/googlecode/javaewah/symmetric/EWAHPointer;",
        ">;"
    }
.end annotation


# instance fields
.field k:I

.field final synthetic this$1:Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction$1;


# direct methods
.method constructor <init>(Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction$1;)V
    .registers 3

    .line 48
    iput-object p1, p0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction$1$1;->this$1:Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    iget-object p1, p1, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction$1;->this$0:Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;

    iget-object p1, p1, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->litwlist:Lcom/googlecode/javaewah/datastructure/BitSet;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/googlecode/javaewah/datastructure/BitSet;->nextSetBit(I)I

    move-result p1

    iput p1, p0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction$1$1;->k:I

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 2

    .line 53
    iget v0, p0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction$1$1;->k:I

    if-ltz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public next()Lcom/googlecode/javaewah/symmetric/EWAHPointer;
    .registers 4

    .line 58
    iget-object v0, p0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction$1$1;->this$1:Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction$1;

    iget-object v0, v0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction$1;->this$0:Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;

    iget-object v0, v0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->rw:[Lcom/googlecode/javaewah/symmetric/EWAHPointer;

    iget v1, p0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction$1$1;->k:I

    aget-object v0, v0, v1

    .line 59
    iget-object v1, p0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction$1$1;->this$1:Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction$1;

    iget-object v1, v1, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction$1;->this$0:Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;

    iget-object v1, v1, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->litwlist:Lcom/googlecode/javaewah/datastructure/BitSet;

    iget v2, p0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction$1$1;->k:I

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Lcom/googlecode/javaewah/datastructure/BitSet;->nextSetBit(I)I

    move-result v1

    iput v1, p0, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction$1$1;->k:I

    return-object v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .registers 2

    .line 48
    invoke-virtual {p0}, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction$1$1;->next()Lcom/googlecode/javaewah/symmetric/EWAHPointer;

    move-result-object v0

    return-object v0
.end method

.method public remove()V
    .registers 3

    .line 65
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "N/A"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
