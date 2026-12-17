###### Class org.eclipse.jgit.internal.storage.pack.DeltaWindowEntry (org.eclipse.jgit.internal.storage.pack.DeltaWindowEntry)
.class final Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;
.super Ljava/lang/Object;
.source "DeltaWindowEntry.java"


# instance fields
.field buffer:[B

.field index:Lorg/eclipse/jgit/internal/storage/pack/DeltaIndex;

.field next:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

.field object:Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

.field prev:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static createWindow(I)Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;
    .registers 5

    .line 73
    new-instance v0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    invoke-direct {v0}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;-><init>()V

    const/4 v1, 0x0

    move-object v2, v0

    :goto_7
    if-lt v1, p0, :cond_e

    .line 81
    iput-object v0, v2, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->next:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    .line 82
    iput-object v2, v0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->prev:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    return-object v0

    .line 76
    :cond_e
    new-instance v3, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    invoke-direct {v3}, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;-><init>()V

    .line 77
    iput-object v2, v3, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->prev:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    .line 78
    iput-object v3, v2, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->next:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    add-int/lit8 v1, v1, 0x1

    move-object v2, v3

    goto :goto_7
.end method


# virtual methods
.method final depth()I
    .registers 2

    .line 32
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->object:Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getDeltaDepth()I

    move-result v0

    return v0
.end method

.method final empty()Z
    .registers 2

    .line 47
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->object:Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    if-nez v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method final makeNext(Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;)V
    .registers 4

    .line 52
    iget-object v0, p1, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->prev:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    iget-object v1, p1, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->next:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    iput-object v1, v0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->next:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    .line 53
    iget-object v1, p1, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->next:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    iput-object v0, v1, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->prev:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    .line 56
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->next:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    iput-object v0, p1, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->next:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    .line 57
    iput-object p0, p1, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->prev:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    .line 58
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->next:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    iput-object p1, v0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->prev:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    .line 59
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->next:Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;

    return-void
.end method

.method final set(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)V
    .registers 2

    .line 25
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->object:Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    const/4 p1, 0x0

    .line 26
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->index:Lorg/eclipse/jgit/internal/storage/pack/DeltaIndex;

    .line 27
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->buffer:[B

    return-void
.end method

.method final size()I
    .registers 2

    .line 42
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->object:Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getWeight()I

    move-result v0

    return v0
.end method

.method final type()I
    .registers 2

    .line 37
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaWindowEntry;->object:Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getType()I

    move-result v0

    return v0
.end method
