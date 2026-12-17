###### Class org.eclipse.jgit.treewalk.filter.SkipWorkTreeFilter (org.eclipse.jgit.treewalk.filter.SkipWorkTreeFilter)
.class public Lorg/eclipse/jgit/treewalk/filter/SkipWorkTreeFilter;
.super Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
.source "SkipWorkTreeFilter.java"


# instance fields
.field private final treeIdx:I


# direct methods
.method public constructor <init>(I)V
    .registers 2

    .line 35
    invoke-direct {p0}, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;-><init>()V

    .line 36
    iput p1, p0, Lorg/eclipse/jgit/treewalk/filter/SkipWorkTreeFilter;->treeIdx:I

    return-void
.end method


# virtual methods
.method public bridge synthetic clone()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/filter/SkipWorkTreeFilter;->clone()Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
    .registers 1

    return-object p0
.end method

.method public include(Lorg/eclipse/jgit/treewalk/TreeWalk;)Z
    .registers 4

    .line 42
    iget v0, p0, Lorg/eclipse/jgit/treewalk/filter/SkipWorkTreeFilter;->treeIdx:I

    const-class v1, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    invoke-virtual {p1, v0, v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    const/4 v0, 0x1

    if-nez p1, :cond_e

    return v0

    .line 46
    :cond_e
    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/DirCacheIterator;->getDirCacheEntry()Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object p1

    if-eqz p1, :cond_1c

    .line 47
    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->isSkipWorkTree()Z

    move-result p1

    if-eqz p1, :cond_1c

    const/4 p1, 0x0

    return p1

    :cond_1c
    return v0
.end method

.method public shouldBeRecursive()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 66
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SkipWorkTree("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lorg/eclipse/jgit/treewalk/filter/SkipWorkTreeFilter;->treeIdx:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
