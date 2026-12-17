###### Class org.eclipse.jgit.dircache.DirCacheCheckout (org.eclipse.jgit.dircache.DirCacheCheckout)
.class public Lorg/eclipse/jgit/dircache/DirCacheCheckout;
.super Ljava/lang/Object;
.source "DirCacheCheckout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;
    }
.end annotation


# static fields
.field private static final LOG:Lorg/slf4j/Logger;

.field private static final MAX_EXCEPTION_TEXT_SIZE:I = 0x2800


# instance fields
.field private builder:Lorg/eclipse/jgit/dircache/DirCacheBuilder;

.field private conflicts:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private dc:Lorg/eclipse/jgit/dircache/DirCache;

.field private failOnConflict:Z

.field private force:Z

.field private headCommitTree:Lorg/eclipse/jgit/lib/ObjectId;

.field private initialCheckout:Z

.field private kept:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mergeCommitTree:Lorg/eclipse/jgit/lib/ObjectId;

.field private monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

.field private performingCheckout:Z

.field private removed:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private repo:Lorg/eclipse/jgit/lib/Repository;

.field private toBeDeleted:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private updated:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;",
            ">;"
        }
    .end annotation
.end field

.field private walk:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

.field private workingTree:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 83
    const-class v0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;

    invoke-static {v0}, Lorg/slf4j/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/slf4j/Logger;

    move-result-object v0

    .line 82
    sput-object v0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->LOG:Lorg/slf4j/Logger;

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/dircache/DirCache;Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v2, 0x0

    .line 273
    new-instance v5, Lorg/eclipse/jgit/treewalk/FileTreeIterator;

    invoke-direct {v5, p1}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    move-object v4, p3

    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/dircache/DirCache;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/dircache/DirCache;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v2, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    .line 255
    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/dircache/DirCache;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/dircache/DirCache;Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 235
    new-instance v5, Lorg/eclipse/jgit/treewalk/FileTreeIterator;

    invoke-direct {v5, p1}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/dircache/DirCache;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/dircache/DirCache;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 206
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 115
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->updated:Ljava/util/HashMap;

    .line 117
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->conflicts:Ljava/util/ArrayList;

    .line 119
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->removed:Ljava/util/ArrayList;

    .line 121
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->kept:Ljava/util/ArrayList;

    const/4 v0, 0x1

    .line 135
    iput-boolean v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->failOnConflict:Z

    const/4 v1, 0x0

    .line 137
    iput-boolean v1, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->force:Z

    .line 139
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->toBeDeleted:Ljava/util/ArrayList;

    .line 145
    sget-object v2, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    iput-object v2, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    .line 209
    iput-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->repo:Lorg/eclipse/jgit/lib/Repository;

    .line 210
    iput-object p3, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->dc:Lorg/eclipse/jgit/dircache/DirCache;

    .line 211
    iput-object p2, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->headCommitTree:Lorg/eclipse/jgit/lib/ObjectId;

    .line 212
    iput-object p4, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->mergeCommitTree:Lorg/eclipse/jgit/lib/ObjectId;

    .line 213
    iput-object p5, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->workingTree:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    .line 214
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->isBare()Z

    move-result p2

    if-nez p2, :cond_4b

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getIndexFile()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_4b

    goto :goto_4c

    :cond_4b
    move v0, v1

    :goto_4c
    iput-boolean v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->initialCheckout:Z

    return-void
.end method

.method private addTree(Lorg/eclipse/jgit/treewalk/TreeWalk;Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p2, :cond_b

    .line 320
    new-instance p2, Lorg/eclipse/jgit/treewalk/EmptyTreeIterator;

    invoke-direct {p2}, Lorg/eclipse/jgit/treewalk/EmptyTreeIterator;-><init>()V

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    goto :goto_e

    .line 322
    :cond_b
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/lib/AnyObjectId;)I

    :goto_e
    return-void
.end method

.method private static checkValidPath(Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/dircache/InvalidPathException;
        }
    .end annotation

    .line 1653
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectChecker;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/ObjectChecker;-><init>()V

    .line 1654
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/SystemReader;->isWindows()Z

    move-result v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/ObjectChecker;->setSafeForWindows(Z)Lorg/eclipse/jgit/lib/ObjectChecker;

    move-result-object v0

    .line 1655
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/SystemReader;->isMacOS()Z

    move-result v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/ObjectChecker;->setSafeForMacOS(Z)Lorg/eclipse/jgit/lib/ObjectChecker;

    move-result-object v0

    :goto_1d
    if-nez p0, :cond_20

    return-void

    .line 1657
    :cond_20
    invoke-static {v0, p0}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->checkValidPathSegment(Lorg/eclipse/jgit/lib/ObjectChecker;Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;)V

    .line 1656
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getParent()Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    move-result-object p0

    goto :goto_1d
.end method

.method private static checkValidPathSegment(Lorg/eclipse/jgit/lib/ObjectChecker;Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/dircache/InvalidPathException;
        }
    .end annotation

    .line 1663
    :try_start_0
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getNameOffset()I

    move-result v0

    .line 1664
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getNameLength()I

    move-result v1

    add-int/2addr v1, v0

    .line 1665
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getEntryPathBuffer()[B

    move-result-object v2

    invoke-virtual {p0, v2, v0, v1}, Lorg/eclipse/jgit/lib/ObjectChecker;->checkPathSegment([BII)V
    :try_end_10
    .catch Lorg/eclipse/jgit/errors/CorruptObjectException; {:try_start_0 .. :try_end_10} :catch_11

    return-void

    :catch_11
    move-exception p0

    .line 1667
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getEntryPathString()Ljava/lang/String;

    move-result-object p1

    .line 1668
    new-instance v0, Lorg/eclipse/jgit/dircache/InvalidPathException;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/dircache/InvalidPathException;-><init>(Ljava/lang/String;)V

    .line 1669
    invoke-virtual {v0, p0}, Lorg/eclipse/jgit/dircache/InvalidPathException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 1670
    throw v0
.end method

.method public static checkoutEntry(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/lib/ObjectReader;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1413
    invoke-static {p0, p1, p2, v0, v1}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->checkoutEntry(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/lib/ObjectReader;ZLorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;)V

    return-void
.end method

.method public static checkoutEntry(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/lib/ObjectReader;ZLorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;)V
    .registers 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p1

    if-nez p4, :cond_7

    .line 1457
    sget-object v1, Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;->EMPTY:Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;

    goto :goto_9

    :cond_7
    move-object/from16 v1, p4

    .line 1458
    :goto_9
    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    move-object/from16 v3, p2

    invoke-virtual {v3, v2}, Lorg/eclipse/jgit/lib/ObjectReader;->open(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v8

    .line 1459
    new-instance v9, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getWorkTree()Ljava/io/File;

    move-result-object v2

    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getPathString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v9, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1460
    invoke-virtual {v9}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    .line 1461
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_2d

    .line 1462
    invoke-static {v2}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;)V

    :cond_2d
    const/4 v10, 0x1

    .line 1464
    invoke-static {v2, v10}, Lorg/eclipse/jgit/util/FileUtils;->mkdirs(Ljava/io/File;Z)V

    .line 1465
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v11

    .line 1466
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v3

    sget-object v4, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;->KEY:Lorg/eclipse/jgit/lib/Config$SectionParser;

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/lib/StoredConfig;->get(Lorg/eclipse/jgit/lib/Config$SectionParser;)Ljava/lang/Object;

    move-result-object v3

    move-object v12, v3

    check-cast v12, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;

    .line 1467
    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v3

    sget-object v4, Lorg/eclipse/jgit/lib/FileMode;->SYMLINK:Lorg/eclipse/jgit/lib/FileMode;

    if-ne v3, v4, :cond_74

    .line 1468
    invoke-virtual {v12}, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;->getSymLinks()Lorg/eclipse/jgit/lib/CoreConfig$SymLinks;

    move-result-object v3

    sget-object v4, Lorg/eclipse/jgit/lib/CoreConfig$SymLinks;->TRUE:Lorg/eclipse/jgit/lib/CoreConfig$SymLinks;

    if-ne v3, v4, :cond_74

    .line 1469
    invoke-virtual {v8}, Lorg/eclipse/jgit/lib/ObjectLoader;->getBytes()[B

    move-result-object v1

    .line 1470
    invoke-static {v1}, Lorg/eclipse/jgit/util/RawParseUtils;->decode([B)Ljava/lang/String;

    move-result-object v2

    if-eqz p3, :cond_65

    .line 1471
    invoke-virtual {v9}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_65

    .line 1472
    invoke-static {v9, v10}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V

    .line 1474
    :cond_65
    invoke-virtual {v11, v9, v2}, Lorg/eclipse/jgit/util/FS;->createSymLink(Ljava/io/File;Ljava/lang/String;)V

    .line 1475
    array-length v1, v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setLength(I)V

    .line 1476
    invoke-virtual {v11, v9}, Lorg/eclipse/jgit/util/FS;->lastModifiedInstant(Ljava/io/File;)Ljava/time/Instant;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setLastModified(Ljava/time/Instant;)V

    return-void

    .line 1480
    :cond_74
    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    .line 1481
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v5, 0xc8

    const/4 v13, 0x0

    if-le v4, v5, :cond_85

    .line 1482
    invoke-virtual {v3, v13, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 1485
    :cond_85
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "._"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    .line 1484
    invoke-static {v3, v4, v2}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v14

    .line 1487
    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getPathString()Ljava/lang/String;

    move-result-object v3

    .line 1488
    new-instance v7, Ljava/io/FileOutputStream;

    invoke-direct {v7, v14}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    move-object v2, p0

    move-object v4, v1

    move-object v5, v8

    move-object v6, v12

    .line 1487
    invoke-static/range {v2 .. v7}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->getContent(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;Lorg/eclipse/jgit/lib/ObjectLoader;Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;Ljava/io/OutputStream;)V

    .line 1494
    iget-object v2, v1, Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;->eolStreamType:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    sget-object v3, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->DIRECT:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    if-ne v2, v3, :cond_bb

    .line 1495
    iget-object v1, v1, Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;->smudgeFilterCommand:Ljava/lang/String;

    if-nez v1, :cond_bb

    .line 1496
    invoke-virtual {v8}, Lorg/eclipse/jgit/lib/ObjectLoader;->getSize()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setLength(J)V

    goto :goto_c2

    .line 1498
    :cond_bb
    invoke-virtual {v14}, Ljava/io/File;->length()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setLength(J)V

    .line 1501
    :goto_c2
    invoke-virtual {v12}, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;->isFileMode()Z

    move-result v1

    if-eqz v1, :cond_ed

    invoke-virtual {v11}, Lorg/eclipse/jgit/util/FS;->supportsExecute()Z

    move-result v1

    if-eqz v1, :cond_ed

    .line 1502
    sget-object v1, Lorg/eclipse/jgit/lib/FileMode;->EXECUTABLE_FILE:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getRawMode()I

    move-result v2

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/lib/FileMode;->equals(I)Z

    move-result v1

    if-eqz v1, :cond_e4

    .line 1503
    invoke-virtual {v11, v14}, Lorg/eclipse/jgit/util/FS;->canExecute(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_ed

    .line 1504
    invoke-virtual {v11, v14, v10}, Lorg/eclipse/jgit/util/FS;->setExecute(Ljava/io/File;Z)Z

    goto :goto_ed

    .line 1506
    :cond_e4
    invoke-virtual {v11, v14}, Lorg/eclipse/jgit/util/FS;->canExecute(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_ed

    .line 1507
    invoke-virtual {v11, v14, v13}, Lorg/eclipse/jgit/util/FS;->setExecute(Ljava/io/File;Z)Z

    :cond_ed
    :goto_ed
    if-eqz p3, :cond_f8

    .line 1511
    :try_start_ef
    invoke-virtual {v9}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_f8

    .line 1512
    invoke-static {v9, v10}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V

    :cond_f8
    new-array v1, v10, [Ljava/nio/file/CopyOption;

    .line 1514
    sget-object v2, Ljava/nio/file/StandardCopyOption;->ATOMIC_MOVE:Ljava/nio/file/StandardCopyOption;

    aput-object v2, v1, v13

    invoke-static {v14, v9, v1}, Lorg/eclipse/jgit/util/FileUtils;->rename(Ljava/io/File;Ljava/io/File;[Ljava/nio/file/CopyOption;)V
    :try_end_101
    .catch Ljava/io/IOException; {:try_start_ef .. :try_end_101} :catch_114
    .catchall {:try_start_ef .. :try_end_101} :catchall_112

    .line 1521
    invoke-virtual {v14}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_10a

    .line 1522
    invoke-static {v14}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;)V

    .line 1525
    :cond_10a
    invoke-virtual {v11, v9}, Lorg/eclipse/jgit/util/FS;->lastModifiedInstant(Ljava/io/File;)Ljava/time/Instant;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setLastModified(Ljava/time/Instant;)V

    return-void

    :catchall_112
    move-exception v0

    goto :goto_134

    :catch_114
    move-exception v0

    .line 1516
    :try_start_115
    new-instance v1, Ljava/io/IOException;

    .line 1517
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->renameFileFailed:Ljava/lang/String;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    .line 1518
    invoke-virtual {v14}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v13

    invoke-virtual {v9}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v10

    .line 1517
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 1516
    invoke-direct {v1, v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
    :try_end_134
    .catchall {:try_start_115 .. :try_end_134} :catchall_112

    .line 1521
    :goto_134
    invoke-virtual {v14}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_13d

    .line 1522
    invoke-static {v14}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;)V

    .line 1524
    :cond_13d
    throw v0
.end method

.method private checkoutGitlink(Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheEntry;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 624
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->getWorkTree()Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 625
    invoke-static {v0, p1}, Lorg/eclipse/jgit/util/FileUtils;->mkdirs(Ljava/io/File;Z)V

    .line 626
    iget-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object p1

    .line 627
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/util/FS;->lastModifiedInstant(Ljava/io/File;)Ljava/time/Instant;

    move-result-object p1

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setLastModified(Ljava/time/Instant;)V

    return-void
.end method

.method private cleanUpConflicts()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CheckoutConflictException;
        }
    .end annotation

    .line 1289
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->conflicts:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_d

    return-void

    :cond_d
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 1290
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/Repository;->getWorkTree()Ljava/io/File;

    move-result-object v3

    invoke-direct {v2, v3, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1291
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    move-result v3

    if-eqz v3, :cond_28

    .line 1294
    invoke-direct {p0, v2}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->removeEmptyParents(Ljava/io/File;)V

    goto :goto_6

    .line 1292
    :cond_28
    new-instance v0, Lorg/eclipse/jgit/errors/CheckoutConflictException;

    .line 1293
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->cannotDeleteFile:Ljava/lang/String;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    .line 1292
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/errors/CheckoutConflictException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private conflict(Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)V
    .registers 7

    .line 1193
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->conflicts:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-eqz p2, :cond_19

    .line 1197
    new-instance p1, Lorg/eclipse/jgit/dircache/DirCacheEntry;

    invoke-virtual {p2}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getPathString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-direct {p1, v0, v1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;-><init>(Ljava/lang/String;I)V

    .line 1198
    invoke-virtual {p1, p2, v1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->copyMetaData(Lorg/eclipse/jgit/dircache/DirCacheEntry;Z)V

    .line 1199
    iget-object p2, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->builder:Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->add(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V

    :cond_19
    if-eqz p3, :cond_44

    .line 1202
    sget-object p1, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {p3}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->getEntryFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_44

    .line 1203
    new-instance p1, Lorg/eclipse/jgit/dircache/DirCacheEntry;

    invoke-virtual {p3}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->getEntryPathString()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x2

    invoke-direct {p1, p2, v0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;-><init>(Ljava/lang/String;I)V

    .line 1204
    invoke-virtual {p3}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->getEntryFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setFileMode(Lorg/eclipse/jgit/lib/FileMode;)V

    .line 1205
    invoke-virtual {p3}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->getEntryObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 1206
    iget-object p2, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->builder:Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->add(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V

    :cond_44
    if-eqz p4, :cond_6f

    .line 1209
    sget-object p1, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {p4}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->getEntryFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6f

    .line 1210
    new-instance p1, Lorg/eclipse/jgit/dircache/DirCacheEntry;

    invoke-virtual {p4}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->getEntryPathString()Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x3

    invoke-direct {p1, p2, p3}, Lorg/eclipse/jgit/dircache/DirCacheEntry;-><init>(Ljava/lang/String;I)V

    .line 1211
    invoke-virtual {p4}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->getEntryFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setFileMode(Lorg/eclipse/jgit/lib/FileMode;)V

    .line 1212
    invoke-virtual {p4}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->getEntryObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 1213
    iget-object p2, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->builder:Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->add(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V

    :cond_6f
    return-void
.end method

.method private doCheckout()Z
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;,
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Lorg/eclipse/jgit/errors/CheckoutConflictException;,
            Lorg/eclipse/jgit/errors/IndexWriteException;,
            Lorg/eclipse/jgit/api/errors/CanceledException;
        }
    .end annotation

    .line 493
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->toBeDeleted:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v0, 0x0

    .line 494
    :try_start_6
    iget-object v1, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->getObjectDatabase()Lorg/eclipse/jgit/lib/ObjectDatabase;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectDatabase;->newReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v1
    :try_end_10
    .catchall {:try_start_6 .. :try_end_10} :catchall_210

    .line 495
    :try_start_10
    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->headCommitTree:Lorg/eclipse/jgit/lib/ObjectId;

    if-eqz v2, :cond_18

    .line 496
    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->preScanTwoTrees()V

    goto :goto_1b

    .line 498
    :cond_18
    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->prescanOneTree()V

    .line 500
    :goto_1b
    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->conflicts:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_3c

    .line 501
    iget-boolean v2, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->failOnConflict:Z

    if-nez v2, :cond_2c

    .line 504
    invoke-direct {p0}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->cleanUpConflicts()V

    goto :goto_3c

    .line 502
    :cond_2c
    new-instance v0, Lorg/eclipse/jgit/errors/CheckoutConflictException;

    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->conflicts:Ljava/util/ArrayList;

    new-array v3, v3, [Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    invoke-direct {v0, v2}, Lorg/eclipse/jgit/errors/CheckoutConflictException;-><init>([Ljava/lang/String;)V

    throw v0

    .line 508
    :cond_3c
    :goto_3c
    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->builder:Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    invoke-virtual {v2}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->finish()V

    .line 511
    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->removed:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    iget-object v4, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->updated:Ljava/util/HashMap;

    invoke-virtual {v4}, Ljava/util/HashMap;->size()I

    move-result v4

    add-int/2addr v2, v4

    iget-object v4, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->conflicts:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    add-int/2addr v2, v4

    .line 512
    iget-object v4, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v5

    iget-object v5, v5, Lorg/eclipse/jgit/internal/JGitText;->checkingOutFiles:Ljava/lang/String;

    invoke-interface {v4, v5, v2}, Lorg/eclipse/jgit/lib/ProgressMonitor;->beginTask(Ljava/lang/String;I)V

    const/4 v2, 0x1

    .line 514
    iput-boolean v2, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->performingCheckout:Z

    .line 520
    new-instance v4, Lorg/eclipse/jgit/util/IntList;

    invoke-direct {v4}, Lorg/eclipse/jgit/util/IntList;-><init>()V

    .line 521
    iget-object v5, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->removed:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    sub-int/2addr v5, v2

    move-object v6, v0

    move-object v7, v6

    :goto_71
    if-gez v5, :cond_18c

    if-eqz v6, :cond_78

    .line 547
    invoke-direct {p0, v6}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->removeEmptyParents(Ljava/io/File;)V

    .line 549
    :cond_78
    iget-object v5, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->removed:Ljava/util/ArrayList;

    invoke-static {v5, v4}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->filterOut(Ljava/util/ArrayList;Lorg/eclipse/jgit/util/IntList;)Ljava/util/ArrayList;

    move-result-object v4

    iput-object v4, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->removed:Ljava/util/ArrayList;

    .line 551
    iget-object v4, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->updated:Ljava/util/HashMap;

    .line 552
    invoke-virtual {v4}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4
    :try_end_8a
    .catchall {:try_start_10 .. :try_end_8a} :catchall_209

    .line 555
    :goto_8a
    :try_start_8a
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5
    :try_end_8e
    .catch Ljava/lang/Exception; {:try_start_8a .. :try_end_8e} :catch_173
    .catchall {:try_start_8a .. :try_end_8e} :catchall_209

    if-nez v5, :cond_11b

    .line 586
    :try_start_90
    iget-object v4, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->conflicts:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_96
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_bb

    .line 613
    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {v2}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    .line 616
    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->builder:Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    invoke-virtual {v2}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->commit()Z

    move-result v2
    :try_end_a7
    .catchall {:try_start_90 .. :try_end_a7} :catchall_209

    if-eqz v2, :cond_b5

    if-eqz v1, :cond_ae

    .line 618
    :try_start_ab
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V
    :try_end_ae
    .catchall {:try_start_ab .. :try_end_ae} :catchall_210

    .line 619
    :cond_ae
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->toBeDeleted:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    return v0

    .line 617
    :cond_b5
    :try_start_b5
    new-instance v0, Lorg/eclipse/jgit/errors/IndexWriteException;

    invoke-direct {v0}, Lorg/eclipse/jgit/errors/IndexWriteException;-><init>()V

    throw v0

    .line 586
    :cond_bb
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 590
    iget-object v6, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->dc:Lorg/eclipse/jgit/dircache/DirCache;

    invoke-virtual {v6, v5}, Lorg/eclipse/jgit/dircache/DirCache;->findEntry(Ljava/lang/String;)I

    move-result v6

    if-ltz v6, :cond_f3

    .line 592
    :goto_c9
    iget-object v7, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->dc:Lorg/eclipse/jgit/dircache/DirCache;

    invoke-virtual {v7}, Lorg/eclipse/jgit/dircache/DirCache;->getEntryCount()I

    move-result v7

    if-lt v6, v7, :cond_d2

    goto :goto_f3

    .line 593
    :cond_d2
    iget-object v7, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->dc:Lorg/eclipse/jgit/dircache/DirCache;

    invoke-virtual {v7, v6}, Lorg/eclipse/jgit/dircache/DirCache;->getEntry(I)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object v7

    .line 594
    invoke-virtual {v7}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getPathString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_e3

    goto :goto_f3

    .line 597
    :cond_e3
    invoke-virtual {v7}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getStage()I

    move-result v8

    const/4 v9, 0x3

    if-ne v8, v9, :cond_f0

    .line 598
    iget-object v5, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-static {v5, v7, v1, v3, v0}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->checkoutEntry(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/lib/ObjectReader;ZLorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;)V

    goto :goto_f3

    :cond_f0
    add-int/lit8 v6, v6, 0x1

    goto :goto_c9

    .line 606
    :cond_f3
    :goto_f3
    iget-object v5, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {v5, v2}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    .line 607
    iget-object v5, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {v5}, Lorg/eclipse/jgit/lib/ProgressMonitor;->isCancelled()Z

    move-result v5

    if-nez v5, :cond_101

    goto :goto_96

    .line 608
    :cond_101
    new-instance v0, Lorg/eclipse/jgit/api/errors/CanceledException;

    .line 609
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->operationCanceled:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    .line 610
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v5

    iget-object v5, v5, Lorg/eclipse/jgit/internal/JGitText;->checkingOutFiles:Ljava/lang/String;

    aput-object v5, v2, v3

    .line 608
    invoke-static {v4, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lorg/eclipse/jgit/api/errors/CanceledException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_11b
    .catchall {:try_start_b5 .. :try_end_11b} :catchall_209

    .line 556
    :cond_11b
    :try_start_11b
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;
    :try_end_121
    .catch Ljava/lang/Exception; {:try_start_11b .. :try_end_121} :catch_173
    .catchall {:try_start_11b .. :try_end_121} :catchall_209

    .line 557
    :try_start_121
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 558
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;

    .line 559
    iget-object v8, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->dc:Lorg/eclipse/jgit/dircache/DirCache;

    invoke-virtual {v8, v6}, Lorg/eclipse/jgit/dircache/DirCache;->getEntry(Ljava/lang/String;)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object v8

    .line 560
    sget-object v9, Lorg/eclipse/jgit/lib/FileMode;->GITLINK:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {v8}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getRawMode()I

    move-result v10

    invoke-virtual {v9, v10}, Lorg/eclipse/jgit/lib/FileMode;->equals(I)Z

    move-result v9

    if-eqz v9, :cond_143

    .line 561
    invoke-direct {p0, v6, v8}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->checkoutGitlink(Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheEntry;)V

    goto :goto_148

    .line 563
    :cond_143
    iget-object v6, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-static {v6, v8, v1, v3, v7}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->checkoutEntry(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/lib/ObjectReader;ZLorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;)V
    :try_end_148
    .catch Ljava/lang/Exception; {:try_start_121 .. :try_end_148} :catch_171
    .catchall {:try_start_121 .. :try_end_148} :catchall_209

    .line 567
    :goto_148
    :try_start_148
    iget-object v5, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {v5, v2}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    .line 568
    iget-object v5, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {v5}, Lorg/eclipse/jgit/lib/ProgressMonitor;->isCancelled()Z

    move-result v5

    if-nez v5, :cond_157

    goto/16 :goto_8a

    .line 569
    :cond_157
    new-instance v5, Lorg/eclipse/jgit/api/errors/CanceledException;

    .line 570
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v6

    iget-object v6, v6, Lorg/eclipse/jgit/internal/JGitText;->operationCanceled:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    .line 571
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v7

    iget-object v7, v7, Lorg/eclipse/jgit/internal/JGitText;->checkingOutFiles:Ljava/lang/String;

    aput-object v7, v2, v3

    .line 569
    invoke-static {v6, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v5, v2}, Lorg/eclipse/jgit/api/errors/CanceledException;-><init>(Ljava/lang/String;)V

    throw v5
    :try_end_171
    .catch Ljava/lang/Exception; {:try_start_148 .. :try_end_171} :catch_173
    .catchall {:try_start_148 .. :try_end_171} :catchall_209

    :catch_171
    move-exception v0

    goto :goto_176

    :catch_173
    move-exception v2

    move-object v5, v0

    move-object v0, v2

    :goto_176
    if-eqz v5, :cond_17b

    .line 578
    :try_start_178
    invoke-interface {v4}, Ljava/util/Iterator;->remove()V

    .line 580
    :cond_17b
    :goto_17b
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_18b

    .line 581
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 582
    invoke-interface {v4}, Ljava/util/Iterator;->remove()V

    goto :goto_17b

    .line 584
    :cond_18b
    throw v0

    .line 522
    :cond_18c
    iget-object v6, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->removed:Ljava/util/ArrayList;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 523
    new-instance v8, Ljava/io/File;

    iget-object v9, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v9}, Lorg/eclipse/jgit/lib/Repository;->getWorkTree()Ljava/io/File;

    move-result-object v9

    invoke-direct {v8, v9, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 524
    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    move-result v9

    if-nez v9, :cond_1c6

    iget-object v9, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v9}, Lorg/eclipse/jgit/lib/Repository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v9

    invoke-virtual {v9, v8}, Lorg/eclipse/jgit/util/FS;->exists(Ljava/io/File;)Z

    move-result v9

    if-eqz v9, :cond_1c6

    .line 530
    iget-object v9, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v9}, Lorg/eclipse/jgit/lib/Repository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v9

    invoke-virtual {v9, v8}, Lorg/eclipse/jgit/util/FS;->isDirectory(Ljava/io/File;)Z

    move-result v9

    if-nez v9, :cond_1dd

    .line 531
    invoke-virtual {v4, v5}, Lorg/eclipse/jgit/util/IntList;->add(I)V

    .line 532
    iget-object v9, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->toBeDeleted:Ljava/util/ArrayList;

    invoke-virtual {v9, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1dd

    :cond_1c6
    if-eqz v7, :cond_1dc

    .line 535
    invoke-static {v6, v7}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->isSamePrefix(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_1dc

    .line 536
    new-instance v9, Ljava/io/File;

    iget-object v10, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v10}, Lorg/eclipse/jgit/lib/Repository;->getWorkTree()Ljava/io/File;

    move-result-object v10

    invoke-direct {v9, v10, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p0, v9}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->removeEmptyParents(Ljava/io/File;)V

    :cond_1dc
    move-object v7, v6

    .line 539
    :cond_1dd
    :goto_1dd
    iget-object v6, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {v6, v2}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    .line 540
    iget-object v6, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {v6}, Lorg/eclipse/jgit/lib/ProgressMonitor;->isCancelled()Z

    move-result v6

    if-nez v6, :cond_1ef

    add-int/lit8 v5, v5, -0x1

    move-object v6, v8

    goto/16 :goto_71

    .line 541
    :cond_1ef
    new-instance v0, Lorg/eclipse/jgit/api/errors/CanceledException;

    .line 542
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->operationCanceled:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    .line 543
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v5

    iget-object v5, v5, Lorg/eclipse/jgit/internal/JGitText;->checkingOutFiles:Ljava/lang/String;

    aput-object v5, v2, v3

    .line 541
    invoke-static {v4, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lorg/eclipse/jgit/api/errors/CanceledException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_209
    .catchall {:try_start_178 .. :try_end_209} :catchall_209

    :catchall_209
    move-exception v0

    if-eqz v1, :cond_20f

    .line 618
    :try_start_20c
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V

    :cond_20f
    throw v0
    :try_end_210
    .catchall {:try_start_20c .. :try_end_210} :catchall_210

    :catchall_210
    move-exception v1

    if-eqz v0, :cond_219

    if-eq v0, v1, :cond_21a

    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_21a

    :cond_219
    move-object v0, v1

    :cond_21a
    :goto_21a
    throw v0
.end method

.method private equalIdAndMode(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;)Z
    .registers 5

    .line 688
    invoke-virtual {p2, p4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    const/4 p4, 0x0

    if-nez p2, :cond_8

    return p4

    :cond_8
    if-eqz p1, :cond_f

    .line 690
    invoke-virtual {p1, p3}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p4

    goto :goto_12

    :cond_f
    if-nez p3, :cond_12

    const/4 p4, 0x1

    :cond_12
    :goto_12
    return p4
.end method

.method private static filterOut(Ljava/util/ArrayList;Lorg/eclipse/jgit/util/IntList;)Ljava/util/ArrayList;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;",
            "Lorg/eclipse/jgit/util/IntList;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 632
    invoke-virtual {p1}, Lorg/eclipse/jgit/util/IntList;->size()I

    move-result v0

    .line 633
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_11

    .line 634
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, v2}, Ljava/util/ArrayList;-><init>(I)V

    return-object p0

    :cond_11
    if-eqz v0, :cond_49

    const/4 v1, 0x1

    if-eq v0, v1, :cond_42

    .line 643
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v3

    .line 644
    new-instance v4, Ljava/util/ArrayList;

    sub-int v5, v3, v0

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    sub-int/2addr v0, v1

    .line 648
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result v1

    :goto_26
    if-lt v2, v3, :cond_29

    return-object v4

    :cond_29
    if-ne v2, v1, :cond_36

    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_34

    .line 651
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result v1

    goto :goto_3f

    :cond_34
    const/4 v1, -0x1

    goto :goto_3f

    .line 653
    :cond_36
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_3f
    add-int/lit8 v2, v2, 0x1

    goto :goto_26

    .line 640
    :cond_42
    invoke-virtual {p1, v2}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    :cond_49
    return-object p0
.end method

.method public static getContent(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;Lorg/eclipse/jgit/lib/ObjectLoader;Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;Ljava/io/OutputStream;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1562
    iget-object v0, p2, Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;->eolStreamType:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    if-eqz v0, :cond_7

    .line 1563
    iget-object p4, p2, Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;->eolStreamType:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    goto :goto_14

    .line 1564
    :cond_7
    invoke-virtual {p4}, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;->getAutoCRLF()Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;

    move-result-object p4

    sget-object v0, Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;->TRUE:Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;

    if-ne p4, v0, :cond_12

    .line 1565
    sget-object p4, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->AUTO_CRLF:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    goto :goto_14

    .line 1567
    :cond_12
    sget-object p4, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->DIRECT:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    :goto_14
    const/4 v0, 0x0

    .line 1569
    :try_start_15
    invoke-static {p5, p4}, Lorg/eclipse/jgit/util/io/EolStreamTypeUtil;->wrapOutputStream(Ljava/io/OutputStream;Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;)Ljava/io/OutputStream;

    move-result-object p4
    :try_end_19
    .catchall {:try_start_15 .. :try_end_19} :catchall_3e

    .line 1571
    :try_start_19
    iget-object p5, p2, Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;->smudgeFilterCommand:Ljava/lang/String;

    if-eqz p5, :cond_2d

    .line 1573
    iget-object p5, p2, Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;->smudgeFilterCommand:Ljava/lang/String;

    invoke-static {p5}, Lorg/eclipse/jgit/attributes/FilterCommandRegistry;->isRegistered(Ljava/lang/String;)Z

    move-result p5

    if-eqz p5, :cond_29

    .line 1574
    invoke-static {p0, p2, p3, p4}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->runBuiltinFilterCommand(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;Lorg/eclipse/jgit/lib/ObjectLoader;Ljava/io/OutputStream;)V

    goto :goto_30

    .line 1577
    :cond_29
    invoke-static {p0, p1, p2, p3, p4}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->runExternalFilterCommand(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;Lorg/eclipse/jgit/lib/ObjectLoader;Ljava/io/OutputStream;)V

    goto :goto_30

    .line 1581
    :cond_2d
    invoke-virtual {p3, p4}, Lorg/eclipse/jgit/lib/ObjectLoader;->copyTo(Ljava/io/OutputStream;)V
    :try_end_30
    .catchall {:try_start_19 .. :try_end_30} :catchall_36

    :goto_30
    if-eqz p4, :cond_35

    .line 1583
    :try_start_32
    invoke-virtual {p4}, Ljava/io/OutputStream;->close()V

    :cond_35
    return-void

    :catchall_36
    move-exception p0

    move-object v0, p0

    if-eqz p4, :cond_3d

    invoke-virtual {p4}, Ljava/io/OutputStream;->close()V

    :cond_3d
    throw v0
    :try_end_3e
    .catchall {:try_start_32 .. :try_end_3e} :catchall_3e

    :catchall_3e
    move-exception p0

    if-eqz v0, :cond_47

    if-eq v0, p0, :cond_46

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_46
    move-object p0, v0

    :cond_47
    throw p0
.end method

.method private static idEqual(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Z
    .registers 2

    if-ne p0, p1, :cond_4

    const/4 p0, 0x1

    return p0

    :cond_4
    if-eqz p0, :cond_16

    if-nez p1, :cond_9

    goto :goto_16

    .line 1182
    :cond_9
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->getEntryObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p0

    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->getEntryObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p0

    return p0

    :cond_16
    :goto_16
    const/4 p0, 0x0

    return p0
.end method

.method private isModifiedSubtree_IndexTree(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)Z
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 1358
    :try_start_1
    new-instance v1, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_66

    .line 1359
    :try_start_8
    new-instance v2, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    iget-object v3, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->dc:Lorg/eclipse/jgit/dircache/DirCache;

    invoke-direct {v2, v3}, Lorg/eclipse/jgit/dircache/DirCacheIterator;-><init>(Lorg/eclipse/jgit/dircache/DirCache;)V

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    .line 1360
    invoke-virtual {v1, p2}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->addTree(Lorg/eclipse/jgit/lib/AnyObjectId;)I

    const/4 p2, 0x1

    .line 1361
    invoke-virtual {v1, p2}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->setRecursive(Z)V

    .line 1362
    invoke-static {p1}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->create(Ljava/lang/String;)Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    move-result-object p1

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->setFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V

    .line 1363
    :cond_20
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->next()Z

    move-result p1
    :try_end_24
    .catchall {:try_start_8 .. :try_end_24} :catchall_60

    const/4 v2, 0x0

    if-nez p1, :cond_2b

    .line 1376
    :try_start_27
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->close()V
    :try_end_2a
    .catchall {:try_start_27 .. :try_end_2a} :catchall_66

    return v2

    .line 1365
    :cond_2b
    :try_start_2b
    const-class p1, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    .line 1364
    invoke-virtual {v1, v2, p1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object p1

    .line 1367
    const-class v2, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    .line 1366
    invoke-virtual {v1, p2, v2}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v2

    if-eqz p1, :cond_5c

    if-nez v2, :cond_3c

    goto :goto_5c

    .line 1370
    :cond_3c
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->getEntryRawMode()I

    move-result v3

    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->getEntryRawMode()I

    move-result v4
    :try_end_44
    .catchall {:try_start_2b .. :try_end_44} :catchall_60

    if-eq v3, v4, :cond_4a

    .line 1376
    :try_start_46
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->close()V
    :try_end_49
    .catchall {:try_start_46 .. :try_end_49} :catchall_66

    return p2

    .line 1372
    :cond_4a
    :try_start_4a
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->getEntryObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->getEntryObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-virtual {p1, v2}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1
    :try_end_56
    .catchall {:try_start_4a .. :try_end_56} :catchall_60

    if-nez p1, :cond_20

    .line 1376
    :try_start_58
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->close()V

    return p2

    :cond_5c
    :goto_5c
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->close()V

    return p2

    :catchall_60
    move-exception p1

    move-object v0, p1

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->close()V

    throw v0
    :try_end_66
    .catchall {:try_start_58 .. :try_end_66} :catchall_66

    :catchall_66
    move-exception p1

    if-eqz v0, :cond_6f

    if-eq v0, p1, :cond_6e

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6e
    move-object p1, v0

    :cond_6f
    throw p1
.end method

.method private isModifiedSubtree_IndexWorkingtree(Ljava/lang/String;)Z
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 1309
    :try_start_1
    new-instance v1, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_69

    .line 1310
    :try_start_8
    new-instance v2, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    iget-object v3, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->dc:Lorg/eclipse/jgit/dircache/DirCache;

    invoke-direct {v2, v3}, Lorg/eclipse/jgit/dircache/DirCacheIterator;-><init>(Lorg/eclipse/jgit/dircache/DirCache;)V

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    move-result v2

    .line 1311
    new-instance v3, Lorg/eclipse/jgit/treewalk/FileTreeIterator;

    iget-object v4, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v3, v4}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 1312
    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    .line 1313
    invoke-virtual {v3, v1, v2}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;->setDirCacheIterator(Lorg/eclipse/jgit/treewalk/TreeWalk;I)V

    const/4 v2, 0x1

    .line 1314
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->setRecursive(Z)V

    .line 1315
    invoke-static {p1}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->create(Ljava/lang/String;)Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    move-result-object p1

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->setFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V

    .line 1318
    :cond_2b
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->next()Z

    move-result p1
    :try_end_2f
    .catchall {:try_start_8 .. :try_end_2f} :catchall_63

    const/4 v3, 0x0

    if-nez p1, :cond_36

    .line 1329
    :try_start_32
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->close()V
    :try_end_35
    .catchall {:try_start_32 .. :try_end_35} :catchall_69

    return v3

    .line 1319
    :cond_36
    :try_start_36
    const-class p1, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    invoke-virtual {v1, v3, p1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    .line 1320
    const-class v3, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    invoke-virtual {v1, v2, v3}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    if-eqz p1, :cond_5f

    if-nez v3, :cond_4b

    goto :goto_5f

    .line 1323
    :cond_4b
    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/DirCacheIterator;->getDirCacheEntry()Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object p1

    .line 1324
    iget-object v4, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->walk:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v4}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v4

    .line 1323
    invoke-virtual {v3, p1, v2, v4}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->isModified(Lorg/eclipse/jgit/dircache/DirCacheEntry;ZLorg/eclipse/jgit/lib/ObjectReader;)Z

    move-result p1
    :try_end_59
    .catchall {:try_start_36 .. :try_end_59} :catchall_63

    if-eqz p1, :cond_2b

    .line 1329
    :try_start_5b
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->close()V

    return v2

    :cond_5f
    :goto_5f
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->close()V

    return v2

    :catchall_63
    move-exception p1

    move-object v0, p1

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->close()V

    throw v0
    :try_end_69
    .catchall {:try_start_5b .. :try_end_69} :catchall_69

    :catchall_69
    move-exception p1

    if-eqz v0, :cond_72

    if-eq v0, p1, :cond_71

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_71
    move-object p1, v0

    :cond_72
    throw p1
.end method

.method private isModified_IndexTree(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/ObjectId;)Z
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    if-eq p3, p5, :cond_4

    return v0

    .line 1338
    :cond_4
    sget-object v1, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {v1, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1d

    if-eqz p2, :cond_18

    .line 1339
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-virtual {v1, p2}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v1

    if-eqz v1, :cond_1d

    .line 1340
    :cond_18
    invoke-direct {p0, p1, p6}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->isModifiedSubtree_IndexTree(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)Z

    move-result p1

    return p1

    .line 1342
    :cond_1d
    invoke-direct {p0, p2, p3, p4, p5}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->equalIdAndMode(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;)Z

    move-result p1

    xor-int/2addr p1, v0

    return p1
.end method

.method private static isSamePrefix(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    const/16 v0, 0x2f

    .line 661
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    .line 662
    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    add-int/lit8 v1, v1, 0x1

    const/4 v2, 0x0

    .line 663
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private keep(Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p2, :cond_3

    return-void

    .line 1222
    :cond_3
    sget-object v0, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {p2}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14

    .line 1223
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->builder:Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->add(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V

    .line 1225
    :cond_14
    iget-boolean v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->force:Z

    if-eqz v0, :cond_4d

    if-eqz p3, :cond_27

    .line 1226
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->walk:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p3, p2, v1, v0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->isModified(Lorg/eclipse/jgit/dircache/DirCacheEntry;ZLorg/eclipse/jgit/lib/ObjectReader;)Z

    move-result p3

    if-eqz p3, :cond_4d

    .line 1227
    :cond_27
    iget-object p3, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->kept:Ljava/util/ArrayList;

    invoke-virtual {p3, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1228
    iget-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->repo:Lorg/eclipse/jgit/lib/Repository;

    iget-object p3, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->walk:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {p3}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object p3

    .line 1229
    new-instance v0, Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;

    iget-object v1, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->walk:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    sget-object v2, Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;->CHECKOUT_OP:Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getEolStreamType(Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;)Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    move-result-object v1

    .line 1230
    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->walk:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    const-string v3, "smudge"

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getFilterCommand(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1229
    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;-><init>(Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 1228
    invoke-static {p1, p2, p3, v1, v0}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->checkoutEntry(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/lib/ObjectReader;ZLorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;)V

    :cond_4d
    return-void
.end method

.method private remove(Ljava/lang/String;)V
    .registers 3

    .line 1237
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->removed:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private removeEmptyParents(Ljava/io/File;)V
    .registers 3

    .line 667
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    :goto_4
    if-eqz p1, :cond_1f

    .line 669
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getWorkTree()Ljava/io/File;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_1f

    .line 670
    :cond_13
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result v0

    if-nez v0, :cond_1a

    goto :goto_1f

    .line 672
    :cond_1a
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    goto :goto_4

    :cond_1f
    :goto_1f
    return-void
.end method

.method private static runBuiltinFilterCommand(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;Lorg/eclipse/jgit/lib/ObjectLoader;Ljava/io/OutputStream;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 1623
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v0

    const-string v1, "required"

    const/4 v2, 0x0

    const-string v3, "filter"

    const-string v4, "lfs"

    invoke-virtual {v0, v3, v4, v1, v2}, Lorg/eclipse/jgit/lib/StoredConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    .line 1630
    :try_start_f
    iget-object p1, p1, Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;->smudgeFilterCommand:Ljava/lang/String;

    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/ObjectLoader;->openStream()Lorg/eclipse/jgit/lib/ObjectStream;

    move-result-object v1

    .line 1629
    invoke-static {p1, p0, v1, p3}, Lorg/eclipse/jgit/attributes/FilterCommandRegistry;->createFilterCommand(Ljava/lang/String;Lorg/eclipse/jgit/lib/Repository;Ljava/io/InputStream;Ljava/io/OutputStream;)Lorg/eclipse/jgit/attributes/FilterCommand;

    move-result-object p0
    :try_end_19
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_19} :catch_1a

    goto :goto_2c

    :catch_1a
    move-exception p0

    .line 1633
    sget-object p1, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->LOG:Lorg/slf4j/Logger;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->failedToDetermineFilterDefinition:Ljava/lang/String;

    invoke-interface {p1, v1, p0}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    if-nez v0, :cond_36

    .line 1638
    invoke-virtual {p2, p3}, Lorg/eclipse/jgit/lib/ObjectLoader;->copyTo(Ljava/io/OutputStream;)V

    const/4 p0, 0x0

    :goto_2c
    if-eqz p0, :cond_35

    .line 1644
    :cond_2e
    invoke-virtual {p0}, Lorg/eclipse/jgit/attributes/FilterCommand;->run()I

    move-result p1

    const/4 p2, -0x1

    if-ne p1, p2, :cond_2e

    :cond_35
    return-void

    .line 1640
    :cond_36
    throw p0
.end method

.method private static runExternalFilterCommand(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;Lorg/eclipse/jgit/lib/ObjectLoader;Ljava/io/OutputStream;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1590
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v0

    .line 1592
    iget-object v1, p2, Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;->smudgeFilterCommand:Ljava/lang/String;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/String;

    .line 1591
    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/util/FS;->runInShell(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/ProcessBuilder;

    move-result-object v1

    .line 1593
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getWorkTree()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/ProcessBuilder;->directory(Ljava/io/File;)Ljava/lang/ProcessBuilder;

    .line 1594
    invoke-virtual {v1}, Ljava/lang/ProcessBuilder;->environment()Ljava/util/Map;

    move-result-object v2

    .line 1595
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    const-string v3, "GIT_DIR"

    .line 1594
    invoke-interface {v2, v3, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1600
    :try_start_25
    invoke-virtual {p3}, Lorg/eclipse/jgit/lib/ObjectLoader;->openStream()Lorg/eclipse/jgit/lib/ObjectStream;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lorg/eclipse/jgit/util/FS;->execute(Ljava/lang/ProcessBuilder;Ljava/io/InputStream;)Lorg/eclipse/jgit/util/FS$ExecutionResult;

    move-result-object p0

    .line 1601
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/FS$ExecutionResult;->getRc()I

    move-result v1

    if-nez v1, :cond_3c

    .line 1603
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/FS$ExecutionResult;->getStdout()Lorg/eclipse/jgit/util/TemporaryBuffer;

    move-result-object p3

    .line 1604
    sget-object v0, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    .line 1603
    invoke-virtual {p3, p4, v0}, Lorg/eclipse/jgit/util/TemporaryBuffer;->writeTo(Ljava/io/OutputStream;Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    :try_end_3c
    .catch Ljava/io/IOException; {:try_start_25 .. :try_end_3c} :catch_62
    .catch Ljava/lang/InterruptedException; {:try_start_25 .. :try_end_3c} :catch_60

    :cond_3c
    if-nez v1, :cond_3f

    return-void

    .line 1612
    :cond_3f
    new-instance p3, Ljava/io/IOException;

    new-instance p4, Lorg/eclipse/jgit/api/errors/FilterFailedException;

    .line 1613
    iget-object v2, p2, Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;->smudgeFilterCommand:Ljava/lang/String;

    .line 1614
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/FS$ExecutionResult;->getStdout()Lorg/eclipse/jgit/util/TemporaryBuffer;

    move-result-object p2

    const/16 v0, 0x2800

    invoke-virtual {p2, v0}, Lorg/eclipse/jgit/util/TemporaryBuffer;->toByteArray(I)[B

    move-result-object v4

    .line 1615
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/FS$ExecutionResult;->getStderr()Lorg/eclipse/jgit/util/TemporaryBuffer;

    move-result-object p0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/util/TemporaryBuffer;->toString(I)Ljava/lang/String;

    move-result-object v5

    move-object v0, p4

    move-object v3, p1

    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/api/errors/FilterFailedException;-><init>(ILjava/lang/String;Ljava/lang/String;[BLjava/lang/String;)V

    .line 1612
    invoke-direct {p3, p4}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p3

    :catch_60
    move-exception p0

    goto :goto_63

    :catch_62
    move-exception p0

    .line 1607
    :goto_63
    new-instance p3, Ljava/io/IOException;

    new-instance p4, Lorg/eclipse/jgit/api/errors/FilterFailedException;

    .line 1608
    iget-object p2, p2, Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;->smudgeFilterCommand:Ljava/lang/String;

    .line 1609
    invoke-direct {p4, p0, p2, p1}, Lorg/eclipse/jgit/api/errors/FilterFailedException;-><init>(Ljava/lang/Exception;Ljava/lang/String;Ljava/lang/String;)V

    .line 1607
    invoke-direct {p3, p4}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p3
.end method

.method private update(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1242
    sget-object v0, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {v0, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    .line 1243
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->updated:Ljava/util/HashMap;

    new-instance v1, Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;

    .line 1244
    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->walk:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    sget-object v3, Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;->CHECKOUT_OP:Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getEolStreamType(Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;)Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    move-result-object v2

    .line 1245
    iget-object v3, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->walk:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    const-string v4, "smudge"

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getFilterCommand(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;-><init>(Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;Ljava/lang/String;)V

    .line 1243
    invoke-virtual {v0, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1247
    new-instance v0, Lorg/eclipse/jgit/dircache/DirCacheEntry;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;-><init>(Ljava/lang/String;I)V

    .line 1248
    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 1249
    invoke-virtual {v0, p3}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setFileMode(Lorg/eclipse/jgit/lib/FileMode;)V

    .line 1250
    iget-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->builder:Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->add(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V

    :cond_33
    return-void
.end method


# virtual methods
.method public checkout()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 467
    :try_start_0
    invoke-direct {p0}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->doCheckout()Z

    move-result v0
    :try_end_4
    .catch Lorg/eclipse/jgit/api/errors/CanceledException; {:try_start_0 .. :try_end_4} :catch_6c
    .catchall {:try_start_0 .. :try_end_4} :catchall_6a

    .line 474
    :try_start_4
    iget-object v1, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->dc:Lorg/eclipse/jgit/dircache/DirCache;

    invoke-virtual {v1}, Lorg/eclipse/jgit/dircache/DirCache;->unlock()V
    :try_end_9
    .catchall {:try_start_4 .. :try_end_9} :catchall_39

    .line 476
    iget-boolean v1, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->performingCheckout:Z

    if-eqz v1, :cond_38

    .line 477
    new-instance v1, Ljava/util/HashSet;

    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->conflicts:Ljava/util/ArrayList;

    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 478
    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->getUpdated()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 479
    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->kept:Ljava/util/ArrayList;

    invoke-interface {v1, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 480
    new-instance v2, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;

    .line 481
    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->getRemoved()Ljava/util/List;

    move-result-object v3

    .line 480
    invoke-direct {v2, v1, v3}, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;-><init>(Ljava/util/Collection;Ljava/util/Collection;)V

    .line 482
    invoke-virtual {v2}, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_38

    .line 483
    iget-object v1, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/lib/Repository;->fireEvent(Lorg/eclipse/jgit/events/RepositoryEvent;)V

    :cond_38
    return v0

    :catchall_39
    move-exception v0

    .line 476
    iget-boolean v1, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->performingCheckout:Z

    if-eqz v1, :cond_69

    .line 477
    new-instance v1, Ljava/util/HashSet;

    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->conflicts:Ljava/util/ArrayList;

    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 478
    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->getUpdated()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 479
    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->kept:Ljava/util/ArrayList;

    invoke-interface {v1, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 480
    new-instance v2, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;

    .line 481
    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->getRemoved()Ljava/util/List;

    move-result-object v3

    .line 480
    invoke-direct {v2, v1, v3}, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;-><init>(Ljava/util/Collection;Ljava/util/Collection;)V

    .line 482
    invoke-virtual {v2}, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_69

    .line 483
    iget-object v1, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/lib/Repository;->fireEvent(Lorg/eclipse/jgit/events/RepositoryEvent;)V

    .line 486
    :cond_69
    throw v0

    :catchall_6a
    move-exception v0

    goto :goto_73

    :catch_6c
    move-exception v0

    .line 471
    :try_start_6d
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v1
    :try_end_73
    .catchall {:try_start_6d .. :try_end_73} :catchall_6a

    .line 474
    :goto_73
    :try_start_73
    iget-object v1, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->dc:Lorg/eclipse/jgit/dircache/DirCache;

    invoke-virtual {v1}, Lorg/eclipse/jgit/dircache/DirCache;->unlock()V
    :try_end_78
    .catchall {:try_start_73 .. :try_end_78} :catchall_a8

    .line 476
    iget-boolean v1, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->performingCheckout:Z

    if-eqz v1, :cond_a7

    .line 477
    new-instance v1, Ljava/util/HashSet;

    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->conflicts:Ljava/util/ArrayList;

    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 478
    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->getUpdated()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 479
    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->kept:Ljava/util/ArrayList;

    invoke-interface {v1, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 480
    new-instance v2, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;

    .line 481
    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->getRemoved()Ljava/util/List;

    move-result-object v3

    .line 480
    invoke-direct {v2, v1, v3}, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;-><init>(Ljava/util/Collection;Ljava/util/Collection;)V

    .line 482
    invoke-virtual {v2}, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_a7

    .line 483
    iget-object v1, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/lib/Repository;->fireEvent(Lorg/eclipse/jgit/events/RepositoryEvent;)V

    .line 487
    :cond_a7
    throw v0

    :catchall_a8
    move-exception v0

    .line 476
    iget-boolean v1, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->performingCheckout:Z

    if-eqz v1, :cond_d8

    .line 477
    new-instance v1, Ljava/util/HashSet;

    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->conflicts:Ljava/util/ArrayList;

    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 478
    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->getUpdated()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 479
    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->kept:Ljava/util/ArrayList;

    invoke-interface {v1, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 480
    new-instance v2, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;

    .line 481
    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->getRemoved()Ljava/util/List;

    move-result-object v3

    .line 480
    invoke-direct {v2, v1, v3}, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;-><init>(Ljava/util/Collection;Ljava/util/Collection;)V

    .line 482
    invoke-virtual {v2}, Lorg/eclipse/jgit/events/WorkingTreeModifiedEvent;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_d8

    .line 483
    iget-object v1, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/lib/Repository;->fireEvent(Lorg/eclipse/jgit/events/RepositoryEvent;)V

    .line 486
    :cond_d8
    throw v0
.end method

.method public getConflicts()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 162
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->conflicts:Ljava/util/ArrayList;

    return-object v0
.end method

.method public getRemoved()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 187
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->removed:Ljava/util/ArrayList;

    return-object v0
.end method

.method public getToBeDeleted()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 178
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->toBeDeleted:Ljava/util/ArrayList;

    return-object v0
.end method

.method public getUpdated()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;",
            ">;"
        }
    .end annotation

    .line 153
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->updated:Ljava/util/HashMap;

    return-object v0
.end method

.method public preScanTwoTrees()V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 296
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->removed:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 297
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->updated:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 298
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->conflicts:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 299
    new-instance v0, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    iget-object v1, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    iput-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->walk:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    .line 300
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->dc:Lorg/eclipse/jgit/dircache/DirCache;

    invoke-virtual {v0}, Lorg/eclipse/jgit/dircache/DirCache;->builder()Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->builder:Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    .line 302
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->walk:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    iget-object v1, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->headCommitTree:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-direct {p0, v0, v1}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->addTree(Lorg/eclipse/jgit/treewalk/TreeWalk;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 303
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->walk:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    iget-object v1, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->mergeCommitTree:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-direct {p0, v0, v1}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->addTree(Lorg/eclipse/jgit/treewalk/TreeWalk;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 304
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->walk:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    new-instance v1, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;

    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->builder:Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;-><init>(Lorg/eclipse/jgit/dircache/DirCacheBuilder;)V

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    move-result v0

    .line 305
    iget-object v1, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->walk:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->workingTree:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    .line 306
    iget-object v1, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->workingTree:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->walk:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v1, v2, v0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->setDirCacheIterator(Lorg/eclipse/jgit/treewalk/TreeWalk;I)V

    .line 308
    :cond_49
    :goto_49
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->walk:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->next()Z

    move-result v0

    if-nez v0, :cond_52

    return-void

    .line 309
    :cond_52
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->walk:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    const/4 v1, 0x0

    const-class v2, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    .line 310
    iget-object v1, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->walk:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    const/4 v2, 0x1

    const-class v3, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    invoke-virtual {v1, v2, v3}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    .line 311
    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->walk:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    const/4 v3, 0x2

    const-class v4, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;

    invoke-virtual {v2, v3, v4}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;

    .line 312
    iget-object v3, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->walk:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    const/4 v4, 0x3

    const-class v5, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    invoke-virtual {v3, v4, v5}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    .line 309
    invoke-virtual {p0, v0, v1, v2, v3}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->processEntry(Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;)V

    .line 313
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->walk:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->isSubtree()Z

    move-result v0

    if-eqz v0, :cond_49

    .line 314
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->walk:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->enterSubtree()V

    goto :goto_49
.end method

.method public prescanOneTree()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Lorg/eclipse/jgit/errors/CorruptObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 337
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->removed:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 338
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->updated:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 339
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->conflicts:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 341
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->dc:Lorg/eclipse/jgit/dircache/DirCache;

    invoke-virtual {v0}, Lorg/eclipse/jgit/dircache/DirCache;->builder()Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->builder:Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    .line 343
    new-instance v0, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    iget-object v1, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    iput-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->walk:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    .line 344
    iget-object v1, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->mergeCommitTree:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-direct {p0, v0, v1}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->addTree(Lorg/eclipse/jgit/treewalk/TreeWalk;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 345
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->walk:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    new-instance v1, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;

    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->builder:Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;-><init>(Lorg/eclipse/jgit/dircache/DirCacheBuilder;)V

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    move-result v0

    .line 346
    iget-object v1, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->walk:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->workingTree:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    .line 347
    iget-object v1, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->workingTree:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->walk:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v1, v2, v0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->setDirCacheIterator(Lorg/eclipse/jgit/treewalk/TreeWalk;I)V

    .line 349
    :cond_40
    :goto_40
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->walk:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->next()Z

    move-result v0

    if-nez v0, :cond_50

    .line 356
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->conflicts:Ljava/util/ArrayList;

    iget-object v1, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->removed:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z

    return-void

    .line 350
    :cond_50
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->walk:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    const/4 v1, 0x0

    const-class v2, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    .line 351
    iget-object v1, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->walk:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    const/4 v2, 0x1

    const-class v3, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;

    invoke-virtual {v1, v2, v3}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;

    .line 352
    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->walk:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    const/4 v3, 0x2

    const-class v4, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    invoke-virtual {v2, v3, v4}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    .line 350
    invoke-virtual {p0, v0, v1, v2}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->processEntry(Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;)V

    .line 353
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->walk:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->isSubtree()Z

    move-result v0

    if-eqz v0, :cond_40

    .line 354
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->walk:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->enterSubtree()V

    goto :goto_40
.end method

.method processEntry(Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_c6

    .line 371
    invoke-static {p1}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->checkValidPath(Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;)V

    if-nez p2, :cond_4e

    if-eqz p3, :cond_3d

    .line 376
    sget-object p2, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {p3}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getEntryFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3d

    .line 377
    invoke-virtual {p3}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->isEntryIgnored()Z

    move-result p2

    if-nez p2, :cond_3d

    .line 378
    iget-boolean p2, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->failOnConflict:Z

    if-eqz p2, :cond_2c

    .line 380
    iget-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->conflicts:Ljava/util/ArrayList;

    iget-object p2, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->walk:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {p2}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getPathString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_ee

    .line 385
    :cond_2c
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getEntryPathString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getEntryObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p3

    .line 386
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getEntryFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object p1

    .line 385
    invoke-direct {p0, p2, p3, p1}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->update(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;)V

    goto/16 :goto_ee

    .line 389
    :cond_3d
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getEntryPathString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getEntryObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p3

    .line 390
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getEntryFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object p1

    .line 389
    invoke-direct {p0, p2, p3, p1}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->update(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;)V

    goto/16 :goto_ee

    :cond_4e
    if-eqz p3, :cond_b6

    .line 391
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->idEqual(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Z

    move-result v0

    if-nez v0, :cond_57

    goto :goto_b6

    .line 396
    :cond_57
    invoke-virtual {p2}, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;->getDirCacheEntry()Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object v0

    if-eqz v0, :cond_aa

    .line 398
    invoke-virtual {p2}, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;->getDirCacheEntry()Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object v0

    .line 399
    iget-object v1, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->walk:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v1

    const/4 v2, 0x1

    .line 398
    invoke-virtual {p3, v0, v2, v1}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->isModified(Lorg/eclipse/jgit/dircache/DirCacheEntry;ZLorg/eclipse/jgit/lib/ObjectReader;)Z

    move-result v0

    if-nez v0, :cond_9a

    .line 400
    invoke-virtual {p2}, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;->getDirCacheEntry()Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getStage()I

    move-result v0

    if-eqz v0, :cond_79

    goto :goto_9a

    .line 408
    :cond_79
    invoke-virtual {p2}, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;->getDirCacheEntry()Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object p1

    .line 409
    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getLastModifiedInstant()Ljava/time/Instant;

    move-result-object v0

    if-eqz v0, :cond_8b

    .line 410
    sget-object v1, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    invoke-virtual {v0, v1}, Ljava/time/Instant;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_92

    .line 411
    :cond_8b
    invoke-virtual {p3}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getEntryLastModifiedInstant()Ljava/time/Instant;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setLastModified(Ljava/time/Instant;)V

    .line 413
    :cond_92
    invoke-virtual {p2}, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;->getEntryPathString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2, p1, p3}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->keep(Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;)V

    goto :goto_ee

    .line 403
    :cond_9a
    :goto_9a
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getEntryPathString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getEntryObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p3

    .line 404
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getEntryFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object p1

    .line 403
    invoke-direct {p0, p2, p3, p1}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->update(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;)V

    goto :goto_ee

    .line 417
    :cond_aa
    invoke-virtual {p2}, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;->getEntryPathString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;->getDirCacheEntry()Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object p2

    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->keep(Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;)V

    goto :goto_ee

    .line 394
    :cond_b6
    :goto_b6
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getEntryPathString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getEntryObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p3

    .line 395
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getEntryFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object p1

    .line 394
    invoke-direct {p0, p2, p3, p1}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->update(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;)V

    goto :goto_ee

    :cond_c6
    if-eqz p3, :cond_ee

    .line 423
    iget-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->walk:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->isDirectoryFileConflict()Z

    move-result p1

    if-eqz p1, :cond_dc

    .line 427
    iget-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->conflicts:Ljava/util/ArrayList;

    iget-object p2, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->walk:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {p2}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getPathString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_ee

    :cond_dc
    if-eqz p2, :cond_ee

    .line 435
    invoke-virtual {p2}, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;->getEntryPathString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->remove(Ljava/lang/String;)V

    .line 436
    iget-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->conflicts:Ljava/util/ArrayList;

    invoke-virtual {p2}, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;->getEntryPathString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    :cond_ee
    :goto_ee
    return-void
.end method

.method processEntry(Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;)V
    .registers 24
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    move-object/from16 v10, p4

    const/4 v0, 0x0

    if-eqz p3, :cond_11

    .line 712
    invoke-virtual/range {p3 .. p3}, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;->getDirCacheEntry()Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object v1

    move-object v11, v1

    goto :goto_12

    :cond_11
    move-object v11, v0

    .line 714
    :goto_12
    iget-object v1, v7, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->walk:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getPathString()Ljava/lang/String;

    move-result-object v12

    if-eqz v9, :cond_1d

    .line 717
    invoke-static/range {p2 .. p2}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->checkValidPath(Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;)V

    :cond_1d
    if-nez p3, :cond_2f

    if-nez v9, :cond_2f

    if-nez v8, :cond_2f

    .line 721
    iget-object v1, v7, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->walk:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->isDirectoryFileConflict()Z

    move-result v1

    if-eqz v1, :cond_2e

    .line 723
    invoke-direct {v7, v12, v0, v0, v0}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->conflict(Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)V

    :cond_2e
    return-void

    :cond_2f
    if-nez p3, :cond_33

    move-object v13, v0

    goto :goto_38

    .line 729
    :cond_33
    invoke-virtual/range {p3 .. p3}, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;->getEntryObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    move-object v13, v1

    :goto_38
    if-nez v9, :cond_3c

    move-object v14, v0

    goto :goto_41

    .line 730
    :cond_3c
    invoke-virtual/range {p2 .. p2}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getEntryObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    move-object v14, v1

    :goto_41
    if-nez v8, :cond_45

    move-object v15, v0

    goto :goto_4a

    .line 731
    :cond_45
    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getEntryObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    move-object v15, v1

    :goto_4a
    if-nez p3, :cond_4e

    move-object v6, v0

    goto :goto_53

    .line 732
    :cond_4e
    invoke-virtual/range {p3 .. p3}, Lorg/eclipse/jgit/dircache/DirCacheBuildIterator;->getEntryFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v1

    move-object v6, v1

    :goto_53
    if-nez v9, :cond_57

    move-object v5, v0

    goto :goto_5c

    .line 733
    :cond_57
    invoke-virtual/range {p2 .. p2}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getEntryFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v1

    move-object v5, v1

    :goto_5c
    if-nez v8, :cond_60

    move-object v4, v0

    goto :goto_65

    .line 734
    :cond_60
    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getEntryFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v1

    move-object v4, v1

    :goto_65
    if-eqz v8, :cond_75

    .line 785
    sget-object v2, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_72

    const/16 v2, 0xd00

    goto :goto_76

    :cond_72
    const/16 v2, 0xf00

    goto :goto_76

    :cond_75
    const/4 v2, 0x0

    :goto_76
    if-eqz p3, :cond_86

    .line 787
    sget-object v0, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {v0, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_83

    const/16 v0, 0xd0

    goto :goto_85

    :cond_83
    const/16 v0, 0xf0

    :goto_85
    or-int/2addr v2, v0

    :cond_86
    const/16 v0, 0xd

    if-eqz v9, :cond_97

    .line 789
    sget-object v1, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {v1, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_94

    move v1, v0

    goto :goto_96

    :cond_94
    const/16 v1, 0xf

    :goto_96
    or-int/2addr v2, v1

    :cond_97
    and-int/lit16 v1, v2, 0x222

    if-eqz v1, :cond_12e

    and-int/lit8 v3, v2, 0xf

    if-eq v3, v0, :cond_ab

    and-int/lit16 v0, v2, 0xf0

    const/16 v3, 0xd0

    if-eq v0, v3, :cond_ab

    and-int/lit16 v0, v2, 0xf00

    const/16 v3, 0xd00

    if-ne v0, v3, :cond_12e

    :cond_ab
    sparse-switch v2, :sswitch_data_2d8

    .line 867
    invoke-direct {v7, v12, v11, v10}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->keep(Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;)V

    goto/16 :goto_12d

    .line 850
    :sswitch_b3
    invoke-direct {v7, v15, v4, v13, v6}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->equalIdAndMode(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;)Z

    move-result v0

    if-eqz v0, :cond_d2

    if-eqz v10, :cond_cd

    .line 853
    iget-object v0, v7, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->walk:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v0

    const/4 v3, 0x1

    .line 852
    invoke-virtual {v10, v11, v3, v0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->isModified(Lorg/eclipse/jgit/dircache/DirCacheEntry;ZLorg/eclipse/jgit/lib/ObjectReader;)Z

    move-result v0

    if-eqz v0, :cond_cd

    .line 854
    invoke-direct {v7, v12, v11, v8, v9}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->conflict(Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)V

    goto/16 :goto_12d

    .line 856
    :cond_cd
    invoke-direct {v7, v12}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->remove(Ljava/lang/String;)V

    goto/16 :goto_12d

    .line 858
    :cond_d2
    invoke-direct {v7, v12, v11, v8, v9}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->conflict(Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)V

    goto :goto_12d

    .line 838
    :sswitch_d6
    invoke-direct {v7, v15, v4, v14, v5}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->equalIdAndMode(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;)Z

    move-result v0

    if-eqz v0, :cond_ea

    .line 839
    invoke-direct {v7, v12}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->isModifiedSubtree_IndexWorkingtree(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e6

    .line 840
    invoke-direct {v7, v12, v11, v8, v9}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->conflict(Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)V

    goto :goto_12d

    .line 842
    :cond_e6
    invoke-direct {v7, v12, v14, v5}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->update(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;)V

    goto :goto_12d

    .line 844
    :cond_ea
    invoke-direct {v7, v12, v11, v8, v9}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->conflict(Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)V

    goto :goto_12d

    .line 847
    :sswitch_ee
    invoke-direct {v7, v12, v11, v10}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->keep(Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;)V

    goto :goto_12d

    .line 813
    :sswitch_f2
    invoke-direct {v7, v12}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->remove(Ljava/lang/String;)V

    goto :goto_12d

    .line 816
    :sswitch_f6
    invoke-direct {v7, v13, v6, v14, v5}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->equalIdAndMode(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;)Z

    move-result v0

    if-eqz v0, :cond_100

    .line 817
    invoke-direct {v7, v12, v11, v10}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->keep(Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;)V

    goto :goto_12d

    .line 819
    :cond_100
    invoke-direct {v7, v12, v11, v8, v9}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->conflict(Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)V

    goto :goto_12d

    .line 810
    :sswitch_104
    invoke-direct {v7, v12, v11, v10}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->keep(Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;)V

    goto :goto_12d

    :sswitch_108
    if-eqz v10, :cond_114

    .line 802
    invoke-direct {v7, v12}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->isModifiedSubtree_IndexWorkingtree(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_114

    .line 803
    invoke-direct {v7, v12, v11, v8, v9}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->conflict(Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)V

    goto :goto_12d

    .line 805
    :cond_114
    invoke-direct {v7, v12, v14, v5}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->update(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;)V

    goto :goto_12d

    .line 831
    :sswitch_118
    invoke-direct {v7, v12, v14, v5}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->update(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;)V

    goto :goto_12d

    .line 835
    :sswitch_11c
    invoke-direct {v7, v12, v11, v8, v9}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->conflict(Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)V

    goto :goto_12d

    .line 861
    :sswitch_120
    invoke-direct {v7, v12}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->isModifiedSubtree_IndexWorkingtree(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_12a

    .line 862
    invoke-direct {v7, v12, v14, v5}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->update(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;)V

    goto :goto_12d

    .line 864
    :cond_12a
    invoke-direct {v7, v12, v11, v8, v9}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->conflict(Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)V

    :goto_12d
    :sswitch_12d
    return-void

    :cond_12e
    const/4 v3, 0x1

    if-nez v1, :cond_14b

    if-eqz v10, :cond_14a

    .line 875
    sget-object v0, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual/range {p4 .. p4}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getEntryFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_140

    goto :goto_14a

    .line 881
    :cond_140
    invoke-static/range {p1 .. p2}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->idEqual(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Z

    move-result v0

    if-nez v0, :cond_14a

    const/4 v0, 0x0

    .line 884
    invoke-direct {v7, v12, v0, v0, v0}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->conflict(Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)V

    :cond_14a
    :goto_14a
    return-void

    :cond_14b
    const/16 v0, 0xf

    if-ne v2, v0, :cond_162

    if-eqz v10, :cond_162

    .line 889
    sget-object v0, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual/range {p4 .. p4}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getEntryFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_162

    const/4 v0, 0x0

    .line 891
    invoke-direct {v7, v12, v0, v8, v9}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->conflict(Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)V

    return-void

    :cond_162
    if-nez p3, :cond_1b5

    if-eqz v10, :cond_189

    .line 899
    invoke-virtual/range {p4 .. p4}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->isEntryIgnored()Z

    move-result v0

    if-nez v0, :cond_189

    .line 901
    sget-object v0, Lorg/eclipse/jgit/lib/FileMode;->GITLINK:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_189

    if-eqz v14, :cond_184

    .line 906
    invoke-virtual/range {p4 .. p4}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getEntryObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-virtual/range {p4 .. p4}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getEntryFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v1

    .line 905
    invoke-direct {v7, v14, v5, v0, v1}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->equalIdAndMode(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;)Z

    move-result v0

    if-nez v0, :cond_189

    :cond_184
    const/4 v0, 0x0

    .line 907
    invoke-direct {v7, v12, v0, v8, v9}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->conflict(Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)V

    return-void

    :cond_189
    if-nez v8, :cond_190

    .line 932
    invoke-direct {v7, v12, v14, v5}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->update(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;)V

    goto/16 :goto_2d7

    :cond_190
    if-nez v9, :cond_197

    .line 939
    invoke-direct {v7, v12}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->remove(Ljava/lang/String;)V

    goto/16 :goto_2d7

    .line 948
    :cond_197
    invoke-direct {v7, v15, v4, v14, v5}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->equalIdAndMode(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;)Z

    move-result v0

    if-eqz v0, :cond_1b0

    .line 949
    iget-boolean v0, v7, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->initialCheckout:Z

    if-nez v0, :cond_1ab

    iget-boolean v0, v7, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->force:Z

    if-eqz v0, :cond_1a6

    goto :goto_1ab

    .line 952
    :cond_1a6
    invoke-direct {v7, v12, v11, v10}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->keep(Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;)V

    goto/16 :goto_2d7

    .line 950
    :cond_1ab
    :goto_1ab
    invoke-direct {v7, v12, v14, v5}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->update(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;)V

    goto/16 :goto_2d7

    .line 955
    :cond_1b0
    invoke-direct {v7, v12, v11, v8, v9}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->conflict(Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)V

    goto/16 :goto_2d7

    :cond_1b5
    if-nez v8, :cond_1f9

    if-eqz v9, :cond_1cf

    .line 979
    iget-object v15, v7, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->mergeCommitTree:Lorg/eclipse/jgit/lib/ObjectId;

    move-object/from16 v0, p0

    move-object v1, v12

    move-object v2, v13

    move v13, v3

    move-object v3, v6

    move-object v4, v14

    move-object v6, v15

    .line 978
    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->isModified_IndexTree(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/ObjectId;)Z

    move-result v0

    if-nez v0, :cond_1ca

    goto :goto_1d0

    .line 1024
    :cond_1ca
    invoke-direct {v7, v12, v11, v8, v9}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->conflict(Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)V

    goto/16 :goto_2d7

    :cond_1cf
    move v13, v3

    :goto_1d0
    if-nez v9, :cond_1f4

    .line 983
    iget-object v0, v7, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->walk:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->isDirectoryFileConflict()Z

    move-result v0

    if-eqz v0, :cond_1f4

    if-eqz v11, :cond_1ef

    if-eqz v10, :cond_1ea

    .line 990
    iget-object v0, v7, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->walk:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v0

    .line 989
    invoke-virtual {v10, v11, v13, v0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->isModified(Lorg/eclipse/jgit/dircache/DirCacheEntry;ZLorg/eclipse/jgit/lib/ObjectReader;)Z

    move-result v0

    if-eqz v0, :cond_1ef

    .line 999
    :cond_1ea
    invoke-direct {v7, v12, v11, v8, v9}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->conflict(Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)V

    goto/16 :goto_2d7

    .line 1009
    :cond_1ef
    invoke-direct {v7, v12}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->remove(Ljava/lang/String;)V

    goto/16 :goto_2d7

    .line 1017
    :cond_1f4
    invoke-direct {v7, v12, v11, v10}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->keep(Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;)V

    goto/16 :goto_2d7

    :cond_1f9
    if-nez v9, :cond_248

    .line 1041
    sget-object v0, Lorg/eclipse/jgit/lib/FileMode;->GITLINK:Lorg/eclipse/jgit/lib/FileMode;

    if-ne v6, v0, :cond_204

    .line 1047
    invoke-direct {v7, v12}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->remove(Ljava/lang/String;)V

    goto/16 :goto_2d7

    .line 1053
    :cond_204
    iget-object v14, v7, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->headCommitTree:Lorg/eclipse/jgit/lib/ObjectId;

    move-object/from16 v0, p0

    move-object v1, v12

    move-object v2, v13

    move v13, v3

    move-object v3, v6

    move-object v5, v4

    move-object v4, v15

    move-object v15, v6

    move-object v6, v14

    .line 1052
    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->isModified_IndexTree(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/ObjectId;)Z

    move-result v0

    if-nez v0, :cond_243

    if-eqz v10, :cond_23e

    .line 1060
    iget-object v0, v7, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->walk:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v0

    .line 1059
    invoke-virtual {v10, v11, v13, v0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->isModified(Lorg/eclipse/jgit/dircache/DirCacheEntry;ZLorg/eclipse/jgit/lib/ObjectReader;)Z

    move-result v0

    if-eqz v0, :cond_23e

    .line 1067
    sget-object v0, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual/range {p4 .. p4}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getEntryFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_239

    .line 1068
    sget-object v0, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {v0, v15}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_239

    return-void

    .line 1075
    :cond_239
    invoke-direct {v7, v12, v11, v8, v9}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->conflict(Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)V

    goto/16 :goto_2d7

    .line 1083
    :cond_23e
    invoke-direct {v7, v12}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->remove(Ljava/lang/String;)V

    goto/16 :goto_2d7

    .line 1093
    :cond_243
    invoke-direct {v7, v12, v11, v8, v9}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->conflict(Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)V

    goto/16 :goto_2d7

    :cond_248
    move-object/from16 v16, v6

    move-object v6, v4

    move v4, v3

    .line 1100
    invoke-direct {v7, v15, v6, v14, v5}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->equalIdAndMode(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;)Z

    move-result v0

    if-nez v0, :cond_27f

    .line 1102
    iget-object v3, v7, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->headCommitTree:Lorg/eclipse/jgit/lib/ObjectId;

    move-object/from16 v0, p0

    move-object v1, v12

    move-object v2, v13

    move-object/from16 v17, v3

    move-object/from16 v3, v16

    move-object v4, v15

    move-object/from16 p3, v5

    move-object v5, v6

    move-object/from16 v18, v6

    move-object/from16 v6, v17

    .line 1101
    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->isModified_IndexTree(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/ObjectId;)Z

    move-result v0

    if-eqz v0, :cond_283

    .line 1104
    iget-object v6, v7, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->mergeCommitTree:Lorg/eclipse/jgit/lib/ObjectId;

    move-object/from16 v0, p0

    move-object v1, v12

    move-object v2, v13

    move-object/from16 v3, v16

    move-object v4, v14

    move-object/from16 v5, p3

    .line 1103
    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->isModified_IndexTree(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/ObjectId;)Z

    move-result v0

    if-eqz v0, :cond_283

    .line 1108
    invoke-direct {v7, v12, v11, v8, v9}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->conflict(Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)V

    goto :goto_2d7

    :cond_27f
    move-object/from16 p3, v5

    move-object/from16 v18, v6

    .line 1117
    :cond_283
    iget-object v6, v7, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->headCommitTree:Lorg/eclipse/jgit/lib/ObjectId;

    move-object/from16 v0, p0

    move-object v1, v12

    move-object v2, v13

    move-object/from16 v3, v16

    move-object v4, v15

    move-object/from16 v5, v18

    .line 1116
    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->isModified_IndexTree(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/ObjectId;)Z

    move-result v0

    if-nez v0, :cond_2d4

    .line 1119
    iget-object v6, v7, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->mergeCommitTree:Lorg/eclipse/jgit/lib/ObjectId;

    move-object/from16 v0, p0

    move-object v1, v12

    move-object v2, v13

    move-object/from16 v3, v16

    move-object v4, v14

    move-object/from16 v5, p3

    .line 1118
    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->isModified_IndexTree(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/ObjectId;)Z

    move-result v0

    if-eqz v0, :cond_2d4

    if-eqz v11, :cond_2b9

    .line 1125
    sget-object v0, Lorg/eclipse/jgit/lib/FileMode;->GITLINK:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {v11}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2b9

    move-object/from16 v0, p3

    .line 1134
    invoke-direct {v7, v12, v14, v0}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->update(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;)V

    goto :goto_2d7

    :cond_2b9
    move-object/from16 v0, p3

    if-eqz v11, :cond_2d0

    if-eqz v10, :cond_2d0

    .line 1137
    iget-object v1, v7, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->walk:Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v1

    const/4 v2, 0x1

    .line 1136
    invoke-virtual {v10, v11, v2, v1}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->isModified(Lorg/eclipse/jgit/dircache/DirCacheEntry;ZLorg/eclipse/jgit/lib/ObjectReader;)Z

    move-result v1

    if-eqz v1, :cond_2d0

    .line 1144
    invoke-direct {v7, v12, v11, v8, v9}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->conflict(Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)V

    goto :goto_2d7

    .line 1153
    :cond_2d0
    invoke-direct {v7, v12, v14, v0}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->update(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/FileMode;)V

    goto :goto_2d7

    .line 1168
    :cond_2d4
    invoke-direct {v7, v12, v11, v10}, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->keep(Ljava/lang/String;Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;)V

    :goto_2d7
    return-void

    :sswitch_data_2d8
    .sparse-switch
        0xdf -> :sswitch_120
        0xfd -> :sswitch_11c
        0xd0f -> :sswitch_118
        0xddf -> :sswitch_108
        0xdf0 -> :sswitch_11c
        0xdfd -> :sswitch_104
        0xdff -> :sswitch_f6
        0xf0d -> :sswitch_f2
        0xfd0 -> :sswitch_ee
        0xfdd -> :sswitch_12d
        0xfdf -> :sswitch_d6
        0xffd -> :sswitch_b3
    .end sparse-switch
.end method

.method public setFailOnConflict(Z)V
    .registers 2

    .line 1264
    iput-boolean p1, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->failOnConflict:Z

    return-void
.end method

.method public setForce(Z)V
    .registers 2

    .line 1278
    iput-boolean p1, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->force:Z

    return-void
.end method

.method public setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    .registers 2

    if-eqz p1, :cond_3

    goto :goto_5

    .line 285
    :cond_3
    sget-object p1, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    :goto_5
    iput-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    return-void
.end method

###### Class org.eclipse.jgit.dircache.DirCacheCheckout.CheckoutMetadata (org.eclipse.jgit.dircache.DirCacheCheckout$CheckoutMetadata)
.class public Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;
.super Ljava/lang/Object;
.source "DirCacheCheckout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/dircache/DirCacheCheckout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CheckoutMetadata"
.end annotation


# static fields
.field static EMPTY:Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;


# instance fields
.field public final eolStreamType:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

.field public final smudgeFilterCommand:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 109
    new-instance v0, Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;

    .line 110
    sget-object v1, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->DIRECT:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    const/4 v2, 0x0

    .line 109
    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;-><init>(Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;Ljava/lang/String;)V

    sput-object v0, Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;->EMPTY:Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;Ljava/lang/String;)V
    .registers 3

    .line 103
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 105
    iput-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;->eolStreamType:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    .line 106
    iput-object p2, p0, Lorg/eclipse/jgit/dircache/DirCacheCheckout$CheckoutMetadata;->smudgeFilterCommand:Ljava/lang/String;

    return-void
.end method
