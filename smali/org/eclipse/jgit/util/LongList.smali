###### Class org.eclipse.jgit.util.LongList (org.eclipse.jgit.util.LongList)
.class public Lorg/eclipse/jgit/util/LongList;
.super Ljava/lang/Object;
.source "LongList.java"


# instance fields
.field private count:I

.field private entries:[J


# direct methods
.method public constructor <init>()V
    .registers 2

    const/16 v0, 0xa

    .line 28
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/util/LongList;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .registers 2

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    new-array p1, p1, [J

    iput-object p1, p0, Lorg/eclipse/jgit/util/LongList;->entries:[J

    return-void
.end method

.method private grow()V
    .registers 5

    .line 138
    iget-object v0, p0, Lorg/eclipse/jgit/util/LongList;->entries:[J

    array-length v1, v0

    add-int/lit8 v1, v1, 0x10

    mul-int/lit8 v1, v1, 0x3

    div-int/lit8 v1, v1, 0x2

    new-array v1, v1, [J

    const/4 v2, 0x0

    .line 139
    iget v3, p0, Lorg/eclipse/jgit/util/LongList;->count:I

    invoke-static {v0, v2, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 140
    iput-object v1, p0, Lorg/eclipse/jgit/util/LongList;->entries:[J

    return-void
.end method


# virtual methods
.method public add(J)V
    .registers 6

    .line 93
    iget v0, p0, Lorg/eclipse/jgit/util/LongList;->count:I

    iget-object v1, p0, Lorg/eclipse/jgit/util/LongList;->entries:[J

    array-length v1, v1

    if-ne v0, v1, :cond_a

    .line 94
    invoke-direct {p0}, Lorg/eclipse/jgit/util/LongList;->grow()V

    .line 95
    :cond_a
    iget-object v0, p0, Lorg/eclipse/jgit/util/LongList;->entries:[J

    iget v1, p0, Lorg/eclipse/jgit/util/LongList;->count:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/eclipse/jgit/util/LongList;->count:I

    aput-wide p1, v0, v1

    return-void
.end method

.method public clear()V
    .registers 2

    const/4 v0, 0x0

    .line 83
    iput v0, p0, Lorg/eclipse/jgit/util/LongList;->count:I

    return-void
.end method

.method public contains(J)Z
    .registers 8

    const/4 v0, 0x0

    move v1, v0

    .line 73
    :goto_2
    iget v2, p0, Lorg/eclipse/jgit/util/LongList;->count:I

    if-lt v1, v2, :cond_7

    return v0

    .line 74
    :cond_7
    iget-object v2, p0, Lorg/eclipse/jgit/util/LongList;->entries:[J

    aget-wide v3, v2, v1

    cmp-long v2, v3, p1

    if-nez v2, :cond_11

    const/4 p1, 0x1

    return p1

    :cond_11
    add-int/lit8 v1, v1, 0x1

    goto :goto_2
.end method

.method public fillTo(IJ)V
    .registers 5

    .line 126
    :goto_0
    iget v0, p0, Lorg/eclipse/jgit/util/LongList;->count:I

    if-lt v0, p1, :cond_5

    return-void

    .line 127
    :cond_5
    invoke-virtual {p0, p2, p3}, Lorg/eclipse/jgit/util/LongList;->add(J)V

    goto :goto_0
.end method

.method public get(I)J
    .registers 5

    .line 60
    iget v0, p0, Lorg/eclipse/jgit/util/LongList;->count:I

    if-le v0, p1, :cond_9

    .line 62
    iget-object v0, p0, Lorg/eclipse/jgit/util/LongList;->entries:[J

    aget-wide v1, v0, p1

    return-wide v1

    .line 61
    :cond_9
    new-instance v0, Ljava/lang/ArrayIndexOutOfBoundsException;

    invoke-direct {v0, p1}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(I)V

    throw v0
.end method

.method public set(IJ)V
    .registers 5

    .line 107
    iget v0, p0, Lorg/eclipse/jgit/util/LongList;->count:I

    if-lt v0, p1, :cond_f

    if-ne v0, p1, :cond_a

    .line 110
    invoke-virtual {p0, p2, p3}, Lorg/eclipse/jgit/util/LongList;->add(J)V

    goto :goto_e

    .line 112
    :cond_a
    iget-object v0, p0, Lorg/eclipse/jgit/util/LongList;->entries:[J

    aput-wide p2, v0, p1

    :goto_e
    return-void

    .line 108
    :cond_f
    new-instance p2, Ljava/lang/ArrayIndexOutOfBoundsException;

    invoke-direct {p2, p1}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(I)V

    throw p2
.end method

.method public size()I
    .registers 2

    .line 47
    iget v0, p0, Lorg/eclipse/jgit/util/LongList;->count:I

    return v0
.end method

.method public sort()V
    .registers 4

    .line 134
    iget-object v0, p0, Lorg/eclipse/jgit/util/LongList;->entries:[J

    const/4 v1, 0x0

    iget v2, p0, Lorg/eclipse/jgit/util/LongList;->count:I

    invoke-static {v0, v1, v2}, Ljava/util/Arrays;->sort([JII)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    .line 146
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 148
    :goto_8
    iget v2, p0, Lorg/eclipse/jgit/util/LongList;->count:I

    if-lt v1, v2, :cond_16

    const/16 v1, 0x5d

    .line 153
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 154
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_16
    if-lez v1, :cond_1d

    const-string v2, ", "

    .line 150
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 151
    :cond_1d
    iget-object v2, p0, Lorg/eclipse/jgit/util/LongList;->entries:[J

    aget-wide v3, v2, v1

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_8
.end method
