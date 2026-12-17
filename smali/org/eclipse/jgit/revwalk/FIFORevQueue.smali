###### Class org.eclipse.jgit.revwalk.FIFORevQueue (org.eclipse.jgit.revwalk.FIFORevQueue)
.class public Lorg/eclipse/jgit/revwalk/FIFORevQueue;
.super Lorg/eclipse/jgit/revwalk/BlockRevQueue;
.source "FIFORevQueue.java"


# instance fields
.field private head:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

.field private tail:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;


# direct methods
.method public constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    .line 28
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

    .line 37
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/revwalk/BlockRevQueue;-><init>(Lorg/eclipse/jgit/revwalk/Generator;)V

    return-void
.end method

.method constructor <init>(Z)V
    .registers 2

    .line 32
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/revwalk/BlockRevQueue;-><init>(Z)V

    return-void
.end method


# virtual methods
.method public add(Lorg/eclipse/jgit/revwalk/RevCommit;)V
    .registers 4

    .line 43
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->tail:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    if-nez v0, :cond_12

    .line 45
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->free:Lorg/eclipse/jgit/revwalk/BlockRevQueue$BlockFreeList;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/BlockRevQueue$BlockFreeList;->newBlock()Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    move-result-object v0

    .line 46
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->add(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    .line 47
    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->head:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    .line 48
    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->tail:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    return-void

    .line 50
    :cond_12
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->isFull()Z

    move-result v1

    if-eqz v1, :cond_24

    .line 51
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->free:Lorg/eclipse/jgit/revwalk/BlockRevQueue$BlockFreeList;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/BlockRevQueue$BlockFreeList;->newBlock()Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    move-result-object v0

    .line 52
    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->tail:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    iput-object v0, v1, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->next:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    .line 53
    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->tail:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    .line 55
    :cond_24
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->add(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    return-void
.end method

.method anybodyHasFlag(I)Z
    .registers 5

    .line 122
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->head:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    :goto_2
    if-nez v0, :cond_6

    const/4 p1, 0x0

    return p1

    .line 123
    :cond_6
    iget v1, v0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->headIndex:I

    :goto_8
    iget v2, v0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->tailIndex:I

    if-lt v1, v2, :cond_f

    .line 122
    iget-object v0, v0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->next:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    goto :goto_2

    .line 124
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

    .line 105
    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->head:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    .line 106
    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->tail:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    .line 107
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->free:Lorg/eclipse/jgit/revwalk/BlockRevQueue$BlockFreeList;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/BlockRevQueue$BlockFreeList;->clear()V

    return-void
.end method

.method everbodyHasFlag(I)Z
    .registers 5

    .line 112
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->head:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    :goto_2
    if-nez v0, :cond_6

    const/4 p1, 0x1

    return p1

    .line 113
    :cond_6
    iget v1, v0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->headIndex:I

    :goto_8
    iget v2, v0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->tailIndex:I

    if-lt v1, v2, :cond_f

    .line 112
    iget-object v0, v0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->next:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    goto :goto_2

    .line 114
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
    .registers 5

    .line 88
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->head:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    .line 92
    :cond_6
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->pop()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v2

    .line 93
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1d

    .line 94
    iget-object v3, v0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->next:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    iput-object v3, p0, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->head:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    if-nez v3, :cond_18

    .line 96
    iput-object v1, p0, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->tail:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    .line 97
    :cond_18
    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->free:Lorg/eclipse/jgit/revwalk/BlockRevQueue$BlockFreeList;

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/revwalk/BlockRevQueue$BlockFreeList;->freeBlock(Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;)V

    :cond_1d
    return-object v2
.end method

.method removeFlag(I)V
    .registers 6

    not-int p1, p1

    .line 132
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->head:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    :goto_3
    if-nez v0, :cond_6

    return-void

    .line 133
    :cond_6
    iget v1, v0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->headIndex:I

    :goto_8
    iget v2, v0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->tailIndex:I

    if-lt v1, v2, :cond_f

    .line 132
    iget-object v0, v0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->next:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    goto :goto_3

    .line 134
    :cond_f
    iget-object v2, v0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->commits:[Lorg/eclipse/jgit/revwalk/RevCommit;

    aget-object v2, v2, v1

    iget v3, v2, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/2addr v3, p1

    iput v3, v2, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    add-int/lit8 v1, v1, 0x1

    goto :goto_8
.end method

.method public bridge synthetic shareFreeList(Lorg/eclipse/jgit/revwalk/BlockRevQueue;)V
    .registers 2

    .line 1
    invoke-super {p0, p1}, Lorg/eclipse/jgit/revwalk/BlockRevQueue;->shareFreeList(Lorg/eclipse/jgit/revwalk/BlockRevQueue;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 141
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 142
    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->head:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    :goto_7
    if-nez v1, :cond_e

    .line 146
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 143
    :cond_e
    iget v2, v1, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->headIndex:I

    :goto_10
    iget v3, v1, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->tailIndex:I

    if-lt v2, v3, :cond_17

    .line 142
    iget-object v1, v1, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->next:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    goto :goto_7

    .line 144
    :cond_17
    iget-object v3, v1, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->commits:[Lorg/eclipse/jgit/revwalk/RevCommit;

    aget-object v3, v3, v2

    invoke-static {v0, v3}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->describe(Ljava/lang/StringBuilder;Lorg/eclipse/jgit/revwalk/RevCommit;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_10
.end method

.method public unpop(Lorg/eclipse/jgit/revwalk/RevCommit;)V
    .registers 4

    .line 65
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->head:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    if-nez v0, :cond_15

    .line 67
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->free:Lorg/eclipse/jgit/revwalk/BlockRevQueue$BlockFreeList;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/BlockRevQueue$BlockFreeList;->newBlock()Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    move-result-object v0

    .line 68
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->resetToMiddle()V

    .line 69
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->add(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    .line 70
    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->head:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    .line 71
    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->tail:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    return-void

    .line 73
    :cond_15
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->canUnpop()Z

    move-result v1

    if-eqz v1, :cond_1f

    .line 74
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->unpop(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    return-void

    .line 78
    :cond_1f
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->free:Lorg/eclipse/jgit/revwalk/BlockRevQueue$BlockFreeList;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/BlockRevQueue$BlockFreeList;->newBlock()Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    move-result-object v0

    .line 79
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->resetToEnd()V

    .line 80
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->unpop(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    .line 81
    iget-object p1, p0, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->head:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    iput-object p1, v0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->next:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    .line 82
    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->head:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    return-void
.end method
