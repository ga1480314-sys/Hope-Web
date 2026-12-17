###### Class org.eclipse.jgit.internal.storage.file.LocalObjectToPack (org.eclipse.jgit.internal.storage.file.LocalObjectToPack)
.class Lorg/eclipse/jgit/internal/storage/file/LocalObjectToPack;
.super Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;
.source "LocalObjectToPack.java"


# instance fields
.field length:J

.field offset:J

.field pack:Lorg/eclipse/jgit/internal/storage/file/Pack;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/lib/AnyObjectId;I)V
    .registers 3

    .line 29
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;I)V

    return-void
.end method


# virtual methods
.method protected clearReuseAsIs()V
    .registers 2

    .line 35
    invoke-super {p0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->clearReuseAsIs()V

    const/4 v0, 0x0

    .line 36
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LocalObjectToPack;->pack:Lorg/eclipse/jgit/internal/storage/file/Pack;

    return-void
.end method

.method public select(Lorg/eclipse/jgit/internal/storage/pack/StoredObjectRepresentation;)V
    .registers 4

    .line 42
    check-cast p1, Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation;

    .line 43
    iget-object v0, p1, Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation;->pack:Lorg/eclipse/jgit/internal/storage/file/Pack;

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LocalObjectToPack;->pack:Lorg/eclipse/jgit/internal/storage/file/Pack;

    .line 44
    iget-wide v0, p1, Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation;->offset:J

    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/LocalObjectToPack;->offset:J

    .line 45
    iget-wide v0, p1, Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation;->length:J

    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/LocalObjectToPack;->length:J

    return-void
.end method
