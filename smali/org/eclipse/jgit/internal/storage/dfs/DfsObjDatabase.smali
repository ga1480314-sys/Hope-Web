###### Class org.eclipse.jgit.internal.storage.dfs.DfsObjDatabase (org.eclipse.jgit.internal.storage.dfs.DfsObjDatabase)
.class public abstract Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;
.super Lorg/eclipse/jgit/lib/ObjectDatabase;
.source "DfsObjDatabase.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;,
        Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackListImpl;,
        Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;
    }
.end annotation


# static fields
.field private static final NO_PACKS:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;


# instance fields
.field private packComparator:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;",
            ">;"
        }
    .end annotation
.end field

.field private final packList:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;",
            ">;"
        }
    .end annotation
.end field

.field private readerOptions:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;

.field private final repository:Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 41
    new-instance v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$1;

    const/4 v1, 0x0

    new-array v2, v1, [Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    new-array v1, v1, [Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;

    invoke-direct {v0, v2, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$1;-><init>([Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;[Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;)V

    sput-object v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->NO_PACKS:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;

    return-void
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;)V
    .registers 4

    .line 212
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/ObjectDatabase;-><init>()V

    .line 214
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->repository:Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;

    .line 215
    new-instance p1, Ljava/util/concurrent/atomic/AtomicReference;

    sget-object v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->NO_PACKS:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->packList:Ljava/util/concurrent/atomic/AtomicReference;

    .line 216
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->readerOptions:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;

    .line 217
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->objectLookupComparator()Ljava/util/Comparator;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->packComparator:Ljava/util/Comparator;

    return-void
.end method

.method private static packMap(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;)Ljava/util/Map;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;",
            ")",
            "Ljava/util/Map<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;",
            ">;"
        }
    .end annotation

    .line 623
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 624
    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;->packs:[Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    array-length v1, p0

    const/4 v2, 0x0

    :goto_9
    if-lt v2, v1, :cond_c

    return-object v0

    :cond_c
    aget-object v3, p0, v2

    .line 625
    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->invalid()Z

    move-result v4

    if-nez v4, :cond_19

    .line 626
    iget-object v4, v3, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->desc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    invoke-interface {v0, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_19
    add-int/lit8 v2, v2, 0x1

    goto :goto_9
.end method

.method private static reftableMap(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;)Ljava/util/Map;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;",
            ")",
            "Ljava/util/Map<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;",
            ">;"
        }
    .end annotation

    .line 633
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 634
    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;->reftables:[Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;

    array-length v1, p0

    const/4 v2, 0x0

    :goto_9
    if-lt v2, v1, :cond_c

    return-object v0

    :cond_c
    aget-object v3, p0, v2

    .line 635
    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;->invalid()Z

    move-result v4

    if-nez v4, :cond_19

    .line 636
    iget-object v4, v3, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;->desc:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    invoke-interface {v0, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_19
    add-int/lit8 v2, v2, 0x1

    goto :goto_9
.end method

.method private scanPacksImpl(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;)Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 582
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;->getInstance()Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;

    move-result-object v0

    .line 583
    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->packMap(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;)Ljava/util/Map;

    move-result-object v1

    .line 584
    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->reftableMap(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;)Ljava/util/Map;

    move-result-object v2

    .line 586
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->listPacks()Ljava/util/List;

    move-result-object v3

    .line 587
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->packComparator:Ljava/util/Comparator;

    invoke-static {v3, v4}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 589
    new-instance v4, Ljava/util/ArrayList;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    .line 590
    new-instance v5, Ljava/util/ArrayList;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    .line 592
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v6, 0x0

    move v7, v6

    :cond_2d
    :goto_2d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-nez v8, :cond_6e

    .line 610
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4b

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4b

    .line 611
    new-instance p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackListImpl;

    sget-object v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->NO_PACKS:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;

    iget-object v1, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;->packs:[Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;->reftables:[Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;

    invoke-direct {p1, v1, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackListImpl;-><init>([Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;[Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;)V

    return-object p1

    :cond_4b
    if-nez v7, :cond_51

    .line 613
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;->clearDirty()V

    return-object p1

    .line 616
    :cond_51
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->reftableComparator()Ljava/util/Comparator;

    move-result-object p1

    invoke-static {v5, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 617
    new-instance p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackListImpl;

    new-array v0, v6, [Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    .line 618
    invoke-interface {v4, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    new-array v1, v6, [Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;

    .line 619
    invoke-interface {v5, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;

    .line 617
    invoke-direct {p1, v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackListImpl;-><init>([Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;[Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;)V

    return-object p1

    .line 592
    :cond_6e
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    .line 593
    invoke-interface {v1, v8}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    const/4 v10, 0x1

    if-eqz v9, :cond_81

    .line 595
    invoke-interface {v4, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_92

    .line 596
    :cond_81
    sget-object v9, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v8, v9}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->hasFileExt(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Z

    move-result v9

    if-eqz v9, :cond_92

    .line 597
    new-instance v7, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    invoke-direct {v7, v0, v8}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;)V

    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v7, v10

    .line 601
    :cond_92
    :goto_92
    invoke-interface {v2, v8}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;

    if-eqz v9, :cond_9e

    .line 603
    invoke-interface {v5, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2d

    .line 604
    :cond_9e
    sget-object v9, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->REFTABLE:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v8, v9}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->hasFileExt(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Z

    move-result v9

    if-eqz v9, :cond_2d

    .line 605
    new-instance v7, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;

    invoke-direct {v7, v0, v8}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsBlockCache;Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;)V

    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v7, v10

    goto/16 :goto_2d
.end method


# virtual methods
.method addPack(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 510
    :cond_0
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->packList:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;

    .line 511
    sget-object v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->NO_PACKS:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_29

    .line 517
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->scanPacks(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;)Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;

    move-result-object v1

    .line 522
    iget-object v3, v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;->packs:[Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    array-length v4, v3

    move v0, v2

    :goto_15
    if-lt v0, v4, :cond_19

    move-object v0, v1

    goto :goto_29

    :cond_19
    aget-object v5, v3, v0

    .line 523
    iget-object v5, v5, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->key:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    iget-object v6, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->key:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    invoke-virtual {v5, v6}, Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_26

    return-void

    :cond_26
    add-int/lit8 v0, v0, 0x1

    goto :goto_15

    .line 529
    :cond_29
    :goto_29
    iget-object v1, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;->packs:[Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    array-length v1, v1

    const/4 v3, 0x1

    add-int/2addr v1, v3

    new-array v1, v1, [Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    .line 530
    aput-object p1, v1, v2

    .line 531
    iget-object v4, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;->packs:[Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    iget-object v5, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;->packs:[Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    array-length v5, v5

    invoke-static {v4, v2, v1, v3, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 532
    new-instance v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackListImpl;

    iget-object v3, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;->reftables:[Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;

    invoke-direct {v2, v1, v3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackListImpl;-><init>([Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;[Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;)V

    .line 533
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->packList:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {v1, v0, v2}, Landroidx/lifecycle/LifecycleKt$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void
.end method

.method addReftable(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;Ljava/util/Set;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 540
    :cond_0
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->packList:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;

    .line 541
    sget-object v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->NO_PACKS:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_29

    .line 542
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->scanPacks(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;)Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;

    move-result-object v1

    .line 543
    iget-object v3, v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;->reftables:[Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;

    array-length v4, v3

    move v0, v2

    :goto_15
    if-lt v0, v4, :cond_19

    move-object v0, v1

    goto :goto_29

    :cond_19
    aget-object v5, v3, v0

    .line 544
    invoke-virtual {v5}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;->getPackDescription()Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    move-result-object v5

    invoke-virtual {v5, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_26

    return-void

    :cond_26
    add-int/lit8 v0, v0, 0x1

    goto :goto_15

    .line 550
    :cond_29
    :goto_29
    new-instance v1, Ljava/util/ArrayList;

    iget-object v3, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;->reftables:[Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;

    array-length v3, v3

    add-int/lit8 v3, v3, 0x1

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 551
    iget-object v3, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;->reftables:[Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;

    array-length v4, v3

    move v5, v2

    :goto_37
    if-lt v5, v4, :cond_59

    .line 556
    new-instance v3, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;

    invoke-direct {v3, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;)V

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 557
    new-instance v3, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackListImpl;

    iget-object v4, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;->packs:[Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    new-array v2, v2, [Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;

    invoke-interface {v1, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;

    invoke-direct {v3, v4, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackListImpl;-><init>([Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;[Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;)V

    .line 558
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->packList:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {v1, v0, v3}, Landroidx/lifecycle/LifecycleKt$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 551
    :cond_59
    aget-object v6, v3, v5

    .line 552
    invoke-virtual {v6}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;->getPackDescription()Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    move-result-object v7

    invoke-interface {p2, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_68

    .line 553
    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_68
    add-int/lit8 v5, v5, 0x1

    goto :goto_37
.end method

.method protected clearCache()V
    .registers 3

    .line 657
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->packList:Ljava/util/concurrent/atomic/AtomicReference;

    sget-object v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->NO_PACKS:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    return-void
.end method

.method public close()V
    .registers 3

    .line 663
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->packList:Ljava/util/concurrent/atomic/AtomicReference;

    sget-object v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->NO_PACKS:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    return-void
.end method

.method protected commitPack(Ljava/util/Collection;Ljava/util/Collection;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;",
            ">;",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 422
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->commitPackImpl(Ljava/util/Collection;Ljava/util/Collection;)V

    .line 423
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->getRepository()Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;

    move-result-object p1

    new-instance p2, Lorg/eclipse/jgit/internal/storage/dfs/DfsPacksChangedEvent;

    invoke-direct {p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPacksChangedEvent;-><init>()V

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;->fireEvent(Lorg/eclipse/jgit/events/RepositoryEvent;)V

    return-void
.end method

.method protected abstract commitPackImpl(Ljava/util/Collection;Ljava/util/Collection;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;",
            ">;",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public getCurrentPackList()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;
    .registers 2

    .line 330
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->packList:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;

    return-object v0
.end method

.method public getCurrentPacks()[Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;
    .registers 2

    .line 309
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->getCurrentPackList()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;->packs:[Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    return-object v0
.end method

.method public getCurrentReftables()[Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;
    .registers 2

    .line 319
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->getCurrentPackList()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;->reftables:[Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;

    return-object v0
.end method

.method public getPackList()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 290
    sget-object v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->NO_PACKS:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->scanPacks(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;)Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;

    move-result-object v0

    return-object v0
.end method

.method public getPacks()[Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 265
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->getPackList()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;->packs:[Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    return-object v0
.end method

.method public getReaderOptions()Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;
    .registers 2

    .line 226
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->readerOptions:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;

    return-object v0
.end method

.method public getReftables()[Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 277
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->getPackList()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;->reftables:[Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;

    return-object v0
.end method

.method protected getRepository()Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;
    .registers 2

    .line 299
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->repository:Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;

    return-object v0
.end method

.method public has(Lorg/eclipse/jgit/lib/AnyObjectId;Z)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 349
    :try_start_1
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->newReader()Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    move-result-object v1
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_1a

    .line 350
    :try_start_5
    invoke-virtual {v1, p2}, Lorg/eclipse/jgit/lib/ObjectReader;->setAvoidUnreachableObjects(Z)V

    .line 351
    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/lib/ObjectReader;->has(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1
    :try_end_c
    .catchall {:try_start_5 .. :try_end_c} :catchall_12

    if-eqz v1, :cond_11

    .line 352
    :try_start_e
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V

    :cond_11
    return p1

    :catchall_12
    move-exception p1

    move-object v0, p1

    if-eqz v1, :cond_19

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V

    :cond_19
    throw v0
    :try_end_1a
    .catchall {:try_start_e .. :try_end_1a} :catchall_1a

    :catchall_1a
    move-exception p1

    if-eqz v0, :cond_23

    if-eq v0, p1, :cond_22

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_22
    move-object p1, v0

    :cond_23
    throw p1
.end method

.method protected abstract listPacks()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public newInserter()Lorg/eclipse/jgit/lib/ObjectInserter;
    .registers 2

    .line 253
    new-instance v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsInserter;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;)V

    return-object v0
.end method

.method protected abstract newPack(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method protected newPack(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;J)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 390
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->newPack(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    move-result-object p1

    .line 391
    invoke-virtual {p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->setEstimatedPackSize(J)Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    return-object p1
.end method

.method public newReader()Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;
    .registers 2

    .line 247
    new-instance v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;)V

    return-object v0
.end method

.method public bridge synthetic newReader()Lorg/eclipse/jgit/lib/ObjectReader;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->newReader()Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    move-result-object v0

    return-object v0
.end method

.method protected abstract openFile(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/dfs/ReadableChannel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;,
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method protected reftableComparator()Ljava/util/Comparator;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Comparator<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;",
            ">;"
        }
    .end annotation

    .line 649
    new-instance v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$$ExternalSyntheticLambda0;-><init>()V

    .line 650
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->reftableComparator()Ljava/util/Comparator;

    move-result-object v1

    .line 648
    invoke-static {v0, v1}, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;Ljava/util/Comparator;)Ljava/util/Comparator;

    move-result-object v0

    return-object v0
.end method

.method protected abstract rollbackPack(Ljava/util/Collection;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;",
            ">;)V"
        }
    .end annotation
.end method

.method scanPacks(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;)Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 563
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->packList:Ljava/util/concurrent/atomic/AtomicReference;

    monitor-enter v0

    .line 565
    :cond_3
    :try_start_3
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->packList:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;

    if-eq v1, p1, :cond_f

    .line 570
    monitor-exit v0

    return-object v1

    .line 572
    :cond_f
    invoke-direct {p0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->scanPacksImpl(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;)Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;

    move-result-object v2

    if-ne v2, v1, :cond_17

    .line 574
    monitor-exit v0

    return-object v2

    .line 575
    :cond_17
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->packList:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {v3, v1, v2}, Landroidx/lifecycle/LifecycleKt$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 563
    monitor-exit v0
    :try_end_20
    .catchall {:try_start_3 .. :try_end_20} :catchall_2d

    .line 577
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->getRepository()Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;

    move-result-object p1

    new-instance v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPacksChangedEvent;

    invoke-direct {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPacksChangedEvent;-><init>()V

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;->fireEvent(Lorg/eclipse/jgit/events/RepositoryEvent;)V

    return-object v2

    :catchall_2d
    move-exception p1

    .line 563
    :try_start_2e
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_2e .. :try_end_2f} :catchall_2d

    throw p1
.end method

.method public setPackComparator(Ljava/util/Comparator;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;",
            ">;)V"
        }
    .end annotation

    .line 241
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->packComparator:Ljava/util/Comparator;

    return-void
.end method

.method protected abstract writeFile(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/dfs/DfsOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.DfsObjDatabase.AnonymousClass1 (org.eclipse.jgit.internal.storage.dfs.DfsObjDatabase$1)
.class Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$1;
.super Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;
.source "DfsObjDatabase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>([Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;[Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;)V
    .registers 3

    .line 41
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;-><init>([Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;[Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;)V

    return-void
.end method


# virtual methods
.method clearDirty()V
    .registers 1

    return-void
.end method

.method dirty()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public markDirty()V
    .registers 1

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.DfsObjDatabase.PackList (org.eclipse.jgit.internal.storage.dfs.DfsObjDatabase$PackList)
.class public abstract Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;
.super Ljava/lang/Object;
.source "DfsObjDatabase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "PackList"
.end annotation


# instance fields
.field private lastModified:J

.field public final packs:[Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

.field public final reftables:[Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;


# direct methods
.method constructor <init>([Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;[Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;)V
    .registers 5

    .line 676
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 674
    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;->lastModified:J

    .line 677
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;->packs:[Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    .line 678
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;->reftables:[Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;

    return-void
.end method


# virtual methods
.method abstract clearDirty()V
.end method

.method abstract dirty()Z
.end method

.method public getLastModified()J
    .registers 8

    .line 683
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;->lastModified:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gez v0, :cond_22

    .line 685
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;->packs:[Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    array-length v1, v0

    const/4 v4, 0x0

    :goto_c
    if-lt v4, v1, :cond_11

    .line 688
    iput-wide v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;->lastModified:J

    goto :goto_22

    .line 685
    :cond_11
    aget-object v5, v0, v4

    .line 686
    invoke-virtual {v5}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->getPackDescription()Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    move-result-object v5

    invoke-virtual {v5}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getLastModified()J

    move-result-wide v5

    invoke-static {v2, v3, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    add-int/lit8 v4, v4, 0x1

    goto :goto_c

    .line 690
    :cond_22
    :goto_22
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;->lastModified:J

    return-wide v0
.end method

.method public abstract markDirty()V
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.DfsObjDatabase.PackListImpl (org.eclipse.jgit.internal.storage.dfs.DfsObjDatabase$PackListImpl)
.class final Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackListImpl;
.super Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;
.source "DfsObjDatabase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PackListImpl"
.end annotation


# instance fields
.field private volatile dirty:Z


# direct methods
.method constructor <init>([Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;[Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;)V
    .registers 3

    .line 710
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;-><init>([Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;[Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;)V

    return-void
.end method


# virtual methods
.method clearDirty()V
    .registers 2

    const/4 v0, 0x0

    .line 720
    iput-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackListImpl;->dirty:Z

    return-void
.end method

.method dirty()Z
    .registers 2

    .line 715
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackListImpl;->dirty:Z

    return v0
.end method

.method public markDirty()V
    .registers 2

    const/4 v0, 0x1

    .line 725
    iput-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackListImpl;->dirty:Z

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.DfsObjDatabase.PackSource (org.eclipse.jgit.internal.storage.dfs.DfsObjDatabase$PackSource)
.class public final enum Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;
.super Ljava/lang/Enum;
.source "DfsObjDatabase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "PackSource"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$ComparatorBuilder;,
        Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$PackSourceComparator;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum COMPACT:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

.field public static final DEFAULT_COMPARATOR:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;",
            ">;"
        }
    .end annotation
.end field

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

.field public static final enum GC:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

.field public static final enum GC_REST:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

.field public static final enum INSERT:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

.field public static final enum RECEIVE:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

.field public static final enum UNREACHABLE_GARBAGE:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;


# direct methods
.method static constructor <clinit>()V
    .registers 13

    .line 68
    new-instance v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    const-string v1, "INSERT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;-><init>(Ljava/lang/String;I)V

    .line 69
    sput-object v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->INSERT:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    .line 71
    new-instance v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    const-string v3, "RECEIVE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;-><init>(Ljava/lang/String;I)V

    .line 80
    sput-object v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->RECEIVE:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    .line 82
    new-instance v3, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    const-string v5, "COMPACT"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;-><init>(Ljava/lang/String;I)V

    .line 91
    sput-object v3, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->COMPACT:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    .line 93
    new-instance v5, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    const-string v7, "GC"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;-><init>(Ljava/lang/String;I)V

    .line 102
    sput-object v5, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->GC:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    .line 104
    new-instance v7, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    const-string v9, "GC_REST"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;-><init>(Ljava/lang/String;I)V

    .line 105
    sput-object v7, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->GC_REST:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    .line 107
    new-instance v9, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    const-string v11, "UNREACHABLE_GARBAGE"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;-><init>(Ljava/lang/String;I)V

    .line 114
    sput-object v9, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->UNREACHABLE_GARBAGE:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    const/4 v11, 0x6

    new-array v11, v11, [Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    aput-object v0, v11, v2

    aput-object v1, v11, v4

    aput-object v3, v11, v6

    aput-object v5, v11, v8

    aput-object v7, v11, v10

    aput-object v9, v11, v12

    sput-object v11, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->ENUM$VALUES:[Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    .line 124
    new-instance v8, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$ComparatorBuilder;

    invoke-direct {v8}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$ComparatorBuilder;-><init>()V

    new-array v6, v6, [Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    aput-object v0, v6, v2

    aput-object v1, v6, v4

    .line 125
    invoke-virtual {v8, v6}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$ComparatorBuilder;->add([Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;)Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$ComparatorBuilder;

    move-result-object v0

    new-array v1, v4, [Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    aput-object v3, v1, v2

    .line 126
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$ComparatorBuilder;->add([Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;)Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$ComparatorBuilder;

    move-result-object v0

    new-array v1, v4, [Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    aput-object v5, v1, v2

    .line 127
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$ComparatorBuilder;->add([Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;)Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$ComparatorBuilder;

    move-result-object v0

    new-array v1, v4, [Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    aput-object v7, v1, v2

    .line 128
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$ComparatorBuilder;->add([Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;)Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$ComparatorBuilder;

    move-result-object v0

    new-array v1, v4, [Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    aput-object v9, v1, v2

    .line 129
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$ComparatorBuilder;->add([Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;)Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$ComparatorBuilder;

    move-result-object v0

    .line 130
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$ComparatorBuilder;->build()Ljava/util/Comparator;

    move-result-object v0

    .line 123
    sput-object v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->DEFAULT_COMPARATOR:Ljava/util/Comparator;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 67
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->ENUM$VALUES:[Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.DfsObjDatabase.PackSource.ComparatorBuilder (org.eclipse.jgit.internal.storage.dfs.DfsObjDatabase$PackSource$ComparatorBuilder)
.class public Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$ComparatorBuilder;
.super Ljava/lang/Object;
.source "DfsObjDatabase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ComparatorBuilder"
.end annotation


# instance fields
.field private counter:I

.field private final ranks:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 136
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 137
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$ComparatorBuilder;->ranks:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public varargs add([Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;)Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$ComparatorBuilder;
    .registers 7

    .line 151
    array-length v0, p1

    const/4 v1, 0x0

    :goto_2
    if-lt v1, v0, :cond_b

    .line 154
    iget p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$ComparatorBuilder;->counter:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$ComparatorBuilder;->counter:I

    return-object p0

    .line 151
    :cond_b
    aget-object v2, p1, v1

    .line 152
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$ComparatorBuilder;->ranks:Ljava/util/Map;

    iget v4, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$ComparatorBuilder;->counter:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_2
.end method

.method public build()Ljava/util/Comparator;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Comparator<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;",
            ">;"
        }
    .end annotation

    .line 167
    new-instance v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$PackSourceComparator;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$ComparatorBuilder;->ranks:Ljava/util/Map;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$PackSourceComparator;-><init>(Ljava/util/Map;Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$PackSourceComparator;)V

    return-object v0
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.DfsObjDatabase.PackSource.PackSourceComparator (org.eclipse.jgit.internal.storage.dfs.DfsObjDatabase$PackSource$PackSourceComparator)
.class Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$PackSourceComparator;
.super Ljava/lang/Object;
.source "DfsObjDatabase.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PackSourceComparator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;",
        ">;"
    }
.end annotation


# instance fields
.field private final ranks:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Ljava/util/Map;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 174
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 175
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    .line 176
    new-instance v1, Ljava/util/HashSet;

    invoke-static {}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->values()[Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 175
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    .line 179
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0, p1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$PackSourceComparator;->ranks:Ljava/util/Map;

    return-void

    .line 177
    :cond_22
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method synthetic constructor <init>(Ljava/util/Map;Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$PackSourceComparator;)V
    .registers 3

    .line 174
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$PackSourceComparator;-><init>(Ljava/util/Map;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 1
    check-cast p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    check-cast p2, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$PackSourceComparator;->compare(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;)I

    move-result p1

    return p1
.end method

.method public compare(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;)I
    .registers 4

    .line 184
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$PackSourceComparator;->ranks:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$PackSourceComparator;->ranks:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p1, p2}, Ljava/lang/Integer;->compareTo(Ljava/lang/Integer;)I

    move-result p1

    return p1
.end method

.method synthetic lambda$0$org-eclipse-jgit-internal-storage-dfs-DfsObjDatabase$PackSource$PackSourceComparator(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;)Ljava/lang/String;
    .registers 4

    .line 190
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$PackSourceComparator;->ranks:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 189
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->values()[Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 190
    new-instance v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$PackSourceComparator$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$PackSourceComparator$$ExternalSyntheticLambda0;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$PackSourceComparator;)V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 191
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "{"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "}"

    const-string v3, ", "

    invoke-static {v3, v1, v2}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.DfsObjDatabase$PackSource$PackSourceComparator$$ExternalSyntheticLambda0 (org.eclipse.jgit.internal.storage.dfs.DfsObjDatabase$PackSource$PackSourceComparator$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$PackSourceComparator$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$PackSourceComparator;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$PackSourceComparator;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$PackSourceComparator$$ExternalSyntheticLambda0;->f$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$PackSourceComparator;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$PackSourceComparator$$ExternalSyntheticLambda0;->f$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$PackSourceComparator;

    check-cast p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource$PackSourceComparator;->lambda$0$org-eclipse-jgit-internal-storage-dfs-DfsObjDatabase$PackSource$PackSourceComparator(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.DfsObjDatabase$$ExternalSyntheticLambda0 (org.eclipse.jgit.internal.storage.dfs.DfsObjDatabase$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReftable;->getPackDescription()Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    move-result-object p1

    return-object p1
.end method
