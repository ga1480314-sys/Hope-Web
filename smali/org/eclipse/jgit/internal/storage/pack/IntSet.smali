###### Class org.eclipse.jgit.internal.storage.pack.IntSet (org.eclipse.jgit.internal.storage.pack.IntSet)
.class Lorg/eclipse/jgit/internal/storage/pack/IntSet;
.super Ljava/lang/Object;
.source "IntSet.java"


# instance fields
.field private cnt:I

.field private set:[I


# direct methods
.method constructor <init>()V
    .registers 2

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x40

    new-array v0, v0, [I

    .line 19
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/IntSet;->set:[I

    return-void
.end method


# virtual methods
.method add(I)Z
    .registers 9

    .line 23
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/pack/IntSet;->cnt:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_d

    .line 27
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/IntSet;->set:[I

    aput p1, v0, v2

    .line 28
    iput v1, p0, Lorg/eclipse/jgit/internal/storage/pack/IntSet;->cnt:I

    return v1

    :cond_d
    move v3, v2

    :cond_e
    add-int v4, v3, v0

    ushr-int/2addr v4, v1

    .line 34
    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/pack/IntSet;->set:[I

    aget v6, v5, v4

    if-ge p1, v6, :cond_19

    move v0, v4

    goto :goto_1e

    :cond_19
    if-ne p1, v6, :cond_1c

    return v2

    :cond_1c
    add-int/lit8 v3, v4, 0x1

    :goto_1e
    if-lt v3, v0, :cond_e

    .line 42
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/pack/IntSet;->cnt:I

    array-length v4, v5

    if-ne v0, v4, :cond_2f

    .line 43
    array-length v4, v5

    mul-int/lit8 v4, v4, 0x2

    new-array v4, v4, [I

    .line 44
    invoke-static {v5, v2, v4, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 45
    iput-object v4, p0, Lorg/eclipse/jgit/internal/storage/pack/IntSet;->set:[I

    .line 48
    :cond_2f
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/pack/IntSet;->cnt:I

    if-ge v3, v0, :cond_3b

    .line 49
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/pack/IntSet;->set:[I

    add-int/lit8 v4, v3, 0x1

    sub-int/2addr v0, v3

    invoke-static {v2, v3, v2, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 50
    :cond_3b
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/IntSet;->set:[I

    aput p1, v0, v3

    .line 51
    iget p1, p0, Lorg/eclipse/jgit/internal/storage/pack/IntSet;->cnt:I

    add-int/2addr p1, v1

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/pack/IntSet;->cnt:I

    return v1
.end method
