###### Class org.eclipse.jgit.internal.storage.dfs.DfsCachedPack (org.eclipse.jgit.internal.storage.dfs.DfsCachedPack)
.class public Lorg/eclipse/jgit/internal/storage/dfs/DfsCachedPack;
.super Lorg/eclipse/jgit/internal/storage/pack/CachedPack;
.source "DfsCachedPack.java"


# instance fields
.field private final pack:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;)V
    .registers 2

    .line 26
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/pack/CachedPack;-><init>()V

    .line 27
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsCachedPack;->pack:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    return-void
.end method


# virtual methods
.method copyAsIs(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 65
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsCachedPack;->pack:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->copyPackAsIs(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)V

    return-void
.end method

.method public getDeltaCount()J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 55
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsCachedPack;->getPackDescription()Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getDeltaCount()J

    move-result-wide v0

    return-wide v0
.end method

.method public getObjectCount()J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 49
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsCachedPack;->getPackDescription()Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getObjectCount()J

    move-result-wide v0

    return-wide v0
.end method

.method public getPackDescription()Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;
    .registers 2

    .line 43
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsCachedPack;->pack:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->getPackDescription()Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    move-result-object v0

    return-object v0
.end method

.method public getPackFile()Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;
    .registers 2

    .line 34
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsCachedPack;->pack:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    return-object v0
.end method

.method public hasObject(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;Lorg/eclipse/jgit/internal/storage/pack/StoredObjectRepresentation;)Z
    .registers 3

    .line 61
    check-cast p2, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectRepresentation;

    iget-object p1, p2, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectRepresentation;->pack:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsCachedPack;->pack:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    if-ne p1, p2, :cond_a

    const/4 p1, 0x1

    return p1

    :cond_a
    const/4 p1, 0x0

    return p1
.end method
