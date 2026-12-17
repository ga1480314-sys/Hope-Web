###### Class com.googlecode.javaewah32.symmetric.UpdateableBitmapFunction32 (com.googlecode.javaewah32.symmetric.UpdateableBitmapFunction32)
.class public abstract Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;
.super Ljava/lang/Object;
.source "UpdateableBitmapFunction32.java"


# instance fields
.field b:[Z

.field hammingWeight:I

.field litWeight:I

.field final litwlist:Lcom/googlecode/javaewah/datastructure/BitSet;

.field rw:[Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;


# direct methods
.method constructor <init>()V
    .registers 3

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    new-array v1, v0, [Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;

    .line 22
    iput-object v1, p0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->rw:[Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;

    .line 23
    iput v0, p0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->hammingWeight:I

    .line 24
    iput v0, p0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->litWeight:I

    new-array v1, v0, [Z

    .line 25
    iput-object v1, p0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->b:[Z

    .line 26
    new-instance v1, Lcom/googlecode/javaewah/datastructure/BitSet;

    invoke-direct {v1, v0}, Lcom/googlecode/javaewah/datastructure/BitSet;-><init>(I)V

    iput-object v1, p0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->litwlist:Lcom/googlecode/javaewah/datastructure/BitSet;

    return-void
.end method


# virtual methods
.method public clearLiteral(I)V
    .registers 4

    .line 114
    iget-object v0, p0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->litwlist:Lcom/googlecode/javaewah/datastructure/BitSet;

    invoke-virtual {v0, p1}, Lcom/googlecode/javaewah/datastructure/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 116
    iget-object v0, p0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->litwlist:Lcom/googlecode/javaewah/datastructure/BitSet;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/googlecode/javaewah/datastructure/BitSet;->set(IZ)V

    .line 117
    iget p1, p0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->litWeight:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->litWeight:I

    :cond_14
    return-void
.end method

.method public abstract dispatch(Lcom/googlecode/javaewah32/BitmapStorage32;II)V
.end method

.method public final fillWithLiterals(Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;",
            ">;)V"
        }
    .end annotation

    .line 81
    iget-object v0, p0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->litwlist:Lcom/googlecode/javaewah/datastructure/BitSet;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/googlecode/javaewah/datastructure/BitSet;->nextSetBit(I)I

    move-result v0

    :goto_7
    if-ltz v0, :cond_19

    .line 83
    iget-object v1, p0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->rw:[Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;

    aget-object v1, v1, v0

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 81
    iget-object v1, p0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->litwlist:Lcom/googlecode/javaewah/datastructure/BitSet;

    add-int/lit8 v0, v0, 0x1

    .line 82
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
            "Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;",
            ">;"
        }
    .end annotation

    .line 44
    new-instance v0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32$1;

    invoke-direct {v0, p0}, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32$1;-><init>(Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;)V

    return-object v0
.end method

.method public final getNumberOfLiterals()I
    .registers 2

    .line 35
    iget-object v0, p0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->litwlist:Lcom/googlecode/javaewah/datastructure/BitSet;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/datastructure/BitSet;->cardinality()I

    move-result v0

    return v0
.end method

.method public final resize(I)V
    .registers 3

    .line 91
    iget-object v0, p0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->rw:[Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;

    invoke-static {v0, p1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;

    iput-object v0, p0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->rw:[Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;

    .line 92
    iget-object v0, p0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->litwlist:Lcom/googlecode/javaewah/datastructure/BitSet;

    invoke-virtual {v0, p1}, Lcom/googlecode/javaewah/datastructure/BitSet;->resize(I)V

    .line 93
    iget-object v0, p0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->b:[Z

    invoke-static {v0, p1}, Ljava/util/Arrays;->copyOf([ZI)[Z

    move-result-object p1

    iput-object p1, p0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->b:[Z

    return-void
.end method

.method public setLiteral(I)V
    .registers 4

    .line 100
    iget-object v0, p0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->litwlist:Lcom/googlecode/javaewah/datastructure/BitSet;

    invoke-virtual {v0, p1}, Lcom/googlecode/javaewah/datastructure/BitSet;->get(I)Z

    move-result v0

    if-nez v0, :cond_22

    .line 101
    iget-object v0, p0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->litwlist:Lcom/googlecode/javaewah/datastructure/BitSet;

    invoke-virtual {v0, p1}, Lcom/googlecode/javaewah/datastructure/BitSet;->set(I)V

    .line 102
    iget v0, p0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->litWeight:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->litWeight:I

    .line 103
    iget-object v0, p0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->b:[Z

    aget-boolean v1, v0, p1

    if-eqz v1, :cond_22

    const/4 v1, 0x0

    .line 104
    aput-boolean v1, v0, p1

    .line 105
    iget p1, p0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->hammingWeight:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->hammingWeight:I

    :cond_22
    return-void
.end method

.method public final setOne(I)V
    .registers 4

    .line 137
    iget-object v0, p0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->b:[Z

    aget-boolean v0, v0, p1

    if-nez v0, :cond_13

    .line 138
    invoke-virtual {p0, p1}, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->clearLiteral(I)V

    .line 139
    iget-object v0, p0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->b:[Z

    const/4 v1, 0x1

    aput-boolean v1, v0, p1

    .line 140
    iget p1, p0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->hammingWeight:I

    add-int/2addr p1, v1

    iput p1, p0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->hammingWeight:I

    :cond_13
    return-void
.end method

.method public final setZero(I)V
    .registers 4

    .line 125
    iget-object v0, p0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->b:[Z

    aget-boolean v1, v0, p1

    if-eqz v1, :cond_10

    const/4 v1, 0x0

    .line 126
    aput-boolean v1, v0, p1

    .line 127
    iget p1, p0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->hammingWeight:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->hammingWeight:I

    goto :goto_13

    .line 129
    :cond_10
    invoke-virtual {p0, p1}, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->clearLiteral(I)V

    :goto_13
    return-void
.end method

###### Class com.googlecode.javaewah32.symmetric.UpdateableBitmapFunction32.AnonymousClass1 (com.googlecode.javaewah32.symmetric.UpdateableBitmapFunction32$1)
.class Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32$1;
.super Ljava/lang/Object;
.source "UpdateableBitmapFunction32.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->getLiterals()Ljava/lang/Iterable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;


# direct methods
.method constructor <init>(Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;)V
    .registers 2

    .line 44
    iput-object p1, p0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32$1;->this$0:Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;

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
            "Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;",
            ">;"
        }
    .end annotation

    .line 48
    new-instance v0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32$1$1;

    invoke-direct {v0, p0}, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32$1$1;-><init>(Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32$1;)V

    return-object v0
.end method

###### Class com.googlecode.javaewah32.symmetric.UpdateableBitmapFunction32.AnonymousClass1.C00161 (com.googlecode.javaewah32.symmetric.UpdateableBitmapFunction32$1$1)
.class Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32$1$1;
.super Ljava/lang/Object;
.source "UpdateableBitmapFunction32.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32$1;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;",
        ">;"
    }
.end annotation


# instance fields
.field k:I

.field final synthetic this$1:Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32$1;


# direct methods
.method constructor <init>(Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32$1;)V
    .registers 3

    .line 48
    iput-object p1, p0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32$1$1;->this$1:Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    iget-object p1, p1, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32$1;->this$0:Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;

    iget-object p1, p1, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->litwlist:Lcom/googlecode/javaewah/datastructure/BitSet;

    const/4 v0, 0x0

    .line 50
    invoke-virtual {p1, v0}, Lcom/googlecode/javaewah/datastructure/BitSet;->nextSetBit(I)I

    move-result p1

    iput p1, p0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32$1$1;->k:I

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 2

    .line 54
    iget v0, p0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32$1$1;->k:I

    if-ltz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public next()Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;
    .registers 4

    .line 59
    iget-object v0, p0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32$1$1;->this$1:Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32$1;

    iget-object v0, v0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32$1;->this$0:Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;

    iget-object v0, v0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->rw:[Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;

    iget v1, p0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32$1$1;->k:I

    aget-object v0, v0, v1

    .line 60
    iget-object v1, p0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32$1$1;->this$1:Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32$1;

    iget-object v1, v1, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32$1;->this$0:Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;

    iget-object v1, v1, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->litwlist:Lcom/googlecode/javaewah/datastructure/BitSet;

    iget v2, p0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32$1$1;->k:I

    add-int/lit8 v2, v2, 0x1

    .line 61
    invoke-virtual {v1, v2}, Lcom/googlecode/javaewah/datastructure/BitSet;->nextSetBit(I)I

    move-result v1

    iput v1, p0, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32$1$1;->k:I

    return-object v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .registers 2

    .line 48
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32$1$1;->next()Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;

    move-result-object v0

    return-object v0
.end method

.method public remove()V
    .registers 3

    .line 67
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "N/A"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
