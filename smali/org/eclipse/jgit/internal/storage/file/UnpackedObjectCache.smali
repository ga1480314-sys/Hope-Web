###### Class org.eclipse.jgit.internal.storage.file.UnpackedObjectCache (org.eclipse.jgit.internal.storage.file.UnpackedObjectCache)
.class Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache;
.super Ljava/lang/Object;
.source "UnpackedObjectCache.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache$Table;
    }
.end annotation


# static fields
.field private static final INITIAL_BITS:I = 0x5

.field private static final MAX_BITS:I = 0xb


# instance fields
.field private volatile table:Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache$Table;


# direct methods
.method constructor <init>()V
    .registers 3

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache$Table;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache$Table;-><init>(I)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache;->table:Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache$Table;

    return-void
.end method


# virtual methods
.method add(Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 5

    .line 35
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache;->table:Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache$Table;

    .line 36
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache$Table;->add(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v1

    if-nez v1, :cond_1c

    .line 45
    new-instance v1, Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache$Table;

    iget v0, v0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache$Table;->bits:I

    add-int/lit8 v0, v0, 0x1

    const/16 v2, 0xb

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-direct {v1, v0}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache$Table;-><init>(I)V

    .line 46
    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache$Table;->add(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    .line 47
    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache;->table:Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache$Table;

    :cond_1c
    return-void
.end method

.method clear()V
    .registers 3

    .line 57
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache$Table;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache$Table;-><init>(I)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache;->table:Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache$Table;

    return-void
.end method

.method isUnpacked(Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 3

    .line 31
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache;->table:Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache$Table;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache$Table;->contains(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1

    return p1
.end method

.method remove(Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 2

    .line 52
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache;->isUnpacked(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1

    if-eqz p1, :cond_9

    .line 53
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache;->clear()V

    :cond_9
    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.file.UnpackedObjectCache.Table (org.eclipse.jgit.internal.storage.file.UnpackedObjectCache$Table)
.class Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache$Table;
.super Ljava/lang/Object;
.source "UnpackedObjectCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Table"
.end annotation


# static fields
.field private static final MAX_CHAIN:I = 0x8


# instance fields
.field final bits:I

.field private final ids:Ljava/util/concurrent/atomic/AtomicReferenceArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReferenceArray<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation
.end field

.field private final shift:I


# direct methods
.method constructor <init>(I)V
    .registers 4

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReferenceArray;

    const/4 v1, 0x1

    shl-int/2addr v1, p1

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicReferenceArray;-><init>(I)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache$Table;->ids:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    rsub-int/lit8 v0, p1, 0x20

    .line 71
    iput v0, p0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache$Table;->shift:I

    .line 72
    iput p1, p0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache$Table;->bits:I

    return-void
.end method

.method private index(Lorg/eclipse/jgit/lib/AnyObjectId;)I
    .registers 3

    .line 115
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->hashCode()I

    move-result p1

    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache$Table;->shift:I

    ushr-int/2addr p1, v0

    return p1
.end method


# virtual methods
.method add(Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 9

    .line 92
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache$Table;->index(Lorg/eclipse/jgit/lib/AnyObjectId;)I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :cond_6
    :goto_6
    const/16 v3, 0x8

    if-lt v2, v3, :cond_b

    return v1

    .line 94
    :cond_b
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache$Table;->ids:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    invoke-virtual {v3, v0}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/lib/ObjectId;

    const/4 v4, 0x1

    if-nez v3, :cond_24

    .line 96
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache$Table;->ids:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    const/4 v5, 0x0

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v6

    invoke-static {v3, v0, v5, v6}, Lkotlinx/coroutines/debug/internal/ConcurrentWeakMap$Core$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReferenceArray;ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    return v4

    .line 102
    :cond_24
    invoke-static {v3, p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->isEqual(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v3

    if-eqz v3, :cond_2b

    return v4

    :cond_2b
    add-int/lit8 v0, v0, 0x1

    .line 106
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache$Table;->ids:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->length()I

    move-result v3

    if-ne v0, v3, :cond_36

    move v0, v1

    :cond_36
    add-int/lit8 v2, v2, 0x1

    goto :goto_6
.end method

.method contains(Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 6

    .line 76
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache$Table;->index(Lorg/eclipse/jgit/lib/AnyObjectId;)I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_6
    const/16 v3, 0x8

    if-lt v2, v3, :cond_b

    goto :goto_15

    .line 78
    :cond_b
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache$Table;->ids:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    invoke-virtual {v3, v0}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/lib/ObjectId;

    if-nez v3, :cond_16

    :goto_15
    return v1

    .line 82
    :cond_16
    invoke-static {v3, p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->isEqual(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v3

    if-eqz v3, :cond_1e

    const/4 p1, 0x1

    return p1

    :cond_1e
    add-int/lit8 v0, v0, 0x1

    .line 85
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/UnpackedObjectCache$Table;->ids:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->length()I

    move-result v3

    if-ne v0, v3, :cond_29

    move v0, v1

    :cond_29
    add-int/lit8 v2, v2, 0x1

    goto :goto_6
.end method
