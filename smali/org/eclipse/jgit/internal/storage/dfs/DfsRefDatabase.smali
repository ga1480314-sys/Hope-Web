###### Class org.eclipse.jgit.internal.storage.dfs.DfsRefDatabase (org.eclipse.jgit.internal.storage.dfs.DfsRefDatabase)
.class public abstract Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;
.super Lorg/eclipse/jgit/lib/RefDatabase;
.source "DfsRefDatabase.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;
    }
.end annotation


# instance fields
.field private final cache:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;",
            ">;"
        }
    .end annotation
.end field

.field private final repository:Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;)V
    .registers 2

    .line 50
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/RefDatabase;-><init>()V

    .line 51
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;->repository:Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;

    .line 52
    new-instance p1, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {p1}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;->cache:Ljava/util/concurrent/atomic/AtomicReference;

    return-void
.end method

.method private read()Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 270
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;->cache:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;

    if-nez v0, :cond_13

    .line 272
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;->scanAllRefs()Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;

    move-result-object v0

    .line 273
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;->cache:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    :cond_13
    return-object v0
.end method

.method static recreate(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/Ref;Z)Lorg/eclipse/jgit/lib/Ref;
    .registers 7

    .line 170
    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 171
    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->getTarget()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    invoke-static {v0, p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;->recreate(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/Ref;Z)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    .line 172
    new-instance v0, Lorg/eclipse/jgit/lib/SymbolicRef;

    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v1

    if-eqz p2, :cond_1b

    .line 173
    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->getUpdateIndex()J

    move-result-wide v2

    goto :goto_1d

    :cond_1b
    const-wide/16 v2, -0x1

    .line 172
    :goto_1d
    invoke-direct {v0, v1, p1, v2, v3}, Lorg/eclipse/jgit/lib/SymbolicRef;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/lib/Ref;J)V

    return-object v0

    :cond_21
    return-object p1
.end method

.method private resolve(Lorg/eclipse/jgit/lib/Ref;ILorg/eclipse/jgit/util/RefList;)Lorg/eclipse/jgit/lib/Ref;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/Ref;",
            "I",
            "Lorg/eclipse/jgit/util/RefList<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;)",
            "Lorg/eclipse/jgit/lib/Ref;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 111
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v0

    if-nez v0, :cond_7

    return-object p1

    .line 114
    :cond_7
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getTarget()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    const/4 v1, 0x5

    const/4 v2, 0x0

    if-gt v1, p2, :cond_10

    return-object v2

    .line 119
    :cond_10
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Lorg/eclipse/jgit/util/RefList;->get(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    if-nez v0, :cond_1b

    return-object p1

    :cond_1b
    add-int/lit8 p2, p2, 0x1

    .line 123
    invoke-direct {p0, v0, p2, p3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;->resolve(Lorg/eclipse/jgit/lib/Ref;ILorg/eclipse/jgit/util/RefList;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p2

    if-nez p2, :cond_24

    return-object v2

    .line 126
    :cond_24
    new-instance p3, Lorg/eclipse/jgit/lib/SymbolicRef;

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, p1, p2}, Lorg/eclipse/jgit/lib/SymbolicRef;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/lib/Ref;)V

    return-object p3
.end method


# virtual methods
.method protected cachePeeledState(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/Ref;)V
    .registers 3

    .line 340
    :try_start_0
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;->compareAndPut(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/Ref;)Z
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_3} :catch_3

    :catch_3
    return-void
.end method

.method clearCache()V
    .registers 3

    .line 246
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;->cache:Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    return-void
.end method

.method public close()V
    .registers 1

    .line 242
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;->clearCache()V

    return-void
.end method

.method protected abstract compareAndPut(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/Ref;)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method protected abstract compareAndRemove(Lorg/eclipse/jgit/lib/Ref;)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public create()V
    .registers 1

    return-void
.end method

.method doPeel(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref;
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 151
    :try_start_1
    new-instance v1, Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;->repository:Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_69

    .line 152
    :try_start_8
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v2

    .line 153
    instance-of v3, v2, Lorg/eclipse/jgit/revwalk/RevTag;

    const-wide/16 v4, -0x1

    if-eqz v3, :cond_3f

    .line 154
    new-instance v3, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledTag;

    .line 155
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getStorage()Lorg/eclipse/jgit/lib/Ref$Storage;

    move-result-object v7

    .line 156
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v8

    .line 157
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v9

    .line 158
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->peel(Lorg/eclipse/jgit/revwalk/RevObject;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevObject;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v10

    .line 159
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;->hasVersioning()Z

    move-result v2

    if-eqz v2, :cond_36

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getUpdateIndex()J

    move-result-wide v4

    :cond_36
    move-wide v11, v4

    move-object v6, v3

    .line 154
    invoke-direct/range {v6 .. v12}, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledTag;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;J)V
    :try_end_3b
    .catchall {:try_start_8 .. :try_end_3b} :catchall_63

    .line 166
    :try_start_3b
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_3e
    .catchall {:try_start_3b .. :try_end_3e} :catchall_69

    return-object v3

    .line 162
    :cond_3f
    :try_start_3f
    new-instance v8, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledNonTag;

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getStorage()Lorg/eclipse/jgit/lib/Ref$Storage;

    move-result-object v3

    .line 163
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v7

    .line 164
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;->hasVersioning()Z

    move-result v2

    if-eqz v2, :cond_57

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getUpdateIndex()J

    move-result-wide v4

    :cond_57
    move-wide v9, v4

    move-object v2, v8

    move-object v4, v6

    move-object v5, v7

    move-wide v6, v9

    .line 162
    invoke-direct/range {v2 .. v7}, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledNonTag;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;J)V
    :try_end_5f
    .catchall {:try_start_3f .. :try_end_5f} :catchall_63

    .line 166
    :try_start_5f
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    return-object v8

    :catchall_63
    move-exception p1

    move-object v0, p1

    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v0
    :try_end_69
    .catchall {:try_start_5f .. :try_end_69} :catchall_69

    :catchall_69
    move-exception p1

    if-eqz v0, :cond_72

    if-eq v0, p1, :cond_71

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_71
    move-object p1, v0

    :cond_72
    throw p1
.end method

.method public exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 71
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;->read()Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;

    move-result-object v0

    .line 72
    iget-object v1, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;->ids:Lorg/eclipse/jgit/util/RefList;

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/util/RefList;->get(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    if-eqz p1, :cond_14

    const/4 v1, 0x0

    .line 73
    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;->ids:Lorg/eclipse/jgit/util/RefList;

    invoke-direct {p0, p1, v1, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;->resolve(Lorg/eclipse/jgit/lib/Ref;ILorg/eclipse/jgit/util/RefList;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    goto :goto_15

    :cond_14
    const/4 p1, 0x0

    :goto_15
    return-object p1
.end method

.method exists()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 65
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;->read()Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;->size()I

    move-result v0

    if-lez v0, :cond_c

    const/4 v0, 0x1

    return v0

    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method public getAdditionalRefs()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .line 79
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getRefs(Ljava/lang/String;)Ljava/util/Map;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 85
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;->read()Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;

    move-result-object v0

    .line 86
    invoke-static {}, Lorg/eclipse/jgit/util/RefList;->emptyList()Lorg/eclipse/jgit/util/RefList;

    move-result-object v1

    .line 87
    iget-object v2, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;->ids:Lorg/eclipse/jgit/util/RefList;

    .line 88
    new-instance v3, Lorg/eclipse/jgit/util/RefList$Builder;

    iget-object v4, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;->sym:Lorg/eclipse/jgit/util/RefList;

    invoke-virtual {v4}, Lorg/eclipse/jgit/util/RefList;->size()I

    move-result v4

    invoke-direct {v3, v4}, Lorg/eclipse/jgit/util/RefList$Builder;-><init>(I)V

    const/4 v4, 0x0

    move v5, v4

    .line 90
    :goto_17
    iget-object v6, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;->sym:Lorg/eclipse/jgit/util/RefList;

    invoke-virtual {v6}, Lorg/eclipse/jgit/util/RefList;->size()I

    move-result v6

    if-lt v5, v6, :cond_29

    .line 106
    new-instance v0, Lorg/eclipse/jgit/util/RefMap;

    invoke-virtual {v3}, Lorg/eclipse/jgit/util/RefList$Builder;->toRefList()Lorg/eclipse/jgit/util/RefList;

    move-result-object v3

    invoke-direct {v0, p1, v1, v2, v3}, Lorg/eclipse/jgit/util/RefMap;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/util/RefList;Lorg/eclipse/jgit/util/RefList;Lorg/eclipse/jgit/util/RefList;)V

    return-object v0

    .line 91
    :cond_29
    iget-object v6, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;->sym:Lorg/eclipse/jgit/util/RefList;

    invoke-virtual {v6, v5}, Lorg/eclipse/jgit/util/RefList;->get(I)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v6

    .line 92
    invoke-interface {v6}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v7

    .line 93
    invoke-direct {p0, v6, v4, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;->resolve(Lorg/eclipse/jgit/lib/Ref;ILorg/eclipse/jgit/util/RefList;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v6

    if-eqz v6, :cond_43

    .line 94
    invoke-interface {v6}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v8

    if-eqz v8, :cond_43

    .line 95
    invoke-virtual {v3, v6}, Lorg/eclipse/jgit/util/RefList$Builder;->add(Lorg/eclipse/jgit/lib/Ref;)V

    goto :goto_4d

    .line 100
    :cond_43
    invoke-virtual {v2, v7}, Lorg/eclipse/jgit/util/RefList;->find(Ljava/lang/String;)I

    move-result v6

    if-ltz v6, :cond_4d

    .line 102
    invoke-virtual {v2, v6}, Lorg/eclipse/jgit/util/RefList;->remove(I)Lorg/eclipse/jgit/util/RefList;

    move-result-object v2

    :cond_4d
    :goto_4d
    add-int/lit8 v5, v5, 0x1

    goto :goto_17
.end method

.method protected getRepository()Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;
    .registers 2

    .line 61
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;->repository:Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;

    return-object v0
.end method

.method public isNameConflicting(Ljava/lang/String;)Z
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 208
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;->read()Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;->ids:Lorg/eclipse/jgit/util/RefList;

    const/16 v1, 0x2f

    .line 211
    invoke-virtual {p1, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    :goto_c
    const/4 v3, 0x0

    const/4 v4, 0x1

    if-gtz v2, :cond_3d

    .line 220
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 221
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/util/RefList;->find(Ljava/lang/String;)I

    move-result v1

    add-int/2addr v1, v4

    neg-int v1, v1

    .line 222
    invoke-virtual {v0}, Lorg/eclipse/jgit/util/RefList;->size()I

    move-result v2

    if-ge v1, v2, :cond_3c

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/RefList;->get(I)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3c

    return v4

    :cond_3c
    return v3

    .line 213
    :cond_3d
    invoke-virtual {p1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 214
    invoke-virtual {v0, v3}, Lorg/eclipse/jgit/util/RefList;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_48

    return v4

    :cond_48
    add-int/lit8 v2, v2, -0x1

    .line 216
    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->lastIndexOf(II)I

    move-result v2

    goto :goto_c
.end method

.method public newRename(Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefRename;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 200
    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;->newUpdate(Ljava/lang/String;Z)Lorg/eclipse/jgit/lib/RefUpdate;

    move-result-object p1

    .line 201
    invoke-virtual {p0, p2, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;->newUpdate(Ljava/lang/String;Z)Lorg/eclipse/jgit/lib/RefUpdate;

    move-result-object p2

    .line 202
    new-instance v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefRename;

    invoke-direct {v0, p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefRename;-><init>(Lorg/eclipse/jgit/lib/RefUpdate;Lorg/eclipse/jgit/lib/RefUpdate;)V

    return-object v0
.end method

.method public newUpdate(Ljava/lang/String;Z)Lorg/eclipse/jgit/lib/RefUpdate;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 184
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_10

    .line 186
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;

    sget-object p2, Lorg/eclipse/jgit/lib/Ref$Storage;->NEW:Lorg/eclipse/jgit/lib/Ref$Storage;

    const/4 v2, 0x0

    invoke-direct {v0, p2, p1, v2}, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    goto :goto_1a

    :cond_10
    if-eqz p2, :cond_1a

    .line 188
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result p1

    if-eqz p1, :cond_1a

    const/4 p1, 0x1

    move v1, p1

    .line 190
    :cond_1a
    :goto_1a
    new-instance p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefUpdate;

    invoke-direct {p1, p0, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefUpdate;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;Lorg/eclipse/jgit/lib/Ref;)V

    if-eqz v1, :cond_24

    .line 192
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefUpdate;->setDetachingSymbolicRef()V

    :cond_24
    return-object p1
.end method

.method public peel(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 132
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getLeaf()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    .line 133
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->isPeeled()Z

    move-result v1

    if-nez v1, :cond_48

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    if-nez v1, :cond_11

    goto :goto_48

    .line 136
    :cond_11
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;->doPeel(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v1

    .line 138
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;->read()Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;

    move-result-object v2

    .line 139
    iget-object v3, v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;->ids:Lorg/eclipse/jgit/util/RefList;

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/util/RefList;->find(Ljava/lang/String;)I

    move-result v3

    if-ltz v3, :cond_40

    .line 140
    iget-object v4, v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;->ids:Lorg/eclipse/jgit/util/RefList;

    invoke-virtual {v4, v3}, Lorg/eclipse/jgit/util/RefList;->get(I)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v4

    if-ne v4, v0, :cond_40

    .line 141
    iget-object v4, v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;->ids:Lorg/eclipse/jgit/util/RefList;

    invoke-virtual {v4, v3, v1}, Lorg/eclipse/jgit/util/RefList;->set(ILorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/util/RefList;

    move-result-object v3

    .line 142
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;->cache:Ljava/util/concurrent/atomic/AtomicReference;

    new-instance v5, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;

    invoke-direct {v5, v3, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;-><init>(Lorg/eclipse/jgit/util/RefList;Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;)V

    invoke-static {v4, v2, v5}, Landroidx/lifecycle/LifecycleKt$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 143
    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;->cachePeeledState(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/Ref;)V

    .line 146
    :cond_40
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;->hasVersioning()Z

    move-result v0

    invoke-static {p1, v1, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;->recreate(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/Ref;Z)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    :cond_48
    :goto_48
    return-object p1
.end method

.method public refresh()V
    .registers 1

    .line 236
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;->clearCache()V

    return-void
.end method

.method removed(Ljava/lang/String;)V
    .registers 5

    .line 262
    :cond_0
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;->cache:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;

    if-nez v0, :cond_b

    return-void

    .line 265
    :cond_b
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;->remove(Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;

    move-result-object v1

    .line 266
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;->cache:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {v2, v0, v1}, Landroidx/lifecycle/LifecycleKt$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void
.end method

.method protected abstract scanAllRefs()Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method stored(Lorg/eclipse/jgit/lib/Ref;)V
    .registers 5

    .line 252
    :cond_0
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;->cache:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;

    if-nez v0, :cond_b

    return-void

    .line 255
    :cond_b
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;->put(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;

    move-result-object v1

    .line 256
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;->cache:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {v2, v0, v1}, Landroidx/lifecycle/LifecycleKt$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.DfsRefDatabase.RefCache (org.eclipse.jgit.internal.storage.dfs.DfsRefDatabase$RefCache)
.class public Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;
.super Ljava/lang/Object;
.source "DfsRefDatabase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RefCache"
.end annotation


# instance fields
.field final ids:Lorg/eclipse/jgit/util/RefList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/util/RefList<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation
.end field

.field final sym:Lorg/eclipse/jgit/util/RefList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/util/RefList<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/util/RefList;Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/util/RefList<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;",
            ")V"
        }
    .end annotation

    .line 369
    iget-object p2, p2, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;->sym:Lorg/eclipse/jgit/util/RefList;

    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;-><init>(Lorg/eclipse/jgit/util/RefList;Lorg/eclipse/jgit/util/RefList;)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/util/RefList;Lorg/eclipse/jgit/util/RefList;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/util/RefList<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;",
            "Lorg/eclipse/jgit/util/RefList<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;)V"
        }
    .end annotation

    .line 363
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 364
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;->ids:Lorg/eclipse/jgit/util/RefList;

    .line 365
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;->sym:Lorg/eclipse/jgit/util/RefList;

    return-void
.end method


# virtual methods
.method public get(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;
    .registers 3

    .line 385
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;->ids:Lorg/eclipse/jgit/util/RefList;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/util/RefList;->get(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    return-object p1
.end method

.method public put(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;
    .registers 5

    .line 398
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;->ids:Lorg/eclipse/jgit/util/RefList;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/util/RefList;->put(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/util/RefList;

    move-result-object v0

    .line 399
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;->sym:Lorg/eclipse/jgit/util/RefList;

    .line 400
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v2

    if-eqz v2, :cond_13

    .line 401
    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/util/RefList;->put(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/util/RefList;

    move-result-object v1

    goto :goto_21

    .line 403
    :cond_13
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/util/RefList;->find(Ljava/lang/String;)I

    move-result p1

    if-ltz p1, :cond_21

    .line 405
    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/util/RefList;->remove(I)Lorg/eclipse/jgit/util/RefList;

    move-result-object v1

    .line 407
    :cond_21
    :goto_21
    new-instance p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;

    invoke-direct {p1, v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;-><init>(Lorg/eclipse/jgit/util/RefList;Lorg/eclipse/jgit/util/RefList;)V

    return-object p1
.end method

.method public remove(Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;
    .registers 4

    .line 420
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;->ids:Lorg/eclipse/jgit/util/RefList;

    .line 421
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/util/RefList;->find(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_c

    .line 423
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/RefList;->remove(I)Lorg/eclipse/jgit/util/RefList;

    move-result-object v0

    .line 425
    :cond_c
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;->sym:Lorg/eclipse/jgit/util/RefList;

    .line 426
    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/util/RefList;->find(Ljava/lang/String;)I

    move-result p1

    if-ltz p1, :cond_18

    .line 428
    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/util/RefList;->remove(I)Lorg/eclipse/jgit/util/RefList;

    move-result-object v1

    .line 429
    :cond_18
    new-instance p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;

    invoke-direct {p1, v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;-><init>(Lorg/eclipse/jgit/util/RefList;Lorg/eclipse/jgit/util/RefList;)V

    return-object p1
.end method

.method public size()I
    .registers 2

    .line 374
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase$RefCache;->ids:Lorg/eclipse/jgit/util/RefList;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/RefList;->size()I

    move-result v0

    return v0
.end method
