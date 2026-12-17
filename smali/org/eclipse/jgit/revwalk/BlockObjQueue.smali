###### Class org.eclipse.jgit.revwalk.BlockObjQueue (org.eclipse.jgit.revwalk.BlockObjQueue)
.class Lorg/eclipse/jgit/revwalk/BlockObjQueue;
.super Ljava/lang/Object;
.source "BlockObjQueue.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;,
        Lorg/eclipse/jgit/revwalk/BlockObjQueue$BlockFreeList;
    }
.end annotation


# instance fields
.field private free:Lorg/eclipse/jgit/revwalk/BlockObjQueue$BlockFreeList;

.field private head:Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;

.field private tail:Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;


# direct methods
.method constructor <init>()V
    .registers 2

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    new-instance v0, Lorg/eclipse/jgit/revwalk/BlockObjQueue$BlockFreeList;

    invoke-direct {v0}, Lorg/eclipse/jgit/revwalk/BlockObjQueue$BlockFreeList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/BlockObjQueue;->free:Lorg/eclipse/jgit/revwalk/BlockObjQueue$BlockFreeList;

    return-void
.end method


# virtual methods
.method add(Lorg/eclipse/jgit/revwalk/RevObject;)V
    .registers 4

    .line 26
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/BlockObjQueue;->tail:Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;

    if-nez v0, :cond_12

    .line 28
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/BlockObjQueue;->free:Lorg/eclipse/jgit/revwalk/BlockObjQueue$BlockFreeList;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/BlockObjQueue$BlockFreeList;->newBlock()Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;

    move-result-object v0

    .line 29
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;->add(Lorg/eclipse/jgit/revwalk/RevObject;)V

    .line 30
    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/BlockObjQueue;->head:Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;

    .line 31
    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/BlockObjQueue;->tail:Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;

    return-void

    .line 33
    :cond_12
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;->isFull()Z

    move-result v1

    if-eqz v1, :cond_24

    .line 34
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/BlockObjQueue;->free:Lorg/eclipse/jgit/revwalk/BlockObjQueue$BlockFreeList;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/BlockObjQueue$BlockFreeList;->newBlock()Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;

    move-result-object v0

    .line 35
    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/BlockObjQueue;->tail:Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;

    iput-object v0, v1, Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;->next:Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;

    .line 36
    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/BlockObjQueue;->tail:Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;

    .line 38
    :cond_24
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;->add(Lorg/eclipse/jgit/revwalk/RevObject;)V

    return-void
.end method

.method next()Lorg/eclipse/jgit/revwalk/RevObject;
    .registers 5

    .line 42
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/BlockObjQueue;->head:Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    .line 46
    :cond_6
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;->pop()Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v2

    .line 47
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1d

    .line 48
    iget-object v3, v0, Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;->next:Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;

    iput-object v3, p0, Lorg/eclipse/jgit/revwalk/BlockObjQueue;->head:Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;

    if-nez v3, :cond_18

    .line 50
    iput-object v1, p0, Lorg/eclipse/jgit/revwalk/BlockObjQueue;->tail:Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;

    .line 51
    :cond_18
    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/BlockObjQueue;->free:Lorg/eclipse/jgit/revwalk/BlockObjQueue$BlockFreeList;

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/revwalk/BlockObjQueue$BlockFreeList;->freeBlock(Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;)V

    :cond_1d
    return-object v2
.end method

###### Class org.eclipse.jgit.revwalk.BlockObjQueue.Block (org.eclipse.jgit.revwalk.BlockObjQueue$Block)
.class final Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;
.super Ljava/lang/Object;
.source "BlockObjQueue.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/revwalk/BlockObjQueue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Block"
.end annotation


# static fields
.field private static final BLOCK_SIZE:I = 0x100


# instance fields
.field headIndex:I

.field next:Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;

.field final objects:[Lorg/eclipse/jgit/revwalk/RevObject;

.field tailIndex:I


# direct methods
.method constructor <init>()V
    .registers 2

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x100

    new-array v0, v0, [Lorg/eclipse/jgit/revwalk/RevObject;

    .line 81
    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;->objects:[Lorg/eclipse/jgit/revwalk/RevObject;

    return-void
.end method


# virtual methods
.method add(Lorg/eclipse/jgit/revwalk/RevObject;)V
    .registers 5

    .line 98
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;->objects:[Lorg/eclipse/jgit/revwalk/RevObject;

    iget v1, p0, Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;->tailIndex:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;->tailIndex:I

    aput-object p1, v0, v1

    return-void
.end method

.method clear()V
    .registers 2

    const/4 v0, 0x0

    .line 106
    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;->next:Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;

    const/4 v0, 0x0

    .line 107
    iput v0, p0, Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;->headIndex:I

    .line 108
    iput v0, p0, Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;->tailIndex:I

    return-void
.end method

.method isEmpty()Z
    .registers 3

    .line 94
    iget v0, p0, Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;->headIndex:I

    iget v1, p0, Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;->tailIndex:I

    if-ne v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method isFull()Z
    .registers 3

    .line 90
    iget v0, p0, Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;->tailIndex:I

    const/16 v1, 0x100

    if-ne v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method pop()Lorg/eclipse/jgit/revwalk/RevObject;
    .registers 4

    .line 102
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;->objects:[Lorg/eclipse/jgit/revwalk/RevObject;

    iget v1, p0, Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;->headIndex:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;->headIndex:I

    aget-object v0, v0, v1

    return-object v0
.end method

###### Class org.eclipse.jgit.revwalk.BlockObjQueue.BlockFreeList (org.eclipse.jgit.revwalk.BlockObjQueue$BlockFreeList)
.class final Lorg/eclipse/jgit/revwalk/BlockObjQueue$BlockFreeList;
.super Ljava/lang/Object;
.source "BlockObjQueue.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/revwalk/BlockObjQueue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "BlockFreeList"
.end annotation


# instance fields
.field private next:Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method freeBlock(Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;)V
    .registers 3

    .line 69
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/BlockObjQueue$BlockFreeList;->next:Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;

    iput-object v0, p1, Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;->next:Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;

    .line 70
    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/BlockObjQueue$BlockFreeList;->next:Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;

    return-void
.end method

.method newBlock()Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;
    .registers 3

    .line 60
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/BlockObjQueue$BlockFreeList;->next:Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;

    if-nez v0, :cond_a

    .line 62
    new-instance v0, Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;

    invoke-direct {v0}, Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;-><init>()V

    return-object v0

    .line 63
    :cond_a
    iget-object v1, v0, Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;->next:Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;

    iput-object v1, p0, Lorg/eclipse/jgit/revwalk/BlockObjQueue$BlockFreeList;->next:Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;

    .line 64
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/BlockObjQueue$Block;->clear()V

    return-object v0
.end method
