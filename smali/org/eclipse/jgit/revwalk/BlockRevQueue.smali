###### Class org.eclipse.jgit.revwalk.BlockRevQueue (org.eclipse.jgit.revwalk.BlockRevQueue)
.class abstract Lorg/eclipse/jgit/revwalk/BlockRevQueue;
.super Lorg/eclipse/jgit/revwalk/AbstractRevQueue;
.source "BlockRevQueue.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;,
        Lorg/eclipse/jgit/revwalk/BlockRevQueue$BlockFreeList;
    }
.end annotation


# instance fields
.field protected free:Lorg/eclipse/jgit/revwalk/BlockRevQueue$BlockFreeList;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/revwalk/Generator;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 35
    iget-boolean v0, p1, Lorg/eclipse/jgit/revwalk/Generator;->firstParent:Z

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/revwalk/AbstractRevQueue;-><init>(Z)V

    .line 36
    new-instance v0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$BlockFreeList;

    invoke-direct {v0}, Lorg/eclipse/jgit/revwalk/BlockRevQueue$BlockFreeList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/BlockRevQueue;->free:Lorg/eclipse/jgit/revwalk/BlockRevQueue$BlockFreeList;

    .line 37
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/Generator;->outputType()I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/revwalk/BlockRevQueue;->outputType:I

    .line 38
    invoke-virtual {p1, p0}, Lorg/eclipse/jgit/revwalk/Generator;->shareFreeList(Lorg/eclipse/jgit/revwalk/BlockRevQueue;)V

    .line 40
    :goto_15
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/Generator;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    if-nez v0, :cond_1c

    return-void

    .line 43
    :cond_1c
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/revwalk/BlockRevQueue;->add(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    goto :goto_15
.end method

.method protected constructor <init>(Z)V
    .registers 2

    .line 29
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/revwalk/AbstractRevQueue;-><init>(Z)V

    .line 30
    new-instance p1, Lorg/eclipse/jgit/revwalk/BlockRevQueue$BlockFreeList;

    invoke-direct {p1}, Lorg/eclipse/jgit/revwalk/BlockRevQueue$BlockFreeList;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/BlockRevQueue;->free:Lorg/eclipse/jgit/revwalk/BlockRevQueue$BlockFreeList;

    return-void
.end method


# virtual methods
.method public shareFreeList(Lorg/eclipse/jgit/revwalk/BlockRevQueue;)V
    .registers 2

    .line 62
    iget-object p1, p1, Lorg/eclipse/jgit/revwalk/BlockRevQueue;->free:Lorg/eclipse/jgit/revwalk/BlockRevQueue$BlockFreeList;

    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/BlockRevQueue;->free:Lorg/eclipse/jgit/revwalk/BlockRevQueue$BlockFreeList;

    return-void
.end method

###### Class org.eclipse.jgit.revwalk.BlockRevQueue.Block (org.eclipse.jgit.revwalk.BlockRevQueue$Block)
.class final Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;
.super Ljava/lang/Object;
.source "BlockRevQueue.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/revwalk/BlockRevQueue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Block"
.end annotation


# static fields
.field static final BLOCK_SIZE:I = 0x100


# instance fields
.field final commits:[Lorg/eclipse/jgit/revwalk/RevCommit;

.field headIndex:I

.field next:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

.field tailIndex:I


# direct methods
.method constructor <init>()V
    .registers 2

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x100

    new-array v0, v0, [Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 94
    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->commits:[Lorg/eclipse/jgit/revwalk/RevCommit;

    return-void
.end method


# virtual methods
.method add(Lorg/eclipse/jgit/revwalk/RevCommit;)V
    .registers 5

    .line 115
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->commits:[Lorg/eclipse/jgit/revwalk/RevCommit;

    iget v1, p0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->tailIndex:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->tailIndex:I

    aput-object p1, v0, v1

    return-void
.end method

.method canUnpop()Z
    .registers 2

    .line 111
    iget v0, p0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->headIndex:I

    if-lez v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method clear()V
    .registers 2

    const/4 v0, 0x0

    .line 131
    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->next:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    const/4 v0, 0x0

    .line 132
    iput v0, p0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->headIndex:I

    .line 133
    iput v0, p0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->tailIndex:I

    return-void
.end method

.method isEmpty()Z
    .registers 3

    .line 107
    iget v0, p0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->headIndex:I

    iget v1, p0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->tailIndex:I

    if-ne v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method isFull()Z
    .registers 3

    .line 103
    iget v0, p0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->tailIndex:I

    const/16 v1, 0x100

    if-ne v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method peek()Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 3

    .line 127
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->commits:[Lorg/eclipse/jgit/revwalk/RevCommit;

    iget v1, p0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->headIndex:I

    aget-object v0, v0, v1

    return-object v0
.end method

.method pop()Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 4

    .line 123
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->commits:[Lorg/eclipse/jgit/revwalk/RevCommit;

    iget v1, p0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->headIndex:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->headIndex:I

    aget-object v0, v0, v1

    return-object v0
.end method

.method resetToEnd()V
    .registers 2

    const/16 v0, 0x100

    .line 141
    iput v0, p0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->tailIndex:I

    iput v0, p0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->headIndex:I

    return-void
.end method

.method resetToMiddle()V
    .registers 2

    const/16 v0, 0x80

    .line 137
    iput v0, p0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->tailIndex:I

    iput v0, p0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->headIndex:I

    return-void
.end method

.method unpop(Lorg/eclipse/jgit/revwalk/RevCommit;)V
    .registers 4

    .line 119
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->commits:[Lorg/eclipse/jgit/revwalk/RevCommit;

    iget v1, p0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->headIndex:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->headIndex:I

    aput-object p1, v0, v1

    return-void
.end method

###### Class org.eclipse.jgit.revwalk.BlockRevQueue.BlockFreeList (org.eclipse.jgit.revwalk.BlockRevQueue$BlockFreeList)
.class final Lorg/eclipse/jgit/revwalk/BlockRevQueue$BlockFreeList;
.super Ljava/lang/Object;
.source "BlockRevQueue.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/revwalk/BlockRevQueue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "BlockFreeList"
.end annotation


# instance fields
.field private next:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method clear()V
    .registers 2

    const/4 v0, 0x0

    .line 83
    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$BlockFreeList;->next:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    return-void
.end method

.method freeBlock(Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;)V
    .registers 3

    .line 78
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$BlockFreeList;->next:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    iput-object v0, p1, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->next:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    .line 79
    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$BlockFreeList;->next:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    return-void
.end method

.method newBlock()Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;
    .registers 3

    .line 69
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$BlockFreeList;->next:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    if-nez v0, :cond_a

    .line 71
    new-instance v0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    invoke-direct {v0}, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;-><init>()V

    return-object v0

    .line 72
    :cond_a
    iget-object v1, v0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->next:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    iput-object v1, p0, Lorg/eclipse/jgit/revwalk/BlockRevQueue$BlockFreeList;->next:Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;

    .line 73
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/BlockRevQueue$Block;->clear()V

    return-object v0
.end method
