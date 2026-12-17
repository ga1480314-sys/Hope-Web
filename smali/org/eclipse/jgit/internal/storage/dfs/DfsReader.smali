###### Class org.eclipse.jgit.internal.storage.dfs.DfsReader (org.eclipse.jgit.internal.storage.dfs.DfsReader)
.class public Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;
.super Lorg/eclipse/jgit/lib/ObjectReader;
.source "DfsReader.java"

# interfaces
.implements Lorg/eclipse/jgit/internal/storage/pack/ObjectReuseAsIs;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;
    }
.end annotation


# static fields
.field private static final FOUND_OBJECT_SORT:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject<",
            "*>;>;"
        }
    .end annotation
.end field

.field private static final MAX_RESOLVE_MATCHES:I = 0x100

.field private static final OFFSET_SORT:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;",
            ">;"
        }
    .end annotation
.end field

.field private static final PACK_SORT_FOR_REUSE:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private avoidUnreachable:Z

.field private baseCache:Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;

.field private block:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;

.field final db:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

.field private inf:Ljava/util/zip/Inflater;

.field private last:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

.field final stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

.field final tempId:[B


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 257
    new-instance v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->FOUND_OBJECT_SORT:Ljava/util/Comparator;

    .line 533
    new-instance v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$$ExternalSyntheticLambda1;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->OFFSET_SORT:Ljava/util/Comparator;

    .line 576
    new-instance v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackCompactor$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->reuseComparator()Ljava/util/Comparator;

    move-result-object v1

    .line 575
    invoke-static {v0, v1}, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;Ljava/util/Comparator;)Ljava/util/Comparator;

    move-result-object v0

    .line 574
    sput-object v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->PACK_SORT_FOR_REUSE:Ljava/util/Comparator;

    return-void
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;)V
    .registers 3

    .line 86
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/ObjectReader;-><init>()V

    const/16 v0, 0x14

    new-array v0, v0, [B

    .line 67
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->tempId:[B

    .line 72
    new-instance v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    invoke-direct {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    .line 87
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->db:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    .line 88
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->getReaderOptions()Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;->getStreamFileThreshold()I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->streamFileThreshold:I

    return-void
.end method

.method private static checkGarbagePacks(Ljava/lang/Iterable;)Z
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;",
            ">;)Z"
        }
    .end annotation

    .line 604
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_c

    const/4 p0, 0x0

    return p0

    :cond_c
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    .line 605
    check-cast v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;->isFound()Z

    move-result v0

    if-nez v0, :cond_4

    const/4 p0, 0x1

    return p0
.end method

.method private static checkType(Lorg/eclipse/jgit/lib/ObjectLoader;Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/ObjectLoader;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;
        }
    .end annotation

    const/4 v0, -0x1

    if-eq p2, v0, :cond_14

    .line 230
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectLoader;->getType()I

    move-result v0

    if-ne v0, p2, :cond_a

    goto :goto_14

    .line 231
    :cond_a
    new-instance p0, Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;-><init>(Lorg/eclipse/jgit/lib/ObjectId;I)V

    throw p0

    :cond_14
    :goto_14
    return-object p0
.end method

.method private findAll(Ljava/lang/Iterable;)Ljava/lang/Iterable;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">(",
            "Ljava/lang/Iterable<",
            "TT;>;)",
            "Ljava/lang/Iterable<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject<",
            "TT;>;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 288
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 289
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_5a

    .line 293
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->db:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->getPackList()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;

    move-result-object p1

    .line 294
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 295
    invoke-direct {p0, p1, v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->findAllImpl(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;Ljava/util/Collection;Ljava/util/List;)V

    .line 296
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_3b

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;->dirty()Z

    move-result v2

    if-eqz v2, :cond_3b

    .line 297
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    iget-wide v3, v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->scanPacks:J

    const-wide/16 v5, 0x1

    add-long/2addr v3, v5

    iput-wide v3, v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->scanPacks:J

    .line 298
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->db:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    invoke-virtual {v2, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->scanPacks(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;)Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;

    move-result-object p1

    invoke-direct {p0, p1, v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->findAllImpl(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;Ljava/util/Collection;Ljava/util/List;)V

    .line 300
    :cond_3b
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_4b

    .line 303
    sget-object p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->FOUND_OBJECT_SORT:Ljava/util/Comparator;

    invoke-static {v1, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v1

    .line 300
    :cond_4b
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/lib/ObjectId;

    .line 301
    new-instance v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;-><init>(Lorg/eclipse/jgit/lib/ObjectId;)V

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3f

    .line 289
    :cond_5a
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/lib/ObjectId;

    .line 290
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_9
.end method

.method private findAllFromPack(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;Ljava/lang/Iterable;Z)Ljava/util/List;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;",
            "Ljava/lang/Iterable<",
            "Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;",
            ">;Z)",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 615
    new-instance v0, Lorg/eclipse/jgit/util/BlockList;

    invoke-direct {v0}, Lorg/eclipse/jgit/util/BlockList;-><init>()V

    .line 616
    invoke-virtual {p1, p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->getPackIndex(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object v1

    .line 617
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_d
    :goto_d
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_14

    return-object v0

    :cond_14
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    .line 618
    check-cast v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;

    if-eqz p3, :cond_25

    .line 619
    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;->isFound()Z

    move-result v3

    if-eqz v3, :cond_25

    goto :goto_d

    .line 622
    :cond_25
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->findOffset(Lorg/eclipse/jgit/lib/AnyObjectId;)J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v5, v5, v3

    if-gez v5, :cond_d

    .line 623
    invoke-virtual {p1, v3, v4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->isCorrupt(J)Z

    move-result v5

    if-nez v5, :cond_d

    .line 624
    invoke-virtual {v2, v3, v4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;->setOffset(J)V

    .line 625
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d
.end method

.method private findAllImpl(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;Ljava/util/Collection;Ljava/util/List;)V
    .registers 25
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">(",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;",
            "Ljava/util/Collection<",
            "TT;>;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject<",
            "TT;>;>;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    .line 309
    iget-object v1, v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;->packs:[Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    .line 310
    array-length v3, v1

    if-nez v3, :cond_c

    return-void

    :cond_c
    const/4 v3, 0x0

    .line 314
    aget-object v4, v1, v3

    .line 316
    invoke-interface/range {p2 .. p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move v12, v3

    :goto_14
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_1d

    .line 352
    iput-object v4, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->last:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    return-void

    .line 317
    :cond_1d
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v15, v6

    check-cast v15, Lorg/eclipse/jgit/lib/ObjectId;

    .line 318
    invoke-direct {v0, v4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->skipGarbagePack(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;)Z

    move-result v6

    const-wide/16 v19, 0x0

    if-nez v6, :cond_44

    .line 320
    :try_start_2c
    invoke-virtual {v4, v0, v15}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->findOffset(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/lib/AnyObjectId;)J

    move-result-wide v10

    cmp-long v6, v19, v10

    if-gez v6, :cond_44

    .line 322
    new-instance v13, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;

    move-object v6, v13

    move-object v7, v15

    move v8, v12

    move-object v9, v4

    invoke-direct/range {v6 .. v11}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;-><init>(Lorg/eclipse/jgit/lib/ObjectId;ILorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;J)V

    invoke-interface {v2, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 323
    invoke-interface {v5}, Ljava/util/Iterator;->remove()V
    :try_end_43
    .catch Ljava/io/IOException; {:try_start_2c .. :try_end_43} :catch_44

    goto :goto_14

    :catch_44
    :cond_44
    move v6, v3

    .line 331
    :goto_45
    array-length v7, v1

    if-lt v6, v7, :cond_49

    goto :goto_14

    :cond_49
    if-ne v6, v12, :cond_4d

    :catch_4b
    :cond_4b
    :goto_4b
    move-object v9, v15

    goto :goto_72

    .line 334
    :cond_4d
    aget-object v7, v1, v6

    .line 335
    invoke-direct {v0, v7}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->skipGarbagePack(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;)Z

    move-result v8

    if-eqz v8, :cond_56

    goto :goto_4b

    .line 338
    :cond_56
    :try_start_56
    invoke-virtual {v7, v0, v15}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->findOffset(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/lib/AnyObjectId;)J

    move-result-wide v17

    cmp-long v8, v19, v17

    if-gez v8, :cond_4b

    .line 340
    new-instance v8, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;
    :try_end_60
    .catch Ljava/io/IOException; {:try_start_56 .. :try_end_60} :catch_4b

    move-object v13, v8

    move-object v14, v15

    move-object v9, v15

    move v15, v6

    move-object/from16 v16, v7

    :try_start_66
    invoke-direct/range {v13 .. v18}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;-><init>(Lorg/eclipse/jgit/lib/ObjectId;ILorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;J)V

    invoke-interface {v2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 341
    invoke-interface {v5}, Ljava/util/Iterator;->remove()V
    :try_end_6f
    .catch Ljava/io/IOException; {:try_start_66 .. :try_end_6f} :catch_72

    move v12, v6

    move-object v4, v7

    goto :goto_14

    :catch_72
    :goto_72
    add-int/lit8 v6, v6, 0x1

    move-object v15, v9

    goto :goto_45
.end method

.method private garbagePacksForSelectRepresentation()Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 593
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->db:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->getPacks()[Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    move-result-object v0

    .line 594
    new-instance v1, Ljava/util/ArrayList;

    array-length v2, v0

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 595
    array-length v2, v0

    const/4 v3, 0x0

    :goto_e
    if-lt v3, v2, :cond_11

    return-object v1

    :cond_11
    aget-object v4, v0, v3

    .line 596
    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->getPackDescription()Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    move-result-object v5

    invoke-virtual {v5}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getPackSource()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    move-result-object v5

    sget-object v6, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->UNREACHABLE_GARBAGE:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    if-ne v5, v6, :cond_22

    .line 597
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_22
    add-int/lit8 v3, v3, 0x1

    goto :goto_e
.end method

.method private getObjectSizeImpl(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;Lorg/eclipse/jgit/lib/AnyObjectId;)J
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 514
    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;->packs:[Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    array-length v0, p1

    const/4 v1, 0x0

    :goto_4
    if-lt v1, v0, :cond_9

    const-wide/16 p1, -0x1

    return-wide p1

    :cond_9
    aget-object v2, p1, v1

    .line 515
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->last:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    if-eq v2, v3, :cond_23

    invoke-direct {p0, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->skipGarbagePack(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;)Z

    move-result v3

    if-eqz v3, :cond_16

    goto :goto_23

    .line 518
    :cond_16
    invoke-virtual {v2, p0, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->getObjectSize(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/lib/AnyObjectId;)J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v5, v5, v3

    if-gtz v5, :cond_23

    .line 520
    iput-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->last:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    return-wide v3

    :cond_23
    :goto_23
    add-int/lit8 v1, v1, 0x1

    goto :goto_4
.end method

.method private hasImpl(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 185
    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;->packs:[Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_5
    if-lt v2, v0, :cond_8

    return v1

    :cond_8
    aget-object v3, p1, v2

    .line 186
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->last:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    if-eq v3, v4, :cond_1f

    invoke-direct {p0, v3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->skipGarbagePack(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;)Z

    move-result v4

    if-eqz v4, :cond_15

    goto :goto_1f

    .line 188
    :cond_15
    invoke-virtual {v3, p0, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->hasObject(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v4

    if-eqz v4, :cond_1f

    .line 189
    iput-object v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->last:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    const/4 p1, 0x1

    return p1

    :cond_1f
    :goto_1f
    add-int/lit8 v2, v2, 0x1

    goto :goto_5
.end method

.method static synthetic lambda$0(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;)I
    .registers 4

    .line 259
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;->packIndex:I

    iget v1, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;->packIndex:I

    sub-int/2addr v0, v1

    if-nez v0, :cond_10

    .line 261
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;->offset:J

    iget-wide p0, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;->offset:J

    sub-long/2addr v0, p0

    invoke-static {v0, v1}, Ljava/lang/Long;->signum(J)I

    move-result v0

    :cond_10
    return v0
.end method

.method static synthetic lambda$1(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;)I
    .registers 4

    .line 535
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;->getOffset()J

    move-result-wide v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;->getOffset()J

    move-result-wide p0

    sub-long/2addr v0, p0

    invoke-static {v0, v1}, Ljava/lang/Long;->signum(J)I

    move-result p0

    return p0
.end method

.method private openImpl(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 238
    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;->packs:[Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    array-length v0, p1

    const/4 v1, 0x0

    :goto_4
    if-lt v1, v0, :cond_8

    const/4 p1, 0x0

    return-object p1

    :cond_8
    aget-object v2, p1, v1

    .line 239
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->last:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    if-eq v2, v3, :cond_1e

    invoke-direct {p0, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->skipGarbagePack(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;)Z

    move-result v3

    if-eqz v3, :cond_15

    goto :goto_1e

    .line 242
    :cond_15
    invoke-virtual {v2, p0, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->get(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v3

    if-eqz v3, :cond_1e

    .line 244
    iput-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->last:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    return-object v3

    :cond_1e
    :goto_1e
    add-int/lit8 v1, v1, 0x1

    goto :goto_4
.end method

.method private prepareInflater()V
    .registers 2

    .line 755
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->inf:Ljava/util/zip/Inflater;

    if-nez v0, :cond_b

    .line 756
    invoke-static {}, Lorg/eclipse/jgit/lib/InflaterCache;->get()Ljava/util/zip/Inflater;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->inf:Ljava/util/zip/Inflater;

    goto :goto_e

    .line 758
    :cond_b
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->reset()V

    :goto_e
    return-void
.end method

.method private resolveImpl(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;Lorg/eclipse/jgit/lib/AbbreviatedObjectId;Ljava/util/HashSet;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;",
            "Lorg/eclipse/jgit/lib/AbbreviatedObjectId;",
            "Ljava/util/HashSet<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 155
    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;->packs:[Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    array-length v0, p1

    const/4 v1, 0x0

    :goto_4
    if-lt v1, v0, :cond_7

    goto :goto_1b

    :cond_7
    aget-object v2, p1, v1

    .line 156
    invoke-direct {p0, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->skipGarbagePack(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;)Z

    move-result v3

    if-eqz v3, :cond_10

    goto :goto_1c

    :cond_10
    const/16 v3, 0x100

    .line 159
    invoke-virtual {v2, p0, p3, p2, v3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->resolve(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Ljava/util/Set;Lorg/eclipse/jgit/lib/AbbreviatedObjectId;I)V

    .line 160
    invoke-virtual {p3}, Ljava/util/HashSet;->size()I

    move-result v2

    if-lt v2, v3, :cond_1c

    :goto_1b
    return-void

    :cond_1c
    :goto_1c
    add-int/lit8 v1, v1, 0x1

    goto :goto_4
.end method

.method private skipGarbagePack(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;)Z
    .registers 3

    .line 356
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->avoidUnreachable:Z

    if-eqz v0, :cond_c

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->isGarbage()Z

    move-result p1

    if-eqz p1, :cond_c

    const/4 p1, 0x1

    return p1

    :cond_c
    const/4 p1, 0x0

    return p1
.end method

.method private sortPacksForSelectRepresentation()Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 580
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->db:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->getPacks()[Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    move-result-object v0

    .line 581
    new-instance v1, Ljava/util/ArrayList;

    array-length v2, v0

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 582
    array-length v2, v0

    const/4 v3, 0x0

    :goto_e
    if-lt v3, v2, :cond_16

    .line 587
    sget-object v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->PACK_SORT_FOR_REUSE:Ljava/util/Comparator;

    invoke-static {v1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v1

    .line 582
    :cond_16
    aget-object v4, v0, v3

    .line 583
    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->getPackDescription()Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;

    move-result-object v5

    invoke-virtual {v5}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackDescription;->getPackSource()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    move-result-object v5

    sget-object v6, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;->UNREACHABLE_GARBAGE:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackSource;

    if-eq v5, v6, :cond_27

    .line 584
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_27
    add-int/lit8 v3, v3, 0x1

    goto :goto_e
.end method

.method private trySelectRepresentation(Lorg/eclipse/jgit/internal/storage/pack/PackWriter;Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/lang/Iterable;Ljava/util/List;Z)V
    .registers 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/internal/storage/pack/PackWriter;",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            "Ljava/lang/Iterable<",
            "Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;",
            ">;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object v6, p0

    .line 555
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_5
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_c

    return-void

    :cond_c
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    move-object/from16 v9, p3

    move/from16 v10, p5

    .line 556
    invoke-direct {p0, v8, v9, v10}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->findAllFromPack(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;Ljava/lang/Iterable;Z)Ljava/util/List;

    move-result-object v0

    .line 557
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_22

    goto :goto_5

    .line 559
    :cond_22
    sget-object v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->OFFSET_SORT:Ljava/util/Comparator;

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 560
    invoke-virtual {v8, p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->getReverseIdx(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;

    move-result-object v11

    .line 561
    new-instance v12, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectRepresentation;

    invoke-direct {v12, v8}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectRepresentation;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;)V

    .line 562
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_34
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_3b

    goto :goto_5

    :cond_3b
    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;

    .line 563
    invoke-virtual {v14}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;->getOffset()J

    move-result-wide v2

    move-object v0, v8

    move-object v1, v12

    move-object v4, p0

    move-object v5, v11

    invoke-virtual/range {v0 .. v5}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->representation(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectRepresentation;JLorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/internal/storage/file/PackReverseIndex;)V

    const-wide/16 v0, 0x0

    .line 564
    invoke-virtual {v14, v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;->setOffset(J)V

    move-object/from16 v0, p1

    .line 565
    invoke-virtual {v0, v14, v12}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->select(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;Lorg/eclipse/jgit/internal/storage/pack/StoredObjectRepresentation;)V

    .line 566
    invoke-virtual {v14}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;->isFound()Z

    move-result v1

    if-nez v1, :cond_67

    .line 567
    invoke-virtual {v14}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;->setFound()V

    const/4 v1, 0x1

    move-object/from16 v2, p2

    .line 568
    invoke-interface {v2, v1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    goto :goto_34

    :cond_67
    move-object/from16 v2, p2

    goto :goto_34
.end method


# virtual methods
.method public close()V
    .registers 3

    const/4 v0, 0x0

    .line 792
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->last:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    .line 793
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->block:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;

    .line 794
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->baseCache:Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;

    .line 796
    :try_start_7
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->inf:Ljava/util/zip/Inflater;

    invoke-static {v1}, Lorg/eclipse/jgit/lib/InflaterCache;->release(Ljava/util/zip/Inflater;)V
    :try_end_c
    .catchall {:try_start_7 .. :try_end_c} :catchall_f

    .line 798
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->inf:Ljava/util/zip/Inflater;

    return-void

    :catchall_f
    move-exception v1

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->inf:Ljava/util/zip/Inflater;

    .line 799
    throw v1
.end method

.method copy(Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;J[BII)I
    .registers 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x0

    if-nez p6, :cond_8

    return v2

    .line 682
    :cond_8
    iget-wide v3, v1, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;->length:J

    const-wide/16 v5, 0x0

    cmp-long v7, v5, v3

    if-gtz v7, :cond_15

    cmp-long v7, v3, p2

    if-gtz v7, :cond_15

    return v2

    :cond_15
    move/from16 v7, p6

    move-wide v14, v3

    move-wide/from16 v2, p2

    move/from16 v4, p5

    .line 688
    :cond_1c
    invoke-virtual {v0, v1, v2, v3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->pin(Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;J)V

    .line 689
    iget-object v8, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->block:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;

    move-wide v9, v2

    move-object/from16 v11, p4

    move v12, v4

    move v13, v7

    invoke-virtual/range {v8 .. v13}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->copy(J[BII)I

    move-result v8

    int-to-long v9, v8

    add-long/2addr v2, v9

    add-int/2addr v4, v8

    sub-int/2addr v7, v8

    cmp-long v8, v14, v5

    if-gez v8, :cond_35

    .line 694
    iget-wide v8, v1, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;->length:J

    move-wide v14, v8

    :cond_35
    if-lez v7, :cond_3b

    cmp-long v8, v2, v14

    if-ltz v8, :cond_1c

    :cond_3b
    sub-int v1, p6, v7

    return v1
.end method

.method public copyObjectAsIs(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/StoredObjectRepresentationNotAvailableException;
        }
    .end annotation

    .line 636
    check-cast p2, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;

    .line 637
    iget-object v0, p2, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;->pack:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    invoke-virtual {v0, p1, p2, p3, p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->copyAsIs(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;ZLorg/eclipse/jgit/internal/storage/dfs/DfsReader;)V

    return-void
.end method

.method public copyPackAsIs(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Lorg/eclipse/jgit/internal/storage/pack/CachedPack;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 652
    check-cast p2, Lorg/eclipse/jgit/internal/storage/dfs/DfsCachedPack;

    invoke-virtual {p2, p1, p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsCachedPack;->copyAsIs(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)V

    return-void
.end method

.method public getBitmapIndex()Lorg/eclipse/jgit/lib/BitmapIndex;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 116
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->db:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->getPacks()[Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_8
    if-lt v2, v1, :cond_c

    const/4 v0, 0x0

    return-object v0

    :cond_c
    aget-object v3, v0, v2

    .line 117
    invoke-virtual {v3, p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->getBitmapIndex(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;

    move-result-object v3

    if-eqz v3, :cond_1a

    .line 119
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

    invoke-direct {v0, v3}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;-><init>(Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;)V

    return-object v0

    :cond_1a
    add-int/lit8 v2, v2, 0x1

    goto :goto_8
.end method

.method public getCachedPacksAndUpdate(Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;)Ljava/util/Collection;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;",
            ")",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/internal/storage/pack/CachedPack;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 128
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->db:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->getPacks()[Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_8
    if-lt v2, v1, :cond_f

    .line 134
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 128
    :cond_f
    aget-object v3, v0, v2

    .line 129
    invoke-virtual {v3, p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->getBitmapIndex(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;

    move-result-object v4

    .line 130
    invoke-interface {p1, v4}, Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;->removeAllOrNone(Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;)Z

    move-result v4

    if-eqz v4, :cond_25

    .line 132
    new-instance p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsCachedPack;

    invoke-direct {p1, v3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsCachedPack;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;)V

    .line 131
    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1

    :cond_25
    add-int/lit8 v2, v2, 0x1

    goto :goto_8
.end method

.method getDeltaBaseCache()Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;
    .registers 2

    .line 96
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->baseCache:Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;

    if-nez v0, :cond_b

    .line 97
    new-instance v0, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->baseCache:Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;

    .line 98
    :cond_b
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->baseCache:Lorg/eclipse/jgit/internal/storage/dfs/DeltaBaseCache;

    return-object v0
.end method

.method public getIoStats()Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats;
    .registers 3

    .line 782
    new-instance v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;)V

    return-object v0
.end method

.method public getObjectSize(Lorg/eclipse/jgit/lib/AnyObjectId;I)J
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 486
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->last:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_17

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->skipGarbagePack(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;)Z

    move-result v0

    if-nez v0, :cond_17

    .line 487
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->last:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    invoke-virtual {v0, p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->getObjectSize(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/lib/AnyObjectId;)J

    move-result-wide v3

    cmp-long v0, v1, v3

    if-gtz v0, :cond_17

    return-wide v3

    .line 493
    :cond_17
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->db:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->getPackList()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;

    move-result-object v0

    .line 494
    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->getObjectSizeImpl(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;Lorg/eclipse/jgit/lib/AnyObjectId;)J

    move-result-wide v3

    cmp-long v5, v1, v3

    if-gtz v5, :cond_26

    return-wide v3

    .line 498
    :cond_26
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;->dirty()Z

    move-result v3

    if-eqz v3, :cond_35

    .line 499
    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->getObjectSizeImpl(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;Lorg/eclipse/jgit/lib/AnyObjectId;)J

    move-result-wide v3

    cmp-long v0, v1, v3

    if-gtz v0, :cond_35

    return-wide v3

    :cond_35
    const/4 v0, -0x1

    if-ne p2, v0, :cond_48

    .line 506
    new-instance p2, Lorg/eclipse/jgit/errors/MissingObjectException;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    .line 507
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->unknownObjectType2:Ljava/lang/String;

    .line 506
    invoke-direct {p2, p1, v0}, Lorg/eclipse/jgit/errors/MissingObjectException;-><init>(Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V

    throw p2

    .line 509
    :cond_48
    new-instance v0, Lorg/eclipse/jgit/errors/MissingObjectException;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    invoke-direct {v0, p1, p2}, Lorg/eclipse/jgit/errors/MissingObjectException;-><init>(Lorg/eclipse/jgit/lib/ObjectId;I)V

    throw v0
.end method

.method public getObjectSize(Ljava/lang/Iterable;Z)Lorg/eclipse/jgit/lib/AsyncObjectSizeQueue;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">(",
            "Ljava/lang/Iterable<",
            "TT;>;Z)",
            "Lorg/eclipse/jgit/lib/AsyncObjectSizeQueue<",
            "TT;>;"
        }
    .end annotation

    .line 426
    :try_start_0
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->findAll(Ljava/lang/Iterable;)Ljava/lang/Iterable;

    move-result-object p1
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_4} :catch_6

    const/4 p2, 0x0

    goto :goto_b

    :catch_6
    move-exception p2

    .line 428
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    .line 432
    :goto_b
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 434
    new-instance v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$2;

    invoke-direct {v0, p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$2;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Ljava/util/Iterator;Ljava/io/IOException;)V

    return-object v0
.end method

.method getOptions()Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;
    .registers 2

    .line 92
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->db:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->getReaderOptions()Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderOptions;

    move-result-object v0

    return-object v0
.end method

.method public getShallowCommits()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation

    .line 254
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public has(Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 169
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->last:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    const/4 v1, 0x1

    if-eqz v0, :cond_14

    .line 170
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->skipGarbagePack(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;)Z

    move-result v0

    if-nez v0, :cond_14

    .line 171
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->last:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    invoke-virtual {v0, p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->hasObject(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v0

    if-eqz v0, :cond_14

    return v1

    .line 173
    :cond_14
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->db:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->getPackList()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;

    move-result-object v0

    .line 174
    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->hasImpl(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v2

    if-eqz v2, :cond_21

    return v1

    .line 176
    :cond_21
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;->dirty()Z

    move-result v1

    if-eqz v1, :cond_3b

    .line 177
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    iget-wide v2, v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->scanPacks:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    iput-wide v2, v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->scanPacks:J

    .line 178
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->db:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->scanPacks(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;)Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->hasImpl(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1

    return p1

    :cond_3b
    const/4 p1, 0x0

    return p1
.end method

.method inflate(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;J[BZ)I
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/util/zip/DataFormatException;
        }
    .end annotation

    .line 722
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    .line 723
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->prepareInflater()V

    .line 724
    invoke-virtual {p0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->pin(Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;J)V

    .line 725
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->block:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->inf:Ljava/util/zip/Inflater;

    invoke-virtual {v2, p2, p3, v3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->setInput(JLjava/util/zip/Inflater;)I

    move-result v2

    int-to-long v2, v2

    add-long/2addr p2, v2

    const/4 v2, 0x0

    .line 727
    :goto_15
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->inf:Ljava/util/zip/Inflater;

    array-length v4, p4

    sub-int/2addr v4, v2

    invoke-virtual {v3, p4, v2, v4}, Ljava/util/zip/Inflater;->inflate([BII)I

    move-result v3

    add-int/2addr v2, v3

    .line 729
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->inf:Ljava/util/zip/Inflater;

    invoke-virtual {v4}, Ljava/util/zip/Inflater;->finished()Z

    move-result v4

    if-nez v4, :cond_4b

    if-eqz p5, :cond_2c

    array-length v4, p4

    if-ne v2, v4, :cond_2c

    goto :goto_4b

    .line 733
    :cond_2c
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->inf:Ljava/util/zip/Inflater;

    invoke-virtual {v4}, Ljava/util/zip/Inflater;->needsInput()Z

    move-result v4

    if-eqz v4, :cond_42

    .line 734
    invoke-virtual {p0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->pin(Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;J)V

    .line 735
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->block:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;

    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->inf:Ljava/util/zip/Inflater;

    invoke-virtual {v3, p2, p3, v4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->setInput(JLjava/util/zip/Inflater;)I

    move-result v3

    int-to-long v3, v3

    add-long/2addr p2, v3

    goto :goto_15

    :cond_42
    if-eqz v3, :cond_45

    goto :goto_15

    .line 737
    :cond_45
    new-instance p1, Ljava/util/zip/DataFormatException;

    invoke-direct {p1}, Ljava/util/zip/DataFormatException;-><init>()V

    throw p1

    .line 730
    :cond_4b
    :goto_4b
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    iget-wide p2, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->inflatedBytes:J

    int-to-long p4, v2

    add-long/2addr p2, p4

    iput-wide p2, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->inflatedBytes:J

    .line 731
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    iget-wide p2, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->inflationMicros:J

    invoke-static {v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;->elapsedMicros(J)J

    move-result-wide p4

    add-long/2addr p2, p4

    iput-wide p2, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->inflationMicros:J

    return v2
.end method

.method inflater()Ljava/util/zip/Inflater;
    .registers 2

    .line 750
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->prepareInflater()V

    .line 751
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->inf:Ljava/util/zip/Inflater;

    return-object v0
.end method

.method public newObjectToPack(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;
    .registers 4

    .line 530
    new-instance v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;

    invoke-direct {v0, p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;I)V

    return-object v0
.end method

.method public bridge synthetic newObjectToPack(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;
    .registers 3

    .line 1
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->newObjectToPack(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;

    move-result-object p1

    return-object p1
.end method

.method public newReader()Lorg/eclipse/jgit/lib/ObjectReader;
    .registers 2

    .line 104
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->db:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->newReader()Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    move-result-object v0

    return-object v0
.end method

.method public open(Ljava/lang/Iterable;Z)Lorg/eclipse/jgit/lib/AsyncObjectLoaderQueue;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">(",
            "Ljava/lang/Iterable<",
            "TT;>;Z)",
            "Lorg/eclipse/jgit/lib/AsyncObjectLoaderQueue<",
            "TT;>;"
        }
    .end annotation

    .line 366
    :try_start_0
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->findAll(Ljava/lang/Iterable;)Ljava/lang/Iterable;

    move-result-object p1
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_4} :catch_6

    const/4 p2, 0x0

    goto :goto_b

    :catch_6
    move-exception p2

    .line 368
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    .line 372
    :goto_b
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 374
    new-instance v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$1;

    invoke-direct {v0, p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$1;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Ljava/util/Iterator;Ljava/io/IOException;)V

    return-object v0
.end method

.method public open(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/ObjectLoader;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 202
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->last:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    if-eqz v0, :cond_17

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->skipGarbagePack(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;)Z

    move-result v0

    if-nez v0, :cond_17

    .line 203
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->last:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    invoke-virtual {v0, p0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->get(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v0

    if-eqz v0, :cond_17

    .line 205
    invoke-static {v0, p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->checkType(Lorg/eclipse/jgit/lib/ObjectLoader;Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object p1

    return-object p1

    .line 209
    :cond_17
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->db:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->getPackList()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;

    move-result-object v0

    .line 210
    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->openImpl(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v1

    if-eqz v1, :cond_28

    .line 212
    invoke-static {v1, p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->checkType(Lorg/eclipse/jgit/lib/ObjectLoader;Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object p1

    return-object p1

    .line 214
    :cond_28
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;->dirty()Z

    move-result v1

    if-eqz v1, :cond_48

    .line 215
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    iget-wide v2, v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->scanPacks:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    iput-wide v2, v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->scanPacks:J

    .line 216
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->db:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->scanPacks(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;)Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->openImpl(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v0

    if-eqz v0, :cond_48

    .line 218
    invoke-static {v0, p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->checkType(Lorg/eclipse/jgit/lib/ObjectLoader;Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object p1

    return-object p1

    :cond_48
    const/4 v0, -0x1

    if-ne p2, v0, :cond_5b

    .line 223
    new-instance p2, Lorg/eclipse/jgit/errors/MissingObjectException;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    .line 224
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->unknownObjectType2:Ljava/lang/String;

    .line 223
    invoke-direct {p2, p1, v0}, Lorg/eclipse/jgit/errors/MissingObjectException;-><init>(Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V

    throw p2

    .line 225
    :cond_5b
    new-instance v0, Lorg/eclipse/jgit/errors/MissingObjectException;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    invoke-direct {v0, p1, p2}, Lorg/eclipse/jgit/errors/MissingObjectException;-><init>(Lorg/eclipse/jgit/lib/ObjectId;I)V

    throw v0
.end method

.method pin(Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;J)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 762
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->block:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;

    if-eqz v0, :cond_c

    iget-object v1, p1, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;->key:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    invoke-virtual {v0, v1, p2, p3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->contains(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J)Z

    move-result v0

    if-nez v0, :cond_15

    :cond_c
    const/4 v0, 0x0

    .line 767
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->block:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;

    .line 768
    invoke-virtual {p1, p2, p3, p0}, Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;->getOrLoadBlock(JLorg/eclipse/jgit/internal/storage/dfs/DfsReader;)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->block:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;

    :cond_15
    return-void
.end method

.method quickCopy(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;JJ)Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 743
    invoke-virtual {p0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->pin(Lorg/eclipse/jgit/internal/storage/dfs/BlockBasedFile;J)V

    .line 744
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->block:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;

    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->key:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    const-wide/16 v1, 0x1

    sub-long/2addr p4, v1

    add-long/2addr p2, p4

    invoke-virtual {v0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;->contains(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;J)Z

    move-result p1

    if-eqz p1, :cond_14

    .line 745
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->block:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;

    return-object p1

    :cond_14
    const/4 p1, 0x0

    return-object p1
.end method

.method public resolve(Lorg/eclipse/jgit/lib/AbbreviatedObjectId;)Ljava/util/Collection;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/AbbreviatedObjectId;",
            ")",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 141
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->isComplete()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 142
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p1

    return-object p1

    .line 143
    :cond_f
    new-instance v0, Ljava/util/HashSet;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(I)V

    .line 144
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->db:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->getPackList()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;

    move-result-object v1

    .line 145
    invoke-direct {p0, v1, p1, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->resolveImpl(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;Lorg/eclipse/jgit/lib/AbbreviatedObjectId;Ljava/util/HashSet;)V

    .line 146
    invoke-virtual {v0}, Ljava/util/HashSet;->size()I

    move-result v2

    const/16 v3, 0x100

    if-ge v2, v3, :cond_3e

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;->dirty()Z

    move-result v2

    if-eqz v2, :cond_3e

    .line 147
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->stats:Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;

    iget-wide v3, v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->scanPacks:J

    const-wide/16 v5, 0x1

    add-long/2addr v3, v5

    iput-wide v3, v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsReaderIoStats$Accumulator;->scanPacks:J

    .line 148
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->db:Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    invoke-virtual {v2, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->scanPacks(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;)Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;

    move-result-object v1

    invoke-direct {p0, v1, p1, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->resolveImpl(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase$PackList;Lorg/eclipse/jgit/lib/AbbreviatedObjectId;Ljava/util/HashSet;)V

    :cond_3e
    return-object v0
.end method

.method public selectObjectRepresentation(Lorg/eclipse/jgit/internal/storage/pack/PackWriter;Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/lang/Iterable;)V
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/internal/storage/pack/PackWriter;",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            "Ljava/lang/Iterable<",
            "Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/MissingObjectException;
        }
    .end annotation

    .line 543
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->sortPacksForSelectRepresentation()Ljava/util/List;

    move-result-object v4

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    .line 544
    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->trySelectRepresentation(Lorg/eclipse/jgit/internal/storage/pack/PackWriter;Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/lang/Iterable;Ljava/util/List;Z)V

    .line 546
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->garbagePacksForSelectRepresentation()Ljava/util/List;

    move-result-object v10

    .line 547
    invoke-interface {v10}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_24

    invoke-static {p3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->checkGarbagePacks(Ljava/lang/Iterable;)Z

    move-result v0

    if-eqz v0, :cond_24

    const/4 v11, 0x1

    move-object v6, p0

    move-object v7, p1

    move-object v8, p2

    move-object v9, p3

    .line 548
    invoke-direct/range {v6 .. v11}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->trySelectRepresentation(Lorg/eclipse/jgit/internal/storage/pack/PackWriter;Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/lang/Iterable;Ljava/util/List;Z)V

    :cond_24
    return-void
.end method

.method public setAvoidUnreachableObjects(Z)V
    .registers 2

    .line 110
    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->avoidUnreachable:Z

    return-void
.end method

.method unpin()V
    .registers 2

    const/4 v0, 0x0

    .line 773
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->block:Lorg/eclipse/jgit/internal/storage/dfs/DfsBlock;

    return-void
.end method

.method public writeObjects(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 644
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_4
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    :cond_b
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    .line 645
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;->writeObject(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)V

    goto :goto_4
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.DfsReader.AnonymousClass1 (org.eclipse.jgit.internal.storage.dfs.DfsReader$1)
.class Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$1;
.super Ljava/lang/Object;
.source "DfsReader.java"

# interfaces
.implements Lorg/eclipse/jgit/lib/AsyncObjectLoaderQueue;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->open(Ljava/lang/Iterable;Z)Lorg/eclipse/jgit/lib/AsyncObjectLoaderQueue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/eclipse/jgit/lib/AsyncObjectLoaderQueue<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private cur:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject<",
            "TT;>;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

.field private final synthetic val$findAllError:Ljava/io/IOException;

.field private final synthetic val$idItr:Ljava/util/Iterator;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Ljava/util/Iterator;Ljava/io/IOException;)V
    .registers 4

    .line 374
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$1;->this$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$1;->val$idItr:Ljava/util/Iterator;

    iput-object p3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$1;->val$findAllError:Ljava/io/IOException;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public cancel(Z)Z
    .registers 2

    const/4 p1, 0x1

    return p1
.end method

.method public getCurrent()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 391
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$1;->cur:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;->id:Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method

.method public getObjectId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 396
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$1;->cur:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;->id:Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method

.method public next()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 379
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$1;->val$idItr:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 380
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$1;->val$idItr:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$1;->cur:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;

    const/4 v0, 0x1

    return v0

    .line 382
    :cond_14
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$1;->val$findAllError:Ljava/io/IOException;

    if-nez v0, :cond_1a

    const/4 v0, 0x0

    return v0

    .line 383
    :cond_1a
    throw v0
.end method

.method public open()Lorg/eclipse/jgit/lib/ObjectLoader;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 401
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$1;->cur:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;->pack:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    if-eqz v0, :cond_15

    .line 404
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$1;->cur:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;->pack:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$1;->this$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$1;->cur:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;

    iget-wide v2, v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;->offset:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->load(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;J)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v0

    return-object v0

    .line 402
    :cond_15
    new-instance v0, Lorg/eclipse/jgit/errors/MissingObjectException;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$1;->cur:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;

    iget-object v1, v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;->id:Lorg/eclipse/jgit/lib/ObjectId;

    .line 403
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->unknownObjectType2:Ljava/lang/String;

    .line 402
    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/errors/MissingObjectException;-><init>(Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V

    throw v0
.end method

.method public release()V
    .registers 1

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.DfsReader.AnonymousClass2 (org.eclipse.jgit.internal.storage.dfs.DfsReader$2)
.class Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$2;
.super Ljava/lang/Object;
.source "DfsReader.java"

# interfaces
.implements Lorg/eclipse/jgit/lib/AsyncObjectSizeQueue;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->getObjectSize(Ljava/lang/Iterable;Z)Lorg/eclipse/jgit/lib/AsyncObjectSizeQueue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/eclipse/jgit/lib/AsyncObjectSizeQueue<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private cur:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject<",
            "TT;>;"
        }
    .end annotation
.end field

.field private sz:J

.field final synthetic this$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

.field private final synthetic val$findAllError:Ljava/io/IOException;

.field private final synthetic val$idItr:Ljava/util/Iterator;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;Ljava/util/Iterator;Ljava/io/IOException;)V
    .registers 4

    .line 434
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$2;->this$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$2;->val$idItr:Ljava/util/Iterator;

    iput-object p3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$2;->val$findAllError:Ljava/io/IOException;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public cancel(Z)Z
    .registers 2

    const/4 p1, 0x1

    return p1
.end method

.method public getCurrent()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 456
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$2;->cur:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;->id:Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method

.method public getObjectId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 461
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$2;->cur:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;->id:Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method

.method public getSize()J
    .registers 3

    .line 466
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$2;->sz:J

    return-wide v0
.end method

.method public next()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 440
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$2;->val$idItr:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_38

    .line 441
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$2;->val$idItr:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$2;->cur:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;

    .line 442
    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;->pack:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    if-eqz v0, :cond_28

    .line 445
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$2;->cur:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;->pack:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$2;->this$0:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$2;->cur:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;

    iget-wide v2, v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;->offset:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;->getObjectSize(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;J)J

    move-result-wide v0

    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$2;->sz:J

    const/4 v0, 0x1

    return v0

    .line 443
    :cond_28
    new-instance v0, Lorg/eclipse/jgit/errors/MissingObjectException;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$2;->cur:Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;

    iget-object v1, v1, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;->id:Lorg/eclipse/jgit/lib/ObjectId;

    .line 444
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->unknownObjectType2:Ljava/lang/String;

    .line 443
    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/errors/MissingObjectException;-><init>(Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V

    throw v0

    .line 447
    :cond_38
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$2;->val$findAllError:Ljava/io/IOException;

    if-nez v0, :cond_3e

    const/4 v0, 0x0

    return v0

    .line 448
    :cond_3e
    throw v0
.end method

.method public release()V
    .registers 1

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.DfsReader.FoundObject (org.eclipse.jgit.internal.storage.dfs.DfsReader$FoundObject)
.class Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;
.super Ljava/lang/Object;
.source "DfsReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "FoundObject"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lorg/eclipse/jgit/lib/ObjectId;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field final id:Lorg/eclipse/jgit/lib/ObjectId;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field final offset:J

.field final pack:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

.field final packIndex:I


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 278
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 279
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;->id:Lorg/eclipse/jgit/lib/ObjectId;

    const/4 p1, 0x0

    .line 280
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;->pack:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    const-wide/16 v0, 0x0

    .line 281
    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;->offset:J

    const/4 p1, 0x0

    .line 282
    iput p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;->packIndex:I

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/lib/ObjectId;ILorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;J)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;I",
            "Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;",
            "J)V"
        }
    .end annotation

    .line 271
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 272
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;->id:Lorg/eclipse/jgit/lib/ObjectId;

    .line 273
    iput-object p3, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;->pack:Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    .line 274
    iput-wide p4, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;->offset:J

    .line 275
    iput p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;->packIndex:I

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.DfsReader$$ExternalSyntheticLambda0 (org.eclipse.jgit.internal.storage.dfs.DfsReader$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;

    check-cast p2, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;

    invoke-static {p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->lambda$0(Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$FoundObject;)I

    move-result p1

    return p1
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.DfsReader$$ExternalSyntheticLambda1 (org.eclipse.jgit.internal.storage.dfs.DfsReader$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/dfs/DfsReader$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;

    check-cast p2, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;

    invoke-static {p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsReader;->lambda$1(Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;Lorg/eclipse/jgit/internal/storage/dfs/DfsObjectToPack;)I

    move-result p1

    return p1
.end method
