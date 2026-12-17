###### Class com.googlecode.javaewah.datastructure.ImmutableBitSet (com.googlecode.javaewah.datastructure.ImmutableBitSet)
.class public Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;
.super Ljava/lang/Object;
.source "ImmutableBitSet.java"

# interfaces
.implements Ljava/lang/Cloneable;
.implements Ljava/lang/Iterable;
.implements Lcom/googlecode/javaewah/datastructure/WordArray;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Cloneable;",
        "Ljava/lang/Iterable<",
        "Ljava/lang/Integer;",
        ">;",
        "Lcom/googlecode/javaewah/datastructure/WordArray;"
    }
.end annotation


# instance fields
.field private data:Ljava/nio/LongBuffer;


# direct methods
.method public constructor <init>(Ljava/nio/LongBuffer;)V
    .registers 4

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 33
    invoke-virtual {p1, v0}, Ljava/nio/LongBuffer;->get(I)J

    move-result-wide v0

    long-to-int v0, v0

    .line 34
    invoke-virtual {p1}, Ljava/nio/LongBuffer;->slice()Ljava/nio/LongBuffer;

    move-result-object p1

    const/4 v1, 0x1

    .line 35
    invoke-virtual {p1, v1}, Ljava/nio/LongBuffer;->position(I)Ljava/nio/Buffer;

    .line 36
    invoke-virtual {p1}, Ljava/nio/LongBuffer;->slice()Ljava/nio/LongBuffer;

    move-result-object p1

    iput-object p1, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;->data:Ljava/nio/LongBuffer;

    .line 37
    invoke-virtual {p1, v0}, Ljava/nio/LongBuffer;->limit(I)Ljava/nio/Buffer;

    return-void
.end method


# virtual methods
.method public asBitSet()Lcom/googlecode/javaewah/datastructure/BitSet;
    .registers 6

    .line 45
    new-instance v0, Lcom/googlecode/javaewah/datastructure/BitSet;

    invoke-virtual {p0}, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;->size()I

    move-result v1

    invoke-direct {v0, v1}, Lcom/googlecode/javaewah/datastructure/BitSet;-><init>(I)V

    .line 46
    iget-object v1, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;->data:Ljava/nio/LongBuffer;

    invoke-virtual {v1}, Ljava/nio/LongBuffer;->rewind()Ljava/nio/Buffer;

    .line 47
    iget-object v1, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;->data:Ljava/nio/LongBuffer;

    iget-object v2, v0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    iget-object v3, v0, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    array-length v3, v3

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Ljava/nio/LongBuffer;->get([JII)Ljava/nio/LongBuffer;

    return-object v0
.end method

.method public cardinality()I
    .registers 6

    .line 58
    iget-object v0, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;->data:Ljava/nio/LongBuffer;

    invoke-virtual {v0}, Ljava/nio/LongBuffer;->limit()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_8
    if-ge v1, v0, :cond_18

    .line 60
    iget-object v3, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;->data:Ljava/nio/LongBuffer;

    invoke-virtual {v3, v1}, Ljava/nio/LongBuffer;->get(I)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->bitCount(J)I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_18
    return v2
.end method

.method public clone()Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;
    .registers 3

    .line 68
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;

    .line 69
    iget-object v1, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;->data:Ljava/nio/LongBuffer;

    invoke-virtual {v1}, Ljava/nio/LongBuffer;->duplicate()Ljava/nio/LongBuffer;

    move-result-object v1

    iput-object v1, v0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;->data:Ljava/nio/LongBuffer;
    :try_end_e
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_e} :catch_f

    return-object v0

    :catch_f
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

    .line 22
    invoke-virtual {p0}, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;->clone()Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;

    move-result-object v0

    return-object v0
.end method

.method public empty()Z
    .registers 8

    .line 105
    iget-object v0, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;->data:Ljava/nio/LongBuffer;

    invoke-virtual {v0}, Ljava/nio/LongBuffer;->limit()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_8
    if-ge v2, v0, :cond_1a

    .line 107
    iget-object v3, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;->data:Ljava/nio/LongBuffer;

    invoke-virtual {v3, v2}, Ljava/nio/LongBuffer;->get(I)J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-eqz v3, :cond_17

    return v1

    :cond_17
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_1a
    const/4 v0, 0x1

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 9

    .line 78
    instance-of v0, p1, Lcom/googlecode/javaewah/datastructure/WordArray;

    const/4 v1, 0x0

    if-eqz v0, :cond_5d

    .line 79
    check-cast p1, Lcom/googlecode/javaewah/datastructure/WordArray;

    move v0, v1

    .line 80
    :goto_8
    invoke-virtual {p0}, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;->getNumberOfWords()I

    move-result v2

    .line 81
    invoke-interface {p1}, Lcom/googlecode/javaewah/datastructure/WordArray;->getNumberOfWords()I

    move-result v3

    .line 80
    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    if-ge v0, v2, :cond_26

    .line 82
    invoke-virtual {p0, v0}, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;->getWord(I)J

    move-result-wide v2

    invoke-interface {p1, v0}, Lcom/googlecode/javaewah/datastructure/WordArray;->getWord(I)J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-eqz v2, :cond_23

    return v1

    :cond_23
    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    .line 85
    :cond_26
    invoke-interface {p1}, Lcom/googlecode/javaewah/datastructure/WordArray;->getNumberOfWords()I

    move-result v0

    invoke-virtual {p0}, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;->getNumberOfWords()I

    move-result v2

    if-ge v0, v2, :cond_32

    move-object v0, p0

    goto :goto_33

    :cond_32
    move-object v0, p1

    .line 87
    :goto_33
    invoke-virtual {p0}, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;->getNumberOfWords()I

    move-result v2

    .line 88
    invoke-interface {p1}, Lcom/googlecode/javaewah/datastructure/WordArray;->getNumberOfWords()I

    move-result v3

    .line 87
    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 88
    :goto_3f
    invoke-virtual {p0}, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;->getNumberOfWords()I

    move-result v3

    .line 89
    invoke-interface {p1}, Lcom/googlecode/javaewah/datastructure/WordArray;->getNumberOfWords()I

    move-result v4

    .line 88
    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    if-ge v2, v3, :cond_5b

    .line 90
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

.method public get(I)Z
    .registers 6

    .line 118
    iget-object v0, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;->data:Ljava/nio/LongBuffer;

    div-int/lit8 v1, p1, 0x40

    invoke-virtual {v0, v1}, Ljava/nio/LongBuffer;->get(I)J

    move-result-wide v0

    const-wide/16 v2, 0x1

    rem-int/lit8 p1, p1, 0x40

    shl-long/2addr v2, p1

    and-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-eqz p1, :cond_16

    const/4 p1, 0x1

    goto :goto_17

    :cond_16
    const/4 p1, 0x0

    :goto_17
    return p1
.end method

.method public getNumberOfWords()I
    .registers 2

    .line 292
    iget-object v0, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;->data:Ljava/nio/LongBuffer;

    invoke-virtual {v0}, Ljava/nio/LongBuffer;->limit()I

    move-result v0

    return v0
.end method

.method public getWord(I)J
    .registers 4

    .line 297
    iget-object v0, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;->data:Ljava/nio/LongBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/LongBuffer;->get(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public hashCode()I
    .registers 9

    .line 125
    iget-object v0, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;->data:Ljava/nio/LongBuffer;

    invoke-virtual {v0}, Ljava/nio/LongBuffer;->limit()I

    move-result v0

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    :goto_9
    if-ge v3, v0, :cond_19

    .line 127
    iget-object v4, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;->data:Ljava/nio/LongBuffer;

    invoke-virtual {v4, v3}, Ljava/nio/LongBuffer;->get(I)J

    move-result-wide v4

    const/16 v6, 0x1f

    int-to-long v6, v6

    mul-long/2addr v1, v6

    add-long/2addr v1, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    :cond_19
    long-to-int v0, v1

    return v0
.end method

.method public intIterator()Lcom/googlecode/javaewah/IntIterator;
    .registers 2

    .line 139
    new-instance v0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet$1;

    invoke-direct {v0, p0}, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet$1;-><init>(Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;)V

    return-object v0
.end method

.method public intersects(Lcom/googlecode/javaewah/datastructure/BitSet;)Z
    .registers 9

    const/4 v0, 0x0

    move v1, v0

    .line 192
    :goto_2
    iget-object v2, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;->data:Ljava/nio/LongBuffer;

    invoke-virtual {v2}, Ljava/nio/LongBuffer;->limit()I

    move-result v2

    iget-object v3, p1, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    array-length v3, v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    if-ge v1, v2, :cond_27

    .line 193
    iget-object v2, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;->data:Ljava/nio/LongBuffer;

    invoke-virtual {v2, v1}, Ljava/nio/LongBuffer;->get(I)J

    move-result-wide v2

    iget-object v4, p1, Lcom/googlecode/javaewah/datastructure/BitSet;->data:[J

    aget-wide v5, v4, v1

    and-long/2addr v2, v5

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_24

    const/4 p1, 0x1

    return p1

    :cond_24
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_27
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

    .line 161
    new-instance v0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet$2;

    invoke-direct {v0, p0}, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet$2;-><init>(Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;)V

    return-object v0
.end method

.method public nextSetBit(I)I
    .registers 9

    .line 206
    div-int/lit8 v0, p1, 0x40

    .line 207
    iget-object v1, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;->data:Ljava/nio/LongBuffer;

    invoke-virtual {v1}, Ljava/nio/LongBuffer;->limit()I

    move-result v1

    const/4 v2, -0x1

    if-lt v0, v1, :cond_c

    return v2

    .line 209
    :cond_c
    iget-object v1, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;->data:Ljava/nio/LongBuffer;

    invoke-virtual {v1, v0}, Ljava/nio/LongBuffer;->get(I)J

    move-result-wide v3

    .line 210
    rem-int/lit8 v1, p1, 0x40

    ushr-long/2addr v3, v1

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-eqz v1, :cond_21

    .line 212
    invoke-static {v3, v4}, Ljava/lang/Long;->numberOfTrailingZeros(J)I

    move-result v0

    :goto_1f
    add-int/2addr p1, v0

    return p1

    :cond_21
    add-int/lit8 v0, v0, 0x1

    .line 215
    iget-object p1, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;->data:Ljava/nio/LongBuffer;

    invoke-virtual {p1}, Ljava/nio/LongBuffer;->limit()I

    move-result p1

    if-ge v0, p1, :cond_42

    .line 216
    iget-object p1, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;->data:Ljava/nio/LongBuffer;

    invoke-virtual {p1, v0}, Ljava/nio/LongBuffer;->get(I)J

    move-result-wide v3

    cmp-long p1, v3, v5

    if-eqz p1, :cond_21

    mul-int/lit8 p1, v0, 0x40

    .line 217
    iget-object v1, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;->data:Ljava/nio/LongBuffer;

    .line 219
    invoke-virtual {v1, v0}, Ljava/nio/LongBuffer;->get(I)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->numberOfTrailingZeros(J)I

    move-result v0

    goto :goto_1f

    :cond_42
    return v2
.end method

.method public nextUnsetBit(I)I
    .registers 9

    .line 233
    div-int/lit8 v0, p1, 0x40

    .line 234
    iget-object v1, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;->data:Ljava/nio/LongBuffer;

    invoke-virtual {v1}, Ljava/nio/LongBuffer;->limit()I

    move-result v1

    const/4 v2, -0x1

    if-lt v0, v1, :cond_c

    return v2

    .line 236
    :cond_c
    iget-object v1, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;->data:Ljava/nio/LongBuffer;

    invoke-virtual {v1, v0}, Ljava/nio/LongBuffer;->get(I)J

    move-result-wide v3

    not-long v3, v3

    .line 237
    rem-int/lit8 v1, p1, 0x40

    ushr-long/2addr v3, v1

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-eqz v1, :cond_22

    .line 239
    invoke-static {v3, v4}, Ljava/lang/Long;->numberOfTrailingZeros(J)I

    move-result v0

    :goto_20
    add-int/2addr p1, v0

    return p1

    :cond_22
    add-int/lit8 v0, v0, 0x1

    .line 242
    iget-object p1, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;->data:Ljava/nio/LongBuffer;

    invoke-virtual {p1}, Ljava/nio/LongBuffer;->limit()I

    move-result p1

    if-ge v0, p1, :cond_46

    .line 243
    iget-object p1, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;->data:Ljava/nio/LongBuffer;

    invoke-virtual {p1, v0}, Ljava/nio/LongBuffer;->get(I)J

    move-result-wide v3

    const-wide/16 v5, -0x1

    cmp-long p1, v3, v5

    if-eqz p1, :cond_22

    mul-int/lit8 p1, v0, 0x40

    .line 244
    iget-object v1, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;->data:Ljava/nio/LongBuffer;

    .line 246
    invoke-virtual {v1, v0}, Ljava/nio/LongBuffer;->get(I)J

    move-result-wide v0

    not-long v0, v0

    invoke-static {v0, v1}, Ljava/lang/Long;->numberOfTrailingZeros(J)I

    move-result v0

    goto :goto_20

    :cond_46
    return v2
.end method

.method public size()I
    .registers 2

    .line 260
    iget-object v0, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;->data:Ljava/nio/LongBuffer;

    invoke-virtual {v0}, Ljava/nio/LongBuffer;->limit()I

    move-result v0

    mul-int/lit8 v0, v0, 0x40

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 301
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 302
    invoke-virtual {p0}, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;->intIterator()Lcom/googlecode/javaewah/IntIterator;

    move-result-object v1

    .line 304
    invoke-interface {v1}, Lcom/googlecode/javaewah/IntIterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_19

    .line 305
    invoke-interface {v1}, Lcom/googlecode/javaewah/IntIterator;->next()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 306
    :cond_19
    :goto_19
    invoke-interface {v1}, Lcom/googlecode/javaewah/IntIterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2c

    const-string v2, ","

    .line 307
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 308
    invoke-interface {v1}, Lcom/googlecode/javaewah/IntIterator;->next()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_19

    :cond_2c
    const-string/jumbo v1, "}"

    .line 310
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 311
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public unsetIntIterator()Lcom/googlecode/javaewah/IntIterator;
    .registers 2

    .line 270
    new-instance v0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet$3;

    invoke-direct {v0, p0}, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet$3;-><init>(Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;)V

    return-object v0
.end method

###### Class com.googlecode.javaewah.datastructure.ImmutableBitSet.AnonymousClass1 (com.googlecode.javaewah.datastructure.ImmutableBitSet$1)
.class Lcom/googlecode/javaewah/datastructure/ImmutableBitSet$1;
.super Ljava/lang/Object;
.source "ImmutableBitSet.java"

# interfaces
.implements Lcom/googlecode/javaewah/IntIterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;->intIterator()Lcom/googlecode/javaewah/IntIterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private i:I

.field private j:I

.field final synthetic this$0:Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;


# direct methods
.method constructor <init>(Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;)V
    .registers 3

    .line 139
    iput-object p1, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet$1;->this$0:Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 152
    invoke-virtual {p1, v0}, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;->nextSetBit(I)I

    move-result p1

    iput p1, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet$1;->i:I

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 2

    .line 142
    iget v0, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet$1;->i:I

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

    .line 147
    iget v0, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet$1;->i:I

    iput v0, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet$1;->j:I

    .line 148
    iget-object v1, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet$1;->this$0:Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v1, v0}, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;->nextSetBit(I)I

    move-result v0

    iput v0, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet$1;->i:I

    .line 149
    iget v0, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet$1;->j:I

    return v0
.end method

###### Class com.googlecode.javaewah.datastructure.ImmutableBitSet.AnonymousClass2 (com.googlecode.javaewah.datastructure.ImmutableBitSet$2)
.class Lcom/googlecode/javaewah/datastructure/ImmutableBitSet$2;
.super Ljava/lang/Object;
.source "ImmutableBitSet.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;->iterator()Ljava/util/Iterator;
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

.field final synthetic this$0:Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;


# direct methods
.method constructor <init>(Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;)V
    .registers 3

    .line 161
    iput-object p1, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet$2;->this$0:Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 179
    invoke-virtual {p1, v0}, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;->nextSetBit(I)I

    move-result p1

    iput p1, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet$2;->i:I

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 2

    .line 164
    iget v0, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet$2;->i:I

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

    .line 169
    iget v0, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet$2;->i:I

    iput v0, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet$2;->j:I

    .line 170
    iget-object v1, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet$2;->this$0:Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v1, v0}, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;->nextSetBit(I)I

    move-result v0

    iput v0, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet$2;->i:I

    .line 171
    iget v0, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet$2;->j:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .registers 2

    .line 161
    invoke-virtual {p0}, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet$2;->next()Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public remove()V
    .registers 3

    .line 176
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Object is immutable"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

###### Class com.googlecode.javaewah.datastructure.ImmutableBitSet.AnonymousClass3 (com.googlecode.javaewah.datastructure.ImmutableBitSet$3)
.class Lcom/googlecode/javaewah/datastructure/ImmutableBitSet$3;
.super Ljava/lang/Object;
.source "ImmutableBitSet.java"

# interfaces
.implements Lcom/googlecode/javaewah/IntIterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;->unsetIntIterator()Lcom/googlecode/javaewah/IntIterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private i:I

.field private j:I

.field final synthetic this$0:Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;


# direct methods
.method constructor <init>(Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;)V
    .registers 3

    .line 270
    iput-object p1, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet$3;->this$0:Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 283
    invoke-virtual {p1, v0}, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;->nextUnsetBit(I)I

    move-result p1

    iput p1, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet$3;->i:I

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 2

    .line 273
    iget v0, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet$3;->i:I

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

    .line 278
    iget v0, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet$3;->i:I

    iput v0, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet$3;->j:I

    .line 279
    iget-object v1, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet$3;->this$0:Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v1, v0}, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet;->nextUnsetBit(I)I

    move-result v0

    iput v0, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet$3;->i:I

    .line 280
    iget v0, p0, Lcom/googlecode/javaewah/datastructure/ImmutableBitSet$3;->j:I

    return v0
.end method
