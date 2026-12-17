###### Class com.googlecode.javaewah.datastructure.BitSet (com.googlecode.javaewah.datastructure.BitSet)
.class public Lcom/googlecode/javaewah/datastructure/BitSet;
.super Ljava/lang/Object;
.source "BitSet.java"

# interfaces
.implements Ljava/lang/Cloneable;
.implements Ljava/lang/Iterable;
.implements Ljava/io/Externalizable;
.implements Lcom/googlecode/javaewah/datastructure/WordArray;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Cloneable;",
        "Ljava/lang/Iterable<",
        "Ljava/lang/Integer;",
        ">;",
        "Ljava/io/Externalizable;",
        "Lcom/googlecode/javaewah/datastructure/WordArray;"
    }
.end annotation


# static fields
.field static final serialVersionUID:J = 0x6efd887e3934ab22L


# instance fields
.field data:[J


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    new-array v0, v0, [J

    .line 45
    iput-object v0, p0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    return-void
.end method

.method public constructor <init>(I)V
    .registers 2

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    add-int/lit8 p1, p1, 0x3f

    .line 41
    div-int/lit8 p1, p1, 0x40

    new-array p1, p1, [J

    iput-object p1, p0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    return-void
.end method

.method public static varargs bitmapOf([I)Lcom/googlecode/javaewah/datastructure/BitSet;
    .registers 6

    .line 642
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_4
    if-ge v2, v0, :cond_e

    aget v4, p0, v2

    if-ge v3, v4, :cond_b

    move v3, v4

    :cond_b
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 644
    :cond_e
    new-instance v0, Lcom/googlecode/javaewah/datastructure/BitSet;

    add-int/lit8 v3, v3, 0x1

    invoke-direct {v0, v3}, Lcom/googlecode/javaewah/datastructure/BitSet;-><init>(I)V

    .line 645
    array-length v2, p0

    :goto_16
    if-ge v1, v2, :cond_20

    aget v3, p0, v1

    .line 646
    invoke-virtual {v0, v3}, Lcom/googlecode/javaewah/datastructure/BitSet;->set(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_16

    :cond_20
    return-object v0
.end method


# virtual methods
.method public and(Lcom/googlecode/javaewah/datastructure/WordArray;)V
    .registers 8

    const/4 v0, 0x0

    .line 54
    :goto_1
    invoke-virtual {p0}, Lcom/googlecode/javaewah/datastructure/BitSet;->getNumberOfWords()I

    move-result v1

    invoke-interface {p1}, Lcom/googlecode/javaewah/datastructure/WordArray;->getNumberOfWords()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    if-ge v0, v1, :cond_1d

    .line 55
    iget-object v1, p0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    aget-wide v2, v1, v0

    invoke-interface {p1, v0}, Lcom/googlecode/javaewah/datastructure/WordArray;->getWord(I)J

    move-result-wide v4

    and-long/2addr v2, v4

    aput-wide v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1d
    return-void
.end method

.method public andNot(Lcom/googlecode/javaewah/datastructure/WordArray;)V
    .registers 8

    const/4 v0, 0x0

    .line 85
    :goto_1
    invoke-virtual {p0}, Lcom/googlecode/javaewah/datastructure/BitSet;->getNumberOfWords()I

    move-result v1

    invoke-interface {p1}, Lcom/googlecode/javaewah/datastructure/WordArray;->getNumberOfWords()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    if-ge v0, v1, :cond_1e

    .line 86
    iget-object v1, p0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    aget-wide v2, v1, v0

    invoke-interface {p1, v0}, Lcom/googlecode/javaewah/datastructure/WordArray;->getWord(I)J

    move-result-wide v4

    not-long v4, v4

    and-long/2addr v2, v4

    aput-wide v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1e
    return-void
.end method

.method public andNotcardinality(Lcom/googlecode/javaewah/datastructure/WordArray;)I
    .registers 8

    const/4 v0, 0x0

    move v1, v0

    .line 98
    :goto_2
    invoke-virtual {p0}, Lcom/googlecode/javaewah/datastructure/BitSet;->getNumberOfWords()I

    move-result v2

    invoke-interface {p1}, Lcom/googlecode/javaewah/datastructure/WordArray;->getNumberOfWords()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    if-ge v0, v2, :cond_22

    .line 99
    invoke-virtual {p0, v0}, Lcom/googlecode/javaewah/datastructure/BitSet;->getWord(I)J

    move-result-wide v2

    invoke-interface {p1, v0}, Lcom/googlecode/javaewah/datastructure/WordArray;->getWord(I)J

    move-result-wide v4

    not-long v4, v4

    and-long/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Long;->bitCount(J)I

    move-result v2

    add-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_22
    return v1
.end method

.method public andcardinality(Lcom/googlecode/javaewah/datastructure/WordArray;)I
    .registers 8

    const/4 v0, 0x0

    move v1, v0

    .line 70
    :goto_2
    invoke-virtual {p0}, Lcom/googlecode/javaewah/datastructure/BitSet;->getNumberOfWords()I

    move-result v2

    invoke-interface {p1}, Lcom/googlecode/javaewah/datastructure/WordArray;->getNumberOfWords()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    if-ge v0, v2, :cond_21

    .line 71
    invoke-virtual {p0, v0}, Lcom/googlecode/javaewah/datastructure/BitSet;->getWord(I)J

    move-result-wide v2

    invoke-interface {p1, v0}, Lcom/googlecode/javaewah/datastructure/WordArray;->getWord(I)J

    move-result-wide v4

    and-long/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Long;->bitCount(J)I

    move-result v2

    add-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_21
    return v1
.end method

.method public cardinality()I
    .registers 7

    .line 111
    iget-object v0, p0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    if-ge v2, v1, :cond_11

    aget-wide v4, v0, v2

    .line 112
    invoke-static {v4, v5}, Ljava/lang/Long;->bitCount(J)I

    move-result v4

    add-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_11
    return v3
.end method

.method public clear()V
    .registers 4

    .line 121
    iget-object v0, p0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    const-wide/16 v1, 0x0

    invoke-static {v0, v1, v2}, Ljava/util/Arrays;->fill([JJ)V

    return-void
.end method

.method public clear(I)V
    .registers 2

    .line 131
    invoke-virtual {p0, p1}, Lcom/googlecode/javaewah/datastructure/BitSet;->unset(I)V

    return-void
.end method

.method public clear(II)V
    .registers 12

    if-ne p1, p2, :cond_3

    return-void

    .line 143
    :cond_3
    div-int/lit8 v0, p1, 0x40

    add-int/lit8 v1, p2, -0x1

    .line 144
    div-int/lit8 v1, v1, 0x40

    const-wide/16 v2, -0x1

    if-ne v0, v1, :cond_1c

    .line 146
    iget-object v1, p0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    aget-wide v4, v1, v0

    shl-long v6, v2, p1

    neg-int p1, p2

    ushr-long p1, v2, p1

    and-long/2addr p1, v6

    not-long p1, p1

    and-long/2addr p1, v4

    aput-wide p1, v1, v0

    return-void

    .line 149
    :cond_1c
    iget-object v4, p0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    aget-wide v5, v4, v0

    shl-long v7, v2, p1

    not-long v7, v7

    and-long/2addr v5, v7

    aput-wide v5, v4, v0

    :goto_26
    add-int/lit8 v0, v0, 0x1

    if-ge v0, v1, :cond_31

    .line 151
    iget-object p1, p0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    const-wide/16 v4, 0x0

    aput-wide v4, p1, v0

    goto :goto_26

    .line 152
    :cond_31
    iget-object p1, p0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    aget-wide v4, p1, v1

    neg-int p2, p2

    ushr-long/2addr v2, p2

    not-long v2, v2

    and-long/2addr v2, v4

    aput-wide v2, p1, v1

    return-void
.end method

.method public clone()Lcom/googlecode/javaewah/datastructure/BitSet;
    .registers 4

    .line 159
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/googlecode/javaewah/datastructure/BitSet;

    .line 160
    iget-object v1, p0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    invoke-virtual {p0}, Lcom/googlecode/javaewah/datastructure/BitSet;->getNumberOfWords()I

    move-result v2

    invoke-static {v1, v2}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v1

    iput-object v1, v0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J
    :try_end_12
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_12} :catch_13

    return-object v0

    :catch_13
    const/4 v0, 0x0

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 32
    invoke-virtual {p0}, Lcom/googlecode/javaewah/datastructure/BitSet;->clone()Lcom/googlecode/javaewah/datastructure/BitSet;

    move-result-object v0

    return-object v0
.end method

.method public deserialize(Ljava/io/DataInput;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 578
    invoke-interface {p1}, Ljava/io/DataInput;->readLong()J

    move-result-wide v0

    long-to-int v0, v0

    .line 579
    new-array v1, v0, [J

    iput-object v1, p0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    const/4 v1, 0x0

    :goto_a
    if-ge v1, v0, :cond_17

    .line 581
    iget-object v2, p0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    invoke-interface {p1}, Ljava/io/DataInput;->readLong()J

    move-result-wide v3

    aput-wide v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    :cond_17
    return-void
.end method

.method public empty()Z
    .registers 9

    .line 196
    iget-object v0, p0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    if-ge v3, v1, :cond_13

    aget-wide v4, v0, v3

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-eqz v4, :cond_10

    return v2

    :cond_10
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_13
    const/4 v0, 0x1

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 9

    .line 169
    instance-of v0, p1, Lcom/googlecode/javaewah/datastructure/WordArray;

    const/4 v1, 0x0

    if-eqz v0, :cond_5d

    .line 170
    check-cast p1, Lcom/googlecode/javaewah/datastructure/WordArray;

    move v0, v1

    .line 171
    :goto_8
    invoke-virtual {p0}, Lcom/googlecode/javaewah/datastructure/BitSet;->getNumberOfWords()I

    move-result v2

    .line 172
    invoke-interface {p1}, Lcom/googlecode/javaewah/datastructure/WordArray;->getNumberOfWords()I

    move-result v3

    .line 171
    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    if-ge v0, v2, :cond_26

    .line 173
    invoke-virtual {p0, v0}, Lcom/googlecode/javaewah/datastructure/BitSet;->getWord(I)J

    move-result-wide v2

    invoke-interface {p1, v0}, Lcom/googlecode/javaewah/datastructure/WordArray;->getWord(I)J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-eqz v2, :cond_23

    return v1

    :cond_23
    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    .line 176
    :cond_26
    invoke-interface {p1}, Lcom/googlecode/javaewah/datastructure/WordArray;->getNumberOfWords()I

    move-result v0

    invoke-virtual {p0}, Lcom/googlecode/javaewah/datastructure/BitSet;->getNumberOfWords()I

    move-result v2

    if-ge v0, v2, :cond_32

    move-object v0, p0

    goto :goto_33

    :cond_32
    move-object v0, p1

    .line 178
    :goto_33
    invoke-virtual {p0}, Lcom/googlecode/javaewah/datastructure/BitSet;->getNumberOfWords()I

    move-result v2

    .line 179
    invoke-interface {p1}, Lcom/googlecode/javaewah/datastructure/WordArray;->getNumberOfWords()I

    move-result v3

    .line 178
    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 179
    :goto_3f
    invoke-virtual {p0}, Lcom/googlecode/javaewah/datastructure/BitSet;->getNumberOfWords()I

    move-result v3

    .line 180
    invoke-interface {p1}, Lcom/googlecode/javaewah/datastructure/WordArray;->getNumberOfWords()I

    move-result v4

    .line 179
    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    if-ge v2, v3, :cond_5b

    .line 181
    invoke-interface {v0, v2}, Lcom/googlecode/javaewah/datastructure/WordArray;->getWord(I)J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-eqz v3, :cond_58

    return v1

    :cond_58
    add-int/lit8 v2, v2, 0x1

    goto :goto_3f

    :cond_5b
    const/4 p1, 0x1

    return p1

    :cond_5d
    return v1
.end method

.method public flip(I)V
    .registers 8

    .line 206
    iget-object v0, p0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    div-int/lit8 v1, p1, 0x40

    aget-wide v2, v0, v1

    const-wide/16 v4, 0x1

    rem-int/lit8 p1, p1, 0x40

    shl-long/2addr v4, p1

    xor-long/2addr v2, v4

    aput-wide v2, v0, v1

    return-void
.end method

.method public flip(II)V
    .registers 12

    if-ne p1, p2, :cond_3

    return-void

    .line 218
    :cond_3
    div-int/lit8 v0, p1, 0x40

    add-int/lit8 v1, p2, -0x1

    .line 219
    div-int/lit8 v1, v1, 0x40

    .line 220
    iget-object v2, p0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    aget-wide v3, v2, v0

    const-wide/16 v5, -0x1

    shl-long v7, v5, p1

    not-long v7, v7

    xor-long/2addr v3, v7

    aput-wide v3, v2, v0

    :goto_15
    if-ge v0, v1, :cond_21

    .line 222
    iget-object p1, p0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    aget-wide v2, p1, v0

    not-long v2, v2

    aput-wide v2, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_15

    .line 223
    :cond_21
    iget-object p1, p0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    aget-wide v2, p1, v1

    neg-int p2, p2

    ushr-long v4, v5, p2

    xor-long/2addr v2, v4

    aput-wide v2, p1, v1

    return-void
.end method

.method public get(I)Z
    .registers 7

    .line 233
    iget-object v0, p0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    div-int/lit8 v1, p1, 0x40

    aget-wide v1, v0, v1

    const-wide/16 v3, 0x1

    rem-int/lit8 p1, p1, 0x40

    shl-long/2addr v3, p1

    and-long v0, v1, v3

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-eqz p1, :cond_15

    const/4 p1, 0x1

    goto :goto_16

    :cond_15
    const/4 p1, 0x0

    :goto_16
    return p1
.end method

.method public getNumberOfWords()I
    .registers 2

    .line 624
    iget-object v0, p0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    array-length v0, v0

    return v0
.end method

.method public getWord(I)J
    .registers 5

    .line 629
    iget-object v0, p0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    aget-wide v1, v0, p1

    return-wide v1
.end method

.method public hashCode()I
    .registers 8

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    .line 240
    :goto_3
    iget-object v3, p0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    array-length v3, v3

    if-ge v2, v3, :cond_14

    .line 241
    invoke-virtual {p0, v2}, Lcom/googlecode/javaewah/datastructure/BitSet;->getWord(I)J

    move-result-wide v3

    const/16 v5, 0x1f

    int-to-long v5, v5

    mul-long/2addr v0, v5

    add-long/2addr v0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_14
    long-to-int v0, v0

    return v0
.end method

.method public intIterator()Lcom/googlecode/javaewah/IntIterator;
    .registers 2

    .line 253
    new-instance v0, Lcom/googlecode/javaewah/datastructure/BitSet$1;

    invoke-direct {v0, p0}, Lcom/googlecode/javaewah/datastructure/BitSet$1;-><init>(Lcom/googlecode/javaewah/datastructure/BitSet;)V

    return-object v0
.end method

.method public intersects(Lcom/googlecode/javaewah/datastructure/WordArray;)Z
    .registers 8

    const/4 v0, 0x0

    move v1, v0

    .line 306
    :goto_2
    invoke-virtual {p0}, Lcom/googlecode/javaewah/datastructure/BitSet;->getNumberOfWords()I

    move-result v2

    invoke-interface {p1}, Lcom/googlecode/javaewah/datastructure/WordArray;->getNumberOfWords()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    if-ge v1, v2, :cond_24

    .line 307
    invoke-virtual {p0, v1}, Lcom/googlecode/javaewah/datastructure/BitSet;->getWord(I)J

    move-result-wide v2

    invoke-interface {p1, v1}, Lcom/googlecode/javaewah/datastructure/WordArray;->getWord(I)J

    move-result-wide v4

    and-long/2addr v2, v4

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_21

    const/4 p1, 0x1

    return p1

    :cond_21
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_24
    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 275
    new-instance v0, Lcom/googlecode/javaewah/datastructure/BitSet$2;

    invoke-direct {v0, p0}, Lcom/googlecode/javaewah/datastructure/BitSet$2;-><init>(Lcom/googlecode/javaewah/datastructure/BitSet;)V

    return-object v0
.end method

.method public nextSetBit(I)I
    .registers 9

    .line 320
    div-int/lit8 v0, p1, 0x40

    .line 321
    invoke-virtual {p0}, Lcom/googlecode/javaewah/datastructure/BitSet;->getNumberOfWords()I

    move-result v1

    const/4 v2, -0x1

    if-lt v0, v1, :cond_a

    return v2

    .line 323
    :cond_a
    iget-object v1, p0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    aget-wide v3, v1, v0

    ushr-long/2addr v3, p1

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-eqz v1, :cond_1b

    .line 326
    invoke-static {v3, v4}, Ljava/lang/Long;->numberOfTrailingZeros(J)I

    move-result v0

    add-int/2addr p1, v0

    return p1

    :cond_1b
    add-int/lit8 v0, v0, 0x1

    .line 329
    invoke-virtual {p0}, Lcom/googlecode/javaewah/datastructure/BitSet;->getNumberOfWords()I

    move-result p1

    if-ge v0, p1, :cond_33

    .line 330
    iget-object p1, p0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    aget-wide v3, p1, v0

    cmp-long p1, v3, v5

    if-eqz p1, :cond_1b

    mul-int/lit8 v0, v0, 0x40

    .line 333
    invoke-static {v3, v4}, Ljava/lang/Long;->numberOfTrailingZeros(J)I

    move-result p1

    add-int/2addr v0, p1

    return v0

    :cond_33
    return v2
.end method

.method public nextUnsetBit(I)I
    .registers 9

    .line 347
    div-int/lit8 v0, p1, 0x40

    .line 348
    invoke-virtual {p0}, Lcom/googlecode/javaewah/datastructure/BitSet;->getNumberOfWords()I

    move-result v1

    const/4 v2, -0x1

    if-lt v0, v1, :cond_a

    return v2

    .line 350
    :cond_a
    iget-object v1, p0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    aget-wide v3, v1, v0

    not-long v3, v3

    ushr-long/2addr v3, p1

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-eqz v1, :cond_1c

    .line 353
    invoke-static {v3, v4}, Ljava/lang/Long;->numberOfTrailingZeros(J)I

    move-result v0

    add-int/2addr p1, v0

    return p1

    :cond_1c
    add-int/lit8 v0, v0, 0x1

    .line 356
    invoke-virtual {p0}, Lcom/googlecode/javaewah/datastructure/BitSet;->getNumberOfWords()I

    move-result p1

    if-ge v0, p1, :cond_37

    .line 357
    iget-object p1, p0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    aget-wide v3, p1, v0

    const-wide/16 v5, -0x1

    cmp-long p1, v3, v5

    if-eqz p1, :cond_1c

    mul-int/lit8 v0, v0, 0x40

    not-long v1, v3

    .line 360
    invoke-static {v1, v2}, Ljava/lang/Long;->numberOfTrailingZeros(J)I

    move-result p1

    add-int/2addr v0, p1

    return v0

    :cond_37
    return v2
.end method

.method public or(Lcom/googlecode/javaewah/datastructure/WordArray;)V
    .registers 8

    .line 375
    invoke-virtual {p0}, Lcom/googlecode/javaewah/datastructure/BitSet;->getNumberOfWords()I

    move-result v0

    invoke-interface {p1}, Lcom/googlecode/javaewah/datastructure/WordArray;->getNumberOfWords()I

    move-result v1

    if-ge v0, v1, :cond_13

    .line 376
    invoke-interface {p1}, Lcom/googlecode/javaewah/datastructure/WordArray;->getNumberOfWords()I

    move-result v0

    mul-int/lit8 v0, v0, 0x40

    invoke-virtual {p0, v0}, Lcom/googlecode/javaewah/datastructure/BitSet;->resize(I)V

    :cond_13
    const/4 v0, 0x0

    .line 377
    :goto_14
    invoke-virtual {p0}, Lcom/googlecode/javaewah/datastructure/BitSet;->getNumberOfWords()I

    move-result v1

    if-ge v0, v1, :cond_28

    .line 378
    iget-object v1, p0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    aget-wide v2, v1, v0

    invoke-interface {p1, v0}, Lcom/googlecode/javaewah/datastructure/WordArray;->getWord(I)J

    move-result-wide v4

    or-long/2addr v2, v4

    aput-wide v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_14

    :cond_28
    return-void
.end method

.method public orcardinality(Lcom/googlecode/javaewah/datastructure/WordArray;)I
    .registers 8

    const/4 v0, 0x0

    move v1, v0

    .line 392
    :goto_2
    invoke-virtual {p0}, Lcom/googlecode/javaewah/datastructure/BitSet;->getNumberOfWords()I

    move-result v2

    invoke-interface {p1}, Lcom/googlecode/javaewah/datastructure/WordArray;->getNumberOfWords()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    if-ge v0, v2, :cond_21

    .line 393
    invoke-virtual {p0, v0}, Lcom/googlecode/javaewah/datastructure/BitSet;->getWord(I)J

    move-result-wide v2

    invoke-interface {p1, v0}, Lcom/googlecode/javaewah/datastructure/WordArray;->getWord(I)J

    move-result-wide v4

    or-long/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Long;->bitCount(J)I

    move-result v2

    add-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 395
    :cond_21
    invoke-interface {p1}, Lcom/googlecode/javaewah/datastructure/WordArray;->getNumberOfWords()I

    move-result v0

    invoke-virtual {p0}, Lcom/googlecode/javaewah/datastructure/BitSet;->getNumberOfWords()I

    move-result v2

    if-ge v0, v2, :cond_2d

    move-object v0, p0

    goto :goto_2e

    :cond_2d
    move-object v0, p1

    .line 396
    :goto_2e
    invoke-virtual {p0}, Lcom/googlecode/javaewah/datastructure/BitSet;->getNumberOfWords()I

    move-result v2

    invoke-interface {p1}, Lcom/googlecode/javaewah/datastructure/WordArray;->getNumberOfWords()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 397
    :goto_3a
    invoke-virtual {p0}, Lcom/googlecode/javaewah/datastructure/BitSet;->getNumberOfWords()I

    move-result v3

    invoke-interface {p1}, Lcom/googlecode/javaewah/datastructure/WordArray;->getNumberOfWords()I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    if-ge v2, v3, :cond_54

    .line 398
    invoke-interface {v0, v2}, Lcom/googlecode/javaewah/datastructure/WordArray;->getWord(I)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->bitCount(J)I

    move-result v3

    add-int/2addr v1, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_3a

    :cond_54
    return v1
.end method

.method public readExternal(Ljava/io/ObjectInput;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 554
    invoke-virtual {p0, p1}, Lcom/googlecode/javaewah/datastructure/BitSet;->deserialize(Ljava/io/DataInput;)V

    return-void
.end method

.method public removeWord(I)V
    .registers 7

    .line 410
    iget-object v0, p0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    array-length v1, v0

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    new-array v1, v1, [J

    const/4 v3, 0x0

    if-nez p1, :cond_f

    add-int/lit8 v4, p1, -0x1

    .line 412
    invoke-static {v0, v2, v1, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 414
    :cond_f
    iget-object v0, p0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    add-int/lit8 v2, p1, -0x1

    invoke-static {v0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 415
    iget-object v0, p0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    array-length v3, v0

    sub-int/2addr v3, p1

    invoke-static {v0, p1, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 416
    iput-object v1, p0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    return-void
.end method

.method public resize(I)V
    .registers 3

    .line 425
    iget-object v0, p0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    add-int/lit8 p1, p1, 0x3f

    div-int/lit8 p1, p1, 0x40

    invoke-static {v0, p1}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object p1

    iput-object p1, p0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    return-void
.end method

.method public serialize(Ljava/io/DataOutput;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 566
    invoke-virtual {p0}, Lcom/googlecode/javaewah/datastructure/BitSet;->getNumberOfWords()I

    move-result v0

    int-to-long v0, v0

    invoke-interface {p1, v0, v1}, Ljava/io/DataOutput;->writeLong(J)V

    .line 567
    iget-object v0, p0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    array-length v1, v0

    const/4 v2, 0x0

    :goto_c
    if-ge v2, v1, :cond_16

    aget-wide v3, v0, v2

    .line 568
    invoke-interface {p1, v3, v4}, Ljava/io/DataOutput;->writeLong(J)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    :cond_16
    return-void
.end method

.method public set(I)V
    .registers 8

    .line 434
    iget-object v0, p0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    div-int/lit8 v1, p1, 0x40

    aget-wide v2, v0, v1

    const-wide/16 v4, 0x1

    rem-int/lit8 p1, p1, 0x40

    shl-long/2addr v4, p1

    or-long/2addr v2, v4

    aput-wide v2, v0, v1

    return-void
.end method

.method public set(II)V
    .registers 12

    if-ne p1, p2, :cond_3

    return-void

    .line 460
    :cond_3
    div-int/lit8 v0, p1, 0x40

    add-int/lit8 v1, p2, -0x1

    .line 461
    div-int/lit8 v1, v1, 0x40

    const-wide/16 v2, -0x1

    if-ne v0, v1, :cond_1b

    .line 463
    iget-object v1, p0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    aget-wide v4, v1, v0

    shl-long v6, v2, p1

    neg-int p1, p2

    ushr-long p1, v2, p1

    and-long/2addr p1, v6

    or-long/2addr p1, v4

    aput-wide p1, v1, v0

    return-void

    .line 466
    :cond_1b
    iget-object v4, p0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    aget-wide v5, v4, v0

    shl-long v7, v2, p1

    or-long/2addr v5, v7

    aput-wide v5, v4, v0

    :goto_24
    add-int/lit8 v0, v0, 0x1

    if-ge v0, v1, :cond_2d

    .line 468
    iget-object p1, p0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    aput-wide v2, p1, v0

    goto :goto_24

    .line 469
    :cond_2d
    iget-object p1, p0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    aget-wide v4, p1, v1

    neg-int p2, p2

    ushr-long/2addr v2, p2

    or-long/2addr v2, v4

    aput-wide v2, p1, v1

    return-void
.end method

.method public set(IIZ)V
    .registers 4

    if-eqz p3, :cond_6

    .line 484
    invoke-virtual {p0, p1, p2}, Lcom/googlecode/javaewah/datastructure/BitSet;->set(II)V

    goto :goto_9

    .line 486
    :cond_6
    invoke-virtual {p0, p1, p2}, Lcom/googlecode/javaewah/datastructure/BitSet;->clear(II)V

    :goto_9
    return-void
.end method

.method public set(IZ)V
    .registers 3

    if-eqz p2, :cond_6

    .line 445
    invoke-virtual {p0, p1}, Lcom/googlecode/javaewah/datastructure/BitSet;->set(I)V

    goto :goto_9

    .line 447
    :cond_6
    invoke-virtual {p0, p1}, Lcom/googlecode/javaewah/datastructure/BitSet;->unset(I)V

    :goto_9
    return-void
.end method

.method public size()I
    .registers 2

    .line 496
    invoke-virtual {p0}, Lcom/googlecode/javaewah/datastructure/BitSet;->getNumberOfWords()I

    move-result v0

    mul-int/lit8 v0, v0, 0x40

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 652
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 653
    invoke-virtual {p0}, Lcom/googlecode/javaewah/datastructure/BitSet;->intIterator()Lcom/googlecode/javaewah/IntIterator;

    move-result-object v1

    .line 655
    invoke-interface {v1}, Lcom/googlecode/javaewah/IntIterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_19

    .line 656
    invoke-interface {v1}, Lcom/googlecode/javaewah/IntIterator;->next()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 657
    :cond_19
    :goto_19
    invoke-interface {v1}, Lcom/googlecode/javaewah/IntIterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2c

    const-string v2, ","

    .line 658
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 659
    invoke-interface {v1}, Lcom/googlecode/javaewah/IntIterator;->next()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_19

    :cond_2c
    const-string/jumbo v1, "}"

    .line 661
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 662
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public trim()V
    .registers 6

    .line 503
    invoke-virtual {p0}, Lcom/googlecode/javaewah/datastructure/BitSet;->getNumberOfWords()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_6
    if-ltz v0, :cond_26

    .line 504
    invoke-virtual {p0, v0}, Lcom/googlecode/javaewah/datastructure/BitSet;->getWord(I)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-eqz v1, :cond_23

    add-int/lit8 v0, v0, 0x1

    .line 505
    invoke-virtual {p0}, Lcom/googlecode/javaewah/datastructure/BitSet;->getNumberOfWords()I

    move-result v1

    if-ge v0, v1, :cond_22

    .line 506
    iget-object v1, p0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v0

    iput-object v0, p0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    :cond_22
    return-void

    :cond_23
    add-int/lit8 v0, v0, -0x1

    goto :goto_6

    :cond_26
    const/4 v0, 0x0

    new-array v0, v0, [J

    .line 509
    iput-object v0, p0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    return-void
.end method

.method public unset(I)V
    .registers 8

    .line 518
    iget-object v0, p0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    div-int/lit8 v1, p1, 0x40

    aget-wide v2, v0, v1

    const-wide/16 v4, 0x1

    rem-int/lit8 p1, p1, 0x40

    shl-long/2addr v4, p1

    not-long v4, v4

    and-long/2addr v2, v4

    aput-wide v2, v0, v1

    return-void
.end method

.method public unsetIntIterator()Lcom/googlecode/javaewah/IntIterator;
    .registers 2

    .line 527
    new-instance v0, Lcom/googlecode/javaewah/datastructure/BitSet$3;

    invoke-direct {v0, p0}, Lcom/googlecode/javaewah/datastructure/BitSet$3;-><init>(Lcom/googlecode/javaewah/datastructure/BitSet;)V

    return-object v0
.end method

.method public writeExternal(Ljava/io/ObjectOutput;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 548
    invoke-virtual {p0, p1}, Lcom/googlecode/javaewah/datastructure/BitSet;->serialize(Ljava/io/DataOutput;)V

    return-void
.end method

.method public xor(Lcom/googlecode/javaewah/datastructure/WordArray;)V
    .registers 8

    .line 592
    invoke-virtual {p0}, Lcom/googlecode/javaewah/datastructure/BitSet;->getNumberOfWords()I

    move-result v0

    invoke-interface {p1}, Lcom/googlecode/javaewah/datastructure/WordArray;->getNumberOfWords()I

    move-result v1

    if-ge v0, v1, :cond_13

    .line 593
    invoke-interface {p1}, Lcom/googlecode/javaewah/datastructure/WordArray;->getNumberOfWords()I

    move-result v0

    mul-int/lit8 v0, v0, 0x40

    invoke-virtual {p0, v0}, Lcom/googlecode/javaewah/datastructure/BitSet;->resize(I)V

    :cond_13
    const/4 v0, 0x0

    .line 594
    :goto_14
    invoke-virtual {p0}, Lcom/googlecode/javaewah/datastructure/BitSet;->getNumberOfWords()I

    move-result v1

    if-ge v0, v1, :cond_28

    .line 595
    iget-object v1, p0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    aget-wide v2, v1, v0

    invoke-interface {p1, v0}, Lcom/googlecode/javaewah/datastructure/WordArray;->getWord(I)J

    move-result-wide v4

    xor-long/2addr v2, v4

    aput-wide v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_14

    :cond_28
    return-void
.end method

.method public xorcardinality(Lcom/googlecode/javaewah/datastructure/WordArray;)I
    .registers 8

    const/4 v0, 0x0

    move v1, v0

    .line 609
    :goto_2
    invoke-virtual {p0}, Lcom/googlecode/javaewah/datastructure/BitSet;->getNumberOfWords()I

    move-result v2

    invoke-interface {p1}, Lcom/googlecode/javaewah/datastructure/WordArray;->getNumberOfWords()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    if-ge v0, v2, :cond_21

    .line 610
    invoke-virtual {p0, v0}, Lcom/googlecode/javaewah/datastructure/BitSet;->getWord(I)J

    move-result-wide v2

    invoke-interface {p1, v0}, Lcom/googlecode/javaewah/datastructure/WordArray;->getWord(I)J

    move-result-wide v4

    xor-long/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Long;->bitCount(J)I

    move-result v2

    add-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 612
    :cond_21
    invoke-interface {p1}, Lcom/googlecode/javaewah/datastructure/WordArray;->getNumberOfWords()I

    move-result v0

    invoke-virtual {p0}, Lcom/googlecode/javaewah/datastructure/BitSet;->getNumberOfWords()I

    move-result v2

    if-ge v0, v2, :cond_2d

    move-object v0, p0

    goto :goto_2e

    :cond_2d
    move-object v0, p1

    .line 614
    :goto_2e
    invoke-virtual {p0}, Lcom/googlecode/javaewah/datastructure/BitSet;->getNumberOfWords()I

    move-result v2

    invoke-interface {p1}, Lcom/googlecode/javaewah/datastructure/WordArray;->getNumberOfWords()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 615
    invoke-virtual {p0}, Lcom/googlecode/javaewah/datastructure/BitSet;->getNumberOfWords()I

    move-result v3

    invoke-interface {p1}, Lcom/googlecode/javaewah/datastructure/WordArray;->getNumberOfWords()I

    move-result p1

    invoke-static {v3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    :goto_46
    if-ge v2, p1, :cond_54

    .line 617
    invoke-interface {v0, v2}, Lcom/googlecode/javaewah/datastructure/WordArray;->getWord(I)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->bitCount(J)I

    move-result v3

    add-int/2addr v1, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_46

    :cond_54
    return v1
.end method

###### Class com.googlecode.javaewah.datastructure.BitSet.AnonymousClass1 (com.googlecode.javaewah.datastructure.BitSet$1)
.class Lcom/googlecode/javaewah/datastructure/BitSet$1;
.super Ljava/lang/Object;
.source "BitSet.java"

# interfaces
.implements Lcom/googlecode/javaewah/IntIterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/googlecode/javaewah/datastructure/BitSet;->intIterator()Lcom/googlecode/javaewah/IntIterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private i:I

.field private j:I

.field final synthetic this$0:Lcom/googlecode/javaewah/datastructure/BitSet;


# direct methods
.method constructor <init>(Lcom/googlecode/javaewah/datastructure/BitSet;)V
    .registers 3

    .line 253
    iput-object p1, p0, Lcom/googlecode/javaewah/datastructure/BitSet$1;->this$0:Lcom/googlecode/javaewah/datastructure/BitSet;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 266
    invoke-virtual {p1, v0}, Lcom/googlecode/javaewah/datastructure/BitSet;->nextSetBit(I)I

    move-result p1

    iput p1, p0, Lcom/googlecode/javaewah/datastructure/BitSet$1;->i:I

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 2

    .line 256
    iget v0, p0, Lcom/googlecode/javaewah/datastructure/BitSet$1;->i:I

    if-ltz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public next()I
    .registers 3

    .line 261
    iget v0, p0, Lcom/googlecode/javaewah/datastructure/BitSet$1;->i:I

    iput v0, p0, Lcom/googlecode/javaewah/datastructure/BitSet$1;->j:I

    .line 262
    iget-object v1, p0, Lcom/googlecode/javaewah/datastructure/BitSet$1;->this$0:Lcom/googlecode/javaewah/datastructure/BitSet;

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v1, v0}, Lcom/googlecode/javaewah/datastructure/BitSet;->nextSetBit(I)I

    move-result v0

    iput v0, p0, Lcom/googlecode/javaewah/datastructure/BitSet$1;->i:I

    .line 263
    iget v0, p0, Lcom/googlecode/javaewah/datastructure/BitSet$1;->j:I

    return v0
.end method

###### Class com.googlecode.javaewah.datastructure.BitSet.AnonymousClass2 (com.googlecode.javaewah.datastructure.BitSet$2)
.class Lcom/googlecode/javaewah/datastructure/BitSet$2;
.super Ljava/lang/Object;
.source "BitSet.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/googlecode/javaewah/datastructure/BitSet;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field private i:I

.field private j:I

.field final synthetic this$0:Lcom/googlecode/javaewah/datastructure/BitSet;


# direct methods
.method constructor <init>(Lcom/googlecode/javaewah/datastructure/BitSet;)V
    .registers 3

    .line 275
    iput-object p1, p0, Lcom/googlecode/javaewah/datastructure/BitSet$2;->this$0:Lcom/googlecode/javaewah/datastructure/BitSet;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 293
    invoke-virtual {p1, v0}, Lcom/googlecode/javaewah/datastructure/BitSet;->nextSetBit(I)I

    move-result p1

    iput p1, p0, Lcom/googlecode/javaewah/datastructure/BitSet$2;->i:I

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 2

    .line 278
    iget v0, p0, Lcom/googlecode/javaewah/datastructure/BitSet$2;->i:I

    if-ltz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public next()Ljava/lang/Integer;
    .registers 3

    .line 283
    iget v0, p0, Lcom/googlecode/javaewah/datastructure/BitSet$2;->i:I

    iput v0, p0, Lcom/googlecode/javaewah/datastructure/BitSet$2;->j:I

    .line 284
    iget-object v1, p0, Lcom/googlecode/javaewah/datastructure/BitSet$2;->this$0:Lcom/googlecode/javaewah/datastructure/BitSet;

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v1, v0}, Lcom/googlecode/javaewah/datastructure/BitSet;->nextSetBit(I)I

    move-result v0

    iput v0, p0, Lcom/googlecode/javaewah/datastructure/BitSet$2;->i:I

    .line 285
    iget v0, p0, Lcom/googlecode/javaewah/datastructure/BitSet$2;->j:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .registers 2

    .line 275
    invoke-virtual {p0}, Lcom/googlecode/javaewah/datastructure/BitSet$2;->next()Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public remove()V
    .registers 3

    .line 290
    iget-object v0, p0, Lcom/googlecode/javaewah/datastructure/BitSet$2;->this$0:Lcom/googlecode/javaewah/datastructure/BitSet;

    iget v1, p0, Lcom/googlecode/javaewah/datastructure/BitSet$2;->j:I

    invoke-virtual {v0, v1}, Lcom/googlecode/javaewah/datastructure/BitSet;->unset(I)V

    return-void
.end method

###### Class com.googlecode.javaewah.datastructure.BitSet.AnonymousClass3 (com.googlecode.javaewah.datastructure.BitSet$3)
.class Lcom/googlecode/javaewah/datastructure/BitSet$3;
.super Ljava/lang/Object;
.source "BitSet.java"

# interfaces
.implements Lcom/googlecode/javaewah/IntIterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/googlecode/javaewah/datastructure/BitSet;->unsetIntIterator()Lcom/googlecode/javaewah/IntIterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private i:I

.field private j:I

.field final synthetic this$0:Lcom/googlecode/javaewah/datastructure/BitSet;


# direct methods
.method constructor <init>(Lcom/googlecode/javaewah/datastructure/BitSet;)V
    .registers 3

    .line 527
    iput-object p1, p0, Lcom/googlecode/javaewah/datastructure/BitSet$3;->this$0:Lcom/googlecode/javaewah/datastructure/BitSet;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 540
    invoke-virtual {p1, v0}, Lcom/googlecode/javaewah/datastructure/BitSet;->nextUnsetBit(I)I

    move-result p1

    iput p1, p0, Lcom/googlecode/javaewah/datastructure/BitSet$3;->i:I

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 2

    .line 530
    iget v0, p0, Lcom/googlecode/javaewah/datastructure/BitSet$3;->i:I

    if-ltz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public next()I
    .registers 3

    .line 535
    iget v0, p0, Lcom/googlecode/javaewah/datastructure/BitSet$3;->i:I

    iput v0, p0, Lcom/googlecode/javaewah/datastructure/BitSet$3;->j:I

    .line 536
    iget-object v1, p0, Lcom/googlecode/javaewah/datastructure/BitSet$3;->this$0:Lcom/googlecode/javaewah/datastructure/BitSet;

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v1, v0}, Lcom/googlecode/javaewah/datastructure/BitSet;->nextUnsetBit(I)I

    move-result v0

    iput v0, p0, Lcom/googlecode/javaewah/datastructure/BitSet$3;->i:I

    .line 537
    iget v0, p0, Lcom/googlecode/javaewah/datastructure/BitSet$3;->j:I

    return v0
.end method
