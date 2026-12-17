###### Class org.eclipse.jgit.merge.ResolveMerger (org.eclipse.jgit.merge.ResolveMerger)
.class public Lorg/eclipse/jgit/merge/ResolveMerger;
.super Lorg/eclipse/jgit/merge/ThreeWayMerger;
.source "ResolveMerger.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;
    }
.end annotation


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$merge$ContentMergeStrategy:[I = null

.field private static final NO_ATTRIBUTES:Lorg/eclipse/jgit/attributes/Attributes;

.field protected static final T_BASE:I = 0x0

.field protected static final T_FILE:I = 0x4

.field protected static final T_INDEX:I = 0x3

.field protected static final T_OURS:I = 0x1

.field protected static final T_THEIRS:I = 0x2


# instance fields
.field protected builder:Lorg/eclipse/jgit/dircache/DirCacheBuilder;

.field private checkoutMetadata:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;",
            ">;"
        }
    .end annotation
.end field

.field protected commitNames:[Ljava/lang/String;

.field private contentStrategy:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

.field protected dircache:Lorg/eclipse/jgit/dircache/DirCache;

.field protected enterSubtree:Z

.field protected failingPaths:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;",
            ">;"
        }
    .end annotation
.end field

.field protected implicitDirCache:Z

.field protected inCore:Z

.field private inCoreLimit:I

.field protected mergeAlgorithm:Lorg/eclipse/jgit/merge/MergeAlgorithm;

.field protected mergeResults:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/merge/MergeResult<",
            "+",
            "Lorg/eclipse/jgit/diff/Sequence;",
            ">;>;"
        }
    .end annotation
.end field

.field protected modifiedFiles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected resultTree:Lorg/eclipse/jgit/lib/ObjectId;

.field protected toBeCheckedOut:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/dircache/DirCacheEntry;",
            ">;"
        }
    .end annotation
.end field

.field protected toBeDeleted:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

.field protected unmergedPaths:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected workingTreeIterator:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

.field protected workingTreeOptions:Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$merge$ContentMergeStrategy()[I
    .registers 3

    .line 88
    sget-object v0, Lorg/eclipse/jgit/merge/ResolveMerger;->$SWITCH_TABLE$org$eclipse$jgit$merge$ContentMergeStrategy:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/merge/ContentMergeStrategy;->values()[Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/merge/ContentMergeStrategy;->CONFLICT:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    invoke-virtual {v1}, Lorg/eclipse/jgit/merge/ContentMergeStrategy;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/merge/ContentMergeStrategy;->OURS:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    invoke-virtual {v1}, Lorg/eclipse/jgit/merge/ContentMergeStrategy;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v1, Lorg/eclipse/jgit/merge/ContentMergeStrategy;->THEIRS:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    invoke-virtual {v1}, Lorg/eclipse/jgit/merge/ContentMergeStrategy;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_27} :catch_27

    :catch_27
    sput-object v0, Lorg/eclipse/jgit/merge/ResolveMerger;->$SWITCH_TABLE$org$eclipse$jgit$merge$ContentMergeStrategy:[I

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 300
    new-instance v0, Lorg/eclipse/jgit/attributes/Attributes;

    const/4 v1, 0x0

    new-array v1, v1, [Lorg/eclipse/jgit/attributes/Attribute;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/attributes/Attributes;-><init>([Lorg/eclipse/jgit/attributes/Attribute;)V

    sput-object v0, Lorg/eclipse/jgit/merge/ResolveMerger;->NO_ATTRIBUTES:Lorg/eclipse/jgit/attributes/Attributes;

    return-void
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/lib/ObjectInserter;Lorg/eclipse/jgit/lib/Config;)V
    .registers 3

    .line 347
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/merge/ThreeWayMerger;-><init>(Lorg/eclipse/jgit/lib/ObjectInserter;)V

    .line 171
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->unmergedPaths:Ljava/util/List;

    .line 178
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->modifiedFiles:Ljava/util/List;

    .line 186
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->toBeCheckedOut:Ljava/util/Map;

    .line 194
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->toBeDeleted:Ljava/util/List;

    .line 202
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->mergeResults:Ljava/util/Map;

    .line 209
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->failingPaths:Ljava/util/Map;

    .line 276
    sget-object p1, Lorg/eclipse/jgit/merge/ContentMergeStrategy;->CONFLICT:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    iput-object p1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->contentStrategy:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    .line 348
    invoke-static {p2}, Lorg/eclipse/jgit/merge/ResolveMerger;->getMergeAlgorithm(Lorg/eclipse/jgit/lib/Config;)Lorg/eclipse/jgit/merge/MergeAlgorithm;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->mergeAlgorithm:Lorg/eclipse/jgit/merge/MergeAlgorithm;

    .line 349
    invoke-static {}, Lorg/eclipse/jgit/merge/ResolveMerger;->defaultCommitNames()[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->commitNames:[Ljava/lang/String;

    const/4 p1, 0x1

    .line 350
    iput-boolean p1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->inCore:Z

    const/4 p1, 0x0

    .line 351
    iput-boolean p1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->implicitDirCache:Z

    .line 352
    invoke-static {}, Lorg/eclipse/jgit/dircache/DirCache;->newInCore()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->dircache:Lorg/eclipse/jgit/dircache/DirCache;

    return-void
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 3

    const/4 v0, 0x0

    .line 334
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/merge/ResolveMerger;-><init>(Lorg/eclipse/jgit/lib/Repository;Z)V

    return-void
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;Z)V
    .registers 5

    .line 311
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/merge/ThreeWayMerger;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 171
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->unmergedPaths:Ljava/util/List;

    .line 178
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->modifiedFiles:Ljava/util/List;

    .line 186
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->toBeCheckedOut:Ljava/util/Map;

    .line 194
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->toBeDeleted:Ljava/util/List;

    .line 202
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->mergeResults:Ljava/util/Map;

    .line 209
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->failingPaths:Ljava/util/Map;

    .line 276
    sget-object v0, Lorg/eclipse/jgit/merge/ContentMergeStrategy;->CONFLICT:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    iput-object v0, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->contentStrategy:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    .line 312
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v0

    .line 313
    invoke-static {v0}, Lorg/eclipse/jgit/merge/ResolveMerger;->getMergeAlgorithm(Lorg/eclipse/jgit/lib/Config;)Lorg/eclipse/jgit/merge/MergeAlgorithm;

    move-result-object v1

    iput-object v1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->mergeAlgorithm:Lorg/eclipse/jgit/merge/MergeAlgorithm;

    .line 314
    invoke-static {v0}, Lorg/eclipse/jgit/merge/ResolveMerger;->getInCoreLimit(Lorg/eclipse/jgit/lib/Config;)I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->inCoreLimit:I

    .line 315
    invoke-static {}, Lorg/eclipse/jgit/merge/ResolveMerger;->defaultCommitNames()[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->commitNames:[Ljava/lang/String;

    .line 316
    iput-boolean p2, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->inCore:Z

    if-eqz p2, :cond_55

    const/4 p1, 0x0

    .line 319
    iput-boolean p1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->implicitDirCache:Z

    .line 320
    invoke-static {}, Lorg/eclipse/jgit/dircache/DirCache;->newInCore()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->dircache:Lorg/eclipse/jgit/dircache/DirCache;

    goto :goto_66

    :cond_55
    const/4 p2, 0x1

    .line 322
    iput-boolean p2, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->implicitDirCache:Z

    .line 323
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object p1

    sget-object p2, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;->KEY:Lorg/eclipse/jgit/lib/Config$SectionParser;

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/lib/StoredConfig;->get(Lorg/eclipse/jgit/lib/Config$SectionParser;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;

    iput-object p1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->workingTreeOptions:Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;

    :goto_66
    return-void
.end method

.method private add([BLorg/eclipse/jgit/treewalk/CanonicalTreeParser;ILjava/time/Instant;J)Lorg/eclipse/jgit/dircache/DirCacheEntry;
    .registers 9

    if-eqz p2, :cond_2d

    .line 468
    invoke-virtual {p2}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getEntryFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v0

    sget-object v1, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2d

    .line 469
    new-instance v0, Lorg/eclipse/jgit/dircache/DirCacheEntry;

    invoke-direct {v0, p1, p3}, Lorg/eclipse/jgit/dircache/DirCacheEntry;-><init>([BI)V

    .line 470
    invoke-virtual {p2}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getEntryFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setFileMode(Lorg/eclipse/jgit/lib/FileMode;)V

    .line 471
    invoke-virtual {p2}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getEntryObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 472
    invoke-virtual {v0, p4}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setLastModified(Ljava/time/Instant;)V

    .line 473
    invoke-virtual {v0, p5, p6}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setLength(J)V

    .line 474
    iget-object p1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->builder:Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->add(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V

    return-object v0

    :cond_2d
    const/4 p1, 0x0

    return-object p1
.end method

.method private checkout()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NoWorkTreeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 402
    iget-object v0, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->toBeDeleted:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_8
    if-gez v0, :cond_66

    .line 411
    iget-object v0, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->toBeCheckedOut:Ljava/util/Map;

    .line 412
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 411
    :goto_14
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_1b

    return-void

    .line 412
    :cond_1b
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 413
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/dircache/DirCacheEntry;

    .line 414
    invoke-virtual {v2}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v3

    sget-object v4, Lorg/eclipse/jgit/lib/FileMode;->GITLINK:Lorg/eclipse/jgit/lib/FileMode;

    if-ne v3, v4, :cond_46

    .line 415
    new-instance v2, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/merge/ResolveMerger;->nonNullRepo()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v3

    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/Repository;->getWorkTree()Ljava/io/File;

    move-result-object v3

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-direct {v2, v3, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    goto :goto_14

    .line 417
    :cond_46
    iget-object v3, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->db:Lorg/eclipse/jgit/lib/Repository;

    iget-object v4, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    .line 418
    iget-object v5, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->checkoutMetadata:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;

    const/4 v6, 0x0

    .line 417
    invoke-static {v3, v2, v4, v6, v5}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->checkoutEntry(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/lib/ObjectReader;ZLorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;)V

    .line 419
    iget-object v2, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->modifiedFiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_14

    .line 403
    :cond_66
    iget-object v1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->toBeDeleted:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 404
    new-instance v2, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/merge/ResolveMerger;->nonNullRepo()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v3

    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/Repository;->getWorkTree()Ljava/io/File;

    move-result-object v3

    invoke-direct {v2, v3, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 405
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    move-result v3

    if-nez v3, :cond_8e

    .line 406
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_8e

    .line 407
    iget-object v2, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->failingPaths:Ljava/util/Map;

    .line 408
    sget-object v3, Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;->COULD_NOT_DELETE:Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;

    .line 407
    invoke-interface {v2, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 409
    :cond_8e
    iget-object v2, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->modifiedFiles:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, -0x1

    goto/16 :goto_8
.end method

.method private contentMerge(Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;Lorg/eclipse/jgit/attributes/Attributes;Lorg/eclipse/jgit/merge/ContentMergeStrategy;)Lorg/eclipse/jgit/merge/MergeResult;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;",
            "Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;",
            "Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;",
            "Lorg/eclipse/jgit/attributes/Attributes;",
            "Lorg/eclipse/jgit/merge/ContentMergeStrategy;",
            ")",
            "Lorg/eclipse/jgit/merge/MergeResult<",
            "Lorg/eclipse/jgit/diff/RawText;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/BinaryBlobException;,
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p1, :cond_5

    .line 950
    sget-object p1, Lorg/eclipse/jgit/diff/RawText;->EMPTY_TEXT:Lorg/eclipse/jgit/diff/RawText;

    goto :goto_d

    .line 951
    :cond_5
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getEntryObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    invoke-direct {p0, p1, p4}, Lorg/eclipse/jgit/merge/ResolveMerger;->getRawText(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/attributes/Attributes;)Lorg/eclipse/jgit/diff/RawText;

    move-result-object p1

    :goto_d
    if-nez p2, :cond_12

    .line 952
    sget-object p2, Lorg/eclipse/jgit/diff/RawText;->EMPTY_TEXT:Lorg/eclipse/jgit/diff/RawText;

    goto :goto_1a

    .line 953
    :cond_12
    invoke-virtual {p2}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getEntryObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p2

    invoke-direct {p0, p2, p4}, Lorg/eclipse/jgit/merge/ResolveMerger;->getRawText(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/attributes/Attributes;)Lorg/eclipse/jgit/diff/RawText;

    move-result-object p2

    :goto_1a
    if-nez p3, :cond_1f

    .line 954
    sget-object p3, Lorg/eclipse/jgit/diff/RawText;->EMPTY_TEXT:Lorg/eclipse/jgit/diff/RawText;

    goto :goto_27

    .line 955
    :cond_1f
    invoke-virtual {p3}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getEntryObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p3

    invoke-direct {p0, p3, p4}, Lorg/eclipse/jgit/merge/ResolveMerger;->getRawText(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/attributes/Attributes;)Lorg/eclipse/jgit/diff/RawText;

    move-result-object p3

    .line 956
    :goto_27
    iget-object p4, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->mergeAlgorithm:Lorg/eclipse/jgit/merge/MergeAlgorithm;

    invoke-virtual {p4, p5}, Lorg/eclipse/jgit/merge/MergeAlgorithm;->setContentMergeStrategy(Lorg/eclipse/jgit/merge/ContentMergeStrategy;)V

    .line 957
    iget-object p4, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->mergeAlgorithm:Lorg/eclipse/jgit/merge/MergeAlgorithm;

    sget-object p5, Lorg/eclipse/jgit/diff/RawTextComparator;->DEFAULT:Lorg/eclipse/jgit/diff/RawTextComparator;

    invoke-virtual {p4, p5, p1, p2, p3}, Lorg/eclipse/jgit/merge/MergeAlgorithm;->merge(Lorg/eclipse/jgit/diff/SequenceComparator;Lorg/eclipse/jgit/diff/Sequence;Lorg/eclipse/jgit/diff/Sequence;Lorg/eclipse/jgit/diff/Sequence;)Lorg/eclipse/jgit/merge/MergeResult;

    move-result-object p1

    return-object p1
.end method

.method private static createGitLinksMergeResult(Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;)Lorg/eclipse/jgit/merge/MergeResult;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;",
            "Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;",
            "Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;",
            ")",
            "Lorg/eclipse/jgit/merge/MergeResult<",
            "Lorg/eclipse/jgit/submodule/SubmoduleConflict;",
            ">;"
        }
    .end annotation

    .line 921
    new-instance v0, Lorg/eclipse/jgit/merge/MergeResult;

    const/4 v1, 0x3

    new-array v1, v1, [Lorg/eclipse/jgit/submodule/SubmoduleConflict;

    .line 922
    new-instance v2, Lorg/eclipse/jgit/submodule/SubmoduleConflict;

    const/4 v3, 0x0

    if-nez p0, :cond_c

    move-object p0, v3

    goto :goto_10

    .line 923
    :cond_c
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getEntryObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p0

    .line 922
    :goto_10
    invoke-direct {v2, p0}, Lorg/eclipse/jgit/submodule/SubmoduleConflict;-><init>(Lorg/eclipse/jgit/lib/ObjectId;)V

    const/4 p0, 0x0

    aput-object v2, v1, p0

    .line 924
    new-instance p0, Lorg/eclipse/jgit/submodule/SubmoduleConflict;

    if-nez p1, :cond_1c

    move-object p1, v3

    goto :goto_20

    .line 925
    :cond_1c
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getEntryObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    .line 924
    :goto_20
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/submodule/SubmoduleConflict;-><init>(Lorg/eclipse/jgit/lib/ObjectId;)V

    const/4 p1, 0x1

    aput-object p0, v1, p1

    .line 926
    new-instance p0, Lorg/eclipse/jgit/submodule/SubmoduleConflict;

    if-nez p2, :cond_2b

    goto :goto_2f

    .line 927
    :cond_2b
    invoke-virtual {p2}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getEntryObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    .line 926
    :goto_2f
    invoke-direct {p0, v3}, Lorg/eclipse/jgit/submodule/SubmoduleConflict;-><init>(Lorg/eclipse/jgit/lib/ObjectId;)V

    const/4 p1, 0x2

    aput-object p0, v1, p1

    .line 921
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/merge/MergeResult;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method private static defaultCommitNames()[Ljava/lang/String;
    .registers 3

    const-string v0, "OURS"

    const-string v1, "THEIRS"

    const-string v2, "BASE"

    .line 297
    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private doMerge(Lorg/eclipse/jgit/merge/MergeResult;)Lorg/eclipse/jgit/util/TemporaryBuffer;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/merge/MergeResult<",
            "Lorg/eclipse/jgit/diff/RawText;",
            ">;)",
            "Lorg/eclipse/jgit/util/TemporaryBuffer;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1098
    new-instance v0, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;

    .line 1099
    iget-object v1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->db:Lorg/eclipse/jgit/lib/Repository;

    if-eqz v1, :cond_f

    invoke-virtual {p0}, Lorg/eclipse/jgit/merge/ResolveMerger;->nonNullRepo()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object v1

    goto :goto_10

    :cond_f
    const/4 v1, 0x0

    :goto_10
    iget v2, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->inCoreLimit:I

    .line 1098
    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;-><init>(Ljava/io/File;I)V

    .line 1102
    :try_start_15
    new-instance v1, Lorg/eclipse/jgit/merge/MergeFormatter;

    invoke-direct {v1}, Lorg/eclipse/jgit/merge/MergeFormatter;-><init>()V

    .line 1103
    iget-object v2, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->commitNames:[Ljava/lang/String;

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 1102
    invoke-virtual {v1, v0, p1, v2, v3}, Lorg/eclipse/jgit/merge/MergeFormatter;->formatMerge(Ljava/io/OutputStream;Lorg/eclipse/jgit/merge/MergeResult;Ljava/util/List;Ljava/nio/charset/Charset;)V

    .line 1104
    invoke-virtual {v0}, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;->close()V
    :try_end_28
    .catchall {:try_start_15 .. :try_end_28} :catchall_29

    return-object v0

    :catchall_29
    move-exception p1

    .line 1108
    invoke-virtual {v0}, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;->destroy()V

    .line 1110
    throw p1
.end method

.method private static getInCoreLimit(Lorg/eclipse/jgit/lib/Config;)I
    .registers 4

    const-string v0, "inCoreLimit"

    const/high16 v1, 0xa00000

    const-string v2, "merge"

    .line 292
    invoke-virtual {p0, v2, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method private static getMergeAlgorithm(Lorg/eclipse/jgit/lib/Config;)Lorg/eclipse/jgit/merge/MergeAlgorithm;
    .registers 5

    const-string v0, "algorithm"

    .line 287
    sget-object v1, Lorg/eclipse/jgit/diff/DiffAlgorithm$SupportedAlgorithm;->HISTOGRAM:Lorg/eclipse/jgit/diff/DiffAlgorithm$SupportedAlgorithm;

    const-string v2, "diff"

    const/4 v3, 0x0

    .line 285
    invoke-virtual {p0, v2, v3, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getEnum(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Enum;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/diff/DiffAlgorithm$SupportedAlgorithm;

    .line 288
    new-instance v0, Lorg/eclipse/jgit/merge/MergeAlgorithm;

    invoke-static {p0}, Lorg/eclipse/jgit/diff/DiffAlgorithm;->getAlgorithm(Lorg/eclipse/jgit/diff/DiffAlgorithm$SupportedAlgorithm;)Lorg/eclipse/jgit/diff/DiffAlgorithm;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/merge/MergeAlgorithm;-><init>(Lorg/eclipse/jgit/diff/DiffAlgorithm;)V

    return-object v0
.end method

.method private getRawText(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/attributes/Attributes;)Lorg/eclipse/jgit/diff/RawText;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/BinaryBlobException;
        }
    .end annotation

    .line 1155
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 1156
    new-instance p1, Lorg/eclipse/jgit/diff/RawText;

    const/4 p2, 0x0

    new-array p2, p2, [B

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/diff/RawText;-><init>([B)V

    return-object p1

    .line 1158
    :cond_13
    invoke-static {}, Lorg/eclipse/jgit/util/LfsFactory;->getInstance()Lorg/eclipse/jgit/util/LfsFactory;

    move-result-object v0

    .line 1159
    invoke-virtual {p0}, Lorg/eclipse/jgit/merge/ResolveMerger;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v1

    iget-object v2, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    const/4 v3, 0x3

    invoke-virtual {v2, p1, v3}, Lorg/eclipse/jgit/lib/ObjectReader;->open(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object p1

    const-string v2, "merge"

    .line 1160
    invoke-virtual {p2, v2}, Lorg/eclipse/jgit/attributes/Attributes;->get(Ljava/lang/String;)Lorg/eclipse/jgit/attributes/Attribute;

    move-result-object p2

    .line 1158
    invoke-virtual {v0, v1, p1, p2}, Lorg/eclipse/jgit/util/LfsFactory;->applySmudgeFilter(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/ObjectLoader;Lorg/eclipse/jgit/attributes/Attribute;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object p1

    const/high16 p2, 0x3200000

    .line 1162
    invoke-static {p1, p2}, Lorg/eclipse/jgit/diff/RawText;->load(Lorg/eclipse/jgit/lib/ObjectLoader;I)Lorg/eclipse/jgit/diff/RawText;

    move-result-object p1

    return-object p1
.end method

.method private insertMergeResult(Lorg/eclipse/jgit/util/TemporaryBuffer;Lorg/eclipse/jgit/attributes/Attributes;)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1116
    invoke-virtual {p1}, Lorg/eclipse/jgit/util/TemporaryBuffer;->openInputStream()Ljava/io/InputStream;

    move-result-object v2

    const/4 v6, 0x0

    .line 1117
    :try_start_5
    invoke-static {}, Lorg/eclipse/jgit/util/LfsFactory;->getInstance()Lorg/eclipse/jgit/util/LfsFactory;

    move-result-object v0

    .line 1118
    invoke-virtual {p0}, Lorg/eclipse/jgit/merge/ResolveMerger;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v1

    .line 1119
    invoke-virtual {p1}, Lorg/eclipse/jgit/util/TemporaryBuffer;->length()J

    move-result-wide v3

    const-string p1, "merge"

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/attributes/Attributes;->get(Ljava/lang/String;)Lorg/eclipse/jgit/attributes/Attribute;

    move-result-object v5

    .line 1117
    invoke-virtual/range {v0 .. v5}, Lorg/eclipse/jgit/util/LfsFactory;->applyCleanFilter(Lorg/eclipse/jgit/lib/Repository;Ljava/io/InputStream;JLorg/eclipse/jgit/attributes/Attribute;)Lorg/eclipse/jgit/util/LfsFactory$LfsInputStream;

    move-result-object p1
    :try_end_1b
    .catchall {:try_start_5 .. :try_end_1b} :catchall_36

    .line 1120
    :try_start_1b
    invoke-virtual {p0}, Lorg/eclipse/jgit/merge/ResolveMerger;->getObjectInserter()Lorg/eclipse/jgit/lib/ObjectInserter;

    move-result-object p2

    invoke-virtual {p1}, Lorg/eclipse/jgit/util/LfsFactory$LfsInputStream;->getLength()J

    move-result-wide v0

    const/4 v2, 0x3

    invoke-virtual {p2, v2, v0, v1, p1}, Lorg/eclipse/jgit/lib/ObjectInserter;->insert(IJLjava/io/InputStream;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p2
    :try_end_28
    .catchall {:try_start_1b .. :try_end_28} :catchall_2e

    if-eqz p1, :cond_2d

    .line 1121
    :try_start_2a
    invoke-virtual {p1}, Lorg/eclipse/jgit/util/LfsFactory$LfsInputStream;->close()V

    :cond_2d
    return-object p2

    :catchall_2e
    move-exception p2

    move-object v6, p2

    if-eqz p1, :cond_35

    invoke-virtual {p1}, Lorg/eclipse/jgit/util/LfsFactory$LfsInputStream;->close()V

    :cond_35
    throw v6
    :try_end_36
    .catchall {:try_start_2a .. :try_end_36} :catchall_36

    :catchall_36
    move-exception p1

    if-eqz v6, :cond_3f

    if-eq v6, p1, :cond_3e

    invoke-virtual {v6, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3e
    move-object p1, v6

    :cond_3f
    throw p1
.end method

.method private static isGitLink(I)Z
    .registers 2

    .line 1170
    sget-object v0, Lorg/eclipse/jgit/lib/FileMode;->GITLINK:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {v0, p0}, Lorg/eclipse/jgit/lib/FileMode;->equals(I)Z

    move-result p0

    return p0
.end method

.method private isIndexDirty()Z
    .registers 7

    .line 962
    iget-boolean v0, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->inCore:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    return v1

    .line 965
    :cond_6
    iget-object v0, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    const/4 v2, 0x3

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawMode(I)I

    move-result v0

    .line 966
    iget-object v3, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawMode(I)I

    move-result v3

    .line 969
    invoke-static {v0}, Lorg/eclipse/jgit/merge/ResolveMerger;->nonTree(I)Z

    move-result v5

    if-eqz v5, :cond_25

    if-ne v3, v0, :cond_24

    .line 970
    iget-object v0, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v0, v2, v4}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->idEqual(II)Z

    move-result v0

    if-nez v0, :cond_25

    :cond_24
    move v1, v4

    :cond_25
    if-eqz v1, :cond_34

    .line 972
    iget-object v0, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->failingPaths:Ljava/util/Map;

    .line 973
    iget-object v2, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getPathString()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;->DIRTY_INDEX:Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_34
    return v1
.end method

.method private isWorktreeDirty(Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;Lorg/eclipse/jgit/dircache/DirCacheEntry;)Z
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 982
    :cond_4
    iget-object v1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawMode(I)I

    move-result v1

    .line 983
    iget-object v3, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawMode(I)I

    move-result v3

    if-eqz p2, :cond_1b

    .line 988
    iget-object v2, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {p1, p2, v4, v2}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->isModified(Lorg/eclipse/jgit/dircache/DirCacheEntry;ZLorg/eclipse/jgit/lib/ObjectReader;)Z

    move-result p1

    goto :goto_2e

    .line 990
    :cond_1b
    invoke-virtual {p1, v3}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->isModeDifferent(I)Z

    move-result p1

    if-nez p1, :cond_2e

    .line 991
    invoke-static {v1}, Lorg/eclipse/jgit/merge/ResolveMerger;->nonTree(I)Z

    move-result p2

    if-eqz p2, :cond_2e

    .line 992
    iget-object p1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {p1, v2, v4}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->idEqual(II)Z

    move-result p1

    xor-int/2addr p1, v4

    :cond_2e
    :goto_2e
    if-eqz p1, :cond_37

    const/16 p2, 0x4000

    if-ne v1, p2, :cond_37

    if-nez v3, :cond_37

    goto :goto_38

    :cond_37
    move v0, p1

    :goto_38
    if-eqz v0, :cond_47

    .line 1000
    iget-object p1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->failingPaths:Ljava/util/Map;

    iget-object p2, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {p2}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getPathString()Ljava/lang/String;

    move-result-object p2

    .line 1001
    sget-object v1, Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;->DIRTY_WORKTREE:Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;

    .line 1000
    invoke-interface {p1, p2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_47
    return v0
.end method

.method private keep(Lorg/eclipse/jgit/dircache/DirCacheEntry;)Lorg/eclipse/jgit/dircache/DirCacheEntry;
    .registers 5

    .line 490
    new-instance v0, Lorg/eclipse/jgit/dircache/DirCacheEntry;

    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getRawPath()[B

    move-result-object v1

    .line 491
    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getStage()I

    move-result v2

    .line 490
    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/dircache/DirCacheEntry;-><init>([BI)V

    .line 492
    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setFileMode(Lorg/eclipse/jgit/lib/FileMode;)V

    .line 493
    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 494
    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getLastModifiedInstant()Ljava/time/Instant;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setLastModified(Ljava/time/Instant;)V

    .line 495
    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getLength()I

    move-result p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setLength(I)V

    .line 496
    iget-object p1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->builder:Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->add(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V

    return-object v0
.end method

.method private mergeFileModes(III)I
    .registers 4

    if-ne p2, p3, :cond_3

    return p2

    :cond_3
    if-ne p1, p2, :cond_10

    .line 1145
    sget-object p1, Lorg/eclipse/jgit/lib/FileMode;->MISSING:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/FileMode;->getBits()I

    move-result p1

    if-ne p3, p1, :cond_e

    goto :goto_f

    :cond_e
    move p2, p3

    :goto_f
    return p2

    :cond_10
    if-ne p1, p3, :cond_1c

    .line 1148
    sget-object p1, Lorg/eclipse/jgit/lib/FileMode;->MISSING:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/FileMode;->getBits()I

    move-result p1

    if-ne p2, p1, :cond_1b

    move p2, p3

    :cond_1b
    return p2

    .line 1149
    :cond_1c
    sget-object p1, Lorg/eclipse/jgit/lib/FileMode;->MISSING:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/FileMode;->getBits()I

    move-result p1

    return p1
.end method

.method private static nonTree(I)Z
    .registers 2

    if-eqz p0, :cond_c

    .line 1166
    sget-object v0, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {v0, p0}, Lorg/eclipse/jgit/lib/FileMode;->equals(I)Z

    move-result p0

    if-nez p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method private updateIndex(Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;Lorg/eclipse/jgit/merge/MergeResult;Lorg/eclipse/jgit/attributes/Attributes;)V
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;",
            "Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;",
            "Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;",
            "Lorg/eclipse/jgit/merge/MergeResult<",
            "Lorg/eclipse/jgit/diff/RawText;",
            ">;",
            "Lorg/eclipse/jgit/attributes/Attributes;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;,
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 1026
    :try_start_1
    invoke-direct {p0, p4}, Lorg/eclipse/jgit/merge/ResolveMerger;->doMerge(Lorg/eclipse/jgit/merge/MergeResult;)Lorg/eclipse/jgit/util/TemporaryBuffer;

    move-result-object v1
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_b9

    .line 1027
    :try_start_5
    iget-boolean v2, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->inCore:Z

    if-eqz v2, :cond_a

    goto :goto_e

    .line 1028
    :cond_a
    invoke-direct {p0, v1, p5}, Lorg/eclipse/jgit/merge/ResolveMerger;->writeMergedFile(Lorg/eclipse/jgit/util/TemporaryBuffer;Lorg/eclipse/jgit/attributes/Attributes;)Ljava/io/File;

    move-result-object v0

    .line 1029
    :goto_e
    invoke-virtual {p4}, Lorg/eclipse/jgit/merge/MergeResult;->containsConflicts()Z

    move-result v2

    if-eqz v2, :cond_55

    .line 1033
    iget-object p5, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {p5}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawPath()[B

    move-result-object v3

    const/4 v5, 0x1

    sget-object v6, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    const-wide/16 v7, 0x0

    move-object v2, p0

    move-object v4, p1

    invoke-direct/range {v2 .. v8}, Lorg/eclipse/jgit/merge/ResolveMerger;->add([BLorg/eclipse/jgit/treewalk/CanonicalTreeParser;ILjava/time/Instant;J)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    .line 1034
    iget-object p1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawPath()[B

    move-result-object v3

    const/4 v5, 0x2

    sget-object v6, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    const-wide/16 v7, 0x0

    move-object v2, p0

    move-object v4, p2

    invoke-direct/range {v2 .. v8}, Lorg/eclipse/jgit/merge/ResolveMerger;->add([BLorg/eclipse/jgit/treewalk/CanonicalTreeParser;ILjava/time/Instant;J)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    .line 1035
    iget-object p1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawPath()[B

    move-result-object v3

    const/4 v5, 0x3

    sget-object v6, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    const-wide/16 v7, 0x0

    move-object v2, p0

    move-object v4, p3

    invoke-direct/range {v2 .. v8}, Lorg/eclipse/jgit/merge/ResolveMerger;->add([BLorg/eclipse/jgit/treewalk/CanonicalTreeParser;ILjava/time/Instant;J)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    .line 1036
    iget-object p1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->mergeResults:Ljava/util/Map;

    iget-object p2, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {p2}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getPathString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4f
    .catchall {:try_start_5 .. :try_end_4f} :catchall_b6

    if-eqz v1, :cond_54

    .line 1059
    invoke-virtual {v1}, Lorg/eclipse/jgit/util/TemporaryBuffer;->destroy()V

    :cond_54
    return-void

    .line 1042
    :cond_55
    :try_start_55
    new-instance p1, Lorg/eclipse/jgit/dircache/DirCacheEntry;

    iget-object p2, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {p2}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getPathString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/dircache/DirCacheEntry;-><init>(Ljava/lang/String;)V

    .line 1046
    iget-object p2, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawMode(I)I

    move-result p2

    iget-object p3, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    const/4 p4, 0x1

    invoke-virtual {p3, p4}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawMode(I)I

    move-result p3

    .line 1047
    iget-object p4, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    const/4 v2, 0x2

    invoke-virtual {p4, v2}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawMode(I)I

    move-result p4

    .line 1046
    invoke-direct {p0, p2, p3, p4}, Lorg/eclipse/jgit/merge/ResolveMerger;->mergeFileModes(III)I

    move-result p2

    .line 1048
    sget-object p3, Lorg/eclipse/jgit/lib/FileMode;->MISSING:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {p3}, Lorg/eclipse/jgit/lib/FileMode;->getBits()I

    move-result p3

    if-ne p2, p3, :cond_84

    .line 1049
    sget-object p2, Lorg/eclipse/jgit/lib/FileMode;->REGULAR_FILE:Lorg/eclipse/jgit/lib/FileMode;

    goto :goto_88

    :cond_84
    invoke-static {p2}, Lorg/eclipse/jgit/lib/FileMode;->fromBits(I)Lorg/eclipse/jgit/lib/FileMode;

    move-result-object p2

    .line 1048
    :goto_88
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setFileMode(Lorg/eclipse/jgit/lib/FileMode;)V

    if-eqz v0, :cond_a4

    .line 1052
    invoke-virtual {p0}, Lorg/eclipse/jgit/merge/ResolveMerger;->nonNullRepo()Lorg/eclipse/jgit/lib/Repository;

    move-result-object p2

    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/Repository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object p2

    invoke-virtual {p2, v0}, Lorg/eclipse/jgit/util/FS;->lastModifiedInstant(Ljava/io/File;)Ljava/time/Instant;

    move-result-object p2

    .line 1051
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setLastModified(Ljava/time/Instant;)V

    .line 1053
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide p2

    long-to-int p2, p2

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setLength(I)V

    .line 1055
    :cond_a4
    invoke-direct {p0, v1, p5}, Lorg/eclipse/jgit/merge/ResolveMerger;->insertMergeResult(Lorg/eclipse/jgit/util/TemporaryBuffer;Lorg/eclipse/jgit/attributes/Attributes;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 1056
    iget-object p2, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->builder:Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->add(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V
    :try_end_b0
    .catchall {:try_start_55 .. :try_end_b0} :catchall_b6

    if-eqz v1, :cond_b5

    .line 1059
    invoke-virtual {v1}, Lorg/eclipse/jgit/util/TemporaryBuffer;->destroy()V

    :cond_b5
    return-void

    :catchall_b6
    move-exception p1

    move-object v0, v1

    goto :goto_ba

    :catchall_b9
    move-exception p1

    :goto_ba
    if-eqz v0, :cond_bf

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/TemporaryBuffer;->destroy()V

    .line 1061
    :cond_bf
    throw p1
.end method

.method private writeMergedFile(Lorg/eclipse/jgit/util/TemporaryBuffer;Lorg/eclipse/jgit/attributes/Attributes;)Ljava/io/File;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 1078
    invoke-virtual {p0}, Lorg/eclipse/jgit/merge/ResolveMerger;->nonNullRepo()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getWorkTree()Ljava/io/File;

    move-result-object v0

    .line 1079
    invoke-virtual {p0}, Lorg/eclipse/jgit/merge/ResolveMerger;->nonNullRepo()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v1

    .line 1080
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v3}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getPathString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1081
    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 1082
    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/util/FS;->exists(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_28

    .line 1083
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 1086
    :cond_28
    sget-object v0, Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;->CHECKOUT_OP:Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;

    iget-object v1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->workingTreeOptions:Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;

    .line 1085
    invoke-static {v0, v1, p2}, Lorg/eclipse/jgit/util/io/EolStreamTypeUtil;->detectStreamType(Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;Lorg/eclipse/jgit/attributes/Attributes;)Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    move-result-object p2

    const/4 v0, 0x0

    .line 1089
    :try_start_31
    new-instance v1, Ljava/io/BufferedOutputStream;

    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v3}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 1088
    invoke-static {v1, p2}, Lorg/eclipse/jgit/util/io/EolStreamTypeUtil;->wrapOutputStream(Ljava/io/OutputStream;Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;)Ljava/io/OutputStream;

    move-result-object p2
    :try_end_3f
    .catchall {:try_start_31 .. :try_end_3f} :catchall_4f

    .line 1091
    :try_start_3f
    invoke-virtual {p1, p2, v0}, Lorg/eclipse/jgit/util/TemporaryBuffer;->writeTo(Ljava/io/OutputStream;Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    :try_end_42
    .catchall {:try_start_3f .. :try_end_42} :catchall_48

    if-eqz p2, :cond_47

    .line 1092
    :try_start_44
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    :cond_47
    return-object v2

    :catchall_48
    move-exception v0

    if-eqz p2, :cond_4e

    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    :cond_4e
    throw v0
    :try_end_4f
    .catchall {:try_start_44 .. :try_end_4f} :catchall_4f

    :catchall_4f
    move-exception p1

    if-eqz v0, :cond_58

    if-eq v0, p1, :cond_57

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_57
    move-object p1, v0

    :cond_58
    throw p1
.end method


# virtual methods
.method protected addCheckoutMetadata(Ljava/lang/String;Lorg/eclipse/jgit/attributes/Attributes;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 514
    iget-object v0, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->checkoutMetadata:Ljava/util/Map;

    if-eqz v0, :cond_1e

    .line 516
    sget-object v0, Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;->CHECKOUT_OP:Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;

    iget-object v1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->workingTreeOptions:Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;

    .line 515
    invoke-static {v0, v1, p2}, Lorg/eclipse/jgit/util/io/EolStreamTypeUtil;->detectStreamType(Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;Lorg/eclipse/jgit/attributes/Attributes;)Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    move-result-object p2

    .line 517
    new-instance v0, Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;

    .line 518
    iget-object v1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    const-string v2, "smudge"

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getFilterCommand(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 517
    invoke-direct {v0, p2, v1}, Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;-><init>(Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;Ljava/lang/String;)V

    .line 519
    iget-object p2, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->checkoutMetadata:Ljava/util/Map;

    invoke-interface {p2, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1e
    return-void
.end method

.method protected addDeletion(Ljava/lang/String;ZLorg/eclipse/jgit/attributes/Attributes;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 559
    iget-object v0, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->toBeDeleted:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz p2, :cond_a

    .line 561
    invoke-virtual {p0, p1, p3}, Lorg/eclipse/jgit/merge/ResolveMerger;->addCheckoutMetadata(Ljava/lang/String;Lorg/eclipse/jgit/attributes/Attributes;)V

    :cond_a
    return-void
.end method

.method protected addToCheckout(Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/attributes/Attributes;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 539
    iget-object v0, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->toBeCheckedOut:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 540
    invoke-virtual {p0, p1, p3}, Lorg/eclipse/jgit/merge/ResolveMerger;->addCheckoutMetadata(Ljava/lang/String;Lorg/eclipse/jgit/attributes/Attributes;)V

    return-void
.end method

.method protected cleanUp()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NoWorkTreeException;,
            Lorg/eclipse/jgit/errors/CorruptObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 438
    iget-boolean v0, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->inCore:Z

    if-eqz v0, :cond_a

    .line 439
    iget-object v0, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->modifiedFiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void

    .line 443
    :cond_a
    invoke-virtual {p0}, Lorg/eclipse/jgit/merge/ResolveMerger;->nonNullRepo()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->readDirCache()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v0

    .line 444
    iget-object v1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->modifiedFiles:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 445
    :goto_18
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1f

    return-void

    .line 446
    :cond_1f
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 447
    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/dircache/DirCache;->getEntry(Ljava/lang/String;)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object v3

    if-eqz v3, :cond_3b

    .line 449
    iget-object v4, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->db:Lorg/eclipse/jgit/lib/Repository;

    iget-object v5, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    .line 450
    iget-object v6, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->checkoutMetadata:Ljava/util/Map;

    invoke-interface {v6, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;

    const/4 v6, 0x0

    .line 449
    invoke-static {v4, v3, v5, v6, v2}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->checkoutEntry(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/lib/ObjectReader;ZLorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;)V

    .line 452
    :cond_3b
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_18
.end method

.method public failed()Z
    .registers 2

    .line 1266
    iget-object v0, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->failingPaths:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public getCommitNames()[Ljava/lang/String;
    .registers 2

    .line 1197
    iget-object v0, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->commitNames:[Ljava/lang/String;

    return-object v0
.end method

.method public getContentMergeStrategy()Lorg/eclipse/jgit/merge/ContentMergeStrategy;
    .registers 2

    .line 363
    iget-object v0, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->contentStrategy:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    return-object v0
.end method

.method public getFailingPaths()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;",
            ">;"
        }
    .end annotation

    .line 1255
    iget-object v0, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->failingPaths:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 v0, 0x0

    goto :goto_c

    :cond_a
    iget-object v0, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->failingPaths:Ljava/util/Map;

    :goto_c
    return-object v0
.end method

.method public getMergeResults()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/merge/MergeResult<",
            "+",
            "Lorg/eclipse/jgit/diff/Sequence;",
            ">;>;"
        }
    .end annotation

    .line 1243
    iget-object v0, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->mergeResults:Ljava/util/Map;

    return-object v0
.end method

.method public getModifiedFiles()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1220
    iget-object v0, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->modifiedFiles:Ljava/util/List;

    return-object v0
.end method

.method public getResultTreeId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 1176
    iget-object v0, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->resultTree:Lorg/eclipse/jgit/lib/ObjectId;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_a

    :cond_6
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectId;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    :goto_a
    return-object v0
.end method

.method public getToBeCheckedOut()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/dircache/DirCacheEntry;",
            ">;"
        }
    .end annotation

    .line 1234
    iget-object v0, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->toBeCheckedOut:Ljava/util/Map;

    return-object v0
.end method

.method public getUnmergedPaths()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1208
    iget-object v0, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->unmergedPaths:Ljava/util/List;

    return-object v0
.end method

.method protected mergeImpl()Z
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 381
    iget-boolean v0, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->implicitDirCache:Z

    if-eqz v0, :cond_e

    .line 382
    invoke-virtual {p0}, Lorg/eclipse/jgit/merge/ResolveMerger;->nonNullRepo()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->lockDirCache()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->dircache:Lorg/eclipse/jgit/dircache/DirCache;

    .line 384
    :cond_e
    iget-boolean v0, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->inCore:Z

    if-nez v0, :cond_19

    .line 385
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->checkoutMetadata:Ljava/util/Map;

    :cond_19
    const/4 v0, 0x0

    .line 388
    :try_start_1a
    invoke-virtual {p0}, Lorg/eclipse/jgit/merge/ResolveMerger;->mergeBase()Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v1

    iget-object v2, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->sourceTrees:[Lorg/eclipse/jgit/revwalk/RevTree;

    const/4 v3, 0x0

    aget-object v2, v2, v3

    iget-object v4, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->sourceTrees:[Lorg/eclipse/jgit/revwalk/RevTree;

    const/4 v5, 0x1

    aget-object v4, v4, v5

    invoke-virtual {p0, v1, v2, v4, v3}, Lorg/eclipse/jgit/merge/ResolveMerger;->mergeTrees(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;Lorg/eclipse/jgit/revwalk/RevTree;Lorg/eclipse/jgit/revwalk/RevTree;Z)Z

    move-result v1
    :try_end_2c
    .catchall {:try_start_1a .. :try_end_2c} :catchall_38

    .line 391
    iput-object v0, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->checkoutMetadata:Ljava/util/Map;

    .line 392
    iget-boolean v0, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->implicitDirCache:Z

    if-eqz v0, :cond_37

    .line 393
    iget-object v0, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->dircache:Lorg/eclipse/jgit/dircache/DirCache;

    invoke-virtual {v0}, Lorg/eclipse/jgit/dircache/DirCache;->unlock()V

    :cond_37
    return v1

    :catchall_38
    move-exception v1

    .line 391
    iput-object v0, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->checkoutMetadata:Ljava/util/Map;

    .line 392
    iget-boolean v0, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->implicitDirCache:Z

    if-eqz v0, :cond_44

    .line 393
    iget-object v0, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->dircache:Lorg/eclipse/jgit/dircache/DirCache;

    invoke-virtual {v0}, Lorg/eclipse/jgit/dircache/DirCache;->unlock()V

    .line 395
    :cond_44
    throw v1
.end method

.method protected mergeTreeWalk(Lorg/eclipse/jgit/treewalk/TreeWalk;Z)Z
    .registers 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object v8, p0

    move-object/from16 v9, p1

    .line 1402
    iget-object v0, v8, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getTreeCount()I

    move-result v0

    const/4 v10, 0x1

    const/4 v11, 0x0

    const/4 v12, 0x4

    if-le v0, v12, :cond_10

    move v13, v10

    goto :goto_11

    :cond_10
    move v13, v11

    .line 1404
    :goto_11
    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getAttributesNodeProvider()Lorg/eclipse/jgit/attributes/AttributesNodeProvider;

    move-result-object v0

    if-eqz v0, :cond_19

    move v14, v10

    goto :goto_1a

    :cond_19
    move v14, v11

    .line 1405
    :cond_1a
    :goto_1a
    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->next()Z

    move-result v0

    if-nez v0, :cond_21

    return v10

    .line 1407
    :cond_21
    const-class v0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    invoke-virtual {v9, v11, v0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    .line 1408
    const-class v0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    invoke-virtual {v9, v10, v0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    const/4 v0, 0x2

    .line 1409
    const-class v3, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    invoke-virtual {v9, v0, v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    const/4 v0, 0x3

    .line 1410
    const-class v4, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;

    invoke-virtual {v9, v0, v4}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;

    if-eqz v13, :cond_52

    .line 1412
    const-class v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    .line 1411
    invoke-virtual {v9, v12, v0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    goto :goto_53

    :cond_52
    const/4 v0, 0x0

    :goto_53
    move-object v5, v0

    if-eqz v14, :cond_5b

    .line 1414
    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getAttributes()Lorg/eclipse/jgit/attributes/Attributes;

    move-result-object v0

    goto :goto_5d

    .line 1415
    :cond_5b
    sget-object v0, Lorg/eclipse/jgit/merge/ResolveMerger;->NO_ATTRIBUTES:Lorg/eclipse/jgit/attributes/Attributes;

    :goto_5d
    move-object v7, v0

    move-object v0, p0

    move/from16 v6, p2

    .line 1406
    invoke-virtual/range {v0 .. v7}, Lorg/eclipse/jgit/merge/ResolveMerger;->processEntry(Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;ZLorg/eclipse/jgit/attributes/Attributes;)Z

    move-result v0

    if-nez v0, :cond_6b

    .line 1416
    invoke-virtual {p0}, Lorg/eclipse/jgit/merge/ResolveMerger;->cleanUp()V

    return v11

    .line 1419
    :cond_6b
    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->isSubtree()Z

    move-result v0

    if-eqz v0, :cond_1a

    iget-boolean v0, v8, Lorg/eclipse/jgit/merge/ResolveMerger;->enterSubtree:Z

    if-eqz v0, :cond_1a

    .line 1420
    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->enterSubtree()V

    goto :goto_1a
.end method

.method protected mergeTrees(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;Lorg/eclipse/jgit/revwalk/RevTree;Lorg/eclipse/jgit/revwalk/RevTree;Z)Z
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1340
    iget-object v0, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->dircache:Lorg/eclipse/jgit/dircache/DirCache;

    invoke-virtual {v0}, Lorg/eclipse/jgit/dircache/DirCache;->builder()Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->builder:Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    .line 1341
    new-instance v0, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;

    iget-object v1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->builder:Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;-><init>(Lorg/eclipse/jgit/dircache/DirCacheBuilder;)V

    .line 1343
    new-instance v1, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    iget-object v2, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->db:Lorg/eclipse/jgit/lib/Repository;

    iget-object v3, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-direct {v1, v2, v3}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/ObjectReader;)V

    iput-object v1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    .line 1344
    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    .line 1345
    iget-object p1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->addTree(Lorg/eclipse/jgit/lib/AnyObjectId;)I

    .line 1346
    iget-object p1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {p1, p3}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->addTree(Lorg/eclipse/jgit/lib/AnyObjectId;)I

    .line 1347
    iget-object p1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    move-result p1

    .line 1348
    iget-object p2, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->workingTreeIterator:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    if-eqz p2, :cond_3e

    .line 1349
    iget-object p3, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {p3, p2}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    .line 1350
    iget-object p2, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->workingTreeIterator:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    iget-object p3, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {p2, p3, p1}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->setDirCacheIterator(Lorg/eclipse/jgit/treewalk/TreeWalk;I)V

    goto :goto_45

    .line 1352
    :cond_3e
    iget-object p1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    sget-object p2, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->ANY_DIFF:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->setFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V

    .line 1355
    :goto_45
    iget-object p1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {p0, p1, p4}, Lorg/eclipse/jgit/merge/ResolveMerger;->mergeTreeWalk(Lorg/eclipse/jgit/treewalk/TreeWalk;Z)Z

    move-result p1

    const/4 p2, 0x0

    if-nez p1, :cond_4f

    return p2

    .line 1359
    :cond_4f
    iget-boolean p1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->inCore:Z

    const/4 p3, 0x0

    if-nez p1, :cond_6b

    .line 1363
    invoke-direct {p0}, Lorg/eclipse/jgit/merge/ResolveMerger;->checkout()V

    .line 1369
    iget-object p1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->builder:Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->commit()Z

    move-result p1

    if-eqz p1, :cond_62

    .line 1373
    iput-object p3, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->builder:Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    goto :goto_72

    .line 1370
    :cond_62
    invoke-virtual {p0}, Lorg/eclipse/jgit/merge/ResolveMerger;->cleanUp()V

    .line 1371
    new-instance p1, Lorg/eclipse/jgit/errors/IndexWriteException;

    invoke-direct {p1}, Lorg/eclipse/jgit/errors/IndexWriteException;-><init>()V

    throw p1

    .line 1376
    :cond_6b
    iget-object p1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->builder:Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->finish()V

    .line 1377
    iput-object p3, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->builder:Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    .line 1380
    :goto_72
    invoke-virtual {p0}, Lorg/eclipse/jgit/merge/ResolveMerger;->getUnmergedPaths()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_90

    invoke-virtual {p0}, Lorg/eclipse/jgit/merge/ResolveMerger;->failed()Z

    move-result p1

    if-nez p1, :cond_90

    .line 1381
    iget-object p1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->dircache:Lorg/eclipse/jgit/dircache/DirCache;

    invoke-virtual {p0}, Lorg/eclipse/jgit/merge/ResolveMerger;->getObjectInserter()Lorg/eclipse/jgit/lib/ObjectInserter;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/dircache/DirCache;->writeTree(Lorg/eclipse/jgit/lib/ObjectInserter;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->resultTree:Lorg/eclipse/jgit/lib/ObjectId;

    const/4 p1, 0x1

    return p1

    .line 1384
    :cond_90
    iput-object p3, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->resultTree:Lorg/eclipse/jgit/lib/ObjectId;

    return p2
.end method

.method protected processEntry(Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;ZLorg/eclipse/jgit/attributes/Attributes;)Z
    .registers 24
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Lorg/eclipse/jgit/errors/CorruptObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v7, p0

    move-object/from16 v8, p5

    move-object/from16 v9, p7

    const/4 v10, 0x1

    .line 618
    iput-boolean v10, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->enterSubtree:Z

    .line 619
    iget-object v0, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v0, v10}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawMode(I)I

    move-result v11

    .line 620
    iget-object v0, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    const/4 v6, 0x2

    invoke-virtual {v0, v6}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawMode(I)I

    move-result v12

    .line 621
    iget-object v0, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    const/4 v13, 0x0

    invoke-virtual {v0, v13}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawMode(I)I

    move-result v0

    .line 622
    invoke-static {v11}, Lorg/eclipse/jgit/merge/ResolveMerger;->isGitLink(I)Z

    move-result v1

    if-nez v1, :cond_31

    invoke-static {v12}, Lorg/eclipse/jgit/merge/ResolveMerger;->isGitLink(I)Z

    move-result v1

    if-nez v1, :cond_31

    .line 623
    invoke-static {v0}, Lorg/eclipse/jgit/merge/ResolveMerger;->isGitLink(I)Z

    move-result v1

    if-nez v1, :cond_31

    move v1, v13

    goto :goto_32

    :cond_31
    move v1, v10

    :goto_32
    if-nez v11, :cond_39

    if-nez v12, :cond_39

    if-nez v0, :cond_39

    return v10

    .line 628
    :cond_39
    invoke-direct/range {p0 .. p0}, Lorg/eclipse/jgit/merge/ResolveMerger;->isIndexDirty()Z

    move-result v2

    if-eqz v2, :cond_40

    return v13

    :cond_40
    if-eqz p4, :cond_4e

    .line 633
    invoke-virtual/range {p4 .. p4}, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;->getDirCacheEntry()Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object v2

    if-nez v2, :cond_49

    goto :goto_4e

    .line 642
    :cond_49
    invoke-virtual/range {p4 .. p4}, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;->getDirCacheEntry()Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object v2

    goto :goto_73

    .line 636
    :cond_4e
    :goto_4e
    invoke-static {v11}, Lorg/eclipse/jgit/merge/ResolveMerger;->nonTree(I)Z

    move-result v2

    if-eqz v2, :cond_72

    .line 637
    new-instance v2, Lorg/eclipse/jgit/dircache/DirCacheEntry;

    iget-object v3, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v3}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawPath()[B

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/eclipse/jgit/dircache/DirCacheEntry;-><init>([B)V

    .line 638
    iget-object v3, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v3, v10}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getObjectId(I)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 639
    iget-object v3, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v3, v10}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getFileMode(I)Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setFileMode(Lorg/eclipse/jgit/lib/FileMode;)V

    goto :goto_73

    :cond_72
    const/4 v2, 0x0

    :goto_73
    move-object v14, v2

    .line 645
    invoke-static {v11}, Lorg/eclipse/jgit/merge/ResolveMerger;->nonTree(I)Z

    move-result v2

    if-eqz v2, :cond_118

    invoke-static {v12}, Lorg/eclipse/jgit/merge/ResolveMerger;->nonTree(I)Z

    move-result v2

    if-eqz v2, :cond_118

    iget-object v2, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v2, v10, v6}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->idEqual(II)Z

    move-result v2

    if-eqz v2, :cond_118

    if-ne v11, v12, :cond_8e

    .line 651
    invoke-direct {v7, v14}, Lorg/eclipse/jgit/merge/ResolveMerger;->keep(Lorg/eclipse/jgit/dircache/DirCacheEntry;)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    return v10

    .line 658
    :cond_8e
    invoke-direct {v7, v0, v11, v12}, Lorg/eclipse/jgit/merge/ResolveMerger;->mergeFileModes(III)I

    move-result v0

    .line 659
    sget-object v1, Lorg/eclipse/jgit/lib/FileMode;->MISSING:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/FileMode;->getBits()I

    move-result v1

    if-eq v0, v1, :cond_c4

    if-ne v0, v11, :cond_a0

    .line 662
    invoke-direct {v7, v14}, Lorg/eclipse/jgit/merge/ResolveMerger;->keep(Lorg/eclipse/jgit/dircache/DirCacheEntry;)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    goto :goto_c3

    .line 666
    :cond_a0
    invoke-direct {v7, v8, v14}, Lorg/eclipse/jgit/merge/ResolveMerger;->isWorktreeDirty(Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;Lorg/eclipse/jgit/dircache/DirCacheEntry;)Z

    move-result v0

    if-eqz v0, :cond_a7

    return v13

    .line 672
    :cond_a7
    iget-object v0, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawPath()[B

    move-result-object v1

    const/4 v3, 0x0

    .line 673
    sget-object v4, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    const-wide/16 v5, 0x0

    move-object/from16 v0, p0

    move-object/from16 v2, p3

    .line 672
    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/merge/ResolveMerger;->add([BLorg/eclipse/jgit/treewalk/CanonicalTreeParser;ILjava/time/Instant;J)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object v0

    .line 674
    iget-object v1, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getPathString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1, v0, v9}, Lorg/eclipse/jgit/merge/ResolveMerger;->addToCheckout(Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/attributes/Attributes;)V

    :goto_c3
    return v10

    :cond_c4
    if-nez p6, :cond_117

    .line 684
    iget-object v0, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawPath()[B

    move-result-object v1

    const/4 v3, 0x1

    sget-object v4, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    const-wide/16 v5, 0x0

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/merge/ResolveMerger;->add([BLorg/eclipse/jgit/treewalk/CanonicalTreeParser;ILjava/time/Instant;J)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    .line 685
    iget-object v0, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawPath()[B

    move-result-object v1

    const/4 v3, 0x2

    sget-object v4, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    move-object/from16 v0, p0

    move-object/from16 v2, p2

    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/merge/ResolveMerger;->add([BLorg/eclipse/jgit/treewalk/CanonicalTreeParser;ILjava/time/Instant;J)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    .line 686
    iget-object v0, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawPath()[B

    move-result-object v1

    const/4 v3, 0x3

    sget-object v4, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    move-object/from16 v0, p0

    move-object/from16 v2, p3

    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/merge/ResolveMerger;->add([BLorg/eclipse/jgit/treewalk/CanonicalTreeParser;ILjava/time/Instant;J)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    .line 687
    iget-object v0, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->unmergedPaths:Ljava/util/List;

    iget-object v1, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getPathString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 688
    iget-object v0, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->mergeResults:Ljava/util/Map;

    iget-object v1, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getPathString()Ljava/lang/String;

    move-result-object v1

    .line 689
    new-instance v2, Lorg/eclipse/jgit/merge/MergeResult;

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/eclipse/jgit/merge/MergeResult;-><init>(Ljava/util/List;)V

    .line 688
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_117
    return v10

    :cond_118
    if-ne v0, v12, :cond_128

    .line 694
    iget-object v2, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v2, v13, v6}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->idEqual(II)Z

    move-result v2

    if-eqz v2, :cond_128

    if-eqz v14, :cond_127

    .line 698
    invoke-direct {v7, v14}, Lorg/eclipse/jgit/merge/ResolveMerger;->keep(Lorg/eclipse/jgit/dircache/DirCacheEntry;)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    :cond_127
    return v10

    :cond_128
    if-ne v0, v11, :cond_183

    .line 703
    iget-object v2, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v2, v13, v10}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->idEqual(II)Z

    move-result v2

    if-eqz v2, :cond_183

    .line 708
    invoke-direct {v7, v8, v14}, Lorg/eclipse/jgit/merge/ResolveMerger;->isWorktreeDirty(Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;Lorg/eclipse/jgit/dircache/DirCacheEntry;)Z

    move-result v1

    if-eqz v1, :cond_139

    return v13

    .line 710
    :cond_139
    invoke-static {v12}, Lorg/eclipse/jgit/merge/ResolveMerger;->nonTree(I)Z

    move-result v1

    if-eqz v1, :cond_15e

    .line 714
    iget-object v0, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawPath()[B

    move-result-object v1

    const/4 v3, 0x0

    .line 715
    sget-object v4, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    const-wide/16 v5, 0x0

    move-object/from16 v0, p0

    move-object/from16 v2, p3

    .line 714
    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/merge/ResolveMerger;->add([BLorg/eclipse/jgit/treewalk/CanonicalTreeParser;ILjava/time/Instant;J)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object v0

    if-eqz v0, :cond_15d

    .line 717
    iget-object v1, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getPathString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1, v0, v9}, Lorg/eclipse/jgit/merge/ResolveMerger;->addToCheckout(Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/attributes/Attributes;)V

    :cond_15d
    return v10

    .line 724
    :cond_15e
    iget-object v1, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getTreeCount()I

    move-result v1

    const/4 v2, 0x4

    if-le v1, v2, :cond_170

    iget-object v1, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawMode(I)I

    move-result v1

    if-nez v1, :cond_170

    return v10

    :cond_170
    if-eqz v12, :cond_175

    if-ne v12, v0, :cond_175

    return v10

    .line 732
    :cond_175
    iget-object v0, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getPathString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11}, Lorg/eclipse/jgit/merge/ResolveMerger;->nonTree(I)Z

    move-result v1

    invoke-virtual {v7, v0, v1, v9}, Lorg/eclipse/jgit/merge/ResolveMerger;->addDeletion(Ljava/lang/String;ZLorg/eclipse/jgit/attributes/Attributes;)V

    return v10

    .line 736
    :cond_183
    iget-object v2, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->isSubtree()Z

    move-result v2

    if-eqz v2, :cond_1f7

    .line 741
    invoke-static {v11}, Lorg/eclipse/jgit/merge/ResolveMerger;->nonTree(I)Z

    move-result v2

    invoke-static {v12}, Lorg/eclipse/jgit/merge/ResolveMerger;->nonTree(I)Z

    move-result v3

    if-eq v2, v3, :cond_1f0

    if-eqz p6, :cond_19a

    .line 747
    iput-boolean v13, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->enterSubtree:Z

    return v10

    .line 750
    :cond_19a
    invoke-static {v0}, Lorg/eclipse/jgit/merge/ResolveMerger;->nonTree(I)Z

    move-result v0

    if-eqz v0, :cond_1b2

    .line 751
    iget-object v0, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawPath()[B

    move-result-object v1

    const/4 v3, 0x1

    sget-object v4, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    const-wide/16 v5, 0x0

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/merge/ResolveMerger;->add([BLorg/eclipse/jgit/treewalk/CanonicalTreeParser;ILjava/time/Instant;J)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    .line 752
    :cond_1b2
    invoke-static {v11}, Lorg/eclipse/jgit/merge/ResolveMerger;->nonTree(I)Z

    move-result v0

    if-eqz v0, :cond_1ca

    .line 753
    iget-object v0, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawPath()[B

    move-result-object v1

    const/4 v3, 0x2

    sget-object v4, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    const-wide/16 v5, 0x0

    move-object/from16 v0, p0

    move-object/from16 v2, p2

    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/merge/ResolveMerger;->add([BLorg/eclipse/jgit/treewalk/CanonicalTreeParser;ILjava/time/Instant;J)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    .line 754
    :cond_1ca
    invoke-static {v12}, Lorg/eclipse/jgit/merge/ResolveMerger;->nonTree(I)Z

    move-result v0

    if-eqz v0, :cond_1e2

    .line 755
    iget-object v0, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawPath()[B

    move-result-object v1

    const/4 v3, 0x3

    sget-object v4, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    const-wide/16 v5, 0x0

    move-object/from16 v0, p0

    move-object/from16 v2, p3

    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/merge/ResolveMerger;->add([BLorg/eclipse/jgit/treewalk/CanonicalTreeParser;ILjava/time/Instant;J)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    .line 756
    :cond_1e2
    iget-object v0, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->unmergedPaths:Ljava/util/List;

    iget-object v1, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getPathString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 757
    iput-boolean v13, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->enterSubtree:Z

    return v10

    .line 765
    :cond_1f0
    invoke-static {v11}, Lorg/eclipse/jgit/merge/ResolveMerger;->nonTree(I)Z

    move-result v0

    if-nez v0, :cond_1f7

    return v10

    .line 772
    :cond_1f7
    invoke-static {v11}, Lorg/eclipse/jgit/merge/ResolveMerger;->nonTree(I)Z

    move-result v0

    if-eqz v0, :cond_378

    invoke-static {v12}, Lorg/eclipse/jgit/merge/ResolveMerger;->nonTree(I)Z

    move-result v0

    if-eqz v0, :cond_378

    .line 774
    invoke-direct {v7, v8, v14}, Lorg/eclipse/jgit/merge/ResolveMerger;->isWorktreeDirty(Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;Lorg/eclipse/jgit/dircache/DirCacheEntry;)Z

    move-result v0

    .line 775
    invoke-virtual/range {p7 .. p7}, Lorg/eclipse/jgit/attributes/Attributes;->canBeContentMerged()Z

    move-result v2

    if-nez v2, :cond_210

    if-eqz v0, :cond_210

    return v13

    :cond_210
    if-eqz v1, :cond_227

    if-eqz p6, :cond_227

    .line 782
    iget-object v0, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawPath()[B

    move-result-object v1

    const/4 v3, 0x0

    sget-object v4, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    const-wide/16 v5, 0x0

    move-object/from16 v0, p0

    move-object/from16 v2, p2

    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/merge/ResolveMerger;->add([BLorg/eclipse/jgit/treewalk/CanonicalTreeParser;ILjava/time/Instant;J)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    return v10

    :cond_227
    if-eqz v1, :cond_279

    .line 785
    iget-object v0, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawPath()[B

    move-result-object v1

    const/4 v3, 0x1

    sget-object v4, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    const-wide/16 v5, 0x0

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/merge/ResolveMerger;->add([BLorg/eclipse/jgit/treewalk/CanonicalTreeParser;ILjava/time/Instant;J)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    .line 786
    iget-object v0, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawPath()[B

    move-result-object v1

    const/4 v3, 0x2

    sget-object v4, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    move-object/from16 v0, p0

    move-object/from16 v2, p2

    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/merge/ResolveMerger;->add([BLorg/eclipse/jgit/treewalk/CanonicalTreeParser;ILjava/time/Instant;J)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    .line 787
    iget-object v0, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawPath()[B

    move-result-object v1

    const/4 v3, 0x3

    sget-object v4, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    move-object/from16 v0, p0

    move-object/from16 v2, p3

    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/merge/ResolveMerger;->add([BLorg/eclipse/jgit/treewalk/CanonicalTreeParser;ILjava/time/Instant;J)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    .line 788
    invoke-static/range {p1 .. p3}, Lorg/eclipse/jgit/merge/ResolveMerger;->createGitLinksMergeResult(Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;)Lorg/eclipse/jgit/merge/MergeResult;

    move-result-object v0

    .line 790
    invoke-virtual {v0, v10}, Lorg/eclipse/jgit/merge/MergeResult;->setContainsConflicts(Z)V

    .line 791
    iget-object v1, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->mergeResults:Ljava/util/Map;

    iget-object v2, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getPathString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 792
    iget-object v0, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->unmergedPaths:Ljava/util/List;

    iget-object v1, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getPathString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return v10

    .line 794
    :cond_279
    invoke-virtual/range {p7 .. p7}, Lorg/eclipse/jgit/attributes/Attributes;->canBeContentMerged()Z

    move-result v1

    const/4 v8, 0x3

    if-nez v1, :cond_2f1

    .line 796
    invoke-static {}, Lorg/eclipse/jgit/merge/ResolveMerger;->$SWITCH_TABLE$org$eclipse$jgit$merge$ContentMergeStrategy()[I

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lorg/eclipse/jgit/merge/ResolveMerger;->getContentMergeStrategy()Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/merge/ContentMergeStrategy;->ordinal()I

    move-result v1

    aget v0, v0, v1

    if-eq v0, v6, :cond_2ed

    if-eq v0, v8, :cond_2d0

    .line 808
    iget-object v0, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawPath()[B

    move-result-object v1

    const/4 v3, 0x1

    sget-object v4, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    const-wide/16 v5, 0x0

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/merge/ResolveMerger;->add([BLorg/eclipse/jgit/treewalk/CanonicalTreeParser;ILjava/time/Instant;J)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    .line 809
    iget-object v0, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawPath()[B

    move-result-object v1

    const/4 v3, 0x2

    sget-object v4, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    move-object/from16 v0, p0

    move-object/from16 v2, p2

    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/merge/ResolveMerger;->add([BLorg/eclipse/jgit/treewalk/CanonicalTreeParser;ILjava/time/Instant;J)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    .line 810
    iget-object v0, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawPath()[B

    move-result-object v1

    const/4 v3, 0x3

    sget-object v4, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    move-object/from16 v0, p0

    move-object/from16 v2, p3

    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/merge/ResolveMerger;->add([BLorg/eclipse/jgit/treewalk/CanonicalTreeParser;ILjava/time/Instant;J)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    .line 813
    iget-object v0, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->unmergedPaths:Ljava/util/List;

    iget-object v1, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getPathString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return v10

    .line 801
    :cond_2d0
    iget-object v0, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawPath()[B

    move-result-object v1

    const/4 v3, 0x0

    .line 802
    sget-object v4, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    const-wide/16 v5, 0x0

    move-object/from16 v0, p0

    move-object/from16 v2, p3

    .line 801
    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/merge/ResolveMerger;->add([BLorg/eclipse/jgit/treewalk/CanonicalTreeParser;ILjava/time/Instant;J)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object v0

    .line 803
    iget-object v1, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getPathString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1, v0, v9}, Lorg/eclipse/jgit/merge/ResolveMerger;->addToCheckout(Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/attributes/Attributes;)V

    return v10

    .line 798
    :cond_2ed
    invoke-direct {v7, v14}, Lorg/eclipse/jgit/merge/ResolveMerger;->keep(Lorg/eclipse/jgit/dircache/DirCacheEntry;)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    return v10

    :cond_2f1
    if-eqz v0, :cond_2f4

    return v13

    .line 825
    :cond_2f4
    :try_start_2f4
    invoke-virtual/range {p0 .. p0}, Lorg/eclipse/jgit/merge/ResolveMerger;->getContentMergeStrategy()Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    move-result-object v5

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p7

    .line 824
    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/merge/ResolveMerger;->contentMerge(Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;Lorg/eclipse/jgit/attributes/Attributes;Lorg/eclipse/jgit/merge/ContentMergeStrategy;)Lorg/eclipse/jgit/merge/MergeResult;

    move-result-object v0
    :try_end_306
    .catch Lorg/eclipse/jgit/errors/BinaryBlobException; {:try_start_2f4 .. :try_end_306} :catch_308

    :goto_306
    move-object v6, v0

    goto :goto_327

    .line 827
    :catch_308
    invoke-static {}, Lorg/eclipse/jgit/merge/ResolveMerger;->$SWITCH_TABLE$org$eclipse$jgit$merge$ContentMergeStrategy()[I

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lorg/eclipse/jgit/merge/ResolveMerger;->getContentMergeStrategy()Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/merge/ContentMergeStrategy;->ordinal()I

    move-result v1

    aget v0, v0, v1

    if-eq v0, v6, :cond_374

    if-eq v0, v8, :cond_357

    .line 837
    new-instance v0, Lorg/eclipse/jgit/merge/MergeResult;

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/merge/MergeResult;-><init>(Ljava/util/List;)V

    .line 838
    invoke-virtual {v0, v10}, Lorg/eclipse/jgit/merge/MergeResult;->setContainsConflicts(Z)V

    goto :goto_306

    :goto_327
    if-eqz p6, :cond_32c

    .line 843
    invoke-virtual {v6, v13}, Lorg/eclipse/jgit/merge/MergeResult;->setContainsConflicts(Z)V

    :cond_32c
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object v4, v6

    move-object/from16 v5, p7

    .line 845
    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/merge/ResolveMerger;->updateIndex(Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;Lorg/eclipse/jgit/merge/MergeResult;Lorg/eclipse/jgit/attributes/Attributes;)V

    .line 846
    iget-object v0, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getPathString()Ljava/lang/String;

    move-result-object v0

    .line 847
    invoke-virtual {v6}, Lorg/eclipse/jgit/merge/MergeResult;->containsConflicts()Z

    move-result v1

    if-eqz v1, :cond_34d

    if-nez p6, :cond_34d

    .line 848
    iget-object v1, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->unmergedPaths:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 850
    :cond_34d
    iget-object v1, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->modifiedFiles:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 851
    invoke-virtual {v7, v0, v9}, Lorg/eclipse/jgit/merge/ResolveMerger;->addCheckoutMetadata(Ljava/lang/String;Lorg/eclipse/jgit/attributes/Attributes;)V

    goto/16 :goto_48e

    .line 832
    :cond_357
    iget-object v0, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawPath()[B

    move-result-object v1

    const/4 v3, 0x0

    .line 833
    sget-object v4, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    const-wide/16 v5, 0x0

    move-object/from16 v0, p0

    move-object/from16 v2, p3

    .line 832
    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/merge/ResolveMerger;->add([BLorg/eclipse/jgit/treewalk/CanonicalTreeParser;ILjava/time/Instant;J)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object v0

    .line 834
    iget-object v1, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getPathString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1, v0, v9}, Lorg/eclipse/jgit/merge/ResolveMerger;->addToCheckout(Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/attributes/Attributes;)V

    return v10

    .line 829
    :cond_374
    invoke-direct {v7, v14}, Lorg/eclipse/jgit/merge/ResolveMerger;->keep(Lorg/eclipse/jgit/dircache/DirCacheEntry;)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    return v10

    :cond_378
    if-eq v11, v12, :cond_48e

    if-eqz v11, :cond_384

    .line 854
    iget-object v0, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v0, v13, v10}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->idEqual(II)Z

    move-result v0

    if-eqz v0, :cond_38e

    :cond_384
    if-eqz v12, :cond_48e

    iget-object v0, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    .line 855
    invoke-virtual {v0, v13, v6}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->idEqual(II)Z

    move-result v0

    if-nez v0, :cond_48e

    :cond_38e
    if-eqz v1, :cond_3a6

    if-eqz p6, :cond_3a6

    .line 857
    iget-object v0, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawPath()[B

    move-result-object v1

    const/4 v3, 0x0

    sget-object v4, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    const-wide/16 v5, 0x0

    move-object/from16 v0, p0

    move-object/from16 v2, p2

    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/merge/ResolveMerger;->add([BLorg/eclipse/jgit/treewalk/CanonicalTreeParser;ILjava/time/Instant;J)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    goto/16 :goto_48e

    :cond_3a6
    if-eqz v1, :cond_3f9

    .line 859
    iget-object v0, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawPath()[B

    move-result-object v1

    const/4 v3, 0x1

    sget-object v4, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    const-wide/16 v5, 0x0

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/merge/ResolveMerger;->add([BLorg/eclipse/jgit/treewalk/CanonicalTreeParser;ILjava/time/Instant;J)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    .line 860
    iget-object v0, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawPath()[B

    move-result-object v1

    const/4 v3, 0x2

    sget-object v4, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    move-object/from16 v0, p0

    move-object/from16 v2, p2

    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/merge/ResolveMerger;->add([BLorg/eclipse/jgit/treewalk/CanonicalTreeParser;ILjava/time/Instant;J)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    .line 861
    iget-object v0, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawPath()[B

    move-result-object v1

    const/4 v3, 0x3

    sget-object v4, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    move-object/from16 v0, p0

    move-object/from16 v2, p3

    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/merge/ResolveMerger;->add([BLorg/eclipse/jgit/treewalk/CanonicalTreeParser;ILjava/time/Instant;J)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    .line 862
    invoke-static/range {p1 .. p3}, Lorg/eclipse/jgit/merge/ResolveMerger;->createGitLinksMergeResult(Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;)Lorg/eclipse/jgit/merge/MergeResult;

    move-result-object v0

    .line 864
    invoke-virtual {v0, v10}, Lorg/eclipse/jgit/merge/MergeResult;->setContainsConflicts(Z)V

    .line 865
    iget-object v1, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->mergeResults:Ljava/util/Map;

    iget-object v2, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getPathString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 866
    iget-object v0, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->unmergedPaths:Ljava/util/List;

    iget-object v1, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getPathString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_48e

    .line 873
    :cond_3f9
    :try_start_3f9
    sget-object v5, Lorg/eclipse/jgit/merge/ContentMergeStrategy;->CONFLICT:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p7

    .line 872
    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/merge/ResolveMerger;->contentMerge(Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;Lorg/eclipse/jgit/attributes/Attributes;Lorg/eclipse/jgit/merge/ContentMergeStrategy;)Lorg/eclipse/jgit/merge/MergeResult;

    move-result-object v0
    :try_end_409
    .catch Lorg/eclipse/jgit/errors/BinaryBlobException; {:try_start_3f9 .. :try_end_409} :catch_40a

    goto :goto_416

    .line 875
    :catch_40a
    new-instance v0, Lorg/eclipse/jgit/merge/MergeResult;

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/merge/MergeResult;-><init>(Ljava/util/List;)V

    .line 876
    invoke-virtual {v0, v10}, Lorg/eclipse/jgit/merge/MergeResult;->setContainsConflicts(Z)V

    :goto_416
    move-object v15, v0

    if-eqz p6, :cond_42b

    .line 883
    invoke-virtual {v15, v13}, Lorg/eclipse/jgit/merge/MergeResult;->setContainsConflicts(Z)V

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object v4, v15

    move-object/from16 v5, p7

    .line 884
    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/merge/ResolveMerger;->updateIndex(Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;Lorg/eclipse/jgit/merge/MergeResult;Lorg/eclipse/jgit/attributes/Attributes;)V

    goto :goto_48e

    .line 886
    :cond_42b
    iget-object v0, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawPath()[B

    move-result-object v1

    const/4 v3, 0x1

    sget-object v4, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    const-wide/16 v5, 0x0

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/merge/ResolveMerger;->add([BLorg/eclipse/jgit/treewalk/CanonicalTreeParser;ILjava/time/Instant;J)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    .line 888
    iget-object v0, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawPath()[B

    move-result-object v1

    const/4 v3, 0x2

    sget-object v4, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    move-object/from16 v0, p0

    move-object/from16 v2, p2

    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/merge/ResolveMerger;->add([BLorg/eclipse/jgit/treewalk/CanonicalTreeParser;ILjava/time/Instant;J)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    .line 890
    iget-object v0, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getRawPath()[B

    move-result-object v1

    const/4 v3, 0x3

    .line 891
    sget-object v4, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    move-object/from16 v0, p0

    move-object/from16 v2, p3

    .line 890
    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/merge/ResolveMerger;->add([BLorg/eclipse/jgit/treewalk/CanonicalTreeParser;ILjava/time/Instant;J)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object v0

    if-nez v11, :cond_478

    .line 896
    invoke-direct {v7, v8, v14}, Lorg/eclipse/jgit/merge/ResolveMerger;->isWorktreeDirty(Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;Lorg/eclipse/jgit/dircache/DirCacheEntry;)Z

    move-result v1

    if-eqz v1, :cond_467

    return v13

    .line 899
    :cond_467
    invoke-static {v12}, Lorg/eclipse/jgit/merge/ResolveMerger;->nonTree(I)Z

    move-result v1

    if-eqz v1, :cond_478

    if-eqz v0, :cond_478

    .line 901
    iget-object v1, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getPathString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1, v0, v9}, Lorg/eclipse/jgit/merge/ResolveMerger;->addToCheckout(Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/attributes/Attributes;)V

    .line 907
    :cond_478
    iget-object v0, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->unmergedPaths:Ljava/util/List;

    iget-object v1, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getPathString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 910
    iget-object v0, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->mergeResults:Ljava/util/Map;

    iget-object v1, v7, Lorg/eclipse/jgit/merge/ResolveMerger;->tw:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getPathString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_48e
    :goto_48e
    return v10
.end method

.method public setCommitNames([Ljava/lang/String;)V
    .registers 2

    .line 1187
    iput-object p1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->commitNames:[Ljava/lang/String;

    return-void
.end method

.method public setContentMergeStrategy(Lorg/eclipse/jgit/merge/ContentMergeStrategy;)V
    .registers 2

    if-nez p1, :cond_4

    .line 374
    sget-object p1, Lorg/eclipse/jgit/merge/ContentMergeStrategy;->CONFLICT:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    :cond_4
    iput-object p1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->contentStrategy:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    return-void
.end method

.method public setDirCache(Lorg/eclipse/jgit/dircache/DirCache;)V
    .registers 2

    .line 1283
    iput-object p1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->dircache:Lorg/eclipse/jgit/dircache/DirCache;

    const/4 p1, 0x0

    .line 1284
    iput-boolean p1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->implicitDirCache:Z

    return-void
.end method

.method public setWorkingTreeIterator(Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;)V
    .registers 2

    .line 1299
    iput-object p1, p0, Lorg/eclipse/jgit/merge/ResolveMerger;->workingTreeIterator:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    return-void
.end method

###### Class org.eclipse.jgit.merge.ResolveMerger.MergeFailureReason (org.eclipse.jgit.merge.ResolveMerger$MergeFailureReason)
.class public final enum Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;
.super Ljava/lang/Enum;
.source "ResolveMerger.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/merge/ResolveMerger;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "MergeFailureReason"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum COULD_NOT_DELETE:Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;

.field public static final enum DIRTY_INDEX:Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;

.field public static final enum DIRTY_WORKTREE:Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 94
    new-instance v0, Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;

    const-string v1, "DIRTY_INDEX"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;-><init>(Ljava/lang/String;I)V

    .line 95
    sput-object v0, Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;->DIRTY_INDEX:Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;

    .line 96
    new-instance v1, Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;

    const-string v3, "DIRTY_WORKTREE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;-><init>(Ljava/lang/String;I)V

    .line 97
    sput-object v1, Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;->DIRTY_WORKTREE:Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;

    .line 98
    new-instance v3, Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;

    const-string v5, "COULD_NOT_DELETE"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;-><init>(Ljava/lang/String;I)V

    .line 99
    sput-object v3, Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;->COULD_NOT_DELETE:Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;

    const/4 v5, 0x3

    new-array v5, v5, [Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    .line 93
    sput-object v5, Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;->ENUM$VALUES:[Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 93
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;->ENUM$VALUES:[Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
