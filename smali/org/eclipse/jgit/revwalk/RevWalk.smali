###### Class org.eclipse.jgit.revwalk.RevWalk (org.eclipse.jgit.revwalk.RevWalk)
.class public Lorg/eclipse/jgit/revwalk/RevWalk;
.super Ljava/lang/Object;
.source "RevWalk.java"

# interfaces
.implements Ljava/lang/Iterable;
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/revwalk/RevWalk$GetMergedIntoStrategy;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "Lorg/eclipse/jgit/revwalk/RevCommit;",
        ">;",
        "Ljava/lang/AutoCloseable;"
    }
.end annotation


# static fields
.field private static final APP_FLAGS:I = -0x80

.field private static final MB:I = 0x100000

.field static final PARSED:I = 0x1

.field static final RESERVED_FLAGS:I = 0x7

.field static final REWRITE:I = 0x8

.field static final SEEN:I = 0x2

.field static final TEMP_MARK:I = 0x10

.field static final TOPO_DELAY:I = 0x20

.field static final TOPO_QUEUED:I = 0x40

.field static final UNINTERESTING:I = 0x4


# instance fields
.field carryFlags:I

.field private final closeReader:Z

.field private delayFreeFlags:I

.field private filter:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

.field private firstParent:Z

.field freeFlags:I

.field final idBuffer:Lorg/eclipse/jgit/lib/MutableObjectId;

.field objects:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/lib/ObjectIdOwnerMap<",
            "Lorg/eclipse/jgit/revwalk/RevObject;",
            ">;"
        }
    .end annotation
.end field

.field pending:Lorg/eclipse/jgit/revwalk/Generator;

.field queue:Lorg/eclipse/jgit/revwalk/AbstractRevQueue;

.field final reader:Lorg/eclipse/jgit/lib/ObjectReader;

.field private retainBody:Z

.field private retainOnReset:I

.field private rewriteParents:Z

.field final roots:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/eclipse/jgit/revwalk/RevCommit;",
            ">;"
        }
    .end annotation
.end field

.field shallowCommitsInitialized:Z

.field private final sorting:Ljava/util/EnumSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/EnumSet<",
            "Lorg/eclipse/jgit/revwalk/RevSort;",
            ">;"
        }
    .end annotation
.end field

.field private treeFilter:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/ObjectReader;)V
    .registers 3

    const/4 v0, 0x0

    .line 215
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;Z)V

    return-void
.end method

.method private constructor <init>(Lorg/eclipse/jgit/lib/ObjectReader;Z)V
    .registers 4

    .line 218
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, -0x80

    .line 159
    iput v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->freeFlags:I

    const/4 v0, 0x4

    .line 165
    iput v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->carryFlags:I

    const/4 v0, 0x1

    .line 179
    iput-boolean v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->retainBody:Z

    .line 181
    iput-boolean v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->rewriteParents:Z

    .line 219
    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    .line 220
    new-instance p1, Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-direct {p1}, Lorg/eclipse/jgit/lib/MutableObjectId;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->idBuffer:Lorg/eclipse/jgit/lib/MutableObjectId;

    .line 221
    new-instance p1, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-direct {p1}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->objects:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    .line 222
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->roots:Ljava/util/ArrayList;

    .line 223
    new-instance p1, Lorg/eclipse/jgit/revwalk/DateRevQueue;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/revwalk/DateRevQueue;-><init>(Z)V

    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->queue:Lorg/eclipse/jgit/revwalk/AbstractRevQueue;

    .line 224
    new-instance p1, Lorg/eclipse/jgit/revwalk/StartGenerator;

    invoke-direct {p1, p0}, Lorg/eclipse/jgit/revwalk/StartGenerator;-><init>(Lorg/eclipse/jgit/revwalk/RevWalk;)V

    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->pending:Lorg/eclipse/jgit/revwalk/Generator;

    .line 225
    sget-object p1, Lorg/eclipse/jgit/revwalk/RevSort;->NONE:Lorg/eclipse/jgit/revwalk/RevSort;

    invoke-static {p1}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->sorting:Ljava/util/EnumSet;

    .line 226
    sget-object p1, Lorg/eclipse/jgit/revwalk/filter/RevFilter;->ALL:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->filter:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    .line 227
    sget-object p1, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->ALL:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->treeFilter:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    .line 228
    iput-boolean p2, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->closeReader:Z

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 3

    .line 202
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->newObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object p1

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;Z)V

    return-void
.end method

.method static synthetic access$0(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectLoader;)Lorg/eclipse/jgit/revwalk/RevObject;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/LargeObjectException;,
            Lorg/eclipse/jgit/errors/CorruptObjectException;,
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 1081
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseNew(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectLoader;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1(Lorg/eclipse/jgit/revwalk/RevWalk;)Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 1

    .line 1534
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/RevWalk;->nextForIterator()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p0

    return-object p0
.end method

.method private finishDelayedFreeFlags()V
    .registers 3

    .line 1404
    iget v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->delayFreeFlags:I

    if-eqz v0, :cond_12

    .line 1405
    iget v1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->freeFlags:I

    or-int/2addr v1, v0

    iput v1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->freeFlags:I

    .line 1406
    iget v1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->carryFlags:I

    not-int v0, v0

    and-int/2addr v0, v1

    iput v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->carryFlags:I

    const/4 v0, 0x0

    .line 1407
    iput v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->delayFreeFlags:I

    :cond_12
    return-void
.end method

.method private getMergedInto(Lorg/eclipse/jgit/revwalk/RevCommit;Ljava/util/Collection;Ljava/lang/Enum;Lorg/eclipse/jgit/lib/ProgressMonitor;)Ljava/util/List;
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/revwalk/RevCommit;",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;",
            "Ljava/lang/Enum;",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            ")",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 529
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 530
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 531
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 532
    iget-object v3, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->filter:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    .line 533
    iget-object v4, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->treeFilter:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    .line 535
    :try_start_13
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/RevWalk;->finishDelayedFreeFlags()V

    .line 536
    iget v5, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->freeFlags:I

    not-int v5, v5

    and-int/lit8 v5, v5, -0x80

    invoke-virtual {p0, v5}, Lorg/eclipse/jgit/revwalk/RevWalk;->reset(I)V

    .line 537
    sget-object v5, Lorg/eclipse/jgit/revwalk/filter/RevFilter;->ALL:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    iput-object v5, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->filter:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    .line 538
    sget-object v5, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->ALL:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    iput-object v5, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->treeFilter:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    .line 539
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_2a
    :goto_2a
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5
    :try_end_2e
    .catchall {:try_start_13 .. :try_end_2e} :catchall_10f

    if-nez v5, :cond_51

    .line 575
    iget-object p1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->roots:Ljava/util/ArrayList;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 576
    iput-object v3, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->filter:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    .line 577
    iput-object v4, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->treeFilter:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    .line 578
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_3d
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_44

    return-object v0

    :cond_44
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 579
    iget p2, p1, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/lit8 p2, p2, -0x11

    iput p2, p1, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    goto :goto_3d

    .line 539
    :cond_51
    :try_start_51
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/eclipse/jgit/lib/Ref;

    .line 540
    invoke-interface {p4}, Lorg/eclipse/jgit/lib/ProgressMonitor;->isCancelled()Z

    move-result v6
    :try_end_5b
    .catchall {:try_start_51 .. :try_end_5b} :catchall_10f

    if-eqz v6, :cond_7e

    .line 575
    iget-object p1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->roots:Ljava/util/ArrayList;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 576
    iput-object v3, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->filter:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    .line 577
    iput-object v4, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->treeFilter:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    .line 578
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_6a
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_71

    return-object v0

    :cond_71
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 579
    iget p2, p1, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/lit8 p2, p2, -0x11

    iput p2, p1, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    goto :goto_6a

    :cond_7e
    const/4 v6, 0x1

    .line 543
    :try_start_7f
    invoke-interface {p4, v6}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    .line 544
    invoke-interface {v5}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v7

    invoke-virtual {p0, v7}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v7

    invoke-virtual {p0, v7}, Lorg/eclipse/jgit/revwalk/RevWalk;->peel(Lorg/eclipse/jgit/revwalk/RevObject;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v7

    .line 545
    instance-of v8, v7, Lorg/eclipse/jgit/revwalk/RevCommit;

    if-nez v8, :cond_93

    goto :goto_2a

    .line 548
    :cond_93
    check-cast v7, Lorg/eclipse/jgit/revwalk/RevCommit;

    const/16 v8, 0x14

    .line 549
    invoke-virtual {p0, v8}, Lorg/eclipse/jgit/revwalk/RevWalk;->reset(I)V

    .line 550
    invoke-virtual {p0, v7}, Lorg/eclipse/jgit/revwalk/RevWalk;->markStart(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    .line 553
    :cond_9d
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/RevWalk;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v8

    if-nez v8, :cond_a5

    const/4 v6, 0x0

    goto :goto_e2

    .line 554
    :cond_a5
    invoke-static {v8, p1}, Lorg/eclipse/jgit/util/References;->isSameObject(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_b1

    .line 555
    iget v8, v8, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/lit8 v8, v8, 0x10

    if-eqz v8, :cond_9d

    .line 556
    :cond_b1
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 557
    sget-object v5, Lorg/eclipse/jgit/revwalk/RevWalk$GetMergedIntoStrategy;->RETURN_ON_FIRST_FOUND:Lorg/eclipse/jgit/revwalk/RevWalk$GetMergedIntoStrategy;
    :try_end_b6
    .catchall {:try_start_7f .. :try_end_b6} :catchall_10f

    if-ne p3, v5, :cond_d9

    .line 575
    iget-object p1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->roots:Ljava/util/ArrayList;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 576
    iput-object v3, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->filter:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    .line 577
    iput-object v4, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->treeFilter:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    .line 578
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_c5
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_cc

    return-object v0

    :cond_cc
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 579
    iget p2, p1, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/lit8 p2, p2, -0x11

    iput p2, p1, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    goto :goto_c5

    .line 561
    :cond_d9
    :try_start_d9
    iget v5, v7, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    or-int/lit8 v5, v5, 0x10

    iput v5, v7, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    .line 562
    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_e2
    if-nez v6, :cond_2a

    .line 567
    invoke-virtual {p0, v7}, Lorg/eclipse/jgit/revwalk/RevWalk;->markUninteresting(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    .line 568
    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 569
    sget-object v5, Lorg/eclipse/jgit/revwalk/RevWalk$GetMergedIntoStrategy;->RETURN_ON_FIRST_NOT_FOUND:Lorg/eclipse/jgit/revwalk/RevWalk$GetMergedIntoStrategy;
    :try_end_ec
    .catchall {:try_start_d9 .. :try_end_ec} :catchall_10f

    if-ne p3, v5, :cond_2a

    .line 575
    iget-object p1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->roots:Ljava/util/ArrayList;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 576
    iput-object v3, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->filter:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    .line 577
    iput-object v4, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->treeFilter:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    .line 578
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_fb
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_102

    return-object v0

    :cond_102
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 579
    iget p2, p1, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/lit8 p2, p2, -0x11

    iput p2, p1, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    goto :goto_fb

    :catchall_10f
    move-exception p1

    .line 575
    iget-object p2, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->roots:Ljava/util/ArrayList;

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 576
    iput-object v3, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->filter:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    .line 577
    iput-object v4, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->treeFilter:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    .line 578
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_11d
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_130

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 579
    iget p4, p3, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/lit8 p4, p4, -0x11

    iput p4, p3, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    goto :goto_11d

    .line 581
    :cond_130
    throw p1
.end method

.method private isNotStarted()Z
    .registers 2

    .line 1609
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->pending:Lorg/eclipse/jgit/revwalk/Generator;

    instance-of v0, v0, Lorg/eclipse/jgit/revwalk/StartGenerator;

    return v0
.end method

.method private nextForIterator()Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 3
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 1536
    :try_start_0
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/RevWalk;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_4} :catch_5

    return-object v0

    :catch_5
    move-exception v0

    .line 1538
    new-instance v1, Lorg/eclipse/jgit/errors/RevWalkException;

    invoke-direct {v1, v0}, Lorg/eclipse/jgit/errors/RevWalkException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method private parseNew(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectLoader;)Lorg/eclipse/jgit/revwalk/RevObject;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/LargeObjectException;,
            Lorg/eclipse/jgit/errors/CorruptObjectException;,
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 1085
    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/ObjectLoader;->getType()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_4c

    const/4 v2, 0x2

    if-eq v0, v2, :cond_41

    const/4 v2, 0x3

    if-eq v0, v2, :cond_36

    const/4 v2, 0x4

    if-ne v0, v2, :cond_1d

    .line 1104
    new-instance v0, Lorg/eclipse/jgit/revwalk/RevTag;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/revwalk/RevTag;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 1105
    invoke-virtual {p0, v0, p2}, Lorg/eclipse/jgit/revwalk/RevWalk;->getCachedBytes(Lorg/eclipse/jgit/revwalk/RevObject;Lorg/eclipse/jgit/lib/ObjectLoader;)[B

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Lorg/eclipse/jgit/revwalk/RevTag;->parseCanonical(Lorg/eclipse/jgit/revwalk/RevWalk;[B)V

    goto :goto_57

    .line 1110
    :cond_1d
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 1111
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->badObjectType:Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v1, v2

    .line 1110
    invoke-static {p2, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1099
    :cond_36
    new-instance v0, Lorg/eclipse/jgit/revwalk/RevBlob;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/revwalk/RevBlob;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 1100
    iget p1, v0, Lorg/eclipse/jgit/revwalk/RevObject;->flags:I

    or-int/2addr p1, v1

    iput p1, v0, Lorg/eclipse/jgit/revwalk/RevObject;->flags:I

    goto :goto_57

    .line 1094
    :cond_41
    new-instance v0, Lorg/eclipse/jgit/revwalk/RevTree;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/revwalk/RevTree;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 1095
    iget p1, v0, Lorg/eclipse/jgit/revwalk/RevObject;->flags:I

    or-int/2addr p1, v1

    iput p1, v0, Lorg/eclipse/jgit/revwalk/RevObject;->flags:I

    goto :goto_57

    .line 1088
    :cond_4c
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->createCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    .line 1089
    invoke-virtual {p0, v0, p2}, Lorg/eclipse/jgit/revwalk/RevWalk;->getCachedBytes(Lorg/eclipse/jgit/revwalk/RevObject;Lorg/eclipse/jgit/lib/ObjectLoader;)[B

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->parseCanonical(Lorg/eclipse/jgit/revwalk/RevWalk;[B)V

    .line 1113
    :goto_57
    iget-object p1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->objects:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->add(Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;)V

    return-object v0
.end method


# virtual methods
.method allocFlag()I
    .registers 6

    .line 1295
    iget v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->freeFlags:I

    if-eqz v0, :cond_f

    .line 1299
    invoke-static {v0}, Ljava/lang/Integer;->lowestOneBit(I)I

    move-result v0

    .line 1300
    iget v1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->freeFlags:I

    not-int v2, v0

    and-int/2addr v1, v2

    iput v1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->freeFlags:I

    return v0

    .line 1296
    :cond_f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 1297
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->flagsAlreadyCreated:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/16 v3, 0x19

    .line 1298
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 1296
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected assertNoCommitsMarkedStart()V
    .registers 3

    .line 1602
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->roots:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 1604
    :cond_9
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 1605
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->commitsHaveAlreadyBeenMarkedAsStart:Ljava/lang/String;

    .line 1604
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected assertNotStarted()V
    .registers 3

    .line 1588
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/RevWalk;->isNotStarted()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 1590
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->outputHasAlreadyBeenStarted:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public assumeShallow(Ljava/util/Collection;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;)V"
        }
    .end annotation

    .line 1661
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    :cond_b
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/ObjectId;

    .line 1662
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->lookupCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    sget-object v1, Lorg/eclipse/jgit/revwalk/RevCommit;->NO_PARENTS:[Lorg/eclipse/jgit/revwalk/RevCommit;

    iput-object v1, v0, Lorg/eclipse/jgit/revwalk/RevCommit;->parents:[Lorg/eclipse/jgit/revwalk/RevCommit;

    goto :goto_4
.end method

.method public carry(Ljava/util/Collection;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/revwalk/RevFlag;",
            ">;)V"
        }
    .end annotation

    .line 1331
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    :cond_b
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/revwalk/RevFlag;

    .line 1332
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->carry(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    goto :goto_4
.end method

.method public carry(Lorg/eclipse/jgit/revwalk/RevFlag;)V
    .registers 6

    .line 1314
    iget v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->freeFlags:I

    iget v1, p1, Lorg/eclipse/jgit/revwalk/RevFlag;->mask:I

    and-int/2addr v0, v1

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_2b

    .line 1316
    iget-object v0, p1, Lorg/eclipse/jgit/revwalk/RevFlag;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    if-ne v0, p0, :cond_15

    .line 1318
    iget v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->carryFlags:I

    iget p1, p1, Lorg/eclipse/jgit/revwalk/RevFlag;->mask:I

    or-int/2addr p1, v0

    iput p1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->carryFlags:I

    return-void

    .line 1317
    :cond_15
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->flagNotFromThis:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    iget-object p1, p1, Lorg/eclipse/jgit/revwalk/RevFlag;->name:Ljava/lang/String;

    aput-object p1, v2, v1

    invoke-static {v3, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1315
    :cond_2b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->flagIsDisposed:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    iget-object p1, p1, Lorg/eclipse/jgit/revwalk/RevFlag;->name:Ljava/lang/String;

    aput-object p1, v2, v1

    invoke-static {v3, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method carryFlagsImpl(Lorg/eclipse/jgit/revwalk/RevCommit;)V
    .registers 4

    .line 1645
    iget v0, p1, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    iget v1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->carryFlags:I

    and-int/2addr v0, v1

    if-eqz v0, :cond_a

    .line 1647
    invoke-static {p1, v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->carryFlags(Lorg/eclipse/jgit/revwalk/RevCommit;I)V

    :cond_a
    return-void
.end method

.method public close()V
    .registers 2

    .line 269
    iget-boolean v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->closeReader:Z

    if-eqz v0, :cond_9

    .line 270
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V

    :cond_9
    return-void
.end method

.method protected createCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 3

    .line 1641
    new-instance v0, Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/revwalk/RevCommit;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    return-object v0
.end method

.method public final createReachabilityChecker()Lorg/eclipse/jgit/revwalk/ReachabilityChecker;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 254
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {v0, p0}, Lorg/eclipse/jgit/lib/ObjectReader;->createReachabilityChecker(Lorg/eclipse/jgit/revwalk/RevWalk;)Lorg/eclipse/jgit/revwalk/ReachabilityChecker;

    move-result-object v0

    return-object v0
.end method

.method public dispose()V
    .registers 4

    .line 1513
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V

    const/16 v0, -0x80

    .line 1514
    iput v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->freeFlags:I

    const/4 v0, 0x0

    .line 1515
    iput v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->delayFreeFlags:I

    .line 1516
    iput v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->retainOnReset:I

    const/4 v1, 0x4

    .line 1517
    iput v1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->carryFlags:I

    .line 1518
    iput-boolean v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->firstParent:Z

    .line 1519
    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->objects:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->clear()V

    .line 1520
    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->roots:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 1521
    new-instance v1, Lorg/eclipse/jgit/revwalk/DateRevQueue;

    iget-boolean v2, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->firstParent:Z

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/revwalk/DateRevQueue;-><init>(Z)V

    iput-object v1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->queue:Lorg/eclipse/jgit/revwalk/AbstractRevQueue;

    .line 1522
    new-instance v1, Lorg/eclipse/jgit/revwalk/StartGenerator;

    invoke-direct {v1, p0}, Lorg/eclipse/jgit/revwalk/StartGenerator;-><init>(Lorg/eclipse/jgit/revwalk/RevWalk;)V

    iput-object v1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->pending:Lorg/eclipse/jgit/revwalk/Generator;

    .line 1523
    iput-boolean v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->shallowCommitsInitialized:Z

    return-void
.end method

.method public disposeFlag(Lorg/eclipse/jgit/revwalk/RevFlag;)V
    .registers 2

    .line 1390
    iget p1, p1, Lorg/eclipse/jgit/revwalk/RevFlag;->mask:I

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->freeFlag(I)V

    return-void
.end method

.method freeFlag(I)V
    .registers 4

    .line 1394
    iget v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->retainOnReset:I

    not-int v1, p1

    and-int/2addr v0, v1

    iput v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->retainOnReset:I

    .line 1395
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/RevWalk;->isNotStarted()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 1396
    iget v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->freeFlags:I

    or-int/2addr p1, v0

    iput p1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->freeFlags:I

    .line 1397
    iget p1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->carryFlags:I

    and-int/2addr p1, v1

    iput p1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->carryFlags:I

    goto :goto_1c

    .line 1399
    :cond_17
    iget v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->delayFreeFlags:I

    or-int/2addr p1, v0

    iput p1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->delayFreeFlags:I

    :goto_1c
    return-void
.end method

.method getCachedBytes(Lorg/eclipse/jgit/revwalk/RevObject;)[B
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/LargeObjectException;,
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 1119
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevObject;->getType()I

    move-result v1

    invoke-virtual {v0, p1, v1}, Lorg/eclipse/jgit/lib/ObjectReader;->open(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->getCachedBytes(Lorg/eclipse/jgit/revwalk/RevObject;Lorg/eclipse/jgit/lib/ObjectLoader;)[B

    move-result-object p1

    return-object p1
.end method

.method getCachedBytes(Lorg/eclipse/jgit/revwalk/RevObject;Lorg/eclipse/jgit/lib/ObjectLoader;)[B
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/LargeObjectException;,
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    const/high16 v0, 0x500000

    .line 1125
    :try_start_2
    invoke-virtual {p2, v0}, Lorg/eclipse/jgit/lib/ObjectLoader;->getCachedBytes(I)[B

    move-result-object p1
    :try_end_6
    .catch Lorg/eclipse/jgit/errors/LargeObjectException; {:try_start_2 .. :try_end_6} :catch_7

    return-object p1

    :catch_7
    move-exception p2

    .line 1127
    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/errors/LargeObjectException;->setObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 1128
    throw p2
.end method

.method public getMergedInto(Lorg/eclipse/jgit/revwalk/RevCommit;Ljava/util/Collection;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/revwalk/RevCommit;",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;)",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 455
    sget-object v0, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    invoke-virtual {p0, p1, p2, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->getMergedInto(Lorg/eclipse/jgit/revwalk/RevCommit;Ljava/util/Collection;Lorg/eclipse/jgit/lib/ProgressMonitor;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public getMergedInto(Lorg/eclipse/jgit/revwalk/RevCommit;Ljava/util/Collection;Lorg/eclipse/jgit/lib/ProgressMonitor;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/revwalk/RevCommit;",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            ")",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 480
    sget-object v0, Lorg/eclipse/jgit/revwalk/RevWalk$GetMergedIntoStrategy;->EVALUATE_ALL:Lorg/eclipse/jgit/revwalk/RevWalk$GetMergedIntoStrategy;

    .line 479
    invoke-direct {p0, p1, p2, v0, p3}, Lorg/eclipse/jgit/revwalk/RevWalk;->getMergedInto(Lorg/eclipse/jgit/revwalk/RevCommit;Ljava/util/Collection;Ljava/lang/Enum;Lorg/eclipse/jgit/lib/ProgressMonitor;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;
    .registers 2

    .line 237
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    return-object v0
.end method

.method public getRevFilter()Lorg/eclipse/jgit/revwalk/filter/RevFilter;
    .registers 2

    .line 676
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->filter:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    return-object v0
.end method

.method public getRevSort()Ljava/util/EnumSet;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/EnumSet<",
            "Lorg/eclipse/jgit/revwalk/RevSort;",
            ">;"
        }
    .end annotation

    .line 612
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->sorting:Ljava/util/EnumSet;

    invoke-virtual {v0}, Ljava/util/EnumSet;->clone()Ljava/util/EnumSet;

    move-result-object v0

    return-object v0
.end method

.method getRewriteParents()Z
    .registers 2

    .line 766
    iget-boolean v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->rewriteParents:Z

    return v0
.end method

.method public getTreeFilter()Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
    .registers 2

    .line 716
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->treeFilter:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    return-object v0
.end method

.method public hasRevSort(Lorg/eclipse/jgit/revwalk/RevSort;)Z
    .registers 3

    .line 623
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->sorting:Ljava/util/EnumSet;

    invoke-virtual {v0, p1}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method initializeShallowCommits(Lorg/eclipse/jgit/revwalk/RevCommit;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1686
    iget-boolean v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->shallowCommitsInitialized:Z

    if-nez v0, :cond_39

    const/4 v0, 0x1

    .line 1691
    iput-boolean v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->shallowCommitsInitialized:Z

    .line 1693
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    if-nez v0, :cond_c

    return-void

    .line 1697
    :cond_c
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectReader;->getShallowCommits()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_14
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1b

    return-void

    :cond_1b
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/lib/ObjectId;

    .line 1698
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v2

    if-eqz v2, :cond_30

    .line 1699
    sget-object v1, Lorg/eclipse/jgit/revwalk/RevCommit;->NO_PARENTS:[Lorg/eclipse/jgit/revwalk/RevCommit;

    iput-object v1, p1, Lorg/eclipse/jgit/revwalk/RevCommit;->parents:[Lorg/eclipse/jgit/revwalk/RevCommit;

    goto :goto_14

    .line 1701
    :cond_30
    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->lookupCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v1

    sget-object v2, Lorg/eclipse/jgit/revwalk/RevCommit;->NO_PARENTS:[Lorg/eclipse/jgit/revwalk/RevCommit;

    iput-object v2, v1, Lorg/eclipse/jgit/revwalk/RevCommit;->parents:[Lorg/eclipse/jgit/revwalk/RevCommit;

    goto :goto_14

    .line 1687
    :cond_39
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 1688
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->shallowCommitsAlreadyInitialized:Ljava/lang/String;

    .line 1687
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public isFirstParent()Z
    .registers 2

    .line 808
    iget-boolean v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->firstParent:Z

    return v0
.end method

.method public isMergedInto(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevCommit;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 414
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->filter:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    .line 415
    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->treeFilter:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    .line 417
    :try_start_4
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/RevWalk;->finishDelayedFreeFlags()V

    .line 418
    iget v2, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->freeFlags:I

    not-int v2, v2

    and-int/lit8 v2, v2, -0x80

    invoke-virtual {p0, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->reset(I)V

    .line 419
    sget-object v2, Lorg/eclipse/jgit/revwalk/filter/RevFilter;->MERGE_BASE:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    iput-object v2, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->filter:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    .line 420
    sget-object v2, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->ALL:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    iput-object v2, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->treeFilter:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    .line 421
    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/revwalk/RevWalk;->markStart(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    .line 422
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->markStart(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    .line 424
    :cond_1d
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/RevWalk;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p2
    :try_end_21
    .catchall {:try_start_4 .. :try_end_21} :catchall_35

    if-nez p2, :cond_29

    .line 431
    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->filter:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    .line 432
    iput-object v1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->treeFilter:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    const/4 p1, 0x0

    return p1

    .line 425
    :cond_29
    :try_start_29
    invoke-static {p2, p1}, Lorg/eclipse/jgit/util/References;->isSameObject(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2
    :try_end_2d
    .catchall {:try_start_29 .. :try_end_2d} :catchall_35

    if-eqz p2, :cond_1d

    .line 431
    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->filter:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    .line 432
    iput-object v1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->treeFilter:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    const/4 p1, 0x1

    return p1

    :catchall_35
    move-exception p1

    .line 431
    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->filter:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    .line 432
    iput-object v1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->treeFilter:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    .line 433
    throw p1
.end method

.method public isMergedIntoAll(Lorg/eclipse/jgit/revwalk/RevCommit;Ljava/util/Collection;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/revwalk/RevCommit;",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;)Z"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 522
    sget-object v0, Lorg/eclipse/jgit/revwalk/RevWalk$GetMergedIntoStrategy;->RETURN_ON_FIRST_NOT_FOUND:Lorg/eclipse/jgit/revwalk/RevWalk$GetMergedIntoStrategy;

    .line 523
    sget-object v1, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    .line 521
    invoke-direct {p0, p1, p2, v0, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->getMergedInto(Lorg/eclipse/jgit/revwalk/RevCommit;Ljava/util/Collection;Ljava/lang/Enum;Lorg/eclipse/jgit/lib/ProgressMonitor;)Ljava/util/List;

    move-result-object p1

    .line 523
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    .line 524
    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result p2

    if-ne p1, p2, :cond_14

    const/4 p1, 0x1

    return p1

    :cond_14
    const/4 p1, 0x0

    return p1
.end method

.method public isMergedIntoAny(Lorg/eclipse/jgit/revwalk/RevCommit;Ljava/util/Collection;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/revwalk/RevCommit;",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;)Z"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 501
    sget-object v0, Lorg/eclipse/jgit/revwalk/RevWalk$GetMergedIntoStrategy;->RETURN_ON_FIRST_FOUND:Lorg/eclipse/jgit/revwalk/RevWalk$GetMergedIntoStrategy;

    .line 502
    sget-object v1, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    .line 500
    invoke-direct {p0, p1, p2, v0, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->getMergedInto(Lorg/eclipse/jgit/revwalk/RevCommit;Ljava/util/Collection;Ljava/lang/Enum;Lorg/eclipse/jgit/lib/ProgressMonitor;)Ljava/util/List;

    move-result-object p1

    .line 502
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_10

    const/4 p1, 0x1

    return p1

    :cond_10
    const/4 p1, 0x0

    return p1
.end method

.method public isRetainBody()Z
    .registers 2

    .line 782
    iget-boolean v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->retainBody:Z

    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lorg/eclipse/jgit/revwalk/RevCommit;",
            ">;"
        }
    .end annotation

    .line 1560
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/RevWalk;->nextForIterator()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    .line 1562
    new-instance v1, Lorg/eclipse/jgit/revwalk/RevWalk$3;

    invoke-direct {v1, p0, v0}, Lorg/eclipse/jgit/revwalk/RevWalk$3;-><init>(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/RevCommit;)V

    return-object v1
.end method

.method public lookupAny(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/revwalk/RevObject;
    .registers 6

    .line 928
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->objects:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->get(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/revwalk/RevObject;

    if-nez v0, :cond_4c

    const/4 v0, 0x1

    if-eq p2, v0, :cond_42

    const/4 v1, 0x2

    if-eq p2, v1, :cond_3b

    const/4 v1, 0x3

    if-eq p2, v1, :cond_35

    const/4 v1, 0x4

    if-ne p2, v1, :cond_1c

    .line 941
    new-instance p2, Lorg/eclipse/jgit/revwalk/RevTag;

    invoke-direct {p2, p1}, Lorg/eclipse/jgit/revwalk/RevTag;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    goto :goto_40

    .line 944
    :cond_1c
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 945
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->invalidGitType:Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v0, v2

    .line 944
    invoke-static {v1, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 938
    :cond_35
    new-instance p2, Lorg/eclipse/jgit/revwalk/RevBlob;

    invoke-direct {p2, p1}, Lorg/eclipse/jgit/revwalk/RevBlob;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    goto :goto_40

    .line 935
    :cond_3b
    new-instance p2, Lorg/eclipse/jgit/revwalk/RevTree;

    invoke-direct {p2, p1}, Lorg/eclipse/jgit/revwalk/RevTree;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    :goto_40
    move-object v0, p2

    goto :goto_47

    .line 932
    :cond_42
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->createCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1

    move-object v0, p1

    .line 947
    :goto_47
    iget-object p1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->objects:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->add(Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;)V

    :cond_4c
    return-object v0
.end method

.method public lookupBlob(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevBlob;
    .registers 3

    .line 843
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->objects:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->get(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/revwalk/RevBlob;

    if-nez v0, :cond_14

    .line 845
    new-instance v0, Lorg/eclipse/jgit/revwalk/RevBlob;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/revwalk/RevBlob;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 846
    iget-object p1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->objects:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->add(Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;)V

    :cond_14
    return-object v0
.end method

.method public lookupCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 3

    .line 886
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->objects:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->get(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/revwalk/RevCommit;

    if-nez v0, :cond_13

    .line 888
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->createCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    .line 889
    iget-object p1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->objects:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->add(Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;)V

    :cond_13
    return-object v0
.end method

.method public lookupOrNull(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;
    .registers 3

    .line 961
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->objects:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->get(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/revwalk/RevObject;

    return-object p1
.end method

.method public lookupTag(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevTag;
    .registers 3

    .line 906
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->objects:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->get(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/revwalk/RevTag;

    if-nez v0, :cond_14

    .line 908
    new-instance v0, Lorg/eclipse/jgit/revwalk/RevTag;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/revwalk/RevTag;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 909
    iget-object p1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->objects:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->add(Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;)V

    :cond_14
    return-object v0
.end method

.method public lookupTree(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevTree;
    .registers 3

    .line 863
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->objects:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->get(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/revwalk/RevTree;

    if-nez v0, :cond_14

    .line 865
    new-instance v0, Lorg/eclipse/jgit/revwalk/RevTree;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/revwalk/RevTree;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 866
    iget-object p1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->objects:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->add(Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;)V

    :cond_14
    return-object v0
.end method

.method public markStart(Ljava/util/Collection;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/revwalk/RevCommit;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 336
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    :cond_b
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 337
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->markStart(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    goto :goto_4
.end method

.method public markStart(Lorg/eclipse/jgit/revwalk/RevCommit;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 305
    iget v0, p1, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_7

    return-void

    .line 307
    :cond_7
    iget v0, p1, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/lit8 v0, v0, 0x1

    if-nez v0, :cond_10

    .line 308
    invoke-virtual {p1, p0}, Lorg/eclipse/jgit/revwalk/RevCommit;->parseHeaders(Lorg/eclipse/jgit/revwalk/RevWalk;)V

    .line 309
    :cond_10
    iget v0, p1, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p1, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    .line 310
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->roots:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 311
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->queue:Lorg/eclipse/jgit/revwalk/AbstractRevQueue;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/revwalk/AbstractRevQueue;->add(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    return-void
.end method

.method public markUninteresting(Lorg/eclipse/jgit/revwalk/RevCommit;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 376
    iget v0, p1, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    or-int/lit8 v0, v0, 0x4

    iput v0, p1, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    .line 377
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->carryFlagsImpl(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    .line 378
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->markStart(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    return-void
.end method

.method public newFlag(Ljava/lang/String;)Lorg/eclipse/jgit/revwalk/RevFlag;
    .registers 4

    .line 1290
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/RevWalk;->allocFlag()I

    move-result v0

    .line 1291
    new-instance v1, Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-direct {v1, p0, p1, v0}, Lorg/eclipse/jgit/revwalk/RevFlag;-><init>(Lorg/eclipse/jgit/revwalk/RevWalk;Ljava/lang/String;I)V

    return-object v1
.end method

.method public next()Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 601
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->pending:Lorg/eclipse/jgit/revwalk/Generator;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/Generator;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    return-object v0
.end method

.method public parseAny(Ljava/lang/Iterable;Z)Lorg/eclipse/jgit/revwalk/AsyncRevObjectQueue;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">(",
            "Ljava/lang/Iterable<",
            "TT;>;Z)",
            "Lorg/eclipse/jgit/revwalk/AsyncRevObjectQueue;"
        }
    .end annotation

    .line 1148
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1149
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1150
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_30

    .line 1158
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 1159
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_24

    .line 1160
    new-instance p2, Lorg/eclipse/jgit/revwalk/RevWalk$1;

    invoke-direct {p2, p0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk$1;-><init>(Lorg/eclipse/jgit/revwalk/RevWalk;Ljava/util/Iterator;)V

    return-object p2

    .line 1178
    :cond_24
    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {v1, v0, p2}, Lorg/eclipse/jgit/lib/ObjectReader;->open(Ljava/lang/Iterable;Z)Lorg/eclipse/jgit/lib/AsyncObjectLoaderQueue;

    move-result-object p2

    .line 1179
    new-instance v0, Lorg/eclipse/jgit/revwalk/RevWalk$2;

    invoke-direct {v0, p0, p1, p2}, Lorg/eclipse/jgit/revwalk/RevWalk$2;-><init>(Lorg/eclipse/jgit/revwalk/RevWalk;Ljava/util/Iterator;Lorg/eclipse/jgit/lib/AsyncObjectLoaderQueue;)V

    return-object v0

    .line 1150
    :cond_30
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/lib/ObjectId;

    .line 1151
    iget-object v3, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->objects:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-virtual {v3, v2}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->get(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/revwalk/RevObject;

    if-eqz v3, :cond_4a

    .line 1152
    iget v4, v3, Lorg/eclipse/jgit/revwalk/RevObject;->flags:I

    and-int/lit8 v4, v4, 0x1

    if-eqz v4, :cond_4a

    .line 1153
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_e

    .line 1155
    :cond_4a
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_e
.end method

.method public parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 1073
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->objects:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->get(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/revwalk/RevObject;

    if-nez v0, :cond_15

    .line 1075
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/ObjectReader;->open(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseNew(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectLoader;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v0

    goto :goto_18

    .line 1077
    :cond_15
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseHeaders(Lorg/eclipse/jgit/revwalk/RevObject;)V

    :goto_18
    return-object v0
.end method

.method public parseBody(Lorg/eclipse/jgit/revwalk/RevObject;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 1250
    invoke-virtual {p1, p0}, Lorg/eclipse/jgit/revwalk/RevObject;->parseBody(Lorg/eclipse/jgit/revwalk/RevWalk;)V

    return-void
.end method

.method public parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 985
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->peel(Lorg/eclipse/jgit/revwalk/RevObject;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v0

    .line 986
    instance-of v1, v0, Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz v1, :cond_f

    .line 989
    check-cast v0, Lorg/eclipse/jgit/revwalk/RevCommit;

    return-object v0

    .line 987
    :cond_f
    new-instance v0, Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    const-string v1, "commit"

    invoke-direct {v0, p1, v1}, Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;-><init>(Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V

    throw v0
.end method

.method public parseHeaders(Lorg/eclipse/jgit/revwalk/RevObject;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 1231
    iget v0, p1, Lorg/eclipse/jgit/revwalk/RevObject;->flags:I

    and-int/lit8 v0, v0, 0x1

    if-nez v0, :cond_9

    .line 1232
    invoke-virtual {p1, p0}, Lorg/eclipse/jgit/revwalk/RevObject;->parseHeaders(Lorg/eclipse/jgit/revwalk/RevWalk;)V

    :cond_9
    return-void
.end method

.method public parseTag(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevTag;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 1047
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v0

    .line 1048
    instance-of v1, v0, Lorg/eclipse/jgit/revwalk/RevTag;

    if-eqz v1, :cond_b

    .line 1051
    check-cast v0, Lorg/eclipse/jgit/revwalk/RevTag;

    return-object v0

    .line 1049
    :cond_b
    new-instance v0, Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    const-string v1, "tag"

    invoke-direct {v0, p1, v1}, Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;-><init>(Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V

    throw v0
.end method

.method public parseTree(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevTree;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 1013
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->peel(Lorg/eclipse/jgit/revwalk/RevObject;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v0

    .line 1016
    instance-of v1, v0, Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz v1, :cond_13

    .line 1017
    check-cast v0, Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object p1

    goto :goto_1a

    .line 1018
    :cond_13
    instance-of v1, v0, Lorg/eclipse/jgit/revwalk/RevTree;

    if-eqz v1, :cond_1e

    .line 1022
    move-object p1, v0

    check-cast p1, Lorg/eclipse/jgit/revwalk/RevTree;

    .line 1023
    :goto_1a
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseHeaders(Lorg/eclipse/jgit/revwalk/RevObject;)V

    return-object p1

    .line 1019
    :cond_1e
    new-instance v0, Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    const-string v1, "tree"

    invoke-direct {v0, p1, v1}, Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;-><init>(Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V

    throw v0
.end method

.method public peel(Lorg/eclipse/jgit/revwalk/RevObject;)Lorg/eclipse/jgit/revwalk/RevObject;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 1268
    :goto_0
    instance-of v0, p1, Lorg/eclipse/jgit/revwalk/RevTag;

    if-nez v0, :cond_8

    .line 1272
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseHeaders(Lorg/eclipse/jgit/revwalk/RevObject;)V

    return-object p1

    .line 1269
    :cond_8
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseHeaders(Lorg/eclipse/jgit/revwalk/RevObject;)V

    .line 1270
    check-cast p1, Lorg/eclipse/jgit/revwalk/RevTag;

    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevTag;->getObject()Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object p1

    goto :goto_0
.end method

.method public final reset()V
    .registers 2

    const/4 v0, 0x0

    .line 1419
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->reset(I)V

    return-void
.end method

.method protected reset(I)V
    .registers 9

    .line 1471
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/RevWalk;->finishDelayedFreeFlags()V

    .line 1472
    iget v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->retainOnReset:I

    or-int/lit8 v0, v0, 0x1

    or-int/2addr p1, v0

    not-int v0, p1

    .line 1475
    new-instance v1, Lorg/eclipse/jgit/revwalk/FIFORevQueue;

    invoke-direct {v1}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;-><init>()V

    .line 1476
    iget-object v2, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->roots:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_14
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_58

    .line 1485
    :goto_1a
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v2

    if-nez v2, :cond_36

    .line 1499
    iget-object p1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->roots:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    .line 1500
    new-instance p1, Lorg/eclipse/jgit/revwalk/DateRevQueue;

    iget-boolean v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->firstParent:Z

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/revwalk/DateRevQueue;-><init>(Z)V

    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->queue:Lorg/eclipse/jgit/revwalk/AbstractRevQueue;

    .line 1501
    new-instance p1, Lorg/eclipse/jgit/revwalk/StartGenerator;

    invoke-direct {p1, p0}, Lorg/eclipse/jgit/revwalk/StartGenerator;-><init>(Lorg/eclipse/jgit/revwalk/RevWalk;)V

    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->pending:Lorg/eclipse/jgit/revwalk/Generator;

    return-void

    .line 1488
    :cond_36
    iget-object v3, v2, Lorg/eclipse/jgit/revwalk/RevCommit;->parents:[Lorg/eclipse/jgit/revwalk/RevCommit;

    if-nez v3, :cond_3b

    goto :goto_1a

    .line 1490
    :cond_3b
    iget-object v3, v2, Lorg/eclipse/jgit/revwalk/RevCommit;->parents:[Lorg/eclipse/jgit/revwalk/RevCommit;

    array-length v4, v3

    const/4 v2, 0x0

    :goto_3f
    if-lt v2, v4, :cond_42

    goto :goto_1a

    :cond_42
    aget-object v5, v3, v2

    .line 1491
    iget v6, v5, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/2addr v6, v0

    if-nez v6, :cond_4a

    goto :goto_55

    .line 1493
    :cond_4a
    iget v6, v5, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/2addr v6, p1

    iput v6, v5, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    .line 1494
    invoke-virtual {v5}, Lorg/eclipse/jgit/revwalk/RevCommit;->reset()V

    .line 1495
    invoke-virtual {v1, v5}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->add(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    :goto_55
    add-int/lit8 v2, v2, 0x1

    goto :goto_3f

    .line 1476
    :cond_58
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 1477
    iget v4, v3, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/2addr v4, v0

    if-nez v4, :cond_64

    goto :goto_14

    .line 1479
    :cond_64
    iget v4, v3, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/2addr v4, p1

    iput v4, v3, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    .line 1480
    invoke-virtual {v3}, Lorg/eclipse/jgit/revwalk/RevCommit;->reset()V

    .line 1481
    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->add(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    goto :goto_14
.end method

.method public final resetRetain(Lorg/eclipse/jgit/revwalk/RevFlagSet;)V
    .registers 2

    .line 1434
    iget p1, p1, Lorg/eclipse/jgit/revwalk/RevFlagSet;->mask:I

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->reset(I)V

    return-void
.end method

.method public final varargs resetRetain([Lorg/eclipse/jgit/revwalk/RevFlag;)V
    .registers 6

    .line 1453
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-lt v1, v0, :cond_9

    .line 1455
    invoke-virtual {p0, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->reset(I)V

    return-void

    .line 1453
    :cond_9
    aget-object v3, p1, v1

    .line 1454
    iget v3, v3, Lorg/eclipse/jgit/revwalk/RevFlag;->mask:I

    or-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_3
.end method

.method public final retainOnReset(Ljava/util/Collection;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/revwalk/RevFlag;",
            ">;)V"
        }
    .end annotation

    .line 1372
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    :cond_b
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/revwalk/RevFlag;

    .line 1373
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->retainOnReset(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    goto :goto_4
.end method

.method public final retainOnReset(Lorg/eclipse/jgit/revwalk/RevFlag;)V
    .registers 6

    .line 1350
    iget v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->freeFlags:I

    iget v1, p1, Lorg/eclipse/jgit/revwalk/RevFlag;->mask:I

    and-int/2addr v0, v1

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_2b

    .line 1352
    iget-object v0, p1, Lorg/eclipse/jgit/revwalk/RevFlag;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    if-ne v0, p0, :cond_15

    .line 1354
    iget v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->retainOnReset:I

    iget p1, p1, Lorg/eclipse/jgit/revwalk/RevFlag;->mask:I

    or-int/2addr p1, v0

    iput p1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->retainOnReset:I

    return-void

    .line 1353
    :cond_15
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->flagNotFromThis:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    iget-object p1, p1, Lorg/eclipse/jgit/revwalk/RevFlag;->name:Ljava/lang/String;

    aput-object p1, v2, v1

    invoke-static {v3, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1351
    :cond_2b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->flagIsDisposed:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    iget-object p1, p1, Lorg/eclipse/jgit/revwalk/RevFlag;->name:Ljava/lang/String;

    aput-object p1, v2, v1

    invoke-static {v3, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setFirstParent(Z)V
    .registers 3

    .line 824
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/RevWalk;->assertNotStarted()V

    .line 825
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/RevWalk;->assertNoCommitsMarkedStart()V

    .line 826
    iput-boolean p1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->firstParent:Z

    .line 827
    new-instance p1, Lorg/eclipse/jgit/revwalk/DateRevQueue;

    iget-boolean v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->firstParent:Z

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/revwalk/DateRevQueue;-><init>(Z)V

    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->queue:Lorg/eclipse/jgit/revwalk/AbstractRevQueue;

    .line 828
    new-instance p1, Lorg/eclipse/jgit/revwalk/StartGenerator;

    invoke-direct {p1, p0}, Lorg/eclipse/jgit/revwalk/StartGenerator;-><init>(Lorg/eclipse/jgit/revwalk/RevWalk;)V

    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->pending:Lorg/eclipse/jgit/revwalk/Generator;

    return-void
.end method

.method public setRetainBody(Z)V
    .registers 2

    .line 799
    iput-boolean p1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->retainBody:Z

    return-void
.end method

.method public setRevFilter(Lorg/eclipse/jgit/revwalk/filter/RevFilter;)V
    .registers 2

    .line 702
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/RevWalk;->assertNotStarted()V

    if-eqz p1, :cond_6

    goto :goto_8

    .line 703
    :cond_6
    sget-object p1, Lorg/eclipse/jgit/revwalk/filter/RevFilter;->ALL:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    :goto_8
    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->filter:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    return-void
.end method

.method public setRewriteParents(Z)V
    .registers 2

    .line 762
    iput-boolean p1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->rewriteParents:Z

    return-void
.end method

.method public setTreeFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V
    .registers 2

    .line 743
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/RevWalk;->assertNotStarted()V

    if-eqz p1, :cond_6

    goto :goto_8

    .line 744
    :cond_6
    sget-object p1, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->ALL:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    :goto_8
    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->treeFilter:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    return-void
.end method

.method public sort(Lorg/eclipse/jgit/revwalk/RevSort;)V
    .registers 3

    .line 636
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/RevWalk;->assertNotStarted()V

    .line 637
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->sorting:Ljava/util/EnumSet;

    invoke-virtual {v0}, Ljava/util/EnumSet;->clear()V

    .line 638
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->sorting:Ljava/util/EnumSet;

    invoke-virtual {v0, p1}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public sort(Lorg/eclipse/jgit/revwalk/RevSort;Z)V
    .registers 3

    .line 657
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/RevWalk;->assertNotStarted()V

    if-eqz p2, :cond_b

    .line 659
    iget-object p2, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->sorting:Ljava/util/EnumSet;

    invoke-virtual {p2, p1}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    goto :goto_10

    .line 661
    :cond_b
    iget-object p2, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->sorting:Ljava/util/EnumSet;

    invoke-virtual {p2, p1}, Ljava/util/EnumSet;->remove(Ljava/lang/Object;)Z

    .line 663
    :goto_10
    iget-object p1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->sorting:Ljava/util/EnumSet;

    invoke-virtual {p1}, Ljava/util/EnumSet;->size()I

    move-result p1

    const/4 p2, 0x1

    if-le p1, p2, :cond_21

    .line 664
    iget-object p1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->sorting:Ljava/util/EnumSet;

    sget-object p2, Lorg/eclipse/jgit/revwalk/RevSort;->NONE:Lorg/eclipse/jgit/revwalk/RevSort;

    invoke-virtual {p1, p2}, Ljava/util/EnumSet;->remove(Ljava/lang/Object;)Z

    goto :goto_30

    .line 665
    :cond_21
    iget-object p1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->sorting:Ljava/util/EnumSet;

    invoke-virtual {p1}, Ljava/util/EnumSet;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_30

    .line 666
    iget-object p1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->sorting:Ljava/util/EnumSet;

    sget-object p2, Lorg/eclipse/jgit/revwalk/RevSort;->NONE:Lorg/eclipse/jgit/revwalk/RevSort;

    invoke-virtual {p1, p2}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    :cond_30
    :goto_30
    return-void
.end method

.method public toObjectWalkWithSameObjects()Lorg/eclipse/jgit/revwalk/ObjectWalk;
    .registers 3

    .line 1626
    new-instance v0, Lorg/eclipse/jgit/revwalk/ObjectWalk;

    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;)V

    .line 1628
    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->objects:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    iput-object v1, v0, Lorg/eclipse/jgit/revwalk/RevWalk;->objects:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    .line 1629
    iget v1, p0, Lorg/eclipse/jgit/revwalk/RevWalk;->freeFlags:I

    iput v1, v0, Lorg/eclipse/jgit/revwalk/RevWalk;->freeFlags:I

    return-object v0
.end method

###### Class org.eclipse.jgit.revwalk.RevWalk.AnonymousClass1 (org.eclipse.jgit.revwalk.RevWalk$1)
.class Lorg/eclipse/jgit/revwalk/RevWalk$1;
.super Ljava/lang/Object;
.source "RevWalk.java"

# interfaces
.implements Lorg/eclipse/jgit/revwalk/AsyncRevObjectQueue;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Ljava/lang/Iterable;Z)Lorg/eclipse/jgit/revwalk/AsyncRevObjectQueue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/revwalk/RevWalk;

.field private final synthetic val$objItr:Ljava/util/Iterator;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/revwalk/RevWalk;Ljava/util/Iterator;)V
    .registers 3

    .line 1160
    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/RevWalk$1;->this$0:Lorg/eclipse/jgit/revwalk/RevWalk;

    iput-object p2, p0, Lorg/eclipse/jgit/revwalk/RevWalk$1;->val$objItr:Ljava/util/Iterator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public cancel(Z)Z
    .registers 2

    const/4 p1, 0x1

    return p1
.end method

.method public next()Lorg/eclipse/jgit/revwalk/RevObject;
    .registers 2

    .line 1163
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk$1;->val$objItr:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk$1;->val$objItr:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/revwalk/RevObject;

    goto :goto_12

    :cond_11
    const/4 v0, 0x0

    :goto_12
    return-object v0
.end method

.method public release()V
    .registers 1

    return-void
.end method

###### Class org.eclipse.jgit.revwalk.RevWalk.AnonymousClass2 (org.eclipse.jgit.revwalk.RevWalk$2)
.class Lorg/eclipse/jgit/revwalk/RevWalk$2;
.super Ljava/lang/Object;
.source "RevWalk.java"

# interfaces
.implements Lorg/eclipse/jgit/revwalk/AsyncRevObjectQueue;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Ljava/lang/Iterable;Z)Lorg/eclipse/jgit/revwalk/AsyncRevObjectQueue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/revwalk/RevWalk;

.field private final synthetic val$lItr:Lorg/eclipse/jgit/lib/AsyncObjectLoaderQueue;

.field private final synthetic val$objItr:Ljava/util/Iterator;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/revwalk/RevWalk;Ljava/util/Iterator;Lorg/eclipse/jgit/lib/AsyncObjectLoaderQueue;)V
    .registers 4

    .line 1179
    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/RevWalk$2;->this$0:Lorg/eclipse/jgit/revwalk/RevWalk;

    iput-object p2, p0, Lorg/eclipse/jgit/revwalk/RevWalk$2;->val$objItr:Ljava/util/Iterator;

    iput-object p3, p0, Lorg/eclipse/jgit/revwalk/RevWalk$2;->val$lItr:Lorg/eclipse/jgit/lib/AsyncObjectLoaderQueue;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public cancel(Z)Z
    .registers 3

    .line 1206
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk$2;->val$lItr:Lorg/eclipse/jgit/lib/AsyncObjectLoaderQueue;

    invoke-interface {v0, p1}, Lorg/eclipse/jgit/lib/AsyncObjectLoaderQueue;->cancel(Z)Z

    move-result p1

    return p1
.end method

.method public next()Lorg/eclipse/jgit/revwalk/RevObject;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 1183
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk$2;->val$objItr:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 1184
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk$2;->val$objItr:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/revwalk/RevObject;

    return-object v0

    .line 1185
    :cond_11
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk$2;->val$lItr:Lorg/eclipse/jgit/lib/AsyncObjectLoaderQueue;

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/AsyncObjectLoaderQueue;->next()Z

    move-result v0

    if-nez v0, :cond_1b

    const/4 v0, 0x0

    return-object v0

    .line 1188
    :cond_1b
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk$2;->val$lItr:Lorg/eclipse/jgit/lib/AsyncObjectLoaderQueue;

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/AsyncObjectLoaderQueue;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    .line 1189
    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/RevWalk$2;->val$lItr:Lorg/eclipse/jgit/lib/AsyncObjectLoaderQueue;

    invoke-interface {v1}, Lorg/eclipse/jgit/lib/AsyncObjectLoaderQueue;->open()Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v1

    .line 1190
    iget-object v2, p0, Lorg/eclipse/jgit/revwalk/RevWalk$2;->this$0:Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v2, v2, Lorg/eclipse/jgit/revwalk/RevWalk;->objects:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->get(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/revwalk/RevObject;

    if-nez v2, :cond_3a

    .line 1192
    iget-object v2, p0, Lorg/eclipse/jgit/revwalk/RevWalk$2;->this$0:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-static {v2, v0, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->access$0(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectLoader;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v2

    goto :goto_62

    .line 1193
    :cond_3a
    instance-of v0, v2, Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz v0, :cond_4b

    .line 1194
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectLoader;->getCachedBytes()[B

    move-result-object v0

    .line 1195
    move-object v1, v2

    check-cast v1, Lorg/eclipse/jgit/revwalk/RevCommit;

    iget-object v3, p0, Lorg/eclipse/jgit/revwalk/RevWalk$2;->this$0:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v1, v3, v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->parseCanonical(Lorg/eclipse/jgit/revwalk/RevWalk;[B)V

    goto :goto_62

    .line 1196
    :cond_4b
    instance-of v0, v2, Lorg/eclipse/jgit/revwalk/RevTag;

    if-eqz v0, :cond_5c

    .line 1197
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectLoader;->getCachedBytes()[B

    move-result-object v0

    .line 1198
    move-object v1, v2

    check-cast v1, Lorg/eclipse/jgit/revwalk/RevTag;

    iget-object v3, p0, Lorg/eclipse/jgit/revwalk/RevWalk$2;->this$0:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v1, v3, v0}, Lorg/eclipse/jgit/revwalk/RevTag;->parseCanonical(Lorg/eclipse/jgit/revwalk/RevWalk;[B)V

    goto :goto_62

    .line 1200
    :cond_5c
    iget v0, v2, Lorg/eclipse/jgit/revwalk/RevObject;->flags:I

    or-int/lit8 v0, v0, 0x1

    iput v0, v2, Lorg/eclipse/jgit/revwalk/RevObject;->flags:I

    :goto_62
    return-object v2
.end method

.method public release()V
    .registers 2

    .line 1211
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk$2;->val$lItr:Lorg/eclipse/jgit/lib/AsyncObjectLoaderQueue;

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/AsyncObjectLoaderQueue;->release()V

    return-void
.end method

###### Class org.eclipse.jgit.revwalk.RevWalk.AnonymousClass3 (org.eclipse.jgit.revwalk.RevWalk$3)
.class Lorg/eclipse/jgit/revwalk/RevWalk$3;
.super Ljava/lang/Object;
.source "RevWalk.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/revwalk/RevWalk;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Lorg/eclipse/jgit/revwalk/RevCommit;",
        ">;"
    }
.end annotation


# instance fields
.field next:Lorg/eclipse/jgit/revwalk/RevCommit;

.field final synthetic this$0:Lorg/eclipse/jgit/revwalk/RevWalk;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/RevCommit;)V
    .registers 3

    .line 1562
    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/RevWalk$3;->this$0:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1563
    iput-object p2, p0, Lorg/eclipse/jgit/revwalk/RevWalk$3;->next:Lorg/eclipse/jgit/revwalk/RevCommit;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 2

    .line 1567
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk$3;->next:Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/RevWalk$3;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    return-object v0
.end method

.method public next()Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 3

    .line 1572
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevWalk$3;->next:Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 1573
    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/RevWalk$3;->this$0:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-static {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->access$1(Lorg/eclipse/jgit/revwalk/RevWalk;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v1

    iput-object v1, p0, Lorg/eclipse/jgit/revwalk/RevWalk$3;->next:Lorg/eclipse/jgit/revwalk/RevCommit;

    return-object v0
.end method

.method public remove()V
    .registers 2

    .line 1579
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

###### Class org.eclipse.jgit.revwalk.RevWalk.GetMergedIntoStrategy (org.eclipse.jgit.revwalk.RevWalk$GetMergedIntoStrategy)
.class final enum Lorg/eclipse/jgit/revwalk/RevWalk$GetMergedIntoStrategy;
.super Ljava/lang/Enum;
.source "RevWalk.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/revwalk/RevWalk;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "GetMergedIntoStrategy"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/revwalk/RevWalk$GetMergedIntoStrategy;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/revwalk/RevWalk$GetMergedIntoStrategy;

.field public static final enum EVALUATE_ALL:Lorg/eclipse/jgit/revwalk/RevWalk$GetMergedIntoStrategy;

.field public static final enum RETURN_ON_FIRST_FOUND:Lorg/eclipse/jgit/revwalk/RevWalk$GetMergedIntoStrategy;

.field public static final enum RETURN_ON_FIRST_NOT_FOUND:Lorg/eclipse/jgit/revwalk/RevWalk$GetMergedIntoStrategy;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 188
    new-instance v0, Lorg/eclipse/jgit/revwalk/RevWalk$GetMergedIntoStrategy;

    const-string v1, "RETURN_ON_FIRST_FOUND"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/revwalk/RevWalk$GetMergedIntoStrategy;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/eclipse/jgit/revwalk/RevWalk$GetMergedIntoStrategy;->RETURN_ON_FIRST_FOUND:Lorg/eclipse/jgit/revwalk/RevWalk$GetMergedIntoStrategy;

    .line 189
    new-instance v1, Lorg/eclipse/jgit/revwalk/RevWalk$GetMergedIntoStrategy;

    const-string v3, "RETURN_ON_FIRST_NOT_FOUND"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/revwalk/RevWalk$GetMergedIntoStrategy;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lorg/eclipse/jgit/revwalk/RevWalk$GetMergedIntoStrategy;->RETURN_ON_FIRST_NOT_FOUND:Lorg/eclipse/jgit/revwalk/RevWalk$GetMergedIntoStrategy;

    .line 190
    new-instance v3, Lorg/eclipse/jgit/revwalk/RevWalk$GetMergedIntoStrategy;

    const-string v5, "EVALUATE_ALL"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/revwalk/RevWalk$GetMergedIntoStrategy;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lorg/eclipse/jgit/revwalk/RevWalk$GetMergedIntoStrategy;->EVALUATE_ALL:Lorg/eclipse/jgit/revwalk/RevWalk$GetMergedIntoStrategy;

    const/4 v5, 0x3

    new-array v5, v5, [Lorg/eclipse/jgit/revwalk/RevWalk$GetMergedIntoStrategy;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    .line 187
    sput-object v5, Lorg/eclipse/jgit/revwalk/RevWalk$GetMergedIntoStrategy;->ENUM$VALUES:[Lorg/eclipse/jgit/revwalk/RevWalk$GetMergedIntoStrategy;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 187
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/revwalk/RevWalk$GetMergedIntoStrategy;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/revwalk/RevWalk$GetMergedIntoStrategy;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/revwalk/RevWalk$GetMergedIntoStrategy;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/revwalk/RevWalk$GetMergedIntoStrategy;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/revwalk/RevWalk$GetMergedIntoStrategy;->ENUM$VALUES:[Lorg/eclipse/jgit/revwalk/RevWalk$GetMergedIntoStrategy;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/revwalk/RevWalk$GetMergedIntoStrategy;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
