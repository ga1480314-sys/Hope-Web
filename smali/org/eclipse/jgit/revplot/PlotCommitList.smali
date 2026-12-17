###### Class org.eclipse.jgit.revplot.PlotCommitList (org.eclipse.jgit.revplot.PlotCommitList)
.class public Lorg/eclipse/jgit/revplot/PlotCommitList;
.super Lorg/eclipse/jgit/revwalk/RevCommitList;
.source "PlotCommitList.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<",
        "L:Lorg/eclipse/jgit/revplot/PlotLane;",
        ">",
        "Lorg/eclipse/jgit/revwalk/RevCommitList<",
        "Lorg/eclipse/jgit/revplot/PlotCommit<",
        "T",
        "L;",
        ">;>;"
    }
.end annotation


# static fields
.field static final MAX_LENGTH:I = 0x19


# instance fields
.field private final activeLanes:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Lorg/eclipse/jgit/revplot/PlotLane;",
            ">;"
        }
    .end annotation
.end field

.field private final freePositions:Ljava/util/TreeSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/TreeSet<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final laneLength:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lorg/eclipse/jgit/revplot/PlotLane;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private positionsAllocated:I


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 38
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/RevCommitList;-><init>()V

    .line 44
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/revplot/PlotCommitList;->freePositions:Ljava/util/TreeSet;

    .line 46
    new-instance v0, Ljava/util/HashSet;

    const/16 v1, 0x20

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(I)V

    iput-object v0, p0, Lorg/eclipse/jgit/revplot/PlotCommitList;->activeLanes:Ljava/util/HashSet;

    .line 49
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    iput-object v0, p0, Lorg/eclipse/jgit/revplot/PlotCommitList;->laneLength:Ljava/util/HashMap;

    return-void
.end method

.method private static addBlockedPosition(Ljava/util/BitSet;Lorg/eclipse/jgit/revplot/PlotCommit;)V
    .registers 8

    if-eqz p1, :cond_34

    .line 304
    invoke-virtual {p1}, Lorg/eclipse/jgit/revplot/PlotCommit;->getLane()Lorg/eclipse/jgit/revplot/PlotLane;

    move-result-object v0

    if-eqz v0, :cond_f

    .line 307
    invoke-virtual {v0}, Lorg/eclipse/jgit/revplot/PlotLane;->getPosition()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/util/BitSet;->set(I)V

    .line 311
    :cond_f
    iget-object v0, p1, Lorg/eclipse/jgit/revplot/PlotCommit;->forkingOffLanes:[Lorg/eclipse/jgit/revplot/PlotLane;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_14
    if-lt v3, v1, :cond_28

    .line 313
    iget-object v4, p1, Lorg/eclipse/jgit/revplot/PlotCommit;->mergingLanes:[Lorg/eclipse/jgit/revplot/PlotLane;

    array-length v5, v4

    :goto_19
    if-lt v2, v5, :cond_1c

    goto :goto_34

    :cond_1c
    aget-object p1, v4, v2

    .line 314
    invoke-virtual {p1}, Lorg/eclipse/jgit/revplot/PlotLane;->getPosition()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/util/BitSet;->set(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_19

    .line 311
    :cond_28
    aget-object v4, v0, v3

    .line 312
    invoke-virtual {v4}, Lorg/eclipse/jgit/revplot/PlotLane;->getPosition()I

    move-result v4

    invoke-virtual {p0, v4}, Ljava/util/BitSet;->set(I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_14

    :cond_34
    :goto_34
    return-void
.end method

.method private closeLane(Lorg/eclipse/jgit/revplot/PlotLane;)V
    .registers 3

    .line 320
    iget-object v0, p0, Lorg/eclipse/jgit/revplot/PlotCommitList;->activeLanes:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 321
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revplot/PlotCommitList;->recycleLane(Lorg/eclipse/jgit/revplot/PlotLane;)V

    .line 322
    iget-object v0, p0, Lorg/eclipse/jgit/revplot/PlotCommitList;->laneLength:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 323
    iget-object v0, p0, Lorg/eclipse/jgit/revplot/PlotCommitList;->freePositions:Ljava/util/TreeSet;

    invoke-virtual {p1}, Lorg/eclipse/jgit/revplot/PlotLane;->getPosition()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    :cond_1d
    return-void
.end method

.method private continueActiveLanes(Lorg/eclipse/jgit/revplot/PlotCommit;)V
    .registers 5

    .line 174
    iget-object v0, p0, Lorg/eclipse/jgit/revplot/PlotCommitList;->activeLanes:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_d

    return-void

    :cond_d
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/revplot/PlotLane;

    .line 175
    iget-object v2, p1, Lorg/eclipse/jgit/revplot/PlotCommit;->lane:Lorg/eclipse/jgit/revplot/PlotLane;

    if-eq v1, v2, :cond_6

    .line 176
    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/revplot/PlotCommit;->addPassingLane(Lorg/eclipse/jgit/revplot/PlotLane;)V

    goto :goto_6
.end method

.method private drawLaneToChild(ILorg/eclipse/jgit/revplot/PlotCommit;Lorg/eclipse/jgit/revplot/PlotLane;)V
    .registers 5

    add-int/lit8 p1, p1, -0x1

    :goto_2
    if-gez p1, :cond_5

    goto :goto_d

    .line 293
    :cond_5
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revplot/PlotCommitList;->get(I)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/revplot/PlotCommit;

    if-ne v0, p2, :cond_e

    :goto_d
    return-void

    :cond_e
    if-eqz v0, :cond_13

    .line 297
    invoke-virtual {v0, p3}, Lorg/eclipse/jgit/revplot/PlotCommit;->addPassingLane(Lorg/eclipse/jgit/revplot/PlotLane;)V

    :cond_13
    add-int/lit8 p1, p1, -0x1

    goto :goto_2
.end method

.method private getFreePosition(Ljava/util/BitSet;)I
    .registers 5

    .line 351
    iget-object v0, p0, Lorg/eclipse/jgit/revplot/PlotCommitList;->freePositions:Ljava/util/TreeSet;

    invoke-virtual {v0}, Ljava/util/TreeSet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 352
    iget p1, p0, Lorg/eclipse/jgit/revplot/PlotCommitList;->positionsAllocated:I

    add-int/lit8 v0, p1, 0x1

    iput v0, p0, Lorg/eclipse/jgit/revplot/PlotCommitList;->positionsAllocated:I

    return p1

    :cond_f
    if-eqz p1, :cond_3e

    .line 355
    iget-object v0, p0, Lorg/eclipse/jgit/revplot/PlotCommitList;->freePositions:Ljava/util/TreeSet;

    invoke-virtual {v0}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_17
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_24

    .line 360
    iget p1, p0, Lorg/eclipse/jgit/revplot/PlotCommitList;->positionsAllocated:I

    add-int/lit8 v0, p1, 0x1

    iput v0, p0, Lorg/eclipse/jgit/revplot/PlotCommitList;->positionsAllocated:I

    return p1

    .line 355
    :cond_24
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 356
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {p1, v2}, Ljava/util/BitSet;->get(I)Z

    move-result v2

    if-nez v2, :cond_17

    .line 357
    iget-object p1, p0, Lorg/eclipse/jgit/revplot/PlotCommitList;->freePositions:Ljava/util/TreeSet;

    invoke-virtual {p1, v1}, Ljava/util/TreeSet;->remove(Ljava/lang/Object;)Z

    .line 358
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1

    .line 362
    :cond_3e
    iget-object p1, p0, Lorg/eclipse/jgit/revplot/PlotCommitList;->freePositions:Ljava/util/TreeSet;

    invoke-virtual {p1}, Ljava/util/TreeSet;->first()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    .line 363
    iget-object v0, p0, Lorg/eclipse/jgit/revplot/PlotCommitList;->freePositions:Ljava/util/TreeSet;

    invoke-virtual {v0, p1}, Ljava/util/TreeSet;->remove(Ljava/lang/Object;)Z

    .line 364
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method private handleBlockedLanes(ILorg/eclipse/jgit/revplot/PlotCommit;Lorg/eclipse/jgit/revplot/PlotCommit;)V
    .registers 15

    .line 193
    iget-object v0, p2, Lorg/eclipse/jgit/revplot/PlotCommit;->children:[Lorg/eclipse/jgit/revplot/PlotCommit;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    if-lt v3, v1, :cond_8

    return-void

    :cond_8
    aget-object v10, v0, v3

    if-ne v10, p3, :cond_d

    goto :goto_2c

    .line 199
    :cond_d
    invoke-virtual {v10, v2}, Lorg/eclipse/jgit/revplot/PlotCommit;->getParent(I)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v4

    if-eq v4, p2, :cond_15

    const/4 v4, 0x1

    goto :goto_16

    :cond_15
    move v4, v2

    :goto_16
    if-eqz v4, :cond_27

    .line 201
    iget-object v9, p2, Lorg/eclipse/jgit/revplot/PlotCommit;->lane:Lorg/eclipse/jgit/revplot/PlotLane;

    move-object v4, p0

    move v5, p1

    move-object v6, p2

    move-object v7, p3

    move-object v8, v10

    .line 202
    invoke-direct/range {v4 .. v9}, Lorg/eclipse/jgit/revplot/PlotCommitList;->handleMerge(ILorg/eclipse/jgit/revplot/PlotCommit;Lorg/eclipse/jgit/revplot/PlotCommit;Lorg/eclipse/jgit/revplot/PlotCommit;Lorg/eclipse/jgit/revplot/PlotLane;)Lorg/eclipse/jgit/revplot/PlotLane;

    move-result-object v4

    .line 204
    invoke-virtual {v10, v4}, Lorg/eclipse/jgit/revplot/PlotCommit;->addMergingLane(Lorg/eclipse/jgit/revplot/PlotLane;)V

    goto :goto_2c

    .line 210
    :cond_27
    iget-object v4, v10, Lorg/eclipse/jgit/revplot/PlotCommit;->lane:Lorg/eclipse/jgit/revplot/PlotLane;

    .line 211
    invoke-virtual {p2, v4}, Lorg/eclipse/jgit/revplot/PlotCommit;->addForkingOffLane(Lorg/eclipse/jgit/revplot/PlotLane;)V

    :goto_2c
    add-int/lit8 v3, v3, 0x1

    goto :goto_5
.end method

.method private handleMerge(ILorg/eclipse/jgit/revplot/PlotCommit;Lorg/eclipse/jgit/revplot/PlotCommit;Lorg/eclipse/jgit/revplot/PlotCommit;Lorg/eclipse/jgit/revplot/PlotLane;)Lorg/eclipse/jgit/revplot/PlotLane;
    .registers 10

    .line 224
    new-instance v0, Ljava/util/BitSet;

    invoke-direct {v0}, Ljava/util/BitSet;-><init>()V

    add-int/lit8 v1, p1, -0x1

    move v2, v1

    :goto_8
    if-gez v2, :cond_c

    move v2, p1

    goto :goto_14

    .line 226
    :cond_c
    invoke-virtual {p0, v2}, Lorg/eclipse/jgit/revplot/PlotCommitList;->get(I)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/revplot/PlotCommit;

    if-ne v3, p4, :cond_55

    .line 236
    :goto_14
    invoke-virtual {p5}, Lorg/eclipse/jgit/revplot/PlotLane;->getPosition()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/util/BitSet;->get(I)Z

    move-result v3

    if-eqz v3, :cond_51

    if-eqz p3, :cond_30

    :goto_20
    if-gt v1, v2, :cond_23

    goto :goto_30

    .line 245
    :cond_23
    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/revplot/PlotCommitList;->get(I)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/revplot/PlotCommit;

    if-ne v3, p3, :cond_2d

    const/4 p3, 0x1

    goto :goto_31

    :cond_2d
    add-int/lit8 v1, v1, -0x1

    goto :goto_20

    :cond_30
    :goto_30
    const/4 p3, 0x0

    :goto_31
    if-eqz p3, :cond_3e

    .line 259
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/revplot/PlotCommitList;->nextFreeLane(Ljava/util/BitSet;)Lorg/eclipse/jgit/revplot/PlotLane;

    move-result-object p5

    .line 260
    invoke-virtual {p2, p5}, Lorg/eclipse/jgit/revplot/PlotCommit;->addForkingOffLane(Lorg/eclipse/jgit/revplot/PlotLane;)V

    .line 261
    invoke-direct {p0, p5}, Lorg/eclipse/jgit/revplot/PlotCommitList;->closeLane(Lorg/eclipse/jgit/revplot/PlotLane;)V

    goto :goto_51

    .line 270
    :cond_3e
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/revplot/PlotCommitList;->getFreePosition(Ljava/util/BitSet;)I

    move-result p2

    .line 271
    iget-object p3, p0, Lorg/eclipse/jgit/revplot/PlotCommitList;->freePositions:Ljava/util/TreeSet;

    .line 272
    invoke-virtual {p5}, Lorg/eclipse/jgit/revplot/PlotLane;->getPosition()I

    move-result v0

    .line 271
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    .line 273
    iput p2, p5, Lorg/eclipse/jgit/revplot/PlotLane;->position:I

    .line 278
    :cond_51
    :goto_51
    invoke-direct {p0, p1, p4, p5}, Lorg/eclipse/jgit/revplot/PlotCommitList;->drawLaneToChild(ILorg/eclipse/jgit/revplot/PlotCommit;Lorg/eclipse/jgit/revplot/PlotLane;)V

    return-object p5

    .line 231
    :cond_55
    invoke-static {v0, v3}, Lorg/eclipse/jgit/revplot/PlotCommitList;->addBlockedPosition(Ljava/util/BitSet;Lorg/eclipse/jgit/revplot/PlotCommit;)V

    add-int/lit8 v2, v2, -0x1

    goto :goto_8
.end method

.method private nextFreeLane()Lorg/eclipse/jgit/revplot/PlotLane;
    .registers 2

    const/4 v0, 0x0

    .line 334
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/revplot/PlotCommitList;->nextFreeLane(Ljava/util/BitSet;)Lorg/eclipse/jgit/revplot/PlotLane;

    move-result-object v0

    return-object v0
.end method

.method private nextFreeLane(Ljava/util/BitSet;)Lorg/eclipse/jgit/revplot/PlotLane;
    .registers 4

    .line 338
    invoke-virtual {p0}, Lorg/eclipse/jgit/revplot/PlotCommitList;->createLane()Lorg/eclipse/jgit/revplot/PlotLane;

    move-result-object v0

    .line 339
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/revplot/PlotCommitList;->getFreePosition(Ljava/util/BitSet;)I

    move-result p1

    iput p1, v0, Lorg/eclipse/jgit/revplot/PlotLane;->position:I

    .line 340
    iget-object p1, p0, Lorg/eclipse/jgit/revplot/PlotCommitList;->activeLanes:Ljava/util/HashSet;

    invoke-virtual {p1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 341
    iget-object p1, p0, Lorg/eclipse/jgit/revplot/PlotCommitList;->laneLength:Ljava/util/HashMap;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private setupChildren(Lorg/eclipse/jgit/revplot/PlotCommit;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/revplot/PlotCommit<",
            "T",
            "L;",
            ">;)V"
        }
    .end annotation

    .line 328
    invoke-virtual {p1}, Lorg/eclipse/jgit/revplot/PlotCommit;->getParentCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_5
    if-lt v1, v0, :cond_8

    return-void

    .line 330
    :cond_8
    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/revplot/PlotCommit;->getParent(I)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/revplot/PlotCommit;

    invoke-virtual {v2, p1}, Lorg/eclipse/jgit/revplot/PlotCommit;->addChild(Lorg/eclipse/jgit/revplot/PlotCommit;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_5
.end method


# virtual methods
.method public clear()V
    .registers 2

    .line 55
    invoke-super {p0}, Lorg/eclipse/jgit/revwalk/RevCommitList;->clear()V

    const/4 v0, 0x0

    .line 56
    iput v0, p0, Lorg/eclipse/jgit/revplot/PlotCommitList;->positionsAllocated:I

    .line 57
    iget-object v0, p0, Lorg/eclipse/jgit/revplot/PlotCommitList;->freePositions:Ljava/util/TreeSet;

    invoke-virtual {v0}, Ljava/util/TreeSet;->clear()V

    .line 58
    iget-object v0, p0, Lorg/eclipse/jgit/revplot/PlotCommitList;->activeLanes:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->clear()V

    .line 59
    iget-object v0, p0, Lorg/eclipse/jgit/revplot/PlotCommitList;->laneLength:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    return-void
.end method

.method protected createLane()Lorg/eclipse/jgit/revplot/PlotLane;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()T",
            "L;"
        }
    .end annotation

    .line 376
    new-instance v0, Lorg/eclipse/jgit/revplot/PlotLane;

    invoke-direct {v0}, Lorg/eclipse/jgit/revplot/PlotLane;-><init>()V

    return-object v0
.end method

.method protected enter(ILorg/eclipse/jgit/revplot/PlotCommit;)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lorg/eclipse/jgit/revplot/PlotCommit<",
            "T",
            "L;",
            ">;)V"
        }
    .end annotation

    .line 97
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/revplot/PlotCommitList;->setupChildren(Lorg/eclipse/jgit/revplot/PlotCommit;)V

    .line 99
    invoke-virtual {p2}, Lorg/eclipse/jgit/revplot/PlotCommit;->getChildCount()I

    move-result v0

    if-nez v0, :cond_10

    .line 101
    invoke-direct {p0}, Lorg/eclipse/jgit/revplot/PlotCommitList;->nextFreeLane()Lorg/eclipse/jgit/revplot/PlotLane;

    move-result-object p1

    iput-object p1, p2, Lorg/eclipse/jgit/revplot/PlotCommit;->lane:Lorg/eclipse/jgit/revplot/PlotLane;

    goto :goto_6e

    :cond_10
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_49

    .line 103
    iget-object v3, p2, Lorg/eclipse/jgit/revplot/PlotCommit;->children:[Lorg/eclipse/jgit/revplot/PlotCommit;

    aget-object v3, v3, v2

    invoke-virtual {v3}, Lorg/eclipse/jgit/revplot/PlotCommit;->getParentCount()I

    move-result v3

    const/4 v4, 0x2

    if-ge v3, v4, :cond_49

    .line 108
    iget-object p1, p2, Lorg/eclipse/jgit/revplot/PlotCommit;->children:[Lorg/eclipse/jgit/revplot/PlotCommit;

    aget-object p1, p1, v2

    .line 109
    iget-object p1, p1, Lorg/eclipse/jgit/revplot/PlotCommit;->lane:Lorg/eclipse/jgit/revplot/PlotLane;

    iput-object p1, p2, Lorg/eclipse/jgit/revplot/PlotCommit;->lane:Lorg/eclipse/jgit/revplot/PlotLane;

    .line 110
    iget-object p1, p0, Lorg/eclipse/jgit/revplot/PlotCommitList;->laneLength:Ljava/util/HashMap;

    iget-object v0, p2, Lorg/eclipse/jgit/revplot/PlotCommit;->lane:Lorg/eclipse/jgit/revplot/PlotLane;

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    if-eqz p1, :cond_3d

    .line 111
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    add-int/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    goto :goto_41

    .line 112
    :cond_3d
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 113
    :goto_41
    iget-object v0, p0, Lorg/eclipse/jgit/revplot/PlotCommitList;->laneLength:Ljava/util/HashMap;

    iget-object v1, p2, Lorg/eclipse/jgit/revplot/PlotCommit;->lane:Lorg/eclipse/jgit/revplot/PlotLane;

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6e

    :cond_49
    const/4 v3, 0x0

    const/4 v4, -0x1

    move v5, v2

    move-object v6, v3

    move-object v7, v6

    :goto_4e
    if-lt v5, v0, :cond_99

    if-eqz v6, :cond_62

    .line 149
    iput-object v6, p2, Lorg/eclipse/jgit/revplot/PlotCommit;->lane:Lorg/eclipse/jgit/revplot/PlotLane;

    .line 150
    iget-object v3, p0, Lorg/eclipse/jgit/revplot/PlotCommitList;->laneLength:Ljava/util/HashMap;

    add-int/2addr v4, v1

    .line 151
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 150
    invoke-virtual {v3, v6, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 152
    invoke-direct {p0, p1, p2, v7}, Lorg/eclipse/jgit/revplot/PlotCommitList;->handleBlockedLanes(ILorg/eclipse/jgit/revplot/PlotCommit;Lorg/eclipse/jgit/revplot/PlotCommit;)V

    goto :goto_6b

    .line 154
    :cond_62
    invoke-direct {p0}, Lorg/eclipse/jgit/revplot/PlotCommitList;->nextFreeLane()Lorg/eclipse/jgit/revplot/PlotLane;

    move-result-object v1

    iput-object v1, p2, Lorg/eclipse/jgit/revplot/PlotCommit;->lane:Lorg/eclipse/jgit/revplot/PlotLane;

    .line 155
    invoke-direct {p0, p1, p2, v3}, Lorg/eclipse/jgit/revplot/PlotCommitList;->handleBlockedLanes(ILorg/eclipse/jgit/revplot/PlotCommit;Lorg/eclipse/jgit/revplot/PlotCommit;)V

    :goto_6b
    move p1, v2

    :goto_6c
    if-lt p1, v0, :cond_7d

    .line 168
    :goto_6e
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/revplot/PlotCommitList;->continueActiveLanes(Lorg/eclipse/jgit/revplot/PlotCommit;)V

    .line 169
    invoke-virtual {p2}, Lorg/eclipse/jgit/revplot/PlotCommit;->getParentCount()I

    move-result p1

    if-nez p1, :cond_7c

    .line 170
    iget-object p1, p2, Lorg/eclipse/jgit/revplot/PlotCommit;->lane:Lorg/eclipse/jgit/revplot/PlotLane;

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/revplot/PlotCommitList;->closeLane(Lorg/eclipse/jgit/revplot/PlotLane;)V

    :cond_7c
    return-void

    .line 161
    :cond_7d
    iget-object v1, p2, Lorg/eclipse/jgit/revplot/PlotCommit;->children:[Lorg/eclipse/jgit/revplot/PlotCommit;

    aget-object v1, v1, p1

    .line 162
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/revplot/PlotCommit;->getParent(I)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/revplot/PlotCommit;

    .line 163
    iget-object v4, v3, Lorg/eclipse/jgit/revplot/PlotCommit;->lane:Lorg/eclipse/jgit/revplot/PlotLane;

    if-eqz v4, :cond_96

    iget-object v3, v3, Lorg/eclipse/jgit/revplot/PlotCommit;->lane:Lorg/eclipse/jgit/revplot/PlotLane;

    iget-object v4, v1, Lorg/eclipse/jgit/revplot/PlotCommit;->lane:Lorg/eclipse/jgit/revplot/PlotLane;

    if-eq v3, v4, :cond_96

    .line 164
    iget-object v1, v1, Lorg/eclipse/jgit/revplot/PlotCommit;->lane:Lorg/eclipse/jgit/revplot/PlotLane;

    invoke-direct {p0, v1}, Lorg/eclipse/jgit/revplot/PlotCommitList;->closeLane(Lorg/eclipse/jgit/revplot/PlotLane;)V

    :cond_96
    add-int/lit8 p1, p1, 0x1

    goto :goto_6c

    .line 135
    :cond_99
    iget-object v8, p2, Lorg/eclipse/jgit/revplot/PlotCommit;->children:[Lorg/eclipse/jgit/revplot/PlotCommit;

    aget-object v8, v8, v5

    .line 136
    invoke-virtual {v8, v2}, Lorg/eclipse/jgit/revplot/PlotCommit;->getParent(I)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v9

    if-ne v9, p2, :cond_ba

    .line 137
    iget-object v9, p0, Lorg/eclipse/jgit/revplot/PlotCommitList;->laneLength:Ljava/util/HashMap;

    iget-object v10, v8, Lorg/eclipse/jgit/revplot/PlotCommit;->lane:Lorg/eclipse/jgit/revplot/PlotLane;

    invoke-virtual {v9, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    .line 140
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v10

    if-le v10, v4, :cond_ba

    .line 141
    iget-object v6, v8, Lorg/eclipse/jgit/revplot/PlotCommit;->lane:Lorg/eclipse/jgit/revplot/PlotLane;

    .line 143
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v4

    move-object v7, v8

    :cond_ba
    add-int/lit8 v5, v5, 0x1

    goto :goto_4e
.end method

.method protected bridge synthetic enter(ILorg/eclipse/jgit/revwalk/RevCommit;)V
    .registers 3

    .line 1
    check-cast p2, Lorg/eclipse/jgit/revplot/PlotCommit;

    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/revplot/PlotCommitList;->enter(ILorg/eclipse/jgit/revplot/PlotCommit;)V

    return-void
.end method

.method public findPassingThrough(Lorg/eclipse/jgit/revplot/PlotCommit;Ljava/util/Collection;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/revplot/PlotCommit<",
            "T",
            "L;",
            ">;",
            "Ljava/util/Collection<",
            "T",
            "L;",
            ">;)V"
        }
    .end annotation

    .line 90
    iget-object p1, p1, Lorg/eclipse/jgit/revplot/PlotCommit;->passingLanes:[Lorg/eclipse/jgit/revplot/PlotLane;

    array-length v0, p1

    const/4 v1, 0x0

    :goto_4
    if-lt v1, v0, :cond_7

    return-void

    :cond_7
    aget-object v2, p1, v1

    .line 91
    invoke-interface {p2, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_4
.end method

.method protected recycleLane(Lorg/eclipse/jgit/revplot/PlotLane;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(T",
            "L;",
            ")V"
        }
    .end annotation

    return-void
.end method

.method public source(Lorg/eclipse/jgit/revwalk/RevWalk;)V
    .registers 6

    .line 65
    instance-of v0, p1, Lorg/eclipse/jgit/revplot/PlotWalk;

    if-eqz v0, :cond_8

    .line 67
    invoke-super {p0, p1}, Lorg/eclipse/jgit/revwalk/RevCommitList;->source(Lorg/eclipse/jgit/revwalk/RevWalk;)V

    return-void

    .line 66
    :cond_8
    new-instance p1, Ljava/lang/ClassCastException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->classCastNotA:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const-class v2, Lorg/eclipse/jgit/revplot/PlotWalk;

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/ClassCastException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
