###### Class org.eclipse.jgit.internal.storage.file.DeltaBaseCache (org.eclipse.jgit.internal.storage.file.DeltaBaseCache)
.class Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;
.super Ljava/lang/Object;
.source "DeltaBaseCache.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Entry;,
        Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;
    }
.end annotation


# static fields
.field private static final CACHE_SZ:I = 0x400

.field static final DEAD:Ljava/lang/ref/SoftReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/SoftReference<",
            "Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Entry;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile defaultMaxByteCount:I


# instance fields
.field private final cache:[Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;

.field private lruHead:Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;

.field private lruTail:Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;

.field private final maxByteCount:I

.field private openByteCount:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 39
    new-instance v0, Ljava/lang/ref/SoftReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;->DEAD:Ljava/lang/ref/SoftReference;

    .line 40
    new-instance v0, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;

    invoke-direct {v0}, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;-><init>()V

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;->reconfigure(Lorg/eclipse/jgit/storage/file/WindowCacheConfig;)V

    return-void
.end method

.method constructor <init>()V
    .registers 2

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    sget v0, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;->defaultMaxByteCount:I

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;->maxByteCount:I

    const/16 v0, 0x400

    new-array v0, v0, [Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;

    .line 49
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;->cache:[Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;

    return-void
.end method

.method private clearEntry(Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;)V
    .registers 4

    .line 127
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;->openByteCount:I

    iget v1, p1, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;->sz:I

    sub-int/2addr v0, v1

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;->openByteCount:I

    const/4 v0, 0x0

    .line 128
    iput-object v0, p1, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;->provider:Lorg/eclipse/jgit/internal/storage/file/Pack;

    .line 129
    sget-object v0, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;->DEAD:Ljava/lang/ref/SoftReference;

    iput-object v0, p1, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;->data:Ljava/lang/ref/SoftReference;

    const/4 v0, 0x0

    .line 130
    iput v0, p1, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;->sz:I

    return-void
.end method

.method private static hash(J)I
    .registers 2

    long-to-int p0, p0

    shl-int/lit8 p0, p0, 0x16

    ushr-int/lit8 p0, p0, 0x16

    return p0
.end method

.method private moveToHead(Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;)V
    .registers 3

    .line 107
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;->unlink(Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;)V

    const/4 v0, 0x0

    .line 108
    iput-object v0, p1, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;->lruPrev:Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;

    .line 109
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;->lruHead:Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;

    iput-object v0, p1, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;->lruNext:Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;

    .line 110
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;->lruHead:Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;

    if-eqz v0, :cond_11

    .line 111
    iput-object p1, v0, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;->lruPrev:Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;

    goto :goto_13

    .line 113
    :cond_11
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;->lruTail:Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;

    .line 114
    :goto_13
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;->lruHead:Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;

    return-void
.end method

.method static reconfigure(Lorg/eclipse/jgit/storage/file/WindowCacheConfig;)V
    .registers 1

    .line 44
    invoke-virtual {p0}, Lorg/eclipse/jgit/storage/file/WindowCacheConfig;->getDeltaBaseCacheLimit()I

    move-result p0

    sput p0, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;->defaultMaxByteCount:I

    return-void
.end method

.method private releaseMemory()V
    .registers 4

    .line 90
    :goto_0
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;->openByteCount:I

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;->maxByteCount:I

    if-le v0, v1, :cond_1f

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;->lruTail:Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;

    if-nez v0, :cond_b

    goto :goto_1f

    .line 92
    :cond_b
    iget-object v1, v0, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;->lruPrev:Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;

    .line 94
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;->clearEntry(Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;)V

    const/4 v2, 0x0

    .line 95
    iput-object v2, v0, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;->lruPrev:Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;

    .line 96
    iput-object v2, v0, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;->lruNext:Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;

    if-nez v1, :cond_1a

    .line 99
    iput-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;->lruHead:Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;

    goto :goto_1c

    .line 101
    :cond_1a
    iput-object v2, v1, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;->lruNext:Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;

    .line 102
    :goto_1c
    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;->lruTail:Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;

    goto :goto_0

    :cond_1f
    :goto_1f
    return-void
.end method

.method private unlink(Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;)V
    .registers 3

    .line 118
    iget-object v0, p1, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;->lruPrev:Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;

    .line 119
    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;->lruNext:Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;

    if-eqz v0, :cond_8

    .line 121
    iput-object p1, v0, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;->lruNext:Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;

    :cond_8
    if-eqz p1, :cond_c

    .line 123
    iput-object v0, p1, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;->lruPrev:Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;

    :cond_c
    return-void
.end method


# virtual methods
.method get(Lorg/eclipse/jgit/internal/storage/file/Pack;J)Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Entry;
    .registers 8

    .line 53
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;->cache:[Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;

    invoke-static {p2, p3}, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;->hash(J)I

    move-result v1

    aget-object v0, v0, v1

    const/4 v1, 0x0

    if-nez v0, :cond_c

    return-object v1

    .line 56
    :cond_c
    iget-object v2, v0, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;->provider:Lorg/eclipse/jgit/internal/storage/file/Pack;

    if-ne v2, p1, :cond_24

    iget-wide v2, v0, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;->position:J

    cmp-long p1, v2, p2

    if-nez p1, :cond_24

    .line 57
    iget-object p1, v0, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;->data:Ljava/lang/ref/SoftReference;

    invoke-virtual {p1}, Ljava/lang/ref/SoftReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Entry;

    if-eqz p1, :cond_24

    .line 59
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;->moveToHead(Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;)V

    return-object p1

    :cond_24
    return-object v1
.end method

.method store(Lorg/eclipse/jgit/internal/storage/file/Pack;J[BI)V
    .registers 9

    .line 68
    array-length v0, p4

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;->maxByteCount:I

    if-le v0, v1, :cond_6

    return-void

    .line 71
    :cond_6
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;->cache:[Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;

    invoke-static {p2, p3}, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;->hash(J)I

    move-result v1

    aget-object v0, v0, v1

    if-nez v0, :cond_1f

    .line 73
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;-><init>(Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;)V

    .line 74
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;->cache:[Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;

    invoke-static {p2, p3}, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;->hash(J)I

    move-result v2

    aput-object v0, v1, v2

    goto :goto_22

    .line 76
    :cond_1f
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;->clearEntry(Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;)V

    .line 79
    :goto_22
    iget v1, p0, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;->openByteCount:I

    array-length v2, p4

    add-int/2addr v1, v2

    iput v1, p0, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;->openByteCount:I

    .line 80
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;->releaseMemory()V

    .line 82
    iput-object p1, v0, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;->provider:Lorg/eclipse/jgit/internal/storage/file/Pack;

    .line 83
    iput-wide p2, v0, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;->position:J

    .line 84
    array-length p1, p4

    iput p1, v0, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;->sz:I

    .line 85
    new-instance p1, Ljava/lang/ref/SoftReference;

    new-instance p2, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Entry;

    invoke-direct {p2, p4, p5}, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Entry;-><init>([BI)V

    invoke-direct {p1, p2}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, v0, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;->data:Ljava/lang/ref/SoftReference;

    .line 86
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;->moveToHead(Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;)V

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.file.DeltaBaseCache.Entry (org.eclipse.jgit.internal.storage.file.DeltaBaseCache$Entry)
.class Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Entry;
.super Ljava/lang/Object;
.source "DeltaBaseCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Entry"
.end annotation


# instance fields
.field final data:[B

.field final type:I


# direct methods
.method constructor <init>([BI)V
    .registers 3

    .line 138
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 139
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Entry;->data:[B

    .line 140
    iput p2, p0, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Entry;->type:I

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.file.DeltaBaseCache.Slot (org.eclipse.jgit.internal.storage.file.DeltaBaseCache$Slot)
.class Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;
.super Ljava/lang/Object;
.source "DeltaBaseCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Slot"
.end annotation


# instance fields
.field data:Ljava/lang/ref/SoftReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/SoftReference<",
            "Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Entry;",
            ">;"
        }
    .end annotation
.end field

.field lruNext:Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;

.field lruPrev:Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;

.field position:J

.field provider:Lorg/eclipse/jgit/internal/storage/file/Pack;

.field sz:I


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 144
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 155
    sget-object v0, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache;->DEAD:Ljava/lang/ref/SoftReference;

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;->data:Ljava/lang/ref/SoftReference;

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;)V
    .registers 2

    .line 144
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/DeltaBaseCache$Slot;-><init>()V

    return-void
.end method
