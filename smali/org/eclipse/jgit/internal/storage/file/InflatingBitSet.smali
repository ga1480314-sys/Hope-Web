###### Class org.eclipse.jgit.internal.storage.file.InflatingBitSet (org.eclipse.jgit.internal.storage.file.InflatingBitSet)
.class final Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;
.super Ljava/lang/Object;
.source "InflatingBitSet.java"


# static fields
.field private static final EMPTY:[J


# instance fields
.field private final bitmap:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

.field private inflated:[J

.field private iterator:Lcom/googlecode/javaewah/IntIterator;

.field private nextPosition:I

.field private final sizeInBits:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [J

    .line 21
    sput-object v0, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->EMPTY:[J

    return-void
.end method

.method constructor <init>(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V
    .registers 3

    .line 34
    sget-object v0, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->EMPTY:[J

    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;-><init>(Lcom/googlecode/javaewah/EWAHCompressedBitmap;[J)V

    return-void
.end method

.method private constructor <init>(Lcom/googlecode/javaewah/EWAHCompressedBitmap;[J)V
    .registers 4

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 29
    iput v0, p0, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->nextPosition:I

    .line 38
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->bitmap:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    .line 39
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->inflated:[J

    .line 40
    invoke-virtual {p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits()I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->sizeInBits:I

    return-void
.end method

.method private static final block(I)I
    .registers 1

    shr-int/lit8 p0, p0, 0x6

    return p0
.end method

.method private final get(I)Z
    .registers 6

    .line 94
    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->block(I)I

    move-result v0

    .line 95
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->inflated:[J

    array-length v2, v1

    if-ge v0, v2, :cond_18

    aget-wide v0, v1, v0

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->mask(I)J

    move-result-wide v2

    and-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-eqz p1, :cond_18

    const/4 p1, 0x1

    return p1

    :cond_18
    const/4 p1, 0x0

    return p1
.end method

.method private final isEmpty()Z
    .registers 2

    .line 107
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->sizeInBits:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method private static final mask(I)J
    .registers 3

    const-wide/16 v0, 0x1

    shl-long/2addr v0, p0

    return-wide v0
.end method


# virtual methods
.method final andNot(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;
    .registers 4

    .line 117
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-object p0

    .line 119
    :cond_7
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->bitmap:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {v1, p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->andNot(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;-><init>(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V

    return-object v0
.end method

.method final contains(I)Z
    .registers 13

    .line 50
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->get(I)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    return v1

    .line 52
    :cond_8
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->nextPosition:I

    const/4 v2, 0x0

    if-le p1, v0, :cond_a0

    iget v3, p0, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->sizeInBits:I

    if-lt p1, v3, :cond_13

    goto/16 :goto_a0

    .line 55
    :cond_13
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->iterator:Lcom/googlecode/javaewah/IntIterator;

    if-nez v0, :cond_2f

    .line 56
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->bitmap:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->intIterator()Lcom/googlecode/javaewah/IntIterator;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->iterator:Lcom/googlecode/javaewah/IntIterator;

    .line 57
    invoke-interface {v0}, Lcom/googlecode/javaewah/IntIterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2e

    .line 58
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->iterator:Lcom/googlecode/javaewah/IntIterator;

    invoke-interface {v0}, Lcom/googlecode/javaewah/IntIterator;->next()I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->nextPosition:I

    goto :goto_36

    :cond_2e
    return v2

    .line 61
    :cond_2f
    invoke-interface {v0}, Lcom/googlecode/javaewah/IntIterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_36

    return v2

    .line 64
    :cond_36
    :goto_36
    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->block(I)I

    move-result v3

    .line 65
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->inflated:[J

    array-length v0, v0

    if-lt v3, v0, :cond_50

    .line 66
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->sizeInBits:I

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->block(I)I

    move-result v0

    add-int/2addr v0, v1

    new-array v0, v0, [J

    .line 67
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->inflated:[J

    array-length v5, v4

    invoke-static {v4, v2, v0, v2, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 68
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->inflated:[J

    .line 71
    :cond_50
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->nextPosition:I

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->block(I)I

    move-result v0

    .line 72
    iget v4, p0, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->nextPosition:I

    invoke-static {v4}, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->mask(I)J

    move-result-wide v4

    .line 73
    iget v6, p0, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->nextPosition:I

    invoke-static {v6, p1}, Ljava/lang/Math;->max(II)I

    move-result v6

    or-int/lit8 v6, v6, 0x3f

    .line 74
    :goto_64
    iget-object v7, p0, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->iterator:Lcom/googlecode/javaewah/IntIterator;

    invoke-interface {v7}, Lcom/googlecode/javaewah/IntIterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_6d

    goto :goto_77

    .line 75
    :cond_6d
    iget-object v7, p0, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->iterator:Lcom/googlecode/javaewah/IntIterator;

    invoke-interface {v7}, Lcom/googlecode/javaewah/IntIterator;->next()I

    move-result v7

    iput v7, p0, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->nextPosition:I

    if-ge v6, v7, :cond_8b

    .line 89
    :goto_77
    iget-object v6, p0, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->inflated:[J

    aput-wide v4, v6, v0

    if-ne v0, v3, :cond_8a

    .line 90
    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->mask(I)J

    move-result-wide v6

    and-long v3, v4, v6

    const-wide/16 v5, 0x0

    cmp-long p1, v3, v5

    if-eqz p1, :cond_8a

    return v1

    :cond_8a
    return v2

    .line 79
    :cond_8b
    invoke-static {v7}, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->block(I)I

    move-result v7

    .line 80
    iget v8, p0, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->nextPosition:I

    invoke-static {v8}, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->mask(I)J

    move-result-wide v8

    if-ne v0, v7, :cond_99

    or-long/2addr v4, v8

    goto :goto_64

    .line 84
    :cond_99
    iget-object v10, p0, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->inflated:[J

    aput-wide v4, v10, v0

    move v0, v7

    move-wide v4, v8

    goto :goto_64

    :cond_a0
    :goto_a0
    if-ne p1, v0, :cond_a3

    return v1

    :cond_a3
    return v2
.end method

.method final getBitmap()Lcom/googlecode/javaewah/EWAHCompressedBitmap;
    .registers 2

    .line 132
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->bitmap:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    return-object v0
.end method

.method final maybeContains(I)Z
    .registers 4

    .line 44
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->get(I)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    return v1

    .line 46
    :cond_8
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->nextPosition:I

    if-gt v0, p1, :cond_11

    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->sizeInBits:I

    if-ge p1, v0, :cond_11

    return v1

    :cond_11
    const/4 p1, 0x0

    return p1
.end method

.method final or(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;
    .registers 4

    .line 111
    invoke-virtual {p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits()I

    move-result v0

    if-nez v0, :cond_7

    return-object p0

    .line 113
    :cond_7
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->bitmap:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {v1, p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->or(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p1

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->inflated:[J

    invoke-direct {v0, p1, v1}, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;-><init>(Lcom/googlecode/javaewah/EWAHCompressedBitmap;[J)V

    return-object v0
.end method

.method final xor(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;
    .registers 4

    .line 123
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 124
    invoke-virtual {p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits()I

    move-result v0

    if-nez v0, :cond_d

    return-object p0

    .line 126
    :cond_d
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;-><init>(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V

    return-object v0

    .line 128
    :cond_13
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->bitmap:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {v1, p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->xor(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;-><init>(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V

    return-object v0
.end method
