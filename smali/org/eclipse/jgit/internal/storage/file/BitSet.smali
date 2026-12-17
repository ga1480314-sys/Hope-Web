###### Class org.eclipse.jgit.internal.storage.file.BitSet (org.eclipse.jgit.internal.storage.file.BitSet)
.class final Lorg/eclipse/jgit/internal/storage/file/BitSet;
.super Ljava/lang/Object;
.source "BitSet.java"


# instance fields
.field private words:[J


# direct methods
.method constructor <init>(I)V
    .registers 2

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/BitSet;->block(I)I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    new-array p1, p1, [J

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/BitSet;->words:[J

    return-void
.end method

.method private static final block(I)I
    .registers 1

    shr-int/lit8 p0, p0, 0x6

    return p0
.end method

.method private static final mask(I)J
    .registers 3

    const-wide/16 v0, 0x1

    shl-long/2addr v0, p0

    return-wide v0
.end method


# virtual methods
.method final clear()V
    .registers 4

    .line 30
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitSet;->words:[J

    const-wide/16 v1, 0x0

    invoke-static {v0, v1, v2}, Ljava/util/Arrays;->fill([JJ)V

    return-void
.end method

.method final clear(I)V
    .registers 8

    .line 44
    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/BitSet;->block(I)I

    move-result v0

    .line 45
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/BitSet;->words:[J

    array-length v2, v1

    if-ge v0, v2, :cond_13

    .line 46
    aget-wide v2, v1, v0

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/BitSet;->mask(I)J

    move-result-wide v4

    not-long v4, v4

    and-long/2addr v2, v4

    aput-wide v2, v1, v0

    :cond_13
    return-void
.end method

.method final get(I)Z
    .registers 6

    .line 50
    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/BitSet;->block(I)I

    move-result v0

    .line 51
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/BitSet;->words:[J

    array-length v2, v1

    if-ge v0, v2, :cond_18

    aget-wide v0, v1, v0

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/BitSet;->mask(I)J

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

.method final set(I)V
    .registers 8

    .line 34
    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/BitSet;->block(I)I

    move-result v0

    .line 35
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/BitSet;->words:[J

    array-length v1, v1

    if-lt v0, v1, :cond_1a

    .line 36
    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/BitSet;->block(I)I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    new-array v1, v1, [J

    .line 37
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/BitSet;->words:[J

    array-length v3, v2

    const/4 v4, 0x0

    invoke-static {v2, v4, v1, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 38
    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/BitSet;->words:[J

    .line 40
    :cond_1a
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/BitSet;->words:[J

    aget-wide v2, v1, v0

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/BitSet;->mask(I)J

    move-result-wide v4

    or-long/2addr v2, v4

    aput-wide v2, v1, v0

    return-void
.end method

.method final toEWAHCompressedBitmap()Lcom/googlecode/javaewah/EWAHCompressedBitmap;
    .registers 14

    .line 55
    new-instance v0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    .line 56
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/BitSet;->words:[J

    array-length v1, v1

    .line 55
    invoke-direct {v0, v1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;-><init>(I)V

    .line 59
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/BitSet;->words:[J

    array-length v2, v1

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    move v6, v3

    move v9, v6

    move-wide v7, v4

    :goto_11
    if-lt v6, v2, :cond_1f

    .line 75
    invoke-static {v7, v8}, Ljava/lang/Long;->numberOfLeadingZeros(J)I

    move-result v1

    rsub-int/lit8 v1, v1, 0x40

    if-lez v1, :cond_1e

    .line 77
    invoke-virtual {v0, v7, v8, v1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->addWord(JI)V

    :cond_1e
    return-object v0

    .line 59
    :cond_1f
    aget-wide v10, v1, v6

    cmp-long v12, v10, v4

    if-nez v12, :cond_28

    add-int/lit8 v9, v9, 0x1

    goto :goto_37

    :cond_28
    cmp-long v12, v7, v4

    if-eqz v12, :cond_2f

    .line 66
    invoke-virtual {v0, v7, v8}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->addWord(J)V

    :cond_2f
    if-lez v9, :cond_36

    int-to-long v7, v9

    .line 69
    invoke-virtual {v0, v3, v7, v8}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->addStreamOfEmptyWords(ZJ)V

    move v9, v3

    :cond_36
    move-wide v7, v10

    :goto_37
    add-int/lit8 v6, v6, 0x1

    goto :goto_11
.end method
