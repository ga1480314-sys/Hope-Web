###### Class org.eclipse.jgit.dircache.DirCacheBuildIterator (org.eclipse.jgit.dircache.DirCacheBuildIterator)
.class public Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;
.super Lorg/eclipse/jgit/dircache/DirCacheIterator;
.source "DirCacheBuildIterator.java"


# instance fields
.field private final builder:Lorg/eclipse/jgit/dircache/DirCacheBuilder;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;Lorg/eclipse/jgit/dircache/DirCacheTree;)V
    .registers 3

    .line 73
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/dircache/DirCacheIterator;-><init>(Lorg/eclipse/jgit/dircache/DirCacheIterator;Lorg/eclipse/jgit/dircache/DirCacheTree;)V

    .line 74
    iget-object p1, p1, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;->builder:Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    iput-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;->builder:Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/dircache/DirCacheBuilder;)V
    .registers 3

    .line 67
    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->getDirCache()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/dircache/DirCacheIterator;-><init>(Lorg/eclipse/jgit/dircache/DirCache;)V

    .line 68
    iput-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;->builder:Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    return-void
.end method


# virtual methods
.method public createSubtreeIterator(Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 81
    iget-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;->currentSubtree:Lorg/eclipse/jgit/dircache/DirCacheTree;

    if-eqz p1, :cond_c

    .line 84
    new-instance p1, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;

    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;->currentSubtree:Lorg/eclipse/jgit/dircache/DirCacheTree;

    invoke-direct {p1, p0, v0}, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;-><init>(Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;Lorg/eclipse/jgit/dircache/DirCacheTree;)V

    return-object p1

    .line 82
    :cond_c
    new-instance p1, Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;

    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;->getEntryObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    const-string v1, "tree"

    invoke-direct {p1, v0, v1}, Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;-><init>(Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V

    throw p1
.end method

.method protected needsStopWalk()Z
    .registers 3

    .line 109
    iget v0, p0, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;->ptr:I

    iget-object v1, p0, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;->cache:Lorg/eclipse/jgit/dircache/DirCache;

    invoke-virtual {v1}, Lorg/eclipse/jgit/dircache/DirCache;->getEntryCount()I

    move-result v1

    if-ge v0, v1, :cond_c

    const/4 v0, 0x1

    return v0

    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method public skip()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    .line 90
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;->currentSubtree:Lorg/eclipse/jgit/dircache/DirCacheTree;

    const/4 v1, 0x1

    if-eqz v0, :cond_13

    .line 91
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;->builder:Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    iget v2, p0, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;->ptr:I

    iget-object v3, p0, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;->currentSubtree:Lorg/eclipse/jgit/dircache/DirCacheTree;

    invoke-virtual {v3}, Lorg/eclipse/jgit/dircache/DirCacheTree;->getEntrySpan()I

    move-result v3

    invoke-virtual {v0, v2, v3}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->keep(II)V

    goto :goto_1a

    .line 93
    :cond_13
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;->builder:Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    iget v2, p0, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;->ptr:I

    invoke-virtual {v0, v2, v1}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->keep(II)V

    .line 94
    :goto_1a
    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;->next(I)V

    return-void
.end method

.method public stopWalk()V
    .registers 4

    .line 100
    iget v0, p0, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;->ptr:I

    .line 101
    iget-object v1, p0, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;->cache:Lorg/eclipse/jgit/dircache/DirCache;

    invoke-virtual {v1}, Lorg/eclipse/jgit/dircache/DirCache;->getEntryCount()I

    move-result v1

    if-ge v0, v1, :cond_10

    .line 103
    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;->builder:Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    sub-int/2addr v1, v0

    invoke-virtual {v2, v0, v1}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->keep(II)V

    :cond_10
    return-void
.end method
