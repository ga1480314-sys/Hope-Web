###### Class org.eclipse.jgit.treewalk.filter.InterIndexDiffFilter (org.eclipse.jgit.treewalk.filter.InterIndexDiffFilter)
.class public final Lorg/eclipse/jgit/treewalk/filter/InterIndexDiffFilter;
.super Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
.source "InterIndexDiffFilter.java"


# static fields
.field public static final INSTANCE:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

.field private static final baseTree:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 29
    new-instance v0, Lorg/eclipse/jgit/treewalk/filter/InterIndexDiffFilter;

    invoke-direct {v0}, Lorg/eclipse/jgit/treewalk/filter/InterIndexDiffFilter;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/treewalk/filter/InterIndexDiffFilter;->INSTANCE:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 23
    invoke-direct {p0}, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;-><init>()V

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
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/filter/InterIndexDiffFilter;->clone()Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
    .registers 1

    return-object p0
.end method

.method public include(Lorg/eclipse/jgit/treewalk/TreeWalk;)Z
    .registers 10

    .line 34
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTreeCount()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_8

    return v1

    :cond_8
    const/4 v2, 0x0

    .line 38
    invoke-virtual {p1, v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getRawMode(I)I

    move-result v3

    move v4, v1

    :goto_e
    if-lt v4, v0, :cond_11

    return v2

    .line 41
    :cond_11
    const-class v5, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    .line 40
    invoke-virtual {p1, v2, v5}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v5

    check-cast v5, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    .line 43
    const-class v6, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    .line 42
    invoke-virtual {p1, v4, v6}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v6

    check-cast v6, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    if-eqz v5, :cond_43

    if-eqz v6, :cond_43

    .line 45
    invoke-virtual {v5}, Lorg/eclipse/jgit/dircache/DirCacheIterator;->getDirCacheEntry()Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object v5

    .line 46
    invoke-virtual {v6}, Lorg/eclipse/jgit/dircache/DirCacheIterator;->getDirCacheEntry()Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object v6

    if-eqz v5, :cond_43

    if-eqz v6, :cond_43

    .line 48
    invoke-virtual {v5}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->isAssumeValid()Z

    move-result v7

    invoke-virtual {v6}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->isAssumeValid()Z

    move-result v6

    if-eq v7, v6, :cond_3c

    return v1

    .line 50
    :cond_3c
    invoke-virtual {v5}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->isAssumeValid()Z

    move-result v5

    if-eqz v5, :cond_43

    return v2

    .line 54
    :cond_43
    invoke-virtual {p1, v4}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getRawMode(I)I

    move-result v5

    if-ne v5, v3, :cond_53

    invoke-virtual {p1, v4, v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->idEqual(II)Z

    move-result v5

    if-nez v5, :cond_50

    goto :goto_53

    :cond_50
    add-int/lit8 v4, v4, 0x1

    goto :goto_e

    :cond_53
    :goto_53
    return v1
.end method

.method public shouldBeRecursive()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    const-string v0, "INTERINDEX_DIFF"

    return-object v0
.end method
