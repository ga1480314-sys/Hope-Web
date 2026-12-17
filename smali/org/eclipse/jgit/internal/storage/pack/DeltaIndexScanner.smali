###### Class org.eclipse.jgit.internal.storage.pack.DeltaIndexScanner (org.eclipse.jgit.internal.storage.pack.DeltaIndexScanner)
.class Lorg/eclipse/jgit/internal/storage/pack/DeltaIndexScanner;
.super Ljava/lang/Object;
.source "DeltaIndexScanner.java"


# instance fields
.field final entries:[J

.field private entryCnt:I

.field final next:[I

.field final table:[I

.field final tableMask:I


# direct methods
.method constructor <init>([BI)V
    .registers 6

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    rem-int/lit8 v0, p2, 0x10

    sub-int/2addr p2, v0

    .line 37
    div-int/lit8 v0, p2, 0x10

    const/4 v1, 0x1

    if-ge v0, v1, :cond_1b

    const/4 p1, 0x0

    new-array p2, p1, [I

    .line 39
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaIndexScanner;->table:[I

    .line 40
    iput p1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaIndexScanner;->tableMask:I

    new-array p2, p1, [J

    .line 42
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaIndexScanner;->entries:[J

    new-array p1, p1, [I

    .line 43
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaIndexScanner;->next:[I

    goto :goto_34

    .line 46
    :cond_1b
    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/pack/DeltaIndexScanner;->tableSize(I)I

    move-result v2

    new-array v2, v2, [I

    iput-object v2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaIndexScanner;->table:[I

    .line 47
    array-length v2, v2

    sub-int/2addr v2, v1

    iput v2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaIndexScanner;->tableMask:I

    add-int/2addr v0, v1

    .line 52
    new-array v0, v0, [J

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaIndexScanner;->entries:[J

    .line 53
    array-length v0, v0

    new-array v0, v0, [I

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaIndexScanner;->next:[I

    .line 55
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/pack/DeltaIndexScanner;->scan([BI)V

    :goto_34
    return-void
.end method

.method private scan([BI)V
    .registers 14

    add-int/lit8 p2, p2, -0x10

    const/4 v0, 0x0

    .line 68
    :goto_3
    invoke-static {p1, p2}, Lorg/eclipse/jgit/internal/storage/pack/DeltaIndex;->hashBlock([BI)I

    move-result v1

    .line 69
    iget v2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaIndexScanner;->tableMask:I

    and-int/2addr v2, v1

    .line 71
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaIndexScanner;->table:[I

    aget v4, v3, v2

    const/16 v5, 0x20

    if-eqz v4, :cond_1d

    if-ne v0, v1, :cond_1d

    .line 77
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaIndexScanner;->entries:[J

    int-to-long v2, v1

    shl-long/2addr v2, v5

    int-to-long v5, p2

    or-long/2addr v2, v5

    aput-wide v2, v0, v4

    goto :goto_31

    .line 79
    :cond_1d
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaIndexScanner;->entryCnt:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaIndexScanner;->entryCnt:I

    .line 80
    iget-object v6, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaIndexScanner;->entries:[J

    int-to-long v7, v1

    shl-long/2addr v7, v5

    int-to-long v9, p2

    or-long/2addr v7, v9

    aput-wide v7, v6, v0

    .line 81
    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaIndexScanner;->next:[I

    aput v4, v5, v0

    .line 82
    aput v0, v3, v2

    :goto_31
    add-int/lit8 p2, p2, -0x10

    if-gez p2, :cond_36

    return-void

    :cond_36
    move v0, v1

    goto :goto_3
.end method

.method private static tableSize(I)I
    .registers 3

    .line 91
    invoke-static {p0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    rsub-int/lit8 v0, v0, 0x20

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    shl-int v0, v1, v0

    if-ge v0, p0, :cond_e

    shl-int/lit8 v0, v0, 0x1

    :cond_e
    return v0
.end method
