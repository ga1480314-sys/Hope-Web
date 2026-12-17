###### Class org.eclipse.jgit.internal.storage.dfs.DfsRefUpdate (org.eclipse.jgit.internal.storage.dfs.DfsRefUpdate)
.class final Lorg/eclipse/jgit/internal/storage/dfs/DfsRefUpdate;
.super Lorg/eclipse/jgit/lib/RefUpdate;
.source "DfsRefUpdate.java"


# instance fields
.field private dstRef:Lorg/eclipse/jgit/lib/Ref;

.field private final refdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;

.field private rw:Lorg/eclipse/jgit/revwalk/RevWalk;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;Lorg/eclipse/jgit/lib/Ref;)V
    .registers 3

    .line 32
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/lib/RefUpdate;-><init>(Lorg/eclipse/jgit/lib/Ref;)V

    .line 33
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefUpdate;->refdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;

    return-void
.end method


# virtual methods
.method protected doDelete(Lorg/eclipse/jgit/lib/RefUpdate$Result;)Lorg/eclipse/jgit/lib/RefUpdate$Result;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 108
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefUpdate;->getRefDatabase()Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefUpdate;->dstRef:Lorg/eclipse/jgit/lib/Ref;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;->compareAndRemove(Lorg/eclipse/jgit/lib/Ref;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 109
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefUpdate;->getRefDatabase()Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefUpdate;->dstRef:Lorg/eclipse/jgit/lib/Ref;

    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;->removed(Ljava/lang/String;)V

    return-object p1

    .line 112
    :cond_1a
    sget-object p1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->LOCK_FAILURE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    return-object p1
.end method

.method protected doLink(Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefUpdate$Result;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 118
    new-instance v0, Lorg/eclipse/jgit/lib/SymbolicRef;

    .line 119
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefUpdate;->dstRef:Lorg/eclipse/jgit/lib/Ref;

    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v1

    .line 120
    new-instance v2, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;

    .line 121
    sget-object v3, Lorg/eclipse/jgit/lib/Ref$Storage;->NEW:Lorg/eclipse/jgit/lib/Ref$Storage;

    const/4 v4, 0x0

    .line 120
    invoke-direct {v2, v3, p1, v4}, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 118
    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/lib/SymbolicRef;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/lib/Ref;)V

    .line 124
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefUpdate;->getRefDatabase()Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;

    move-result-object p1

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefUpdate;->dstRef:Lorg/eclipse/jgit/lib/Ref;

    invoke-virtual {p1, v1, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;->compareAndPut(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/Ref;)Z

    move-result p1

    if-eqz p1, :cond_36

    .line 125
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefUpdate;->getRefDatabase()Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;

    move-result-object p1

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;->stored(Lorg/eclipse/jgit/lib/Ref;)V

    .line 126
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefUpdate;->dstRef:Lorg/eclipse/jgit/lib/Ref;

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getStorage()Lorg/eclipse/jgit/lib/Ref$Storage;

    move-result-object p1

    sget-object v0, Lorg/eclipse/jgit/lib/Ref$Storage;->NEW:Lorg/eclipse/jgit/lib/Ref$Storage;

    if-ne p1, v0, :cond_33

    .line 127
    sget-object p1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->NEW:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    return-object p1

    .line 128
    :cond_33
    sget-object p1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->FORCED:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    return-object p1

    .line 130
    :cond_36
    sget-object p1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->LOCK_FAILURE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    return-object p1
.end method

.method protected doUpdate(Lorg/eclipse/jgit/lib/RefUpdate$Result;)Lorg/eclipse/jgit/lib/RefUpdate$Result;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 84
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefUpdate;->rw:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefUpdate;->getNewObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v0

    .line 85
    instance-of v1, v0, Lorg/eclipse/jgit/revwalk/RevTag;

    if-eqz v1, :cond_2a

    .line 86
    new-instance v1, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledTag;

    .line 87
    sget-object v2, Lorg/eclipse/jgit/lib/Ref$Storage;->PACKED:Lorg/eclipse/jgit/lib/Ref$Storage;

    .line 88
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefUpdate;->dstRef:Lorg/eclipse/jgit/lib/Ref;

    invoke-interface {v3}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v3

    .line 89
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefUpdate;->getNewObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    .line 90
    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefUpdate;->rw:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v5, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->peel(Lorg/eclipse/jgit/revwalk/RevObject;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevObject;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    .line 86
    invoke-direct {v1, v2, v3, v4, v0}, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledTag;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;)V

    goto :goto_3b

    .line 92
    :cond_2a
    new-instance v1, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledNonTag;

    .line 93
    sget-object v0, Lorg/eclipse/jgit/lib/Ref$Storage;->PACKED:Lorg/eclipse/jgit/lib/Ref$Storage;

    .line 94
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefUpdate;->dstRef:Lorg/eclipse/jgit/lib/Ref;

    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v2

    .line 95
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefUpdate;->getNewObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    .line 92
    invoke-direct {v1, v0, v2, v3}, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledNonTag;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 98
    :goto_3b
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefUpdate;->getRefDatabase()Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;

    move-result-object v0

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefUpdate;->dstRef:Lorg/eclipse/jgit/lib/Ref;

    invoke-virtual {v0, v2, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;->compareAndPut(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/Ref;)Z

    move-result v0

    if-eqz v0, :cond_4f

    .line 99
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefUpdate;->getRefDatabase()Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;

    move-result-object v0

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;->stored(Lorg/eclipse/jgit/lib/Ref;)V

    return-object p1

    .line 102
    :cond_4f
    sget-object p1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->LOCK_FAILURE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    return-object p1
.end method

.method protected getRefDatabase()Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;
    .registers 2

    .line 39
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefUpdate;->refdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;

    return-object v0
.end method

.method protected bridge synthetic getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefUpdate;->getRefDatabase()Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;

    move-result-object v0

    return-object v0
.end method

.method protected getRepository()Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;
    .registers 2

    .line 45
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefUpdate;->refdb:Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;->getRepository()Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;

    move-result-object v0

    return-object v0
.end method

.method protected bridge synthetic getRepository()Lorg/eclipse/jgit/lib/Repository;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefUpdate;->getRepository()Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;

    move-result-object v0

    return-object v0
.end method

.method protected tryLock(Z)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 51
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefUpdate;->getRef()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefUpdate;->dstRef:Lorg/eclipse/jgit/lib/Ref;

    if-eqz p1, :cond_e

    .line 53
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getLeaf()Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefUpdate;->dstRef:Lorg/eclipse/jgit/lib/Ref;

    .line 55
    :cond_e
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefUpdate;->dstRef:Lorg/eclipse/jgit/lib/Ref;

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result p1

    if-eqz p1, :cond_1b

    const/4 p1, 0x0

    .line 56
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefUpdate;->setOldObjectId(Lorg/eclipse/jgit/lib/ObjectId;)V

    goto :goto_24

    .line 58
    :cond_1b
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefUpdate;->dstRef:Lorg/eclipse/jgit/lib/Ref;

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefUpdate;->setOldObjectId(Lorg/eclipse/jgit/lib/ObjectId;)V

    :goto_24
    const/4 p1, 0x1

    return p1
.end method

.method protected unlock()V
    .registers 1

    return-void
.end method

.method public update(Lorg/eclipse/jgit/revwalk/RevWalk;)Lorg/eclipse/jgit/lib/RefUpdate$Result;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 73
    :try_start_1
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefUpdate;->rw:Lorg/eclipse/jgit/revwalk/RevWalk;

    .line 74
    invoke-super {p0, p1}, Lorg/eclipse/jgit/lib/RefUpdate;->update(Lorg/eclipse/jgit/revwalk/RevWalk;)Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object p1
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_a

    .line 76
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefUpdate;->rw:Lorg/eclipse/jgit/revwalk/RevWalk;

    return-object p1

    :catchall_a
    move-exception p1

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefUpdate;->rw:Lorg/eclipse/jgit/revwalk/RevWalk;

    .line 77
    throw p1
.end method
