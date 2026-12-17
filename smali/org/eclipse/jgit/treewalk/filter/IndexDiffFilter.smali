###### Class org.eclipse.jgit.treewalk.filter.IndexDiffFilter (org.eclipse.jgit.treewalk.filter.IndexDiffFilter)
.class public Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;
.super Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
.source "IndexDiffFilter.java"


# instance fields
.field private final dirCache:I

.field private final honorIgnores:Z

.field private final ignoredPaths:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final untrackedFolders:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final untrackedParentFolders:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final workingTree:I


# direct methods
.method public constructor <init>(II)V
    .registers 4

    const/4 v0, 0x1

    .line 83
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;-><init>(IIZ)V

    return-void
.end method

.method public constructor <init>(IIZ)V
    .registers 5

    .line 102
    invoke-direct {p0}, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;-><init>()V

    .line 63
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;->ignoredPaths:Ljava/util/Set;

    .line 65
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;->untrackedParentFolders:Ljava/util/LinkedList;

    .line 67
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;->untrackedFolders:Ljava/util/LinkedList;

    .line 104
    iput p1, p0, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;->dirCache:I

    .line 105
    iput p2, p0, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;->workingTree:I

    .line 106
    iput-boolean p3, p0, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;->honorIgnores:Z

    return-void
.end method

.method private copyUntrackedFolders(Ljava/lang/String;)V
    .registers 6

    const/4 v0, 0x0

    .line 220
    :goto_1
    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;->untrackedParentFolders:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v1

    const/16 v2, 0x2f

    if-nez v1, :cond_34

    .line 221
    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v3, p0, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;->untrackedParentFolders:Ljava/util/LinkedList;

    invoke-virtual {v3}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2b

    goto :goto_34

    .line 222
    :cond_2b
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;->untrackedParentFolders:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_1

    :cond_34
    :goto_34
    if-eqz v0, :cond_69

    .line 225
    :goto_36
    iget-object p1, p0, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;->untrackedFolders:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_64

    iget-object p1, p0, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;->untrackedFolders:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->getLast()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 226
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_5e

    goto :goto_64

    .line 227
    :cond_5e
    iget-object p1, p0, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;->untrackedFolders:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->removeLast()Ljava/lang/Object;

    goto :goto_36

    .line 229
    :cond_64
    :goto_64
    iget-object p1, p0, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;->untrackedFolders:Ljava/util/LinkedList;

    invoke-virtual {p1, v0}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    :cond_69
    return-void
.end method

.method private workingTree(Lorg/eclipse/jgit/treewalk/TreeWalk;)Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;
    .registers 4

    .line 234
    iget v0, p0, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;->workingTree:I

    const-class v1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    invoke-virtual {p1, v0, v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    return-object p1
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
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;->clone()Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
    .registers 1

    return-object p0
.end method

.method public getIgnoredPaths()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 267
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;->ignoredPaths:Ljava/util/Set;

    return-object v0
.end method

.method public getUntrackedFolders()Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 279
    new-instance v0, Ljava/util/LinkedList;

    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;->untrackedFolders:Ljava/util/LinkedList;

    invoke-direct {v0, v1}, Ljava/util/LinkedList;-><init>(Ljava/util/Collection;)V

    .line 280
    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;->untrackedParentFolders:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_31

    .line 281
    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;->untrackedParentFolders:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->getLast()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 282
    :goto_17
    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2e

    invoke-virtual {v0}, Ljava/util/LinkedList;->getLast()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2a

    goto :goto_2e

    .line 283
    :cond_2a
    invoke-virtual {v0}, Ljava/util/LinkedList;->removeLast()Ljava/lang/Object;

    goto :goto_17

    .line 284
    :cond_2e
    :goto_2e
    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    :cond_31
    return-object v0
.end method

.method public include(Lorg/eclipse/jgit/treewalk/TreeWalk;)Z
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 113
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTreeCount()I

    move-result v0

    .line 114
    iget v1, p0, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;->workingTree:I

    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getRawMode(I)I

    move-result v1

    .line 115
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;->workingTree(Lorg/eclipse/jgit/treewalk/TreeWalk;)Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    move-result-object v2

    .line 116
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getPathString()Ljava/lang/String;

    move-result-object v3

    .line 118
    iget v4, p0, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;->dirCache:I

    const-class v5, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    invoke-virtual {p1, v4, v5}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v4, :cond_34

    .line 120
    invoke-virtual {v4}, Lorg/eclipse/jgit/dircache/DirCacheIterator;->getDirCacheEntry()Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object v7

    if-eqz v7, :cond_34

    .line 122
    invoke-virtual {v7}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->isAssumeValid()Z

    move-result v8

    if-eqz v8, :cond_2d

    return v5

    .line 125
    :cond_2d
    invoke-virtual {v7}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getStage()I

    move-result v7

    if-eqz v7, :cond_34

    return v6

    .line 130
    :cond_34
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->isPostOrderTraversal()Z

    move-result v7

    if-nez v7, :cond_73

    .line 136
    sget-object v7, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {v7, v1}, Lorg/eclipse/jgit/lib/FileMode;->equals(I)Z

    move-result v7

    if-eqz v7, :cond_54

    .line 137
    iget-boolean v7, p0, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;->honorIgnores:Z

    if-eqz v7, :cond_4c

    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->isEntryIgnored()Z

    move-result v7

    if-nez v7, :cond_54

    .line 140
    :cond_4c
    invoke-direct {p0, v3}, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;->copyUntrackedFolders(Ljava/lang/String;)V

    .line 142
    iget-object v7, p0, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;->untrackedParentFolders:Ljava/util/LinkedList;

    invoke-virtual {v7, v3}, Ljava/util/LinkedList;->addFirst(Ljava/lang/Object;)V

    :cond_54
    move v3, v5

    :goto_55
    if-lt v3, v0, :cond_58

    goto :goto_73

    .line 150
    :cond_58
    invoke-virtual {p1, v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getRawMode(I)I

    move-result v7

    .line 151
    iget v8, p0, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;->workingTree:I

    if-eq v3, v8, :cond_70

    if-eqz v7, :cond_70

    .line 152
    sget-object v8, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {v8, v7}, Lorg/eclipse/jgit/lib/FileMode;->equals(I)Z

    move-result v7

    if-eqz v7, :cond_70

    .line 153
    iget-object v3, p0, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;->untrackedParentFolders:Ljava/util/LinkedList;

    invoke-virtual {v3}, Ljava/util/LinkedList;->clear()V

    goto :goto_73

    :cond_70
    add-int/lit8 v3, v3, 0x1

    goto :goto_55

    :cond_73
    :goto_73
    if-nez v1, :cond_76

    return v6

    .line 167
    :cond_76
    iget v1, p0, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;->dirCache:I

    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getRawMode(I)I

    move-result v1

    if-nez v1, :cond_ac

    .line 169
    iget-boolean v1, p0, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;->honorIgnores:Z

    if-eqz v1, :cond_ab

    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->isEntryIgnored()Z

    move-result v1

    if-eqz v1, :cond_ab

    .line 170
    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;->ignoredPaths:Ljava/util/Set;

    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getEntryPathString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move v1, v5

    :goto_92
    if-lt v1, v0, :cond_95

    goto :goto_a4

    .line 173
    :cond_95
    iget v2, p0, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;->dirCache:I

    if-eq v1, v2, :cond_a8

    iget v2, p0, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;->workingTree:I

    if-ne v1, v2, :cond_9e

    goto :goto_a8

    .line 175
    :cond_9e
    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getRawMode(I)I

    move-result v2

    if-eqz v2, :cond_a8

    :goto_a4
    if-eq v1, v0, :cond_a7

    return v6

    :cond_a7
    return v5

    :cond_a8
    :goto_a8
    add-int/lit8 v1, v1, 0x1

    goto :goto_92

    :cond_ab
    return v6

    .line 189
    :cond_ac
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->isSubtree()Z

    move-result v3

    if-eqz v3, :cond_b3

    return v6

    :cond_b3
    :goto_b3
    if-lt v5, v0, :cond_c6

    if-nez v4, :cond_b9

    const/4 v0, 0x0

    goto :goto_bd

    .line 205
    :cond_b9
    invoke-virtual {v4}, Lorg/eclipse/jgit/dircache/DirCacheIterator;->getDirCacheEntry()Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object v0

    .line 206
    :goto_bd
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object p1

    .line 205
    invoke-virtual {v2, v0, v6, p1}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->isModified(Lorg/eclipse/jgit/dircache/DirCacheEntry;ZLorg/eclipse/jgit/lib/ObjectReader;)Z

    move-result p1

    return p1

    .line 196
    :cond_c6
    iget v3, p0, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;->dirCache:I

    if-eq v5, v3, :cond_de

    iget v3, p0, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;->workingTree:I

    if-ne v5, v3, :cond_cf

    goto :goto_de

    .line 198
    :cond_cf
    invoke-virtual {p1, v5}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getRawMode(I)I

    move-result v3

    if-ne v3, v1, :cond_dd

    iget v3, p0, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;->dirCache:I

    invoke-virtual {p1, v5, v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;->idEqual(II)Z

    move-result v3

    if-nez v3, :cond_de

    :cond_dd
    return v6

    :cond_de
    :goto_de
    add-int/lit8 v5, v5, 0x1

    goto :goto_b3
.end method

.method public shouldBeRecursive()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    const-string v0, "INDEX_DIFF_FILTER"

    return-object v0
.end method
