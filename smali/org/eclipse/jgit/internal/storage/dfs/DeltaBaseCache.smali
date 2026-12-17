###### Class org.eclipse.jgit.internal.storage.dfs.DeltaBaseCache (org.eclipse.jgit.internal.storage.dfs.DeltaBaseCache)
.class final Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;
.super Ljava/lang/Object;
.source "DeltaBaseCache.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;
    }
.end annotation


# static fields
.field private static final MASK_BITS:I = 0x16

.field private static final TABLE_BITS:I = 0xa


# instance fields
.field private curByteCount:I

.field private lruHead:Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;

.field private lruTail:Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;

.field private maxByteCount:I

.field private final table:[Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;


# direct methods
.method constructor <init>(I)V
    .registers 2

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;->maxByteCount:I

    const/16 p1, 0x400

    new-array p1, p1, [Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;

    .line 42
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;->table:[Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)V
    .registers 2

    .line 37
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->getOptions()Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;->getDeltaBaseCacheLimit()I

    move-result p1

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;-><init>(I)V

    return-void
.end method

.method private static hash(J)I
    .registers 2

    long-to-int p0, p0

    shl-int/lit8 p0, p0, 0x16

    ushr-int/lit8 p0, p0, 0x16

    return p0
.end method

.method private lruPushHead(Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;)V
    .registers 3

    .line 125
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;->lruHead:Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;

    .line 126
    iput-object v0, p1, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;->lruNext:Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;

    if-eqz v0, :cond_9

    .line 128
    iput-object p1, v0, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;->lruPrev:Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;

    goto :goto_b

    .line 130
    :cond_9
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;->lruTail:Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;

    :goto_b
    const/4 v0, 0x0

    .line 132
    iput-object v0, p1, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;->lruPrev:Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;

    .line 133
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;->lruHead:Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;

    return-void
.end method

.method private lruRemove(Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;)V
    .registers 3

    .line 108
    iget-object v0, p1, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;->lruPrev:Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;

    .line 109
    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;->lruNext:Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;

    if-eqz v0, :cond_9

    .line 112
    iput-object p1, v0, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;->lruNext:Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;

    goto :goto_b

    .line 114
    :cond_9
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;->lruHead:Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;

    :goto_b
    if-eqz p1, :cond_10

    .line 118
    iput-object v0, p1, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;->lruPrev:Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;

    goto :goto_12

    .line 120
    :cond_10
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;->lruTail:Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;

    :goto_12
    return-void
.end method

.method private moveToHead(Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;)V
    .registers 3

    .line 101
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;->lruHead:Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;

    if-eq p1, v0, :cond_a

    .line 102
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;->lruRemove(Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;)V

    .line 103
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;->lruPushHead(Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;)V

    :cond_a
    return-void
.end method

.method private releaseMemory()V
    .registers 4

    .line 71
    :goto_0
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;->curByteCount:I

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;->maxByteCount:I

    if-le v0, v1, :cond_18

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;->lruTail:Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;

    if-nez v1, :cond_b

    goto :goto_18

    .line 73
    :cond_b
    iget-object v2, v1, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;->data:[B

    array-length v2, v2

    sub-int/2addr v0, v2

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;->curByteCount:I

    .line 74
    invoke-direct {p0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;->lruRemove(Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;)V

    .line 75
    invoke-direct {p0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;->removeFromTable(Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;)V

    goto :goto_0

    :cond_18
    :goto_18
    return-void
.end method

.method private removeFromTable(Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;)V
    .registers 6

    .line 80
    iget-wide v0, p1, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;->offset:J

    invoke-static {v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;->hash(J)I

    move-result v0

    .line 81
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;->table:[Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;

    aget-object v2, v1, v0

    if-ne v2, p1, :cond_11

    .line 84
    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;->tableNext:Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;

    aput-object p1, v1, v0

    return-void

    :cond_11
    :goto_11
    if-eqz v2, :cond_1f

    .line 89
    iget-object v0, v2, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;->tableNext:Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;

    if-ne v0, p1, :cond_1c

    .line 90
    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;->tableNext:Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;

    iput-object p1, v2, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;->tableNext:Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;

    return-void

    .line 88
    :cond_1c
    iget-object v2, v2, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;->tableNext:Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;

    goto :goto_11

    .line 95
    :cond_1f
    new-instance v0, Ljava/lang/IllegalStateException;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 97
    iget-object v3, p1, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;->pack:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    aput-object v3, v1, v2

    iget-wide v2, p1, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;->offset:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const/4 v2, 0x1

    aput-object p1, v1, v2

    const-string p1, "entry for %s:%d not in table"

    .line 95
    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method get(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J)Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;
    .registers 7

    .line 46
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;->table:[Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;

    invoke-static {p2, p3}, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;->hash(J)I

    move-result v1

    aget-object v0, v0, v1

    :goto_8
    if-nez v0, :cond_c

    const/4 p1, 0x0

    return-object p1

    .line 48
    :cond_c
    iget-wide v1, v0, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;->offset:J

    cmp-long v1, v1, p2

    if-nez v1, :cond_1e

    iget-object v1, v0, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;->pack:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1e

    .line 49
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;->moveToHead(Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;)V

    return-object v0

    .line 47
    :cond_1e
    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;->tableNext:Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;

    goto :goto_8
.end method

.method getMemoryUsed()I
    .registers 2

    .line 137
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;->curByteCount:I

    return v0
.end method

.method getMemoryUsedByLruChainForTest()I
    .registers 4

    .line 142
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;->lruHead:Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;

    const/4 v1, 0x0

    :goto_3
    if-nez v0, :cond_6

    return v1

    .line 143
    :cond_6
    iget-object v2, v0, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;->data:[B

    array-length v2, v2

    add-int/2addr v1, v2

    .line 142
    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;->lruNext:Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;

    goto :goto_3
.end method

.method getMemoryUsedByTableForTest()I
    .registers 7

    .line 150
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;->table:[Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    if-lt v2, v1, :cond_8

    return v3

    :cond_8
    aget-object v4, v0, v2

    :goto_a
    if-nez v4, :cond_f

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 152
    :cond_f
    iget-object v5, v4, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;->data:[B

    array-length v5, v5

    add-int/2addr v3, v5

    .line 151
    iget-object v4, v4, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;->tableNext:Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;

    goto :goto_a
.end method

.method put(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;JI[B)V
    .registers 14

    .line 57
    array-length v0, p5

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;->maxByteCount:I

    if-le v0, v1, :cond_6

    return-void

    .line 60
    :cond_6
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;->curByteCount:I

    array-length v1, p5

    add-int/2addr v0, v1

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;->curByteCount:I

    .line 61
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;->releaseMemory()V

    .line 63
    invoke-static {p2, p3}, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;->hash(J)I

    move-result v0

    .line 64
    new-instance v7, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;

    move-object v1, v7

    move-object v2, p1

    move-wide v3, p2

    move v5, p4

    move-object v6, p5

    invoke-direct/range {v1 .. v6}, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;JI[B)V

    .line 65
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;->table:[Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;

    aget-object p1, p1, v0

    iput-object p1, v7, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;->tableNext:Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;

    .line 66
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;->table:[Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;

    aput-object v7, p1, v0

    .line 67
    invoke-direct {p0, v7}, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;->lruPushHead(Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;)V

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.DeltaBaseCache.Entry (org.eclipse.jgit.internal.storage.dfs.DeltaBaseCache$Entry)
.class Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;
.super Ljava/lang/Object;
.source "DeltaBaseCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Entry"
.end annotation


# instance fields
.field final data:[B

.field lruNext:Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;

.field lruPrev:Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;

.field final offset:J

.field final pack:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

.field tableNext:Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;

.field final type:I


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;JI[B)V
    .registers 6

    .line 168
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 169
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;->pack:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    .line 170
    iput-wide p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;->offset:J

    .line 171
    iput p4, p0, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;->type:I

    .line 172
    iput-object p5, p0, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache$Entry;->data:[B

    return-void
.end method
