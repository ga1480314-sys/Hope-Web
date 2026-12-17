###### Class org.eclipse.jgit.lib.IndexDiff (org.eclipse.jgit.lib.IndexDiff)
.class public Lorg/eclipse/jgit/lib/IndexDiff;
.super Ljava/lang/Object;
.source "IndexDiff.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/lib/IndexDiff$ProgressReportingFilter;,
        Lorg/eclipse/jgit/lib/IndexDiff$StageState;,
        Lorg/eclipse/jgit/lib/IndexDiff$WorkingTreeIteratorFactory;
    }
.end annotation


# static fields
.field private static final INDEX:I = 0x1

.field private static final TREE:I = 0x0

.field private static final WORKDIR:I = 0x2


# instance fields
.field private added:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private assumeUnchanged:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private changed:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private conflicts:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/IndexDiff$StageState;",
            ">;"
        }
    .end annotation
.end field

.field private dirCache:Lorg/eclipse/jgit/dircache/DirCache;

.field private fileModes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lorg/eclipse/jgit/lib/FileMode;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private filter:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

.field private ignoreSubmoduleMode:Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

.field private ignored:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private indexDiffFilter:Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;

.field private final initialWorkingTreeIterator:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

.field private missing:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private missingSubmodules:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private modified:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private removed:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final repository:Lorg/eclipse/jgit/lib/Repository;

.field private submoduleIndexDiffs:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/IndexDiff;",
            ">;"
        }
    .end annotation
.end field

.field private final tree:Lorg/eclipse/jgit/lib/AnyObjectId;

.field private untracked:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private wTreeIt:Lorg/eclipse/jgit/lib/IndexDiff$WorkingTreeIteratorFactory;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 271
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/lib/Repository;->resolve(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p2

    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/lib/IndexDiff;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 285
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 223
    iput-object v0, p0, Lorg/eclipse/jgit/lib/IndexDiff;->filter:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    .line 227
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lorg/eclipse/jgit/lib/IndexDiff;->added:Ljava/util/Set;

    .line 229
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lorg/eclipse/jgit/lib/IndexDiff;->changed:Ljava/util/Set;

    .line 231
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lorg/eclipse/jgit/lib/IndexDiff;->removed:Ljava/util/Set;

    .line 233
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lorg/eclipse/jgit/lib/IndexDiff;->missing:Ljava/util/Set;

    .line 235
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lorg/eclipse/jgit/lib/IndexDiff;->missingSubmodules:Ljava/util/Set;

    .line 237
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lorg/eclipse/jgit/lib/IndexDiff;->modified:Ljava/util/Set;

    .line 239
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lorg/eclipse/jgit/lib/IndexDiff;->untracked:Ljava/util/Set;

    .line 241
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lorg/eclipse/jgit/lib/IndexDiff;->conflicts:Ljava/util/Map;

    .line 251
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lorg/eclipse/jgit/lib/IndexDiff;->submoduleIndexDiffs:Ljava/util/Map;

    .line 253
    iput-object v0, p0, Lorg/eclipse/jgit/lib/IndexDiff;->ignoreSubmoduleMode:Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

    .line 255
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lorg/eclipse/jgit/lib/IndexDiff;->fileModes:Ljava/util/Map;

    .line 322
    new-instance v1, Lorg/eclipse/jgit/lib/IndexDiff$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/eclipse/jgit/lib/IndexDiff$$ExternalSyntheticLambda0;-><init>()V

    iput-object v1, p0, Lorg/eclipse/jgit/lib/IndexDiff;->wTreeIt:Lorg/eclipse/jgit/lib/IndexDiff$WorkingTreeIteratorFactory;

    .line 287
    iput-object p1, p0, Lorg/eclipse/jgit/lib/IndexDiff;->repository:Lorg/eclipse/jgit/lib/Repository;

    if-eqz p2, :cond_78

    .line 289
    :try_start_59
    new-instance v1, Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-direct {v1, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_5e
    .catchall {:try_start_59 .. :try_end_5e} :catchall_6e

    .line 290
    :try_start_5e
    invoke-virtual {v1, p2}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseTree(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/lib/IndexDiff;->tree:Lorg/eclipse/jgit/lib/AnyObjectId;
    :try_end_64
    .catchall {:try_start_5e .. :try_end_64} :catchall_68

    .line 291
    :try_start_64
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    goto :goto_7a

    :catchall_68
    move-exception p1

    move-object v0, p1

    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v0
    :try_end_6e
    .catchall {:try_start_64 .. :try_end_6e} :catchall_6e

    :catchall_6e
    move-exception p1

    if-eqz v0, :cond_77

    if-eq v0, p1, :cond_76

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_76
    move-object p1, v0

    :cond_77
    throw p1

    .line 293
    :cond_78
    iput-object v0, p0, Lorg/eclipse/jgit/lib/IndexDiff;->tree:Lorg/eclipse/jgit/lib/AnyObjectId;

    .line 295
    :goto_7a
    iput-object p3, p0, Lorg/eclipse/jgit/lib/IndexDiff;->initialWorkingTreeIterator:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    return-void
.end method

.method private addConflict(Ljava/lang/String;I)V
    .registers 5

    .line 680
    iget-object v0, p0, Lorg/eclipse/jgit/lib/IndexDiff;->conflicts:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/IndexDiff$StageState;

    const/4 v1, 0x0

    if-eqz v0, :cond_12

    .line 683
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/IndexDiff$StageState;->getStageMask()I

    move-result v0

    int-to-byte v0, v0

    or-int/2addr v0, v1

    int-to-byte v1, v0

    :cond_12
    const/4 v0, 0x1

    sub-int/2addr p2, v0

    shl-int p2, v0, p2

    int-to-byte p2, p2

    or-int/2addr p2, v1

    int-to-byte p2, p2

    .line 688
    invoke-static {p2}, Lorg/eclipse/jgit/lib/IndexDiff$StageState;->fromMask(I)Lorg/eclipse/jgit/lib/IndexDiff$StageState;

    move-result-object p2

    .line 689
    iget-object v0, p0, Lorg/eclipse/jgit/lib/IndexDiff;->conflicts:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private hasFiles(Ljava/io/File;)Z
    .registers 4

    const/4 v0, 0x0

    .line 656
    :try_start_1
    invoke-virtual {p1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p1

    invoke-static {p1}, Ljava/nio/file/Files;->newDirectoryStream(Ljava/nio/file/Path;)Ljava/nio/file/DirectoryStream;

    move-result-object p1
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_1e

    .line 657
    :try_start_9
    invoke-interface {p1}, Ljava/nio/file/DirectoryStream;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1
    :try_end_11
    .catchall {:try_start_9 .. :try_end_11} :catchall_17

    if-eqz p1, :cond_16

    .line 658
    :try_start_13
    invoke-interface {p1}, Ljava/nio/file/DirectoryStream;->close()V

    :cond_16
    return v1

    :catchall_17
    move-exception v0

    if-eqz p1, :cond_1d

    invoke-interface {p1}, Ljava/nio/file/DirectoryStream;->close()V

    :cond_1d
    throw v0
    :try_end_1e
    .catchall {:try_start_13 .. :try_end_1e} :catchall_1e

    :catchall_1e
    move-exception p1

    if-eqz v0, :cond_27

    if-eq v0, p1, :cond_26

    :try_start_23
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_26
    move-object p1, v0

    :cond_27
    throw p1
    :try_end_28
    .catch Ljava/nio/file/DirectoryIteratorException; {:try_start_23 .. :try_end_28} :catch_28
    .catch Ljava/io/IOException; {:try_start_23 .. :try_end_28} :catch_28

    :catch_28
    const/4 p1, 0x0

    return p1
.end method

.method private isEntryGitLink(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Z
    .registers 3

    if-eqz p1, :cond_10

    .line 675
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->getEntryRawMode()I

    move-result p1

    sget-object v0, Lorg/eclipse/jgit/lib/FileMode;->GITLINK:Lorg/eclipse/jgit/lib/FileMode;

    .line 676
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/FileMode;->getBits()I

    move-result v0

    if-ne p1, v0, :cond_10

    const/4 p1, 0x1

    return p1

    :cond_10
    const/4 p1, 0x0

    return p1
.end method

.method private recordFileMode(Ljava/lang/String;Lorg/eclipse/jgit/lib/FileMode;)V
    .registers 5

    .line 664
    iget-object v0, p0, Lorg/eclipse/jgit/lib/IndexDiff;->fileModes:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    if-eqz p1, :cond_19

    if-nez v0, :cond_16

    .line 667
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 668
    iget-object v1, p0, Lorg/eclipse/jgit/lib/IndexDiff;->fileModes:Ljava/util/Map;

    invoke-interface {v1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 670
    :cond_16
    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_19
    return-void
.end method


# virtual methods
.method public diff()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 354
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/lib/IndexDiff;->diff(Lorg/eclipse/jgit/lib/RepositoryBuilderFactory;)Z

    move-result v0

    return v0
.end method

.method public diff(Lorg/eclipse/jgit/lib/ProgressMonitor;IILjava/lang/String;)Z
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    .line 405
    invoke-virtual/range {v0 .. v5}, Lorg/eclipse/jgit/lib/IndexDiff;->diff(Lorg/eclipse/jgit/lib/ProgressMonitor;IILjava/lang/String;Lorg/eclipse/jgit/lib/RepositoryBuilderFactory;)Z

    move-result p1

    return p1
.end method

.method public diff(Lorg/eclipse/jgit/lib/ProgressMonitor;IILjava/lang/String;Lorg/eclipse/jgit/lib/RepositoryBuilderFactory;)Z
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 444
    iget-object v0, p0, Lorg/eclipse/jgit/lib/IndexDiff;->repository:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->readDirCache()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/lib/IndexDiff;->dirCache:Lorg/eclipse/jgit/dircache/DirCache;

    const/4 v0, 0x0

    .line 446
    :try_start_9
    new-instance v1, Lorg/eclipse/jgit/treewalk/TreeWalk;

    iget-object v2, p0, Lorg/eclipse/jgit/lib/IndexDiff;->repository:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_10
    .catchall {:try_start_9 .. :try_end_10} :catchall_339

    .line 447
    :try_start_10
    sget-object v2, Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;->CHECKIN_OP:Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setOperationType(Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;)V

    const/4 v2, 0x1

    .line 448
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setRecursive(Z)V

    .line 450
    iget-object v3, p0, Lorg/eclipse/jgit/lib/IndexDiff;->tree:Lorg/eclipse/jgit/lib/AnyObjectId;

    if-eqz v3, :cond_21

    .line 451
    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/lib/AnyObjectId;)I

    goto :goto_29

    .line 453
    :cond_21
    new-instance v3, Lorg/eclipse/jgit/treewalk/EmptyTreeIterator;

    invoke-direct {v3}, Lorg/eclipse/jgit/treewalk/EmptyTreeIterator;-><init>()V

    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    .line 454
    :goto_29
    new-instance v3, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    iget-object v4, p0, Lorg/eclipse/jgit/lib/IndexDiff;->dirCache:Lorg/eclipse/jgit/dircache/DirCache;

    invoke-direct {v3, v4}, Lorg/eclipse/jgit/dircache/DirCacheIterator;-><init>(Lorg/eclipse/jgit/dircache/DirCache;)V

    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    .line 455
    iget-object v3, p0, Lorg/eclipse/jgit/lib/IndexDiff;->initialWorkingTreeIterator:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    .line 456
    iget-object v3, p0, Lorg/eclipse/jgit/lib/IndexDiff;->initialWorkingTreeIterator:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    invoke-virtual {v3, v1, v2}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->setDirCacheIterator(Lorg/eclipse/jgit/treewalk/TreeWalk;I)V

    .line 457
    new-instance v3, Ljava/util/ArrayList;

    const/4 v4, 0x4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    if-eqz p1, :cond_64

    if-nez p3, :cond_4d

    .line 463
    iget-object p3, p0, Lorg/eclipse/jgit/lib/IndexDiff;->dirCache:Lorg/eclipse/jgit/dircache/DirCache;

    invoke-virtual {p3}, Lorg/eclipse/jgit/dircache/DirCache;->getEntryCount()I

    move-result p3

    :cond_4d
    mul-int/lit8 p3, p3, 0xa

    .line 464
    div-int/lit8 p3, p3, 0x9

    mul-int/lit8 p2, p2, 0xa

    .line 465
    div-int/lit8 p2, p2, 0x9

    .line 464
    invoke-static {p3, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 466
    invoke-interface {p1, p4, p2}, Lorg/eclipse/jgit/lib/ProgressMonitor;->beginTask(Ljava/lang/String;I)V

    .line 467
    new-instance p3, Lorg/eclipse/jgit/lib/IndexDiff$ProgressReportingFilter;

    invoke-direct {p3, p1, p2, v0}, Lorg/eclipse/jgit/lib/IndexDiff$ProgressReportingFilter;-><init>(Lorg/eclipse/jgit/lib/ProgressMonitor;ILorg/eclipse/jgit/lib/IndexDiff$ProgressReportingFilter;)V

    invoke-interface {v3, p3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 470
    :cond_64
    iget-object p2, p0, Lorg/eclipse/jgit/lib/IndexDiff;->filter:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    if-eqz p2, :cond_6b

    .line 471
    invoke-interface {v3, p2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 472
    :cond_6b
    new-instance p2, Lorg/eclipse/jgit/treewalk/filter/SkipWorkTreeFilter;

    invoke-direct {p2, v2}, Lorg/eclipse/jgit/treewalk/filter/SkipWorkTreeFilter;-><init>(I)V

    invoke-interface {v3, p2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 473
    new-instance p2, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;

    const/4 p3, 0x2

    invoke-direct {p2, v2, p3}, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;-><init>(II)V

    iput-object p2, p0, Lorg/eclipse/jgit/lib/IndexDiff;->indexDiffFilter:Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;

    .line 474
    invoke-interface {v3, p2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 475
    invoke-static {v3}, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter;->create(Ljava/util/Collection;)Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object p2

    invoke-virtual {v1, p2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V

    .line 476
    iget-object p2, p0, Lorg/eclipse/jgit/lib/IndexDiff;->fileModes:Ljava/util/Map;

    invoke-interface {p2}, Ljava/util/Map;->clear()V

    .line 477
    :cond_8a
    :goto_8a
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->next()Z

    move-result p2
    :try_end_8e
    .catchall {:try_start_10 .. :try_end_8e} :catchall_333

    const/4 p4, 0x0

    if-nez p2, :cond_224

    .line 566
    :try_start_91
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V
    :try_end_94
    .catchall {:try_start_91 .. :try_end_94} :catchall_339

    .line 568
    iget-object p2, p0, Lorg/eclipse/jgit/lib/IndexDiff;->ignoreSubmoduleMode:Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

    sget-object p3, Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;->ALL:Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

    if-eq p2, p3, :cond_1e5

    .line 569
    :try_start_9a
    new-instance p2, Lorg/eclipse/jgit/submodule/SubmoduleWalk;

    iget-object p3, p0, Lorg/eclipse/jgit/lib/IndexDiff;->repository:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {p2, p3}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_a1
    .catchall {:try_start_9a .. :try_end_a1} :catchall_1db

    .line 570
    :try_start_a1
    new-instance p3, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    iget-object v1, p0, Lorg/eclipse/jgit/lib/IndexDiff;->dirCache:Lorg/eclipse/jgit/dircache/DirCache;

    invoke-direct {p3, v1}, Lorg/eclipse/jgit/dircache/DirCacheIterator;-><init>(Lorg/eclipse/jgit/dircache/DirCache;)V

    invoke-virtual {p2, p3}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->setTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Lorg/eclipse/jgit/submodule/SubmoduleWalk;

    .line 571
    invoke-virtual {p2, p5}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->setBuilderFactory(Lorg/eclipse/jgit/lib/RepositoryBuilderFactory;)V

    .line 572
    :cond_ae
    :goto_ae
    invoke-virtual {p2}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->next()Z

    move-result p3
    :try_end_b2
    .catchall {:try_start_a1 .. :try_end_b2} :catchall_1d5

    if-nez p3, :cond_b9

    .line 636
    :try_start_b4
    invoke-virtual {p2}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->close()V
    :try_end_b7
    .catchall {:try_start_b4 .. :try_end_b7} :catchall_1db

    goto/16 :goto_1e5

    .line 573
    :cond_b9
    :try_start_b9
    iget-object p3, p0, Lorg/eclipse/jgit/lib/IndexDiff;->ignoreSubmoduleMode:Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;
    :try_end_bb
    .catchall {:try_start_b9 .. :try_end_bb} :catchall_1d5

    if-nez p3, :cond_c1

    .line 576
    :try_start_bd
    invoke-virtual {p2}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getModulesIgnore()Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

    move-result-object p3

    .line 577
    :cond_c1
    sget-object v1, Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;->ALL:Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

    .line 578
    invoke-virtual {v1, p3}, Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_c7
    .catch Lorg/eclipse/jgit/errors/ConfigInvalidException; {:try_start_bd .. :try_end_c7} :catch_1bc
    .catchall {:try_start_bd .. :try_end_c7} :catchall_1d5

    if-eqz v1, :cond_ca

    goto :goto_ae

    .line 585
    :cond_ca
    :try_start_ca
    invoke-virtual {p2}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v1
    :try_end_ce
    .catchall {:try_start_ca .. :try_end_ce} :catchall_1b2

    .line 586
    :try_start_ce
    invoke-virtual {p2}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getPath()Ljava/lang/String;

    move-result-object v3

    if-eqz v1, :cond_170

    const-string v4, "HEAD"

    .line 588
    invoke-virtual {v1, v4}, Lorg/eclipse/jgit/lib/Repository;->resolve(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    if-eqz v4, :cond_f2

    .line 590
    invoke-virtual {p2}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v4

    if-nez v4, :cond_f2

    .line 591
    iget-object p3, p0, Lorg/eclipse/jgit/lib/IndexDiff;->modified:Ljava/util/Set;

    invoke-interface {p3, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 592
    sget-object p3, Lorg/eclipse/jgit/lib/FileMode;->GITLINK:Lorg/eclipse/jgit/lib/FileMode;

    invoke-direct {p0, v3, p3}, Lorg/eclipse/jgit/lib/IndexDiff;->recordFileMode(Ljava/lang/String;Lorg/eclipse/jgit/lib/FileMode;)V

    goto/16 :goto_1a7

    .line 593
    :cond_f2
    sget-object v4, Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;->DIRTY:Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

    if-eq p3, v4, :cond_1a7

    .line 594
    iget-object v4, p0, Lorg/eclipse/jgit/lib/IndexDiff;->submoduleIndexDiffs:Ljava/util/Map;

    .line 595
    invoke-virtual {p2}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/lib/IndexDiff;

    if-nez v4, :cond_118

    .line 597
    new-instance v4, Lorg/eclipse/jgit/lib/IndexDiff;

    .line 598
    invoke-virtual {p2}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    .line 599
    iget-object v6, p0, Lorg/eclipse/jgit/lib/IndexDiff;->wTreeIt:Lorg/eclipse/jgit/lib/IndexDiff$WorkingTreeIteratorFactory;

    invoke-interface {v6, v1}, Lorg/eclipse/jgit/lib/IndexDiff$WorkingTreeIteratorFactory;->getWorkingTreeIterator(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    move-result-object v6

    .line 597
    invoke-direct {v4, v1, v5, v6}, Lorg/eclipse/jgit/lib/IndexDiff;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;)V

    .line 601
    iget-object v5, p0, Lorg/eclipse/jgit/lib/IndexDiff;->submoduleIndexDiffs:Ljava/util/Map;

    invoke-interface {v5, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 603
    :cond_118
    invoke-virtual {v4, p5}, Lorg/eclipse/jgit/lib/IndexDiff;->diff(Lorg/eclipse/jgit/lib/RepositoryBuilderFactory;)Z

    move-result v5

    if-eqz v5, :cond_1a7

    .line 604
    sget-object v5, Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;->UNTRACKED:Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

    if-ne p3, v5, :cond_165

    .line 605
    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/IndexDiff;->getAdded()Ljava/util/Set;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Set;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_165

    .line 606
    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/IndexDiff;->getChanged()Ljava/util/Set;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Set;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_165

    .line 607
    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/IndexDiff;->getConflicting()Ljava/util/Set;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Set;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_165

    .line 608
    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/IndexDiff;->getMissing()Ljava/util/Set;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Set;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_165

    .line 609
    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/IndexDiff;->getModified()Ljava/util/Set;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Set;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_165

    .line 610
    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/IndexDiff;->getRemoved()Ljava/util/Set;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Set;->isEmpty()Z

    move-result p3
    :try_end_15c
    .catchall {:try_start_ce .. :try_end_15c} :catchall_1aa

    if-eqz p3, :cond_165

    if-eqz v1, :cond_ae

    .line 634
    :goto_160
    :try_start_160
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->close()V
    :try_end_163
    .catchall {:try_start_160 .. :try_end_163} :catchall_1b2

    goto/16 :goto_ae

    .line 613
    :cond_165
    :try_start_165
    iget-object p3, p0, Lorg/eclipse/jgit/lib/IndexDiff;->modified:Ljava/util/Set;

    invoke-interface {p3, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 615
    sget-object p3, Lorg/eclipse/jgit/lib/FileMode;->GITLINK:Lorg/eclipse/jgit/lib/FileMode;

    .line 614
    invoke-direct {p0, v3, p3}, Lorg/eclipse/jgit/lib/IndexDiff;->recordFileMode(Ljava/lang/String;Lorg/eclipse/jgit/lib/FileMode;)V

    goto :goto_1a7

    .line 618
    :cond_170
    iget-object p3, p0, Lorg/eclipse/jgit/lib/IndexDiff;->missingSubmodules:Ljava/util/Set;

    invoke-interface {p3, v3}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1a7

    .line 622
    new-instance p3, Ljava/io/File;

    .line 623
    new-instance v4, Ljava/io/File;

    iget-object v5, p0, Lorg/eclipse/jgit/lib/IndexDiff;->repository:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v5}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object v5

    const-string v6, "modules"

    invoke-direct {v4, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 622
    invoke-direct {p3, v4, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 626
    invoke-virtual {p3}, Ljava/io/File;->isDirectory()Z

    move-result p3

    if-nez p3, :cond_1a7

    .line 628
    iget-object p3, p0, Lorg/eclipse/jgit/lib/IndexDiff;->repository:Lorg/eclipse/jgit/lib/Repository;

    .line 627
    invoke-static {p3, v3}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getSubmoduleDirectory(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;)Ljava/io/File;

    move-result-object p3

    .line 629
    invoke-virtual {p3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_1a7

    invoke-direct {p0, p3}, Lorg/eclipse/jgit/lib/IndexDiff;->hasFiles(Ljava/io/File;)Z

    move-result p3

    if-nez p3, :cond_1a7

    .line 630
    iget-object p3, p0, Lorg/eclipse/jgit/lib/IndexDiff;->missing:Ljava/util/Set;

    invoke-interface {p3, v3}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z
    :try_end_1a7
    .catchall {:try_start_165 .. :try_end_1a7} :catchall_1aa

    :cond_1a7
    :goto_1a7
    if-eqz v1, :cond_ae

    goto :goto_160

    :catchall_1aa
    move-exception p1

    move-object v0, p1

    if-eqz v1, :cond_1b1

    .line 634
    :try_start_1ae
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->close()V

    :cond_1b1
    throw v0
    :try_end_1b2
    .catchall {:try_start_1ae .. :try_end_1b2} :catchall_1b2

    :catchall_1b2
    move-exception p1

    if-eqz v0, :cond_1bb

    if-eq v0, p1, :cond_1ba

    :try_start_1b7
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1ba
    move-object p1, v0

    :cond_1bb
    throw p1

    :catch_1bc
    move-exception p1

    .line 581
    new-instance p3, Ljava/io/IOException;

    .line 582
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p5

    iget-object p5, p5, Lorg/eclipse/jgit/internal/JGitText;->invalidIgnoreParamSubmodule:Ljava/lang/String;

    new-array v0, v2, [Ljava/lang/Object;

    .line 583
    invoke-virtual {p2}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getPath()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, p4

    .line 581
    invoke-static {p5, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p4

    invoke-direct {p3, p4, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p3
    :try_end_1d5
    .catchall {:try_start_1b7 .. :try_end_1d5} :catchall_1d5

    :catchall_1d5
    move-exception p1

    move-object v0, p1

    .line 636
    :try_start_1d7
    invoke-virtual {p2}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->close()V

    throw v0
    :try_end_1db
    .catchall {:try_start_1d7 .. :try_end_1db} :catchall_1db

    :catchall_1db
    move-exception p1

    if-eqz v0, :cond_1e4

    if-eq v0, p1, :cond_1e3

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1e3
    move-object p1, v0

    :cond_1e4
    throw p1

    :cond_1e5
    :goto_1e5
    if-eqz p1, :cond_1ea

    .line 642
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    .line 645
    :cond_1ea
    iget-object p1, p0, Lorg/eclipse/jgit/lib/IndexDiff;->indexDiffFilter:Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;

    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;->getIgnoredPaths()Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/lib/IndexDiff;->ignored:Ljava/util/Set;

    .line 646
    iget-object p1, p0, Lorg/eclipse/jgit/lib/IndexDiff;->added:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_223

    iget-object p1, p0, Lorg/eclipse/jgit/lib/IndexDiff;->changed:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_223

    iget-object p1, p0, Lorg/eclipse/jgit/lib/IndexDiff;->removed:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_223

    .line 647
    iget-object p1, p0, Lorg/eclipse/jgit/lib/IndexDiff;->missing:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_223

    iget-object p1, p0, Lorg/eclipse/jgit/lib/IndexDiff;->modified:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_223

    .line 648
    iget-object p1, p0, Lorg/eclipse/jgit/lib/IndexDiff;->untracked:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_223

    return p4

    :cond_223
    return v2

    .line 479
    :cond_224
    :try_start_224
    const-class p2, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    .line 478
    invoke-virtual {v1, p4, p2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object p2

    .line 481
    const-class v3, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    .line 480
    invoke-virtual {v1, v2, v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    .line 483
    const-class v4, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    invoke-virtual {v1, p3, v4}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    if-eqz v3, :cond_251

    .line 487
    invoke-virtual {v3}, Lorg/eclipse/jgit/dircache/DirCacheIterator;->getDirCacheEntry()Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object v5

    if-eqz v5, :cond_251

    .line 489
    invoke-virtual {v5}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getStage()I

    move-result v5

    if-lez v5, :cond_251

    .line 491
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getPathString()Ljava/lang/String;

    move-result-object p2

    .line 492
    invoke-direct {p0, p2, v5}, Lorg/eclipse/jgit/lib/IndexDiff;->addConflict(Ljava/lang/String;I)V

    goto/16 :goto_8a

    :cond_251
    if-eqz p2, :cond_2a2

    if-eqz v3, :cond_281

    .line 500
    invoke-virtual {p2, v3}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->idEqual(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Z

    move-result v5

    if-eqz v5, :cond_265

    .line 502
    invoke-virtual {p2}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->getEntryRawMode()I

    move-result v5

    .line 503
    invoke-virtual {v3}, Lorg/eclipse/jgit/dircache/DirCacheIterator;->getEntryRawMode()I

    move-result v6

    if-eq v5, v6, :cond_2cb

    .line 505
    :cond_265
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/lib/IndexDiff;->isEntryGitLink(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Z

    move-result p2

    if-eqz p2, :cond_277

    .line 506
    invoke-direct {p0, v3}, Lorg/eclipse/jgit/lib/IndexDiff;->isEntryGitLink(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Z

    move-result p2

    if-eqz p2, :cond_277

    .line 507
    iget-object p2, p0, Lorg/eclipse/jgit/lib/IndexDiff;->ignoreSubmoduleMode:Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

    sget-object v5, Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;->ALL:Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

    if-eq p2, v5, :cond_2cb

    .line 508
    :cond_277
    iget-object p2, p0, Lorg/eclipse/jgit/lib/IndexDiff;->changed:Ljava/util/Set;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getPathString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p2, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_2cb

    .line 512
    :cond_281
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/lib/IndexDiff;->isEntryGitLink(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Z

    move-result p2

    if-eqz p2, :cond_28d

    .line 513
    iget-object p2, p0, Lorg/eclipse/jgit/lib/IndexDiff;->ignoreSubmoduleMode:Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

    sget-object v5, Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;->ALL:Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

    if-eq p2, v5, :cond_296

    .line 514
    :cond_28d
    iget-object p2, p0, Lorg/eclipse/jgit/lib/IndexDiff;->removed:Ljava/util/Set;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getPathString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p2, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_296
    if-eqz v4, :cond_2cb

    .line 516
    iget-object p2, p0, Lorg/eclipse/jgit/lib/IndexDiff;->untracked:Ljava/util/Set;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getPathString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p2, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_2cb

    :cond_2a2
    if-eqz v3, :cond_2ba

    .line 521
    invoke-direct {p0, v3}, Lorg/eclipse/jgit/lib/IndexDiff;->isEntryGitLink(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Z

    move-result p2

    if-eqz p2, :cond_2b0

    .line 522
    iget-object p2, p0, Lorg/eclipse/jgit/lib/IndexDiff;->ignoreSubmoduleMode:Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

    sget-object v5, Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;->ALL:Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

    if-eq p2, v5, :cond_2cb

    .line 523
    :cond_2b0
    iget-object p2, p0, Lorg/eclipse/jgit/lib/IndexDiff;->added:Ljava/util/Set;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getPathString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p2, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_2cb

    :cond_2ba
    if-eqz v4, :cond_2cb

    .line 527
    invoke-virtual {v4}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->isEntryIgnored()Z

    move-result p2

    if-nez p2, :cond_2cb

    .line 528
    iget-object p2, p0, Lorg/eclipse/jgit/lib/IndexDiff;->untracked:Ljava/util/Set;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getPathString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p2, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_2cb
    :goto_2cb
    if-eqz v3, :cond_31b

    if-nez v4, :cond_2ec

    .line 536
    invoke-direct {p0, v3}, Lorg/eclipse/jgit/lib/IndexDiff;->isEntryGitLink(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Z

    move-result p2

    if-eqz p2, :cond_2db

    .line 538
    iget-object v3, p0, Lorg/eclipse/jgit/lib/IndexDiff;->ignoreSubmoduleMode:Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

    sget-object v4, Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;->ALL:Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

    if-eq v3, v4, :cond_31b

    .line 539
    :cond_2db
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getPathString()Ljava/lang/String;

    move-result-object v3

    .line 540
    iget-object v4, p0, Lorg/eclipse/jgit/lib/IndexDiff;->missing:Ljava/util/Set;

    invoke-interface {v4, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    if-eqz p2, :cond_31b

    .line 542
    iget-object p2, p0, Lorg/eclipse/jgit/lib/IndexDiff;->missingSubmodules:Ljava/util/Set;

    invoke-interface {p2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_31b

    .line 547
    :cond_2ec
    invoke-virtual {v3}, Lorg/eclipse/jgit/dircache/DirCacheIterator;->getDirCacheEntry()Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object p2

    .line 548
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v5

    .line 546
    invoke-virtual {v4, p2, v2, v5}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->isModified(Lorg/eclipse/jgit/dircache/DirCacheEntry;ZLorg/eclipse/jgit/lib/ObjectReader;)Z

    move-result p2

    if-eqz p2, :cond_31b

    .line 550
    invoke-direct {p0, v3}, Lorg/eclipse/jgit/lib/IndexDiff;->isEntryGitLink(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Z

    move-result p2

    if-eqz p2, :cond_312

    .line 551
    invoke-direct {p0, v4}, Lorg/eclipse/jgit/lib/IndexDiff;->isEntryGitLink(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Z

    move-result p2

    if-eqz p2, :cond_312

    .line 552
    iget-object p2, p0, Lorg/eclipse/jgit/lib/IndexDiff;->ignoreSubmoduleMode:Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

    sget-object v3, Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;->ALL:Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

    if-eq p2, v3, :cond_31b

    .line 553
    iget-object p2, p0, Lorg/eclipse/jgit/lib/IndexDiff;->ignoreSubmoduleMode:Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

    sget-object v3, Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;->DIRTY:Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

    if-eq p2, v3, :cond_31b

    .line 554
    :cond_312
    iget-object p2, p0, Lorg/eclipse/jgit/lib/IndexDiff;->modified:Ljava/util/Set;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getPathString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 559
    :cond_31b
    :goto_31b
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getPathString()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_8a

    .line 561
    :goto_321
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTreeCount()I

    move-result v3

    if-lt p4, v3, :cond_329

    goto/16 :goto_8a

    .line 562
    :cond_329
    invoke-virtual {v1, p4}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getFileMode(I)Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v3

    invoke-direct {p0, p2, v3}, Lorg/eclipse/jgit/lib/IndexDiff;->recordFileMode(Ljava/lang/String;Lorg/eclipse/jgit/lib/FileMode;)V
    :try_end_330
    .catchall {:try_start_224 .. :try_end_330} :catchall_333

    add-int/lit8 p4, p4, 0x1

    goto :goto_321

    :catchall_333
    move-exception p1

    move-object v0, p1

    .line 566
    :try_start_335
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V

    throw v0
    :try_end_339
    .catchall {:try_start_335 .. :try_end_339} :catchall_339

    :catchall_339
    move-exception p1

    if-eqz v0, :cond_342

    if-eq v0, p1, :cond_341

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_341
    move-object p1, v0

    :cond_342
    throw p1
.end method

.method public diff(Lorg/eclipse/jgit/lib/RepositoryBuilderFactory;)Z
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const-string v4, ""

    move-object v0, p0

    move-object v5, p1

    .line 379
    invoke-virtual/range {v0 .. v5}, Lorg/eclipse/jgit/lib/IndexDiff;->diff(Lorg/eclipse/jgit/lib/ProgressMonitor;IILjava/lang/String;Lorg/eclipse/jgit/lib/RepositoryBuilderFactory;)Z

    move-result p1

    return p1
.end method

.method public getAdded()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 698
    iget-object v0, p0, Lorg/eclipse/jgit/lib/IndexDiff;->added:Ljava/util/Set;

    return-object v0
.end method

.method public getAssumeUnchanged()Ljava/util/Set;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 788
    iget-object v0, p0, Lorg/eclipse/jgit/lib/IndexDiff;->assumeUnchanged:Ljava/util/Set;

    if-nez v0, :cond_31

    .line 789
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    const/4 v1, 0x0

    .line 790
    :goto_a
    iget-object v2, p0, Lorg/eclipse/jgit/lib/IndexDiff;->dirCache:Lorg/eclipse/jgit/dircache/DirCache;

    invoke-virtual {v2}, Lorg/eclipse/jgit/dircache/DirCache;->getEntryCount()I

    move-result v2

    if-lt v1, v2, :cond_15

    .line 793
    iput-object v0, p0, Lorg/eclipse/jgit/lib/IndexDiff;->assumeUnchanged:Ljava/util/Set;

    goto :goto_31

    .line 791
    :cond_15
    iget-object v2, p0, Lorg/eclipse/jgit/lib/IndexDiff;->dirCache:Lorg/eclipse/jgit/dircache/DirCache;

    invoke-virtual {v2, v1}, Lorg/eclipse/jgit/dircache/DirCache;->getEntry(I)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->isAssumeValid()Z

    move-result v2

    if-eqz v2, :cond_2e

    .line 792
    iget-object v2, p0, Lorg/eclipse/jgit/lib/IndexDiff;->dirCache:Lorg/eclipse/jgit/dircache/DirCache;

    invoke-virtual {v2, v1}, Lorg/eclipse/jgit/dircache/DirCache;->getEntry(I)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getPathString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_2e
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 795
    :cond_31
    :goto_31
    iget-object v0, p0, Lorg/eclipse/jgit/lib/IndexDiff;->assumeUnchanged:Ljava/util/Set;

    return-object v0
.end method

.method public getChanged()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 707
    iget-object v0, p0, Lorg/eclipse/jgit/lib/IndexDiff;->changed:Ljava/util/Set;

    return-object v0
.end method

.method public getConflicting()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 754
    iget-object v0, p0, Lorg/eclipse/jgit/lib/IndexDiff;->conflicts:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public getConflictingStageStates()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/IndexDiff$StageState;",
            ">;"
        }
    .end annotation

    .line 766
    iget-object v0, p0, Lorg/eclipse/jgit/lib/IndexDiff;->conflicts:Ljava/util/Map;

    return-object v0
.end method

.method public getIgnoredNotInIndex()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 779
    iget-object v0, p0, Lorg/eclipse/jgit/lib/IndexDiff;->ignored:Ljava/util/Set;

    return-object v0
.end method

.method public getIndexMode(Ljava/lang/String;)Lorg/eclipse/jgit/lib/FileMode;
    .registers 3

    .line 815
    iget-object v0, p0, Lorg/eclipse/jgit/lib/IndexDiff;->dirCache:Lorg/eclipse/jgit/dircache/DirCache;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/dircache/DirCache;->getEntry(Ljava/lang/String;)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object p1

    if-eqz p1, :cond_d

    .line 816
    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object p1

    goto :goto_f

    :cond_d
    sget-object p1, Lorg/eclipse/jgit/lib/FileMode;->MISSING:Lorg/eclipse/jgit/lib/FileMode;

    :goto_f
    return-object p1
.end method

.method public getMissing()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 725
    iget-object v0, p0, Lorg/eclipse/jgit/lib/IndexDiff;->missing:Ljava/util/Set;

    return-object v0
.end method

.method public getModified()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 734
    iget-object v0, p0, Lorg/eclipse/jgit/lib/IndexDiff;->modified:Ljava/util/Set;

    return-object v0
.end method

.method public getPathsWithIndexMode(Lorg/eclipse/jgit/lib/FileMode;)Ljava/util/Set;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/FileMode;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 829
    iget-object v0, p0, Lorg/eclipse/jgit/lib/IndexDiff;->fileModes:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    if-nez p1, :cond_f

    .line 831
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    :cond_f
    return-object p1
.end method

.method public getRemoved()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 716
    iget-object v0, p0, Lorg/eclipse/jgit/lib/IndexDiff;->removed:Ljava/util/Set;

    return-object v0
.end method

.method public getUntracked()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 743
    iget-object v0, p0, Lorg/eclipse/jgit/lib/IndexDiff;->untracked:Ljava/util/Set;

    return-object v0
.end method

.method public getUntrackedFolders()Ljava/util/Set;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 804
    iget-object v0, p0, Lorg/eclipse/jgit/lib/IndexDiff;->indexDiffFilter:Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;

    if-nez v0, :cond_9

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    goto :goto_14

    .line 805
    :cond_9
    new-instance v0, Ljava/util/HashSet;

    iget-object v1, p0, Lorg/eclipse/jgit/lib/IndexDiff;->indexDiffFilter:Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;->getUntrackedFolders()Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    :goto_14
    return-object v0
.end method

.method public setFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V
    .registers 2

    .line 342
    iput-object p1, p0, Lorg/eclipse/jgit/lib/IndexDiff;->filter:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    return-void
.end method

.method public setIgnoreSubmoduleMode(Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;)V
    .registers 2

    .line 306
    iput-object p1, p0, Lorg/eclipse/jgit/lib/IndexDiff;->ignoreSubmoduleMode:Lorg/eclipse/jgit/submodule/SubmoduleWalk$IgnoreSubmoduleMode;

    return-void
.end method

.method public setWorkingTreeItFactory(Lorg/eclipse/jgit/lib/IndexDiff$WorkingTreeIteratorFactory;)V
    .registers 2

    .line 331
    iput-object p1, p0, Lorg/eclipse/jgit/lib/IndexDiff;->wTreeIt:Lorg/eclipse/jgit/lib/IndexDiff$WorkingTreeIteratorFactory;

    return-void
.end method

###### Class org.eclipse.jgit.lib.IndexDiff.ProgressReportingFilter (org.eclipse.jgit.lib.IndexDiff$ProgressReportingFilter)
.class final Lorg/eclipse/jgit/lib/IndexDiff$ProgressReportingFilter;
.super Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
.source "IndexDiff.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/IndexDiff;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ProgressReportingFilter"
.end annotation


# instance fields
.field private count:I

.field private final monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

.field private stepSize:I

.field private final total:I


# direct methods
.method private constructor <init>(Lorg/eclipse/jgit/lib/ProgressMonitor;I)V
    .registers 4

    .line 178
    invoke-direct {p0}, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;-><init>()V

    const/4 v0, 0x0

    .line 172
    iput v0, p0, Lorg/eclipse/jgit/lib/IndexDiff$ProgressReportingFilter;->count:I

    .line 179
    iput-object p1, p0, Lorg/eclipse/jgit/lib/IndexDiff$ProgressReportingFilter;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    .line 180
    iput p2, p0, Lorg/eclipse/jgit/lib/IndexDiff$ProgressReportingFilter;->total:I

    .line 181
    div-int/lit8 p2, p2, 0x64

    iput p2, p0, Lorg/eclipse/jgit/lib/IndexDiff$ProgressReportingFilter;->stepSize:I

    if-nez p2, :cond_14

    const/16 p1, 0x3e8

    .line 183
    iput p1, p0, Lorg/eclipse/jgit/lib/IndexDiff$ProgressReportingFilter;->stepSize:I

    :cond_14
    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/lib/ProgressMonitor;ILorg/eclipse/jgit/lib/IndexDiff$ProgressReportingFilter;)V
    .registers 4

    .line 178
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/lib/IndexDiff$ProgressReportingFilter;-><init>(Lorg/eclipse/jgit/lib/ProgressMonitor;I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic clone()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/IndexDiff$ProgressReportingFilter;->clone()Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
    .registers 4

    .line 207
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 208
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Do not clone this kind of filter: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 209
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 208
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 207
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public include(Lorg/eclipse/jgit/treewalk/TreeWalk;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 195
    iget p1, p0, Lorg/eclipse/jgit/lib/IndexDiff$ProgressReportingFilter;->count:I

    const/4 v0, 0x1

    add-int/2addr p1, v0

    iput p1, p0, Lorg/eclipse/jgit/lib/IndexDiff$ProgressReportingFilter;->count:I

    .line 196
    iget v1, p0, Lorg/eclipse/jgit/lib/IndexDiff$ProgressReportingFilter;->stepSize:I

    rem-int v2, p1, v1

    if-nez v2, :cond_21

    .line 197
    iget v2, p0, Lorg/eclipse/jgit/lib/IndexDiff$ProgressReportingFilter;->total:I

    if-gt p1, v2, :cond_15

    .line 198
    iget-object p1, p0, Lorg/eclipse/jgit/lib/IndexDiff$ProgressReportingFilter;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {p1, v1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    .line 199
    :cond_15
    iget-object p1, p0, Lorg/eclipse/jgit/lib/IndexDiff$ProgressReportingFilter;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->isCancelled()Z

    move-result p1

    if-nez p1, :cond_1e

    goto :goto_21

    .line 200
    :cond_1e
    sget-object p1, Lorg/eclipse/jgit/errors/StopWalkException;->INSTANCE:Lorg/eclipse/jgit/errors/StopWalkException;

    throw p1

    :cond_21
    :goto_21
    return v0
.end method

.method public shouldBeRecursive()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

###### Class org.eclipse.jgit.lib.IndexDiff.StageState (org.eclipse.jgit.lib.IndexDiff$StageState)
.class public final enum Lorg/eclipse/jgit/lib/IndexDiff$StageState;
.super Ljava/lang/Enum;
.source "IndexDiff.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/IndexDiff;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "StageState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/lib/IndexDiff$StageState;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum ADDED_BY_THEM:Lorg/eclipse/jgit/lib/IndexDiff$StageState;

.field public static final enum ADDED_BY_US:Lorg/eclipse/jgit/lib/IndexDiff$StageState;

.field public static final enum BOTH_ADDED:Lorg/eclipse/jgit/lib/IndexDiff$StageState;

.field public static final enum BOTH_DELETED:Lorg/eclipse/jgit/lib/IndexDiff$StageState;

.field public static final enum BOTH_MODIFIED:Lorg/eclipse/jgit/lib/IndexDiff$StageState;

.field public static final enum DELETED_BY_THEM:Lorg/eclipse/jgit/lib/IndexDiff$StageState;

.field public static final enum DELETED_BY_US:Lorg/eclipse/jgit/lib/IndexDiff$StageState;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/lib/IndexDiff$StageState;


# instance fields
.field private final stageMask:I


# direct methods
.method static constructor <clinit>()V
    .registers 16

    .line 79
    new-instance v0, Lorg/eclipse/jgit/lib/IndexDiff$StageState;

    const-string v1, "BOTH_DELETED"

    const/4 v2, 0x0

    const/4 v3, 0x1

    .line 82
    invoke-direct {v0, v1, v2, v3}, Lorg/eclipse/jgit/lib/IndexDiff$StageState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/eclipse/jgit/lib/IndexDiff$StageState;->BOTH_DELETED:Lorg/eclipse/jgit/lib/IndexDiff$StageState;

    .line 84
    new-instance v1, Lorg/eclipse/jgit/lib/IndexDiff$StageState;

    const-string v4, "ADDED_BY_US"

    const/4 v5, 0x2

    .line 87
    invoke-direct {v1, v4, v3, v5}, Lorg/eclipse/jgit/lib/IndexDiff$StageState;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lorg/eclipse/jgit/lib/IndexDiff$StageState;->ADDED_BY_US:Lorg/eclipse/jgit/lib/IndexDiff$StageState;

    .line 89
    new-instance v4, Lorg/eclipse/jgit/lib/IndexDiff$StageState;

    const-string v6, "DELETED_BY_THEM"

    const/4 v7, 0x3

    .line 92
    invoke-direct {v4, v6, v5, v7}, Lorg/eclipse/jgit/lib/IndexDiff$StageState;-><init>(Ljava/lang/String;II)V

    sput-object v4, Lorg/eclipse/jgit/lib/IndexDiff$StageState;->DELETED_BY_THEM:Lorg/eclipse/jgit/lib/IndexDiff$StageState;

    .line 94
    new-instance v6, Lorg/eclipse/jgit/lib/IndexDiff$StageState;

    const-string v8, "ADDED_BY_THEM"

    const/4 v9, 0x4

    .line 97
    invoke-direct {v6, v8, v7, v9}, Lorg/eclipse/jgit/lib/IndexDiff$StageState;-><init>(Ljava/lang/String;II)V

    sput-object v6, Lorg/eclipse/jgit/lib/IndexDiff$StageState;->ADDED_BY_THEM:Lorg/eclipse/jgit/lib/IndexDiff$StageState;

    .line 99
    new-instance v8, Lorg/eclipse/jgit/lib/IndexDiff$StageState;

    const-string v10, "DELETED_BY_US"

    const/4 v11, 0x5

    .line 102
    invoke-direct {v8, v10, v9, v11}, Lorg/eclipse/jgit/lib/IndexDiff$StageState;-><init>(Ljava/lang/String;II)V

    sput-object v8, Lorg/eclipse/jgit/lib/IndexDiff$StageState;->DELETED_BY_US:Lorg/eclipse/jgit/lib/IndexDiff$StageState;

    .line 104
    new-instance v10, Lorg/eclipse/jgit/lib/IndexDiff$StageState;

    const-string v12, "BOTH_ADDED"

    const/4 v13, 0x6

    .line 107
    invoke-direct {v10, v12, v11, v13}, Lorg/eclipse/jgit/lib/IndexDiff$StageState;-><init>(Ljava/lang/String;II)V

    sput-object v10, Lorg/eclipse/jgit/lib/IndexDiff$StageState;->BOTH_ADDED:Lorg/eclipse/jgit/lib/IndexDiff$StageState;

    .line 109
    new-instance v12, Lorg/eclipse/jgit/lib/IndexDiff$StageState;

    const-string v14, "BOTH_MODIFIED"

    const/4 v15, 0x7

    .line 112
    invoke-direct {v12, v14, v13, v15}, Lorg/eclipse/jgit/lib/IndexDiff$StageState;-><init>(Ljava/lang/String;II)V

    sput-object v12, Lorg/eclipse/jgit/lib/IndexDiff$StageState;->BOTH_MODIFIED:Lorg/eclipse/jgit/lib/IndexDiff$StageState;

    new-array v14, v15, [Lorg/eclipse/jgit/lib/IndexDiff$StageState;

    aput-object v0, v14, v2

    aput-object v1, v14, v3

    aput-object v4, v14, v5

    aput-object v6, v14, v7

    aput-object v8, v14, v9

    aput-object v10, v14, v11

    aput-object v12, v14, v13

    .line 78
    sput-object v14, Lorg/eclipse/jgit/lib/IndexDiff$StageState;->ENUM$VALUES:[Lorg/eclipse/jgit/lib/IndexDiff$StageState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 116
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 117
    iput p3, p0, Lorg/eclipse/jgit/lib/IndexDiff$StageState;->stageMask:I

    return-void
.end method

.method static fromMask(I)Lorg/eclipse/jgit/lib/IndexDiff$StageState;
    .registers 1

    packed-switch p0, :pswitch_data_1a

    const/4 p0, 0x0

    return-object p0

    .line 161
    :pswitch_5
    sget-object p0, Lorg/eclipse/jgit/lib/IndexDiff$StageState;->BOTH_MODIFIED:Lorg/eclipse/jgit/lib/IndexDiff$StageState;

    return-object p0

    .line 159
    :pswitch_8
    sget-object p0, Lorg/eclipse/jgit/lib/IndexDiff$StageState;->BOTH_ADDED:Lorg/eclipse/jgit/lib/IndexDiff$StageState;

    return-object p0

    .line 157
    :pswitch_b
    sget-object p0, Lorg/eclipse/jgit/lib/IndexDiff$StageState;->DELETED_BY_US:Lorg/eclipse/jgit/lib/IndexDiff$StageState;

    return-object p0

    .line 155
    :pswitch_e
    sget-object p0, Lorg/eclipse/jgit/lib/IndexDiff$StageState;->ADDED_BY_THEM:Lorg/eclipse/jgit/lib/IndexDiff$StageState;

    return-object p0

    .line 153
    :pswitch_11
    sget-object p0, Lorg/eclipse/jgit/lib/IndexDiff$StageState;->DELETED_BY_THEM:Lorg/eclipse/jgit/lib/IndexDiff$StageState;

    return-object p0

    .line 151
    :pswitch_14
    sget-object p0, Lorg/eclipse/jgit/lib/IndexDiff$StageState;->ADDED_BY_US:Lorg/eclipse/jgit/lib/IndexDiff$StageState;

    return-object p0

    .line 149
    :pswitch_17
    sget-object p0, Lorg/eclipse/jgit/lib/IndexDiff$StageState;->BOTH_DELETED:Lorg/eclipse/jgit/lib/IndexDiff$StageState;

    return-object p0

    :pswitch_data_1a
    .packed-switch 0x1
        :pswitch_17
        :pswitch_14
        :pswitch_11
        :pswitch_e
        :pswitch_b
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/lib/IndexDiff$StageState;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/lib/IndexDiff$StageState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/lib/IndexDiff$StageState;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/lib/IndexDiff$StageState;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/lib/IndexDiff$StageState;->ENUM$VALUES:[Lorg/eclipse/jgit/lib/IndexDiff$StageState;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/lib/IndexDiff$StageState;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method


# virtual methods
.method getStageMask()I
    .registers 2

    .line 121
    iget v0, p0, Lorg/eclipse/jgit/lib/IndexDiff$StageState;->stageMask:I

    return v0
.end method

.method public hasBase()Z
    .registers 3

    .line 128
    iget v0, p0, Lorg/eclipse/jgit/lib/IndexDiff$StageState;->stageMask:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-eqz v0, :cond_7

    return v1

    :cond_7
    const/4 v0, 0x0

    return v0
.end method

.method public hasOurs()Z
    .registers 2

    .line 135
    iget v0, p0, Lorg/eclipse/jgit/lib/IndexDiff$StageState;->stageMask:I

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public hasTheirs()Z
    .registers 2

    .line 142
    iget v0, p0, Lorg/eclipse/jgit/lib/IndexDiff$StageState;->stageMask:I

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

###### Class org.eclipse.jgit.lib.IndexDiff.WorkingTreeIteratorFactory (org.eclipse.jgit.lib.IndexDiff$WorkingTreeIteratorFactory)
.class public interface abstract Lorg/eclipse/jgit/lib/IndexDiff$WorkingTreeIteratorFactory;
.super Ljava/lang/Object;
.source "IndexDiff.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/IndexDiff;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "WorkingTreeIteratorFactory"
.end annotation


# virtual methods
.method public abstract getWorkingTreeIterator(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;
.end method

###### Class org.eclipse.jgit.lib.IndexDiff$$ExternalSyntheticLambda0 (org.eclipse.jgit.lib.IndexDiff$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/lib/IndexDiff$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/eclipse/jgit/lib/IndexDiff$WorkingTreeIteratorFactory;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getWorkingTreeIterator(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;
    .registers 3

    new-instance v0, Lorg/eclipse/jgit/treewalk/FileTreeIterator;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/treewalk/FileTreeIterator;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    check-cast v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    return-object v0
.end method
