###### Class org.eclipse.jgit.revwalk.LIFORevQueue (org.eclipse.jgit.revwalk.LIFORevQueue)
.class public Lorg/eclipse/jgit/revwalk/LIFORevQueue;
.super Lorg/eclipse/jgit/revwalk/BlockRevQueue;
.source "LIFORevQueue.java"


# instance fields
.field private head:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;


# direct methods
.method public constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    .line 29
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/revwalk/BlockRevQueue;-><init>(Z)V

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/revwalk/Generator;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 34
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/revwalk/BlockRevQueue;-><init>(Lorg/eclipse/jgit/revwalk/Generator;)V

    return-void
.end method


# virtual methods
.method public add(Lorg/eclipse/jgit/revwalk/RevCommit;)V
    .registers 4

    .line 40
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/LIFORevQueue;->head:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    if-eqz v0, :cond_a

    .line 41
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->canUnpop()Z

    move-result v1

    if-nez v1, :cond_19

    .line 42
    :cond_a
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/LIFORevQueue;->free:Lorg/eclipse/jgit/revwalk/BlockRevQueue$BlockFreeList;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/BlockRevQueue$BlockFreeList;->newBlock()Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    move-result-object v0

    .line 43
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->resetToEnd()V

    .line 44
    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/LIFORevQueue;->head:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    iput-object v1, v0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->next:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    .line 45
    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/LIFORevQueue;->head:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    .line 47
    :cond_19
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->unpop(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    return-void
.end method

.method anybodyHasFlag(I)Z
    .registers 5

    .line 84
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/LIFORevQueue;->head:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    :goto_2
    if-nez v0, :cond_6

    const/4 p1, 0x0

    return p1

    .line 85
    :cond_6
    iget v1, v0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->headIndex:I

    :goto_8
    iget v2, v0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->tailIndex:I

    if-lt v1, v2, :cond_f

    .line 84
    iget-object v0, v0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->next:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    goto :goto_2

    .line 86
    :cond_f
    iget-object v2, v0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->commits:[Lorg/eclipse/jgit/revwalk/RevCommit;

    aget-object v2, v2, v1

    iget v2, v2, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/2addr v2, p1

    if-eqz v2, :cond_1a

    const/4 p1, 0x1

    return p1

    :cond_1a
    add-int/lit8 v1, v1, 0x1

    goto :goto_8
.end method

.method public clear()V
    .registers 2

    const/4 v0, 0x0

    .line 68
    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/LIFORevQueue;->head:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    .line 69
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/LIFORevQueue;->free:Lorg/eclipse/jgit/revwalk/BlockRevQueue$BlockFreeList;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/BlockRevQueue$BlockFreeList;->clear()V

    return-void
.end method

.method everbodyHasFlag(I)Z
    .registers 5

    .line 74
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/LIFORevQueue;->head:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    :goto_2
    if-nez v0, :cond_6

    const/4 p1, 0x1

    return p1

    .line 75
    :cond_6
    iget v1, v0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->headIndex:I

    :goto_8
    iget v2, v0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->tailIndex:I

    if-lt v1, v2, :cond_f

    .line 74
    iget-object v0, v0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->next:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    goto :goto_2

    .line 76
    :cond_f
    iget-object v2, v0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->commits:[Lorg/eclipse/jgit/revwalk/RevCommit;

    aget-object v2, v2, v1

    iget v2, v2, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/2addr v2, p1

    if-nez v2, :cond_1a

    const/4 p1, 0x0

    return p1

    :cond_1a
    add-int/lit8 v1, v1, 0x1

    goto :goto_8
.end method

.method public next()Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 4

    .line 53
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/LIFORevQueue;->head:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    .line 57
    :cond_6
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->pop()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v1

    .line 58
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_19

    .line 59
    iget-object v2, v0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->next:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    iput-object v2, p0, Lorg/eclipse/jgit/revwalk/LIFORevQueue;->head:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    .line 60
    iget-object v2, p0, Lorg/eclipse/jgit/revwalk/LIFORevQueue;->free:Lorg/eclipse/jgit/revwalk/BlockRevQueue$BlockFreeList;

    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/revwalk/BlockRevQueue$BlockFreeList;->freeBlock(Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;)V

    :cond_19
    return-object v1
.end method

.method public bridge synthetic shareFreeList(Lorg/eclipse/jgit/revwalk/BlockRevQueue;)V
    .registers 2

    .line 1
    invoke-super {p0, p1}, Lorg/eclipse/jgit/revwalk/BlockRevQueue;->shareFreeList(Lorg/eclipse/jgit/revwalk/BlockRevQueue;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 95
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 96
    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/LIFORevQueue;->head:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    :goto_7
    if-nez v1, :cond_e

    .line 100
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 97
    :cond_e
    iget v2, v1, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->headIndex:I

    :goto_10
    iget v3, v1, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->tailIndex:I

    if-lt v2, v3, :cond_17

    .line 96
    iget-object v1, v1, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->next:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    goto :goto_7

    .line 98
    :cond_17
    iget-object v3, v1, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->commits:[Lorg/eclipse/jgit/revwalk/RevCommit;

    aget-object v3, v3, v2

    invoke-static {v0, v3}, Lorg/eclipse/jgit/revwalk/LIFORevQueue;->describe(Ljava/lang/StringBuilder;Lorg/eclipse/jgit/revwalk/RevCommit;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_10
.end method
