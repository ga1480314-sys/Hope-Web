###### Class org.eclipse.jgit.merge.ThreeWayMerger (org.eclipse.jgit.merge.ThreeWayMerger)
.class public abstract Lorg/eclipse/jgit/merge/ThreeWayMerger;
.super Lorg/eclipse/jgit/merge/Merger;
.source "ThreeWayMerger.java"


# instance fields
.field private baseCommitId:Lorg/eclipse/jgit/lib/ObjectId;

.field private baseTree:Lorg/eclipse/jgit/revwalk/RevTree;


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/lib/ObjectInserter;)V
    .registers 2

    .line 65
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/merge/Merger;-><init>(Lorg/eclipse/jgit/lib/ObjectInserter;)V

    return-void
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 42
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/merge/Merger;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-void
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;Z)V
    .registers 3

    .line 54
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/merge/ThreeWayMerger;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-void
.end method


# virtual methods
.method public getBaseCommitId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 102
    iget-object v0, p0, Lorg/eclipse/jgit/merge/ThreeWayMerger;->baseCommitId:Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method

.method public varargs merge([Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 94
    array-length v0, p1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_6

    const/4 p1, 0x0

    return p1

    .line 96
    :cond_6
    invoke-super {p0, p1}, Lorg/eclipse/jgit/merge/Merger;->merge([Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1

    return p1
.end method

.method protected mergeBase()Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 113
    iget-object v0, p0, Lorg/eclipse/jgit/merge/ThreeWayMerger;->baseTree:Lorg/eclipse/jgit/revwalk/RevTree;

    if-eqz v0, :cond_9

    .line 114
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/merge/ThreeWayMerger;->openTree(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v0

    return-object v0

    .line 116
    :cond_9
    iget-object v0, p0, Lorg/eclipse/jgit/merge/ThreeWayMerger;->baseCommitId:Lorg/eclipse/jgit/lib/ObjectId;

    if-eqz v0, :cond_16

    iget-object v0, p0, Lorg/eclipse/jgit/merge/ThreeWayMerger;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    .line 117
    iget-object v1, p0, Lorg/eclipse/jgit/merge/ThreeWayMerger;->baseCommitId:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    goto :goto_24

    :cond_16
    iget-object v0, p0, Lorg/eclipse/jgit/merge/ThreeWayMerger;->sourceCommits:[Lorg/eclipse/jgit/revwalk/RevCommit;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    .line 118
    iget-object v1, p0, Lorg/eclipse/jgit/merge/ThreeWayMerger;->sourceCommits:[Lorg/eclipse/jgit/revwalk/RevCommit;

    const/4 v2, 0x1

    aget-object v1, v1, v2

    .line 117
    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/merge/ThreeWayMerger;->getBaseCommit(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    :goto_24
    if-nez v0, :cond_2f

    const/4 v0, 0x0

    .line 120
    iput-object v0, p0, Lorg/eclipse/jgit/merge/ThreeWayMerger;->baseCommitId:Lorg/eclipse/jgit/lib/ObjectId;

    .line 121
    new-instance v0, Lorg/eclipse/jgit/treewalk/EmptyTreeIterator;

    invoke-direct {v0}, Lorg/eclipse/jgit/treewalk/EmptyTreeIterator;-><init>()V

    return-object v0

    .line 123
    :cond_2f
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    iput-object v1, p0, Lorg/eclipse/jgit/merge/ThreeWayMerger;->baseCommitId:Lorg/eclipse/jgit/lib/ObjectId;

    .line 124
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/merge/ThreeWayMerger;->openTree(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v0

    return-object v0
.end method

.method public setBase(Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_b

    .line 85
    iget-object v0, p0, Lorg/eclipse/jgit/merge/ThreeWayMerger;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseTree(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/merge/ThreeWayMerger;->baseTree:Lorg/eclipse/jgit/revwalk/RevTree;

    goto :goto_e

    :cond_b
    const/4 p1, 0x0

    .line 87
    iput-object p1, p0, Lorg/eclipse/jgit/merge/ThreeWayMerger;->baseTree:Lorg/eclipse/jgit/revwalk/RevTree;

    :goto_e
    return-void
.end method
