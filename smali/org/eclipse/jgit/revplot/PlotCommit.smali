###### Class org.eclipse.jgit.revplot.PlotCommit (org.eclipse.jgit.revplot.PlotCommit)
.class public Lorg/eclipse/jgit/revplot/PlotCommit;
.super Lorg/eclipse/jgit/revwalk/RevCommit;
.source "PlotCommit.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<",
        "L:Lorg/eclipse/jgit/revplot/PlotLane;",
        ">",
        "Lorg/eclipse/jgit/revwalk/RevCommit;"
    }
.end annotation


# static fields
.field static final NO_CHILDREN:[Lorg/eclipse/jgit/revplot/PlotCommit;

.field static final NO_LANES:[Lorg/eclipse/jgit/revplot/PlotLane;

.field static final NO_REFS:[Lorg/eclipse/jgit/lib/Ref;


# instance fields
.field children:[Lorg/eclipse/jgit/revplot/PlotCommit;

.field forkingOffLanes:[Lorg/eclipse/jgit/revplot/PlotLane;

.field lane:Lorg/eclipse/jgit/revplot/PlotLane;

.field mergingLanes:[Lorg/eclipse/jgit/revplot/PlotLane;

.field passingLanes:[Lorg/eclipse/jgit/revplot/PlotLane;

.field refs:[Lorg/eclipse/jgit/lib/Ref;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/4 v0, 0x0

    new-array v1, v0, [Lorg/eclipse/jgit/revplot/PlotCommit;

    .line 25
    sput-object v1, Lorg/eclipse/jgit/revplot/PlotCommit;->NO_CHILDREN:[Lorg/eclipse/jgit/revplot/PlotCommit;

    new-array v1, v0, [Lorg/eclipse/jgit/revplot/PlotLane;

    .line 27
    sput-object v1, Lorg/eclipse/jgit/revplot/PlotCommit;->NO_LANES:[Lorg/eclipse/jgit/revplot/PlotLane;

    new-array v0, v0, [Lorg/eclipse/jgit/lib/Ref;

    .line 29
    sput-object v0, Lorg/eclipse/jgit/revplot/PlotCommit;->NO_REFS:[Lorg/eclipse/jgit/lib/Ref;

    return-void
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 2

    .line 50
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/revwalk/RevCommit;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 51
    sget-object p1, Lorg/eclipse/jgit/revplot/PlotCommit;->NO_LANES:[Lorg/eclipse/jgit/revplot/PlotLane;

    iput-object p1, p0, Lorg/eclipse/jgit/revplot/PlotCommit;->forkingOffLanes:[Lorg/eclipse/jgit/revplot/PlotLane;

    .line 52
    iput-object p1, p0, Lorg/eclipse/jgit/revplot/PlotCommit;->passingLanes:[Lorg/eclipse/jgit/revplot/PlotLane;

    .line 53
    iput-object p1, p0, Lorg/eclipse/jgit/revplot/PlotCommit;->mergingLanes:[Lorg/eclipse/jgit/revplot/PlotLane;

    .line 54
    sget-object p1, Lorg/eclipse/jgit/revplot/PlotCommit;->NO_CHILDREN:[Lorg/eclipse/jgit/revplot/PlotCommit;

    iput-object p1, p0, Lorg/eclipse/jgit/revplot/PlotCommit;->children:[Lorg/eclipse/jgit/revplot/PlotCommit;

    .line 55
    sget-object p1, Lorg/eclipse/jgit/revplot/PlotCommit;->NO_REFS:[Lorg/eclipse/jgit/lib/Ref;

    iput-object p1, p0, Lorg/eclipse/jgit/revplot/PlotCommit;->refs:[Lorg/eclipse/jgit/lib/Ref;

    return-void
.end method

.method private static addLane(Lorg/eclipse/jgit/revplot/PlotLane;[Lorg/eclipse/jgit/revplot/PlotLane;)[Lorg/eclipse/jgit/revplot/PlotLane;
    .registers 5

    .line 71
    array-length v0, p1

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1c

    if-eq v0, v1, :cond_11

    add-int/lit8 v1, v0, 0x1

    .line 80
    new-array v1, v1, [Lorg/eclipse/jgit/revplot/PlotLane;

    .line 81
    invoke-static {p1, v2, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 82
    aput-object p0, v1, v0

    goto :goto_20

    :cond_11
    const/4 v0, 0x2

    new-array v0, v0, [Lorg/eclipse/jgit/revplot/PlotLane;

    .line 77
    aget-object p1, p1, v2

    aput-object p1, v0, v2

    aput-object p0, v0, v1

    move-object v1, v0

    goto :goto_20

    :cond_1c
    new-array v1, v1, [Lorg/eclipse/jgit/revplot/PlotLane;

    aput-object p0, v1, v2

    :goto_20
    return-object v1
.end method


# virtual methods
.method addChild(Lorg/eclipse/jgit/revplot/PlotCommit;)V
    .registers 9

    .line 90
    iget-object v0, p0, Lorg/eclipse/jgit/revplot/PlotCommit;->children:[Lorg/eclipse/jgit/revplot/PlotCommit;

    array-length v1, v0

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_4f

    if-eq v1, v2, :cond_2f

    .line 100
    array-length v4, v0

    move v2, v3

    :goto_b
    if-lt v2, v4, :cond_1b

    add-int/lit8 v0, v1, 0x1

    .line 103
    new-array v0, v0, [Lorg/eclipse/jgit/revplot/PlotCommit;

    .line 104
    iget-object v2, p0, Lorg/eclipse/jgit/revplot/PlotCommit;->children:[Lorg/eclipse/jgit/revplot/PlotCommit;

    invoke-static {v2, v3, v0, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 105
    aput-object p1, v0, v1

    .line 106
    iput-object v0, p0, Lorg/eclipse/jgit/revplot/PlotCommit;->children:[Lorg/eclipse/jgit/revplot/PlotCommit;

    goto :goto_55

    .line 100
    :cond_1b
    aget-object v5, v0, v2

    .line 101
    invoke-virtual {p1}, Lorg/eclipse/jgit/revplot/PlotCommit;->getId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v6

    invoke-virtual {v5}, Lorg/eclipse/jgit/revplot/PlotCommit;->getId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    invoke-virtual {v6, v5}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v5

    if-eqz v5, :cond_2c

    return-void

    :cond_2c
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    .line 96
    :cond_2f
    invoke-virtual {p1}, Lorg/eclipse/jgit/revplot/PlotCommit;->getId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/revplot/PlotCommit;->children:[Lorg/eclipse/jgit/revplot/PlotCommit;

    aget-object v1, v1, v3

    invoke-virtual {v1}, Lorg/eclipse/jgit/revplot/PlotCommit;->getId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v0

    if-nez v0, :cond_55

    const/4 v0, 0x2

    new-array v0, v0, [Lorg/eclipse/jgit/revplot/PlotCommit;

    .line 97
    iget-object v1, p0, Lorg/eclipse/jgit/revplot/PlotCommit;->children:[Lorg/eclipse/jgit/revplot/PlotCommit;

    aget-object v1, v1, v3

    aput-object v1, v0, v3

    aput-object p1, v0, v2

    iput-object v0, p0, Lorg/eclipse/jgit/revplot/PlotCommit;->children:[Lorg/eclipse/jgit/revplot/PlotCommit;

    goto :goto_55

    :cond_4f
    new-array v0, v2, [Lorg/eclipse/jgit/revplot/PlotCommit;

    aput-object p1, v0, v3

    .line 93
    iput-object v0, p0, Lorg/eclipse/jgit/revplot/PlotCommit;->children:[Lorg/eclipse/jgit/revplot/PlotCommit;

    :cond_55
    :goto_55
    return-void
.end method

.method addForkingOffLane(Lorg/eclipse/jgit/revplot/PlotLane;)V
    .registers 3

    .line 59
    iget-object v0, p0, Lorg/eclipse/jgit/revplot/PlotCommit;->forkingOffLanes:[Lorg/eclipse/jgit/revplot/PlotLane;

    invoke-static {p1, v0}, Lorg/eclipse/jgit/revplot/PlotCommit;->addLane(Lorg/eclipse/jgit/revplot/PlotLane;[Lorg/eclipse/jgit/revplot/PlotLane;)[Lorg/eclipse/jgit/revplot/PlotLane;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/revplot/PlotCommit;->forkingOffLanes:[Lorg/eclipse/jgit/revplot/PlotLane;

    return-void
.end method

.method addMergingLane(Lorg/eclipse/jgit/revplot/PlotLane;)V
    .registers 3

    .line 67
    iget-object v0, p0, Lorg/eclipse/jgit/revplot/PlotCommit;->mergingLanes:[Lorg/eclipse/jgit/revplot/PlotLane;

    invoke-static {p1, v0}, Lorg/eclipse/jgit/revplot/PlotCommit;->addLane(Lorg/eclipse/jgit/revplot/PlotLane;[Lorg/eclipse/jgit/revplot/PlotLane;)[Lorg/eclipse/jgit/revplot/PlotLane;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/revplot/PlotCommit;->mergingLanes:[Lorg/eclipse/jgit/revplot/PlotLane;

    return-void
.end method

.method addPassingLane(Lorg/eclipse/jgit/revplot/PlotLane;)V
    .registers 3

    .line 63
    iget-object v0, p0, Lorg/eclipse/jgit/revplot/PlotCommit;->passingLanes:[Lorg/eclipse/jgit/revplot/PlotLane;

    invoke-static {p1, v0}, Lorg/eclipse/jgit/revplot/PlotCommit;->addLane(Lorg/eclipse/jgit/revplot/PlotLane;[Lorg/eclipse/jgit/revplot/PlotLane;)[Lorg/eclipse/jgit/revplot/PlotLane;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/revplot/PlotCommit;->passingLanes:[Lorg/eclipse/jgit/revplot/PlotLane;

    return-void
.end method

.method public final getChild(I)Lorg/eclipse/jgit/revplot/PlotCommit;
    .registers 3

    .line 131
    iget-object v0, p0, Lorg/eclipse/jgit/revplot/PlotCommit;->children:[Lorg/eclipse/jgit/revplot/PlotCommit;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public final getChildCount()I
    .registers 2

    .line 117
    iget-object v0, p0, Lorg/eclipse/jgit/revplot/PlotCommit;->children:[Lorg/eclipse/jgit/revplot/PlotCommit;

    array-length v0, v0

    return v0
.end method

.method public final getLane()Lorg/eclipse/jgit/revplot/PlotLane;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()T",
            "L;"
        }
    .end annotation

    .line 178
    iget-object v0, p0, Lorg/eclipse/jgit/revplot/PlotCommit;->lane:Lorg/eclipse/jgit/revplot/PlotLane;

    return-object v0
.end method

.method public final getRef(I)Lorg/eclipse/jgit/lib/Ref;
    .registers 3

    .line 168
    iget-object v0, p0, Lorg/eclipse/jgit/revplot/PlotCommit;->refs:[Lorg/eclipse/jgit/lib/Ref;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public final getRefCount()I
    .registers 2

    .line 154
    iget-object v0, p0, Lorg/eclipse/jgit/revplot/PlotCommit;->refs:[Lorg/eclipse/jgit/lib/Ref;

    array-length v0, v0

    return v0
.end method

.method public final isChild(Lorg/eclipse/jgit/revplot/PlotCommit;)Z
    .registers 7

    .line 142
    iget-object v0, p0, Lorg/eclipse/jgit/revplot/PlotCommit;->children:[Lorg/eclipse/jgit/revplot/PlotCommit;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    if-lt v3, v1, :cond_8

    return v2

    :cond_8
    aget-object v4, v0, v3

    if-ne v4, p1, :cond_e

    const/4 p1, 0x1

    return p1

    :cond_e
    add-int/lit8 v3, v3, 0x1

    goto :goto_5
.end method

.method public reset()V
    .registers 2

    .line 184
    sget-object v0, Lorg/eclipse/jgit/revplot/PlotCommit;->NO_LANES:[Lorg/eclipse/jgit/revplot/PlotLane;

    iput-object v0, p0, Lorg/eclipse/jgit/revplot/PlotCommit;->forkingOffLanes:[Lorg/eclipse/jgit/revplot/PlotLane;

    .line 185
    iput-object v0, p0, Lorg/eclipse/jgit/revplot/PlotCommit;->passingLanes:[Lorg/eclipse/jgit/revplot/PlotLane;

    .line 186
    iput-object v0, p0, Lorg/eclipse/jgit/revplot/PlotCommit;->mergingLanes:[Lorg/eclipse/jgit/revplot/PlotLane;

    .line 187
    sget-object v0, Lorg/eclipse/jgit/revplot/PlotCommit;->NO_CHILDREN:[Lorg/eclipse/jgit/revplot/PlotCommit;

    iput-object v0, p0, Lorg/eclipse/jgit/revplot/PlotCommit;->children:[Lorg/eclipse/jgit/revplot/PlotCommit;

    const/4 v0, 0x0

    .line 188
    iput-object v0, p0, Lorg/eclipse/jgit/revplot/PlotCommit;->lane:Lorg/eclipse/jgit/revplot/PlotLane;

    .line 189
    invoke-super {p0}, Lorg/eclipse/jgit/revwalk/RevCommit;->reset()V

    return-void
.end method
