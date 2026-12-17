###### Class org.eclipse.jgit.internal.storage.pack.DeltaCache (org.eclipse.jgit.internal.storage.pack.DeltaCache)
.class Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;
.super Ljava/lang/Object;
.source "DeltaCache.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/pack/DeltaCache$Ref;
    }
.end annotation


# instance fields
.field private final entryLimit:I

.field private final queue:Ljava/lang/ref/ReferenceQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/ReferenceQueue<",
            "[B>;"
        }
    .end annotation
.end field

.field private final size:J

.field private used:J


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/storage/pack/PackConfig;)V
    .registers 4

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    invoke-virtual {p1}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getDeltaCacheSize()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;->size:J

    .line 29
    invoke-virtual {p1}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getDeltaCacheLimit()I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;->entryLimit:I

    .line 30
    new-instance p1, Ljava/lang/ref/ReferenceQueue;

    invoke-direct {p1}, Ljava/lang/ref/ReferenceQueue;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;->queue:Ljava/lang/ref/ReferenceQueue;

    return-void
.end method

.method private checkForGarbageCollectedObjects()V
    .registers 6

    .line 91
    :goto_0
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;->queue:Ljava/lang/ref/ReferenceQueue;

    invoke-virtual {v0}, Ljava/lang/ref/ReferenceQueue;->poll()Ljava/lang/ref/Reference;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/pack/DeltaCache$Ref;

    if-nez v0, :cond_b

    return-void

    .line 92
    :cond_b
    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;->used:J

    iget v0, v0, Lorg/eclipse/jgit/internal/storage/pack/DeltaCache$Ref;->cost:I

    int-to-long v3, v0

    sub-long/2addr v1, v3

    iput-wide v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;->used:J

    goto :goto_0
.end method


# virtual methods
.method cache([BII)Lorg/eclipse/jgit/internal/storage/pack/DeltaCache$Ref;
    .registers 6

    .line 67
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;->resize([BI)[B

    move-result-object p1

    .line 73
    array-length p2, p1

    if-eq p3, p2, :cond_12

    .line 74
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;->used:J

    int-to-long p2, p3

    sub-long/2addr v0, p2

    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;->used:J

    .line 75
    array-length p2, p1

    int-to-long p2, p2

    add-long/2addr v0, p2

    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;->used:J

    .line 77
    :cond_12
    new-instance p2, Lorg/eclipse/jgit/internal/storage/pack/DeltaCache$Ref;

    iget-object p3, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;->queue:Ljava/lang/ref/ReferenceQueue;

    invoke-direct {p2, p1, p3}, Lorg/eclipse/jgit/internal/storage/pack/DeltaCache$Ref;-><init>([BLjava/lang/ref/ReferenceQueue;)V

    return-object p2
.end method

.method canCache(ILorg/eclipse/jgit/internal/storage/pack/ObjectToPack;Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)Z
    .registers 14

    .line 36
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;->size:J

    const-wide/16 v2, 0x0

    cmp-long v4, v2, v0

    const/4 v5, 0x0

    if-gez v4, :cond_22

    iget-wide v6, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;->used:J

    int-to-long v8, p1

    add-long/2addr v6, v8

    cmp-long v0, v0, v6

    if-gez v0, :cond_22

    .line 37
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;->checkForGarbageCollectedObjects()V

    .line 38
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;->size:J

    cmp-long v2, v2, v0

    if-gez v2, :cond_22

    iget-wide v2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;->used:J

    add-long/2addr v2, v8

    cmp-long v0, v0, v2

    if-gez v0, :cond_22

    return v5

    .line 42
    :cond_22
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;->entryLimit:I

    const/4 v1, 0x1

    if-ge p1, v0, :cond_2e

    .line 43
    iget-wide p2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;->used:J

    int-to-long v2, p1

    add-long/2addr p2, v2

    iput-wide p2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;->used:J

    return v1

    :cond_2e
    shr-int/lit8 v0, p1, 0xa

    .line 51
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getWeight()I

    move-result p2

    shr-int/lit8 p2, p2, 0x14

    invoke-virtual {p3}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getWeight()I

    move-result p3

    shr-int/lit8 p3, p3, 0x15

    add-int/2addr p2, p3

    if-ge v0, p2, :cond_46

    .line 52
    iget-wide p2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;->used:J

    int-to-long v2, p1

    add-long/2addr p2, v2

    iput-wide p2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;->used:J

    return v1

    :cond_46
    return v5
.end method

.method credit(I)V
    .registers 6

    .line 60
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;->used:J

    int-to-long v2, p1

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;->used:J

    return-void
.end method

.method resize([BI)[B
    .registers 5

    .line 81
    array-length v0, p1

    if-eq v0, p2, :cond_a

    .line 82
    new-array v0, p2, [B

    const/4 v1, 0x0

    .line 83
    invoke-static {p1, v1, v0, v1, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object p1, v0

    :cond_a
    return-object p1
.end method

###### Class org.eclipse.jgit.internal.storage.pack.DeltaCache.Ref (org.eclipse.jgit.internal.storage.pack.DeltaCache$Ref)
.class Lorg/eclipse/jgit/internal/storage/pack/DeltaCache$Ref;
.super Ljava/lang/ref/SoftReference;
.source "DeltaCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/pack/DeltaCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Ref"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/ref/SoftReference<",
        "[B>;"
    }
.end annotation


# instance fields
.field final cost:I


# direct methods
.method constructor <init>([BLjava/lang/ref/ReferenceQueue;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/lang/ref/ReferenceQueue<",
            "[B>;)V"
        }
    .end annotation

    .line 99
    invoke-direct {p0, p1, p2}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;Ljava/lang/ref/ReferenceQueue;)V

    .line 100
    array-length p1, p1

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaCache$Ref;->cost:I

    return-void
.end method
