###### Class org.eclipse.jgit.treewalk.EmptyTreeIterator (org.eclipse.jgit.treewalk.EmptyTreeIterator)
.class public Lorg/eclipse/jgit/treewalk/EmptyTreeIterator;
.super Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;
.source "EmptyTreeIterator.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;-><init>()V

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)V
    .registers 2

    .line 34
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;-><init>(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)V

    .line 35
    iget p1, p0, Lorg/eclipse/jgit/treewalk/EmptyTreeIterator;->pathOffset:I

    iput p1, p0, Lorg/eclipse/jgit/treewalk/EmptyTreeIterator;->pathLen:I

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;[BI)V
    .registers 4

    .line 56
    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;-><init>(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;[BI)V

    add-int/lit8 p3, p3, -0x1

    .line 57
    iput p3, p0, Lorg/eclipse/jgit/treewalk/EmptyTreeIterator;->pathLen:I

    return-void
.end method


# virtual methods
.method public back(I)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    return-void
.end method

.method public createSubtreeIterator(Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 64
    new-instance p1, Lorg/eclipse/jgit/treewalk/EmptyTreeIterator;

    invoke-direct {p1, p0}, Lorg/eclipse/jgit/treewalk/EmptyTreeIterator;-><init>(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)V

    return-object p1
.end method

.method public eof()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public first()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public getEntryObjectId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 76
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    return-object v0
.end method

.method public hasId()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public idBuffer()[B
    .registers 2

    .line 82
    sget-object v0, Lorg/eclipse/jgit/treewalk/EmptyTreeIterator;->zeroid:[B

    return-object v0
.end method

.method public idOffset()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method protected needsStopWalk()Z
    .registers 2

    .line 131
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/EmptyTreeIterator;->parent:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    if-eqz v0, :cond_e

    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/EmptyTreeIterator;->parent:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->needsStopWalk()Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    return v0

    :cond_e
    const/4 v0, 0x0

    return v0
.end method

.method public next(I)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    return-void
.end method

.method public reset()V
    .registers 1

    return-void
.end method

.method public stopWalk()V
    .registers 2

    .line 124
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/EmptyTreeIterator;->parent:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    if-eqz v0, :cond_9

    .line 125
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/EmptyTreeIterator;->parent:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->stopWalk()V

    :cond_9
    return-void
.end method
