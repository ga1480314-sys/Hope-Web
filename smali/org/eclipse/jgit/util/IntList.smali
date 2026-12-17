###### Class org.eclipse.jgit.util.IntList (org.eclipse.jgit.util.IntList)
.class public Lorg/eclipse/jgit/util/IntList;
.super Ljava/lang/Object;
.source "IntList.java"


# instance fields
.field private count:I

.field private entries:[I


# direct methods
.method public constructor <init>()V
    .registers 2

    const/16 v0, 0xa

    .line 26
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/util/IntList;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .registers 2

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    new-array p1, p1, [I

    iput-object p1, p0, Lorg/eclipse/jgit/util/IntList;->entries:[I

    return-void
.end method

.method private grow()V
    .registers 5

    .line 130
    iget-object v0, p0, Lorg/eclipse/jgit/util/IntList;->entries:[I

    array-length v1, v0

    add-int/lit8 v1, v1, 0x10

    mul-int/lit8 v1, v1, 0x3

    div-int/lit8 v1, v1, 0x2

    new-array v1, v1, [I

    const/4 v2, 0x0

    .line 131
    iget v3, p0, Lorg/eclipse/jgit/util/IntList;->count:I

    invoke-static {v0, v2, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 132
    iput-object v1, p0, Lorg/eclipse/jgit/util/IntList;->entries:[I

    return-void
.end method


# virtual methods
.method public add(I)V
    .registers 5

    .line 92
    iget v0, p0, Lorg/eclipse/jgit/util/IntList;->count:I

    iget-object v1, p0, Lorg/eclipse/jgit/util/IntList;->entries:[I

    array-length v1, v1

    if-ne v0, v1, :cond_a

    .line 93
    invoke-direct {p0}, Lorg/eclipse/jgit/util/IntList;->grow()V

    .line 94
    :cond_a
    iget-object v0, p0, Lorg/eclipse/jgit/util/IntList;->entries:[I

    iget v1, p0, Lorg/eclipse/jgit/util/IntList;->count:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/eclipse/jgit/util/IntList;->count:I

    aput p1, v0, v1

    return-void
.end method

.method public clear()V
    .registers 2

    const/4 v0, 0x0

    .line 82
    iput v0, p0, Lorg/eclipse/jgit/util/IntList;->count:I

    return-void
.end method

.method public contains(I)Z
    .registers 5

    const/4 v0, 0x0

    move v1, v0

    .line 57
    :goto_2
    iget v2, p0, Lorg/eclipse/jgit/util/IntList;->count:I

    if-lt v1, v2, :cond_7

    return v0

    .line 58
    :cond_7
    iget-object v2, p0, Lorg/eclipse/jgit/util/IntList;->entries:[I

    aget v2, v2, v1

    if-ne v2, p1, :cond_f

    const/4 p1, 0x1

    return p1

    :cond_f
    add-int/lit8 v1, v1, 0x1

    goto :goto_2
.end method

.method public fillTo(II)V
    .registers 4

    .line 125
    :goto_0
    iget v0, p0, Lorg/eclipse/jgit/util/IntList;->count:I

    if-lt v0, p1, :cond_5

    return-void

    .line 126
    :cond_5
    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/util/IntList;->add(I)V

    goto :goto_0
.end method

.method public get(I)I
    .registers 3

    .line 73
    iget v0, p0, Lorg/eclipse/jgit/util/IntList;->count:I

    if-le v0, p1, :cond_9

    .line 75
    iget-object v0, p0, Lorg/eclipse/jgit/util/IntList;->entries:[I

    aget p1, v0, p1

    return p1

    .line 74
    :cond_9
    new-instance v0, Ljava/lang/ArrayIndexOutOfBoundsException;

    invoke-direct {v0, p1}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(I)V

    throw v0
.end method

.method public set(II)V
    .registers 4

    .line 106
    iget v0, p0, Lorg/eclipse/jgit/util/IntList;->count:I

    if-lt v0, p1, :cond_f

    if-ne v0, p1, :cond_a

    .line 109
    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/util/IntList;->add(I)V

    goto :goto_e

    .line 111
    :cond_a
    iget-object v0, p0, Lorg/eclipse/jgit/util/IntList;->entries:[I

    aput p2, v0, p1

    :goto_e
    return-void

    .line 107
    :cond_f
    new-instance p2, Ljava/lang/ArrayIndexOutOfBoundsException;

    invoke-direct {p2, p1}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(I)V

    throw p2
.end method

.method public size()I
    .registers 2

    .line 45
    iget v0, p0, Lorg/eclipse/jgit/util/IntList;->count:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 138
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 140
    :goto_8
    iget v2, p0, Lorg/eclipse/jgit/util/IntList;->count:I

    if-lt v1, v2, :cond_16

    const/16 v1, 0x5d

    .line 145
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 146
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_16
    if-lez v1, :cond_1d

    const-string v2, ", "

    .line 142
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 143
    :cond_1d
    iget-object v2, p0, Lorg/eclipse/jgit/util/IntList;->entries:[I

    aget v2, v2, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_8
.end method
