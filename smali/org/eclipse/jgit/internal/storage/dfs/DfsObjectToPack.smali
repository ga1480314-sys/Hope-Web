###### Class org.eclipse.jgit.internal.storage.dfs.DfsObjectToPack (org.eclipse.jgit.internal.storage.dfs.DfsObjectToPack)
.class Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;
.super Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;
.source "DfsObjectToPack.java"


# static fields
.field private static final FLAG_FOUND:I = 0x1


# instance fields
.field length:J

.field offset:J

.field pack:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/lib/AnyObjectId;I)V
    .registers 3

    .line 31
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;I)V

    return-void
.end method


# virtual methods
.method protected clearReuseAsIs()V
    .registers 2

    .line 45
    invoke-super {p0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->clearReuseAsIs()V

    const/4 v0, 0x0

    .line 46
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;->pack:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    return-void
.end method

.method final isFound()Z
    .registers 2

    const/4 v0, 0x1

    .line 35
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;->isExtendedFlag(I)Z

    move-result v0

    return v0
.end method

.method public select(Lorg/eclipse/jgit/internal/storage/pack/StoredObjectRepresentation;)V
    .registers 4

    .line 52
    check-cast p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectRepresentation;

    .line 53
    iget-object v0, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectRepresentation;->pack:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;->pack:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    .line 54
    iget-wide v0, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectRepresentation;->offset:J

    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;->offset:J

    .line 55
    iget-wide v0, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectRepresentation;->length:J

    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;->length:J

    return-void
.end method

.method final setFound()V
    .registers 2

    const/4 v0, 0x1

    .line 39
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;->setExtendedFlag(I)V

    return-void
.end method
