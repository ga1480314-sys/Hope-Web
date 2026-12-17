###### Class org.eclipse.jgit.merge.StrategySimpleTwoWayInCore (org.eclipse.jgit.merge.StrategySimpleTwoWayInCore)
.class public Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore;
.super Lorg/eclipse/jgit/merge/ThreeWayMergeStrategy;
.source "StrategySimpleTwoWayInCore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;
    }
.end annotation


# direct methods
.method protected constructor <init>()V
    .registers 1

    .line 42
    invoke-direct {p0}, Lorg/eclipse/jgit/merge/ThreeWayMergeStrategy;-><init>()V

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .registers 2

    const-string v0, "simple-two-way-in-core"

    return-object v0
.end method

.method public bridge synthetic newMerger(Lorg/eclipse/jgit/lib/ObjectInserter;Lorg/eclipse/jgit/lib/Config;)Lorg/eclipse/jgit/merge/Merger;
    .registers 3

    .line 1
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore;->newMerger(Lorg/eclipse/jgit/lib/ObjectInserter;Lorg/eclipse/jgit/lib/Config;)Lorg/eclipse/jgit/merge/ThreeWayMerger;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic newMerger(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/merge/Merger;
    .registers 2

    .line 1
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore;->newMerger(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/merge/ThreeWayMerger;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic newMerger(Lorg/eclipse/jgit/lib/Repository;Z)Lorg/eclipse/jgit/merge/Merger;
    .registers 3

    .line 1
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore;->newMerger(Lorg/eclipse/jgit/lib/Repository;Z)Lorg/eclipse/jgit/merge/ThreeWayMerger;

    move-result-object p1

    return-object p1
.end method

.method public newMerger(Lorg/eclipse/jgit/lib/ObjectInserter;Lorg/eclipse/jgit/lib/Config;)Lorg/eclipse/jgit/merge/ThreeWayMerger;
    .registers 3

    .line 68
    new-instance p2, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;

    invoke-direct {p2, p1}, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;-><init>(Lorg/eclipse/jgit/lib/ObjectInserter;)V

    return-object p2
.end method

.method public newMerger(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/merge/ThreeWayMerger;
    .registers 3

    .line 55
    new-instance v0, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public newMerger(Lorg/eclipse/jgit/lib/Repository;Z)Lorg/eclipse/jgit/merge/ThreeWayMerger;
    .registers 3

    .line 62
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore;->newMerger(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/merge/ThreeWayMerger;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.merge.StrategySimpleTwoWayInCore.InCoreMerger (org.eclipse.jgit.merge.StrategySimpleTwoWayInCore$InCoreMerger)
.class Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;
.super Lorg/eclipse/jgit/merge/ThreeWayMerger;
.source "StrategySimpleTwoWayInCore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "InCoreMerger"
.end annotation


# static fields
.field private static final T_BASE:I = 0x0

.field private static final T_OURS:I = 0x1

.field private static final T_THEIRS:I = 0x2


# instance fields
.field private builder:Lorg/eclipse/jgit/dircache/DirCacheBuilder;

.field private final cache:Lorg/eclipse/jgit/dircache/DirCache;

.field private resultTree:Lorg/eclipse/jgit/lib/ObjectId;

.field private final tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/lib/ObjectInserter;)V
    .registers 4

    .line 93
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/merge/ThreeWayMerger;-><init>(Lorg/eclipse/jgit/lib/ObjectInserter;)V

    .line 94
    new-instance p1, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    const/4 v0, 0x0

    iget-object v1, p0, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-direct {p1, v0, v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/ObjectReader;)V

    iput-object p1, p0, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    .line 95
    invoke-static {}, Lorg/eclipse/jgit/dircache/DirCache;->newInCore()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->cache:Lorg/eclipse/jgit/dircache/DirCache;

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 4

    .line 87
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/merge/ThreeWayMerger;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 88
    new-instance v0, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    iget-object v1, p0, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-direct {v0, p1, v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/ObjectReader;)V

    iput-object v0, p0, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    .line 89
    invoke-static {}, Lorg/eclipse/jgit/dircache/DirCache;->newInCore()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->cache:Lorg/eclipse/jgit/dircache/DirCache;

    return-void
.end method

.method private add(II)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 157
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->getTree(I)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v0

    if-eqz v0, :cond_4c

    .line 159
    sget-object v1, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    iget-object v2, p0, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v2, p1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawMode(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/lib/FileMode;->equals(I)Z

    move-result v1

    if-eqz v1, :cond_28

    .line 160
    iget-object v0, p0, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->builder:Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    iget-object v1, p0, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawPath()[B

    move-result-object v1

    iget-object v2, p0, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    iget-object v3, p0, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    .line 161
    invoke-virtual {v3, p1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getObjectId(I)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    .line 160
    invoke-virtual {v0, v1, p2, v2, p1}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->addTree([BILorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/AnyObjectId;)V

    goto :goto_4c

    .line 165
    :cond_28
    new-instance v1, Lorg/eclipse/jgit/dircache/DirCacheEntry;

    iget-object v2, p0, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawPath()[B

    move-result-object v2

    invoke-direct {v1, v2, p2}, Lorg/eclipse/jgit/dircache/DirCacheEntry;-><init>([BI)V

    .line 166
    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->idBuffer()[B

    move-result-object p2

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->idOffset()I

    move-result v0

    invoke-virtual {v1, p2, v0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setObjectIdFromRaw([BI)V

    .line 167
    iget-object p2, p0, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getFileMode(I)Lorg/eclipse/jgit/lib/FileMode;

    move-result-object p1

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setFileMode(Lorg/eclipse/jgit/lib/FileMode;)V

    .line 168
    iget-object p1, p0, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->builder:Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->add(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V

    :cond_4c
    :goto_4c
    return-void
.end method

.method private getTree(I)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;
    .registers 4

    .line 174
    iget-object v0, p0, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    const-class v1, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    invoke-virtual {v0, p1, v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object p1

    return-object p1
.end method

.method private static nonTree(I)Z
    .registers 2

    if-eqz p0, :cond_c

    .line 153
    sget-object v0, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {v0, p0}, Lorg/eclipse/jgit/lib/FileMode;->equals(I)Z

    move-result p0

    if-nez p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public getResultTreeId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 179
    iget-object v0, p0, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->resultTree:Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method

.method protected mergeImpl()Z
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 100
    iget-object v0, p0, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {p0}, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->mergeBase()Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    .line 101
    iget-object v0, p0, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    iget-object v1, p0, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->sourceTrees:[Lorg/eclipse/jgit/revwalk/RevTree;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->addTree(Lorg/eclipse/jgit/lib/AnyObjectId;)I

    .line 102
    iget-object v0, p0, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    iget-object v1, p0, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->sourceTrees:[Lorg/eclipse/jgit/revwalk/RevTree;

    const/4 v3, 0x1

    aget-object v1, v1, v3

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->addTree(Lorg/eclipse/jgit/lib/AnyObjectId;)I

    .line 105
    iget-object v0, p0, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->cache:Lorg/eclipse/jgit/dircache/DirCache;

    invoke-virtual {v0}, Lorg/eclipse/jgit/dircache/DirCache;->builder()Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->builder:Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    move v0, v2

    .line 106
    :cond_26
    :goto_26
    iget-object v1, p0, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->next()Z

    move-result v1

    if-nez v1, :cond_4c

    .line 136
    iget-object v1, p0, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->builder:Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    invoke-virtual {v1}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->finish()V

    const/4 v1, 0x0

    .line 137
    iput-object v1, p0, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->builder:Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    if-eqz v0, :cond_39

    return v2

    .line 142
    :cond_39
    :try_start_39
    invoke-virtual {p0}, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->getObjectInserter()Lorg/eclipse/jgit/lib/ObjectInserter;

    move-result-object v0

    .line 143
    iget-object v4, p0, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->cache:Lorg/eclipse/jgit/dircache/DirCache;

    invoke-virtual {v4, v0}, Lorg/eclipse/jgit/dircache/DirCache;->writeTree(Lorg/eclipse/jgit/lib/ObjectInserter;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    iput-object v4, p0, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->resultTree:Lorg/eclipse/jgit/lib/ObjectId;

    .line 144
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectInserter;->flush()V
    :try_end_48
    .catch Lorg/eclipse/jgit/errors/UnmergedPathException; {:try_start_39 .. :try_end_48} :catch_49

    return v3

    .line 147
    :catch_49
    iput-object v1, p0, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->resultTree:Lorg/eclipse/jgit/lib/ObjectId;

    return v2

    .line 107
    :cond_4c
    iget-object v1, p0, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawMode(I)I

    move-result v1

    .line 108
    iget-object v4, p0, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    const/4 v5, 0x2

    invoke-virtual {v4, v5}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawMode(I)I

    move-result v4

    if-ne v1, v4, :cond_67

    .line 109
    iget-object v6, p0, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v6, v3, v5}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->idEqual(II)Z

    move-result v6

    if-eqz v6, :cond_67

    .line 110
    invoke-direct {p0, v3, v2}, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->add(II)V

    goto :goto_26

    .line 114
    :cond_67
    iget-object v6, p0, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v6, v2}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawMode(I)I

    move-result v6

    if-ne v6, v1, :cond_7b

    .line 115
    iget-object v7, p0, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v7, v2, v3}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->idEqual(II)Z

    move-result v7

    if-eqz v7, :cond_7b

    .line 116
    invoke-direct {p0, v5, v2}, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->add(II)V

    goto :goto_26

    :cond_7b
    if-ne v6, v4, :cond_89

    .line 117
    iget-object v7, p0, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v7, v2, v5}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->idEqual(II)Z

    move-result v7

    if-eqz v7, :cond_89

    .line 118
    invoke-direct {p0, v3, v2}, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->add(II)V

    goto :goto_26

    .line 120
    :cond_89
    invoke-static {v6}, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->nonTree(I)Z

    move-result v6

    if-eqz v6, :cond_93

    .line 121
    invoke-direct {p0, v2, v3}, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->add(II)V

    move v0, v3

    .line 124
    :cond_93
    invoke-static {v1}, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->nonTree(I)Z

    move-result v1

    if-eqz v1, :cond_9d

    .line 125
    invoke-direct {p0, v3, v5}, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->add(II)V

    move v0, v3

    .line 128
    :cond_9d
    invoke-static {v4}, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->nonTree(I)Z

    move-result v1

    if-eqz v1, :cond_a8

    const/4 v0, 0x3

    .line 129
    invoke-direct {p0, v5, v0}, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->add(II)V

    move v0, v3

    .line 132
    :cond_a8
    iget-object v1, p0, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->isSubtree()Z

    move-result v1

    if-eqz v1, :cond_26

    .line 133
    iget-object v1, p0, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore$InCoreMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->enterSubtree()V

    goto/16 :goto_26
.end method
