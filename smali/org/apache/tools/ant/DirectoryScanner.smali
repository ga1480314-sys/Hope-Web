###### Class org.apache.tools.ant.DirectoryScanner (org.apache.tools.ant.DirectoryScanner)
.class public Lorg/apache/tools/ant/DirectoryScanner;
.super Ljava/lang/Object;
.source "DirectoryScanner.java"

# interfaces
.implements Lorg/apache/tools/ant/FileScanner;
.implements Lorg/apache/tools/ant/types/selectors/SelectorScanner;
.implements Lorg/apache/tools/ant/types/ResourceFactory;


# static fields
.field protected static final DEFAULTEXCLUDES:[Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final DOES_NOT_EXIST_POSTFIX:Ljava/lang/String; = " does not exist."

.field private static final FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

.field public static final MAX_LEVELS_OF_SYMLINKS:I = 0x5

.field private static final ON_VMS:Z

.field private static final defaultExcludes:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private areNonPatternSetsReady:Z

.field protected basedir:Ljava/io/File;

.field protected dirsDeselected:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected dirsExcluded:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected dirsIncluded:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected dirsNotIncluded:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected errorOnMissingDir:Z

.field protected everythingIncluded:Z

.field private final excludeNonPatterns:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/apache/tools/ant/types/selectors/TokenizedPath;",
            ">;"
        }
    .end annotation
.end field

.field private excludePatterns:[Lorg/apache/tools/ant/types/selectors/TokenizedPattern;

.field protected excludes:[Ljava/lang/String;

.field protected filesDeselected:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected filesExcluded:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected filesIncluded:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected filesNotIncluded:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private followSymlinks:Z

.field protected haveSlowResults:Z

.field private illegal:Ljava/lang/IllegalStateException;

.field private final includeNonPatterns:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/apache/tools/ant/types/selectors/TokenizedPath;",
            ">;"
        }
    .end annotation
.end field

.field private includePatterns:[Lorg/apache/tools/ant/types/selectors/TokenizedPattern;

.field protected includes:[Ljava/lang/String;

.field protected isCaseSensitive:Z

.field private maxLevelsOfSymlinks:I

.field private final notFollowedSymlinks:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final scanLock:Ljava/lang/Object;

.field private final scannedDirs:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private scanning:Z

.field protected selectors:[Lorg/apache/tools/ant/types/selectors/FileSelector;

.field private final slowScanLock:Ljava/lang/Object;

.field private slowScanning:Z


# direct methods
.method public static synthetic $r8$lambda$uwgy0axyhl5fMFQ1MSgfbkF1pVI(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    invoke-static {p0}, Lorg/apache/tools/ant/DirectoryScanner;->normalizePattern(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 29

    const-string v0, "openvms"

    .line 155
    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/condition/Os;->isFamily(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lorg/apache/tools/ant/DirectoryScanner;->ON_VMS:Z

    const-string v1, "**/*~"

    const-string v2, "**/#*#"

    const-string v3, "**/.#*"

    const-string v4, "**/%*%"

    const-string v5, "**/._*"

    const-string v6, "**/CVS"

    const-string v7, "**/CVS/**"

    const-string v8, "**/.cvsignore"

    const-string v9, "**/SCCS"

    const-string v10, "**/SCCS/**"

    const-string v11, "**/vssver.scc"

    const-string v12, "**/.svn"

    const-string v13, "**/.svn/**"

    const-string v14, "**/.git"

    const-string v15, "**/.git/**"

    const-string v16, "**/.gitattributes"

    const-string v17, "**/.gitignore"

    const-string v18, "**/.gitmodules"

    const-string v19, "**/.hg"

    const-string v20, "**/.hg/**"

    const-string v21, "**/.hgignore"

    const-string v22, "**/.hgsub"

    const-string v23, "**/.hgsubstate"

    const-string v24, "**/.hgtags"

    const-string v25, "**/.bzr"

    const-string v26, "**/.bzr/**"

    const-string v27, "**/.bzrignore"

    const-string v28, "**/.DS_Store"

    .line 170
    filled-new-array/range {v1 .. v28}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/DirectoryScanner;->DEFAULTEXCLUDES:[Ljava/lang/String;

    .line 230
    invoke-static {}, Lorg/apache/tools/ant/util/FileUtils;->getFileUtils()Lorg/apache/tools/ant/util/FileUtils;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/DirectoryScanner;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    .line 237
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lorg/apache/tools/ant/DirectoryScanner;->defaultExcludes:Ljava/util/Set;

    .line 239
    invoke-static {}, Lorg/apache/tools/ant/DirectoryScanner;->resetDefaultExcludes()V

    return-void
.end method

.method public constructor <init>()V
    .registers 4

    .line 151
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 254
    iput-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->selectors:[Lorg/apache/tools/ant/types/selectors/FileSelector;

    const/4 v1, 0x0

    .line 299
    iput-boolean v1, p0, Lorg/apache/tools/ant/DirectoryScanner;->haveSlowResults:Z

    const/4 v2, 0x1

    .line 305
    iput-boolean v2, p0, Lorg/apache/tools/ant/DirectoryScanner;->isCaseSensitive:Z

    .line 311
    iput-boolean v2, p0, Lorg/apache/tools/ant/DirectoryScanner;->errorOnMissingDir:Z

    .line 318
    iput-boolean v2, p0, Lorg/apache/tools/ant/DirectoryScanner;->followSymlinks:Z

    .line 321
    iput-boolean v2, p0, Lorg/apache/tools/ant/DirectoryScanner;->everythingIncluded:Z

    .line 330
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    iput-object v2, p0, Lorg/apache/tools/ant/DirectoryScanner;->scannedDirs:Ljava/util/Set;

    .line 347
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lorg/apache/tools/ant/DirectoryScanner;->includeNonPatterns:Ljava/util/Map;

    .line 364
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lorg/apache/tools/ant/DirectoryScanner;->excludeNonPatterns:Ljava/util/Map;

    .line 390
    iput-boolean v1, p0, Lorg/apache/tools/ant/DirectoryScanner;->areNonPatternSetsReady:Z

    .line 397
    iput-boolean v1, p0, Lorg/apache/tools/ant/DirectoryScanner;->scanning:Z

    .line 404
    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, p0, Lorg/apache/tools/ant/DirectoryScanner;->scanLock:Ljava/lang/Object;

    .line 411
    iput-boolean v1, p0, Lorg/apache/tools/ant/DirectoryScanner;->slowScanning:Z

    .line 418
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lorg/apache/tools/ant/DirectoryScanner;->slowScanLock:Ljava/lang/Object;

    .line 425
    iput-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->illegal:Ljava/lang/IllegalStateException;

    const/4 v0, 0x5

    .line 433
    iput v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->maxLevelsOfSymlinks:I

    .line 443
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->notFollowedSymlinks:Ljava/util/Set;

    return-void
.end method

.method private accountForIncludedDir(Lorg/apache/tools/ant/types/selectors/TokenizedPath;Ljava/io/File;Z)V
    .registers 10

    .line 1315
    iget-object v3, p0, Lorg/apache/tools/ant/DirectoryScanner;->dirsIncluded:Ljava/util/Vector;

    iget-object v4, p0, Lorg/apache/tools/ant/DirectoryScanner;->dirsExcluded:Ljava/util/Vector;

    iget-object v5, p0, Lorg/apache/tools/ant/DirectoryScanner;->dirsDeselected:Ljava/util/Vector;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lorg/apache/tools/ant/DirectoryScanner;->processIncluded(Lorg/apache/tools/ant/types/selectors/TokenizedPath;Ljava/io/File;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    if-eqz p3, :cond_17

    .line 1316
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/DirectoryScanner;->scanDuringFastScan(Lorg/apache/tools/ant/types/selectors/TokenizedPath;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 1317
    invoke-direct {p0, p2, p1, p3}, Lorg/apache/tools/ant/DirectoryScanner;->scandir(Ljava/io/File;Lorg/apache/tools/ant/types/selectors/TokenizedPath;Z)V

    :cond_17
    return-void
.end method

.method private accountForIncludedDir(Lorg/apache/tools/ant/types/selectors/TokenizedPath;Ljava/io/File;Z[Ljava/lang/String;Ljava/util/Deque;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/tools/ant/types/selectors/TokenizedPath;",
            "Ljava/io/File;",
            "Z[",
            "Ljava/lang/String;",
            "Ljava/util/Deque<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1325
    iget-object v3, p0, Lorg/apache/tools/ant/DirectoryScanner;->dirsIncluded:Ljava/util/Vector;

    iget-object v4, p0, Lorg/apache/tools/ant/DirectoryScanner;->dirsExcluded:Ljava/util/Vector;

    iget-object v5, p0, Lorg/apache/tools/ant/DirectoryScanner;->dirsDeselected:Ljava/util/Vector;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lorg/apache/tools/ant/DirectoryScanner;->processIncluded(Lorg/apache/tools/ant/types/selectors/TokenizedPath;Ljava/io/File;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    if-eqz p3, :cond_1d

    .line 1326
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/DirectoryScanner;->scanDuringFastScan(Lorg/apache/tools/ant/types/selectors/TokenizedPath;)Z

    move-result v0

    if-eqz v0, :cond_1d

    move-object v0, p0

    move-object v1, p2

    move-object v2, p1

    move v3, p3

    move-object v4, p4

    move-object v5, p5

    .line 1327
    invoke-direct/range {v0 .. v5}, Lorg/apache/tools/ant/DirectoryScanner;->scandir(Ljava/io/File;Lorg/apache/tools/ant/types/selectors/TokenizedPath;Z[Ljava/lang/String;Ljava/util/Deque;)V

    :cond_1d
    return-void
.end method

.method private accountForIncludedFile(Lorg/apache/tools/ant/types/selectors/TokenizedPath;Ljava/io/File;)V
    .registers 9

    .line 1302
    iget-object v3, p0, Lorg/apache/tools/ant/DirectoryScanner;->filesIncluded:Ljava/util/Vector;

    iget-object v4, p0, Lorg/apache/tools/ant/DirectoryScanner;->filesExcluded:Ljava/util/Vector;

    iget-object v5, p0, Lorg/apache/tools/ant/DirectoryScanner;->filesDeselected:Ljava/util/Vector;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lorg/apache/tools/ant/DirectoryScanner;->processIncluded(Lorg/apache/tools/ant/types/selectors/TokenizedPath;Ljava/io/File;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    return-void
.end method

.method private accountForNotFollowedSymlink(Ljava/lang/String;Ljava/io/File;)V
    .registers 4

    .line 1332
    new-instance v0, Lorg/apache/tools/ant/types/selectors/TokenizedPath;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/types/selectors/TokenizedPath;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0, p2}, Lorg/apache/tools/ant/DirectoryScanner;->accountForNotFollowedSymlink(Lorg/apache/tools/ant/types/selectors/TokenizedPath;Ljava/io/File;)V

    return-void
.end method

.method private accountForNotFollowedSymlink(Lorg/apache/tools/ant/types/selectors/TokenizedPath;Ljava/io/File;)V
    .registers 4

    .line 1336
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/DirectoryScanner;->isExcluded(Lorg/apache/tools/ant/types/selectors/TokenizedPath;)Z

    move-result v0

    if-nez v0, :cond_21

    invoke-direct {p0, p1}, Lorg/apache/tools/ant/DirectoryScanner;->isIncluded(Lorg/apache/tools/ant/types/selectors/TokenizedPath;)Z

    move-result v0

    if-nez v0, :cond_18

    .line 1337
    invoke-virtual {p2}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_21

    invoke-direct {p0, p1}, Lorg/apache/tools/ant/DirectoryScanner;->scanDuringFastScan(Lorg/apache/tools/ant/types/selectors/TokenizedPath;)Z

    move-result p1

    if-eqz p1, :cond_21

    .line 1338
    :cond_18
    iget-object p1, p0, Lorg/apache/tools/ant/DirectoryScanner;->notFollowedSymlinks:Ljava/util/Set;

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_21
    return-void
.end method

.method public static addDefaultExclude(Ljava/lang/String;)Z
    .registers 2

    .line 588
    sget-object v0, Lorg/apache/tools/ant/DirectoryScanner;->defaultExcludes:Ljava/util/Set;

    monitor-enter v0

    .line 589
    :try_start_3
    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_9
    move-exception p0

    .line 590
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw p0
.end method

.method private causesIllegalSymlinkLoop(Ljava/lang/String;Ljava/io/File;Ljava/util/Deque;)Z
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            "Ljava/util/Deque<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p2, :cond_b

    :try_start_4
    new-array v2, v1, [Ljava/lang/String;

    .line 1819
    invoke-static {p1, v2}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v2

    goto :goto_1b

    .line 1821
    :cond_b
    invoke-virtual {p2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    new-array v3, v0, [Ljava/lang/String;

    aput-object p1, v3, v1

    invoke-static {v2, v3}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v2

    .line 1823
    :goto_1b
    invoke-interface {p3}, Ljava/util/Deque;->size()I

    move-result v3

    iget v4, p0, Lorg/apache/tools/ant/DirectoryScanner;->maxLevelsOfSymlinks:I

    if-lt v3, v4, :cond_92

    .line 1824
    invoke-static {p3, p1}, Ljava/util/Collections;->frequency(Ljava/util/Collection;Ljava/lang/Object;)I

    move-result v3

    iget v4, p0, Lorg/apache/tools/ant/DirectoryScanner;->maxLevelsOfSymlinks:I

    if-lt v3, v4, :cond_92

    .line 1825
    invoke-static {v2}, Ljava/nio/file/Files;->isSymbolicLink(Ljava/nio/file/Path;)Z

    move-result v2

    if-eqz v2, :cond_92

    .line 1827
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1828
    sget-object v3, Lorg/apache/tools/ant/DirectoryScanner;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    invoke-virtual {v3, p2, p1}, Lorg/apache/tools/ant/util/FileUtils;->resolveFile(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    .line 1829
    invoke-virtual {v3}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v3

    .line 1830
    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1832
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 1833
    invoke-interface {p3}, Ljava/util/Deque;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_4c
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_92

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    const-string v6, "../"

    .line 1834
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1835
    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4c

    .line 1836
    sget-object v6, Lorg/apache/tools/ant/DirectoryScanner;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, p2, v5}, Lorg/apache/tools/ant/util/FileUtils;->resolveFile(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    .line 1837
    invoke-virtual {v5}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1838
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    iget v6, p0, Lorg/apache/tools/ant/DirectoryScanner;->maxLevelsOfSymlinks:I

    if-le v5, v6, :cond_4c

    .line 1839
    invoke-static {v2, v3}, Ljava/util/Collections;->frequency(Ljava/util/Collection;Ljava/lang/Object;)I

    move-result v5

    iget v6, p0, Lorg/apache/tools/ant/DirectoryScanner;->maxLevelsOfSymlinks:I
    :try_end_8f
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_8f} :catch_93

    if-le v5, v6, :cond_4c

    return v0

    :cond_92
    return v1

    :catch_93
    move-exception p1

    .line 1847
    new-instance p2, Lorg/apache/tools/ant/BuildException;

    const-string p3, "Caught error while checking for symbolic links"

    invoke-direct {p2, p3, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method

.method private checkIncludePatterns()V
    .registers 11

    .line 932
    invoke-virtual {p0}, Lorg/apache/tools/ant/DirectoryScanner;->ensureNonPatternSetsReady()V

    .line 933
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 937
    iget-object v1, p0, Lorg/apache/tools/ant/DirectoryScanner;->includePatterns:[Lorg/apache/tools/ant/types/selectors/TokenizedPattern;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_d
    if-ge v4, v2, :cond_25

    aget-object v5, v1, v4

    .line 938
    invoke-virtual {v5}, Lorg/apache/tools/ant/types/selectors/TokenizedPattern;->toString()Ljava/lang/String;

    move-result-object v6

    .line 939
    invoke-direct {p0, v6}, Lorg/apache/tools/ant/DirectoryScanner;->shouldSkipPattern(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_22

    .line 940
    invoke-virtual {v5}, Lorg/apache/tools/ant/types/selectors/TokenizedPattern;->rtrimWildcardTokens()Lorg/apache/tools/ant/types/selectors/TokenizedPath;

    move-result-object v5

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_22
    add-int/lit8 v4, v4, 0x1

    goto :goto_d

    .line 943
    :cond_25
    iget-object v1, p0, Lorg/apache/tools/ant/DirectoryScanner;->includeNonPatterns:Ljava/util/Map;

    .line 944
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    .line 943
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2f
    :goto_2f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_51

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 945
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 946
    invoke-direct {p0, v4}, Lorg/apache/tools/ant/DirectoryScanner;->shouldSkipPattern(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_2f

    .line 947
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/apache/tools/ant/types/selectors/TokenizedPath;

    invoke-interface {v0, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2f

    .line 951
    :cond_51
    sget-object v1, Lorg/apache/tools/ant/types/selectors/TokenizedPath;->EMPTY_PATH:Lorg/apache/tools/ant/types/selectors/TokenizedPath;

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_65

    iget-object v1, p0, Lorg/apache/tools/ant/DirectoryScanner;->basedir:Ljava/io/File;

    if-eqz v1, :cond_65

    const-string v0, ""

    .line 954
    invoke-virtual {p0, v1, v0, v2}, Lorg/apache/tools/ant/DirectoryScanner;->scandir(Ljava/io/File;Ljava/lang/String;Z)V

    goto/16 :goto_17b

    .line 957
    :cond_65
    iget-object v1, p0, Lorg/apache/tools/ant/DirectoryScanner;->basedir:Ljava/io/File;

    if-eqz v1, :cond_75

    .line 959
    :try_start_69
    invoke-virtual {v1}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v1
    :try_end_6d
    .catch Ljava/io/IOException; {:try_start_69 .. :try_end_6d} :catch_6e

    goto :goto_76

    :catch_6e
    move-exception v0

    .line 961
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :cond_75
    const/4 v1, 0x0

    .line 966
    :goto_76
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_7e
    :goto_7e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_17b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 967
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/apache/tools/ant/types/selectors/TokenizedPath;

    .line 968
    invoke-virtual {v5}, Lorg/apache/tools/ant/types/selectors/TokenizedPath;->toString()Ljava/lang/String;

    move-result-object v6

    .line 969
    iget-object v7, p0, Lorg/apache/tools/ant/DirectoryScanner;->basedir:Ljava/io/File;

    if-nez v7, :cond_9f

    invoke-static {v6}, Lorg/apache/tools/ant/util/FileUtils;->isAbsolutePath(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_9f

    goto :goto_7e

    .line 972
    :cond_9f
    new-instance v7, Ljava/io/File;

    iget-object v8, p0, Lorg/apache/tools/ant/DirectoryScanner;->basedir:Ljava/io/File;

    invoke-direct {v7, v8, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 974
    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v8

    if-eqz v8, :cond_f2

    .line 979
    :try_start_ac
    iget-object v8, p0, Lorg/apache/tools/ant/DirectoryScanner;->basedir:Ljava/io/File;

    if-nez v8, :cond_b5

    .line 980
    invoke-virtual {v7}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v8

    goto :goto_bf

    .line 981
    :cond_b5
    sget-object v8, Lorg/apache/tools/ant/DirectoryScanner;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    .line 982
    invoke-virtual {v7}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v9

    .line 981
    invoke-virtual {v8, v1, v9}, Lorg/apache/tools/ant/util/FileUtils;->removeLeadingPath(Ljava/io/File;Ljava/io/File;)Ljava/lang/String;

    move-result-object v8

    .line 983
    :goto_bf
    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_c9

    sget-boolean v8, Lorg/apache/tools/ant/DirectoryScanner;->ON_VMS:Z

    if-eqz v8, :cond_f2

    .line 984
    :cond_c9
    iget-object v7, p0, Lorg/apache/tools/ant/DirectoryScanner;->basedir:Ljava/io/File;

    invoke-virtual {v5, v7, v2}, Lorg/apache/tools/ant/types/selectors/TokenizedPath;->findFile(Ljava/io/File;Z)Ljava/io/File;

    move-result-object v7

    if-eqz v7, :cond_f2

    .line 985
    iget-object v8, p0, Lorg/apache/tools/ant/DirectoryScanner;->basedir:Ljava/io/File;

    if-eqz v8, :cond_f2

    .line 986
    sget-object v6, Lorg/apache/tools/ant/DirectoryScanner;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    invoke-virtual {v6, v8, v7}, Lorg/apache/tools/ant/util/FileUtils;->removeLeadingPath(Ljava/io/File;Ljava/io/File;)Ljava/lang/String;

    move-result-object v6

    .line 988
    invoke-virtual {v5}, Lorg/apache/tools/ant/types/selectors/TokenizedPath;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_f2

    .line 989
    new-instance v5, Lorg/apache/tools/ant/types/selectors/TokenizedPath;

    invoke-direct {v5, v6}, Lorg/apache/tools/ant/types/selectors/TokenizedPath;-><init>(Ljava/lang/String;)V
    :try_end_ea
    .catch Ljava/io/IOException; {:try_start_ac .. :try_end_ea} :catch_eb

    goto :goto_f2

    :catch_eb
    move-exception v0

    .line 994
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :cond_f2
    :goto_f2
    if-eqz v7, :cond_fa

    .line 998
    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v8

    if-nez v8, :cond_124

    :cond_fa
    invoke-virtual {p0}, Lorg/apache/tools/ant/DirectoryScanner;->isCaseSensitive()Z

    move-result v8

    if-nez v8, :cond_124

    .line 999
    iget-object v8, p0, Lorg/apache/tools/ant/DirectoryScanner;->basedir:Ljava/io/File;

    invoke-virtual {v5, v8, v3}, Lorg/apache/tools/ant/types/selectors/TokenizedPath;->findFile(Ljava/io/File;Z)Ljava/io/File;

    move-result-object v8

    if-eqz v8, :cond_124

    .line 1000
    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v9

    if-eqz v9, :cond_124

    .line 1003
    iget-object v5, p0, Lorg/apache/tools/ant/DirectoryScanner;->basedir:Ljava/io/File;

    if-nez v5, :cond_117

    .line 1004
    invoke-virtual {v8}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    goto :goto_11d

    .line 1005
    :cond_117
    sget-object v6, Lorg/apache/tools/ant/DirectoryScanner;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    invoke-virtual {v6, v5, v8}, Lorg/apache/tools/ant/util/FileUtils;->removeLeadingPath(Ljava/io/File;Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    :goto_11d
    move-object v6, v5

    .line 1007
    new-instance v5, Lorg/apache/tools/ant/types/selectors/TokenizedPath;

    invoke-direct {v5, v6}, Lorg/apache/tools/ant/types/selectors/TokenizedPath;-><init>(Ljava/lang/String;)V

    move-object v7, v8

    :cond_124
    if-eqz v7, :cond_7e

    .line 1011
    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v8

    if-eqz v8, :cond_7e

    .line 1012
    iget-boolean v8, p0, Lorg/apache/tools/ant/DirectoryScanner;->followSymlinks:Z

    if-nez v8, :cond_13d

    iget-object v8, p0, Lorg/apache/tools/ant/DirectoryScanner;->basedir:Ljava/io/File;

    invoke-virtual {v5, v8}, Lorg/apache/tools/ant/types/selectors/TokenizedPath;->isSymlink(Ljava/io/File;)Z

    move-result v8

    if-eqz v8, :cond_13d

    .line 1013
    invoke-direct {p0, v5, v7}, Lorg/apache/tools/ant/DirectoryScanner;->accountForNotFollowedSymlink(Lorg/apache/tools/ant/types/selectors/TokenizedPath;Ljava/io/File;)V

    goto/16 :goto_7e

    .line 1016
    :cond_13d
    invoke-virtual {v7}, Ljava/io/File;->isDirectory()Z

    move-result v8

    if-eqz v8, :cond_159

    .line 1017
    invoke-direct {p0, v5}, Lorg/apache/tools/ant/DirectoryScanner;->isIncluded(Lorg/apache/tools/ant/types/selectors/TokenizedPath;)Z

    move-result v4

    if-eqz v4, :cond_154

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_154

    .line 1018
    invoke-direct {p0, v5, v7, v2}, Lorg/apache/tools/ant/DirectoryScanner;->accountForIncludedDir(Lorg/apache/tools/ant/types/selectors/TokenizedPath;Ljava/io/File;Z)V

    goto/16 :goto_7e

    .line 1020
    :cond_154
    invoke-direct {p0, v7, v5, v2}, Lorg/apache/tools/ant/DirectoryScanner;->scandir(Ljava/io/File;Lorg/apache/tools/ant/types/selectors/TokenizedPath;Z)V

    goto/16 :goto_7e

    .line 1022
    :cond_159
    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v8

    if-eqz v8, :cond_7e

    .line 1023
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 1024
    invoke-virtual {p0}, Lorg/apache/tools/ant/DirectoryScanner;->isCaseSensitive()Z

    move-result v8

    if-eqz v8, :cond_170

    .line 1025
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    goto :goto_174

    .line 1026
    :cond_170
    invoke-virtual {v4, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    :goto_174
    if-eqz v4, :cond_7e

    .line 1028
    invoke-direct {p0, v5, v7}, Lorg/apache/tools/ant/DirectoryScanner;->accountForIncludedFile(Lorg/apache/tools/ant/types/selectors/TokenizedPath;Ljava/io/File;)V

    goto/16 :goto_7e

    :cond_17b
    :goto_17b
    return-void
.end method

.method private declared-synchronized clearCaches()V
    .registers 2

    monitor-enter p0

    .line 1760
    :try_start_1
    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->includeNonPatterns:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 1761
    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->excludeNonPatterns:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    const/4 v0, 0x0

    .line 1762
    iput-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->includePatterns:[Lorg/apache/tools/ant/types/selectors/TokenizedPattern;

    .line 1763
    iput-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->excludePatterns:[Lorg/apache/tools/ant/types/selectors/TokenizedPattern;

    const/4 v0, 0x0

    .line 1764
    iput-boolean v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->areNonPatternSetsReady:Z
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_15

    .line 1765
    monitor-exit p0

    return-void

    :catchall_15
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private couldHoldIncluded(Lorg/apache/tools/ant/types/selectors/TokenizedPath;)Z
    .registers 5

    .line 1413
    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->includePatterns:[Lorg/apache/tools/ant/types/selectors/TokenizedPattern;

    invoke-static {v0}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/DirectoryScanner;->includeNonPatterns:Ljava/util/Map;

    .line 1414
    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda12;

    invoke-direct {v2}, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda12;-><init>()V

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    .line 1413
    invoke-static {v0, v1}, Ljava/util/stream/Stream;->concat(Ljava/util/stream/Stream;Ljava/util/stream/Stream;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda13;

    invoke-direct {v1, p0, p1}, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda13;-><init>(Lorg/apache/tools/ant/DirectoryScanner;Lorg/apache/tools/ant/types/selectors/TokenizedPath;)V

    .line 1415
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p1

    return p1
.end method

.method private couldHoldIncluded(Lorg/apache/tools/ant/types/selectors/TokenizedPath;Lorg/apache/tools/ant/types/selectors/TokenizedPattern;)Z
    .registers 4

    .line 1428
    invoke-virtual {p0}, Lorg/apache/tools/ant/DirectoryScanner;->isCaseSensitive()Z

    move-result v0

    invoke-virtual {p2, p1, v0}, Lorg/apache/tools/ant/types/selectors/TokenizedPattern;->matchStartOf(Lorg/apache/tools/ant/types/selectors/TokenizedPath;Z)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 1429
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/selectors/TokenizedPath;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/apache/tools/ant/DirectoryScanner;->isMorePowerfulThanExcludes(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 1430
    invoke-direct {p0, p2, p1}, Lorg/apache/tools/ant/DirectoryScanner;->isDeeper(Lorg/apache/tools/ant/types/selectors/TokenizedPattern;Lorg/apache/tools/ant/types/selectors/TokenizedPath;)Z

    move-result p1

    if-eqz p1, :cond_1c

    const/4 p1, 0x1

    goto :goto_1d

    :cond_1c
    const/4 p1, 0x0

    :goto_1d
    return p1
.end method

.method private fillNonPatternSet(Ljava/util/Map;[Ljava/lang/String;)[Lorg/apache/tools/ant/types/selectors/TokenizedPattern;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/apache/tools/ant/types/selectors/TokenizedPath;",
            ">;[",
            "Ljava/lang/String;",
            ")[",
            "Lorg/apache/tools/ant/types/selectors/TokenizedPattern;"
        }
    .end annotation

    .line 1791
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 1792
    array-length v1, p2

    const/4 v2, 0x0

    move v3, v2

    :goto_9
    if-ge v3, v1, :cond_32

    aget-object v4, p2, v3

    .line 1793
    invoke-static {v4}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->hasWildcards(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1c

    .line 1794
    new-instance v5, Lorg/apache/tools/ant/types/selectors/TokenizedPattern;

    invoke-direct {v5, v4}, Lorg/apache/tools/ant/types/selectors/TokenizedPattern;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2f

    .line 1796
    :cond_1c
    invoke-virtual {p0}, Lorg/apache/tools/ant/DirectoryScanner;->isCaseSensitive()Z

    move-result v5

    if-eqz v5, :cond_23

    goto :goto_27

    :cond_23
    invoke-virtual {v4}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v4

    .line 1797
    :goto_27
    new-instance v5, Lorg/apache/tools/ant/types/selectors/TokenizedPath;

    invoke-direct {v5, v4}, Lorg/apache/tools/ant/types/selectors/TokenizedPath;-><init>(Ljava/lang/String;)V

    invoke-interface {p1, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_2f
    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    :cond_32
    new-array p1, v2, [Lorg/apache/tools/ant/types/selectors/TokenizedPattern;

    .line 1800
    invoke-interface {v0, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lorg/apache/tools/ant/types/selectors/TokenizedPattern;

    return-object p1
.end method

.method public static getDefaultExcludes()[Ljava/lang/String;
    .registers 2

    .line 572
    sget-object v0, Lorg/apache/tools/ant/DirectoryScanner;->defaultExcludes:Ljava/util/Set;

    monitor-enter v0

    const/4 v1, 0x0

    :try_start_4
    new-array v1, v1, [Ljava/lang/String;

    .line 573
    invoke-interface {v0, v1}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :catchall_e
    move-exception v1

    .line 574
    monitor-exit v0
    :try_end_10
    .catchall {:try_start_4 .. :try_end_10} :catchall_e

    throw v1
.end method

.method private hasBeenScanned(Ljava/lang/String;)Z
    .registers 3

    .line 1742
    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->scannedDirs:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method

.method private isDeeper(Lorg/apache/tools/ant/types/selectors/TokenizedPattern;Lorg/apache/tools/ant/types/selectors/TokenizedPath;)Z
    .registers 4

    const-string v0, "**"

    .line 1442
    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/types/selectors/TokenizedPattern;->containsPattern(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_15

    .line 1443
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/selectors/TokenizedPattern;->depth()I

    move-result p1

    invoke-virtual {p2}, Lorg/apache/tools/ant/types/selectors/TokenizedPath;->depth()I

    move-result p2

    if-le p1, p2, :cond_13

    goto :goto_15

    :cond_13
    const/4 p1, 0x0

    goto :goto_16

    :cond_15
    :goto_15
    const/4 p1, 0x1

    :goto_16
    return p1
.end method

.method private isExcluded(Lorg/apache/tools/ant/types/selectors/TokenizedPath;)Z
    .registers 4

    .line 1501
    invoke-virtual {p0}, Lorg/apache/tools/ant/DirectoryScanner;->ensureNonPatternSetsReady()V

    .line 1503
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/selectors/TokenizedPath;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1504
    invoke-virtual {p0}, Lorg/apache/tools/ant/DirectoryScanner;->isCaseSensitive()Z

    move-result v1

    if-nez v1, :cond_11

    .line 1505
    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    .line 1507
    :cond_11
    iget-object v1, p0, Lorg/apache/tools/ant/DirectoryScanner;->excludeNonPatterns:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2d

    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->excludePatterns:[Lorg/apache/tools/ant/types/selectors/TokenizedPattern;

    .line 1508
    invoke-static {v0}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1}, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda4;-><init>(Lorg/apache/tools/ant/DirectoryScanner;Lorg/apache/tools/ant/types/selectors/TokenizedPath;)V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p1

    if-eqz p1, :cond_2b

    goto :goto_2d

    :cond_2b
    const/4 p1, 0x0

    goto :goto_2e

    :cond_2d
    :goto_2d
    const/4 p1, 0x1

    :goto_2e
    return p1
.end method

.method private isIncluded(Lorg/apache/tools/ant/types/selectors/TokenizedPath;)Z
    .registers 4

    .line 1382
    invoke-virtual {p0}, Lorg/apache/tools/ant/DirectoryScanner;->ensureNonPatternSetsReady()V

    .line 1384
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/selectors/TokenizedPath;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1385
    invoke-virtual {p0}, Lorg/apache/tools/ant/DirectoryScanner;->isCaseSensitive()Z

    move-result v1

    if-nez v1, :cond_11

    .line 1386
    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    .line 1388
    :cond_11
    iget-object v1, p0, Lorg/apache/tools/ant/DirectoryScanner;->includeNonPatterns:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2d

    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->includePatterns:[Lorg/apache/tools/ant/types/selectors/TokenizedPattern;

    .line 1389
    invoke-static {v0}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1}, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda3;-><init>(Lorg/apache/tools/ant/DirectoryScanner;Lorg/apache/tools/ant/types/selectors/TokenizedPath;)V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p1

    if-eqz p1, :cond_2b

    goto :goto_2d

    :cond_2b
    const/4 p1, 0x0

    goto :goto_2e

    :cond_2d
    :goto_2d
    const/4 p1, 0x1

    :goto_2e
    return p1
.end method

.method private isMorePowerfulThanExcludes(Ljava/lang/String;)Z
    .registers 4

    .line 1463
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-char v0, Ljava/io/File;->separatorChar:C

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "**"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1464
    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->excludePatterns:[Lorg/apache/tools/ant/types/selectors/TokenizedPattern;

    invoke-static {v0}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 1465
    invoke-static {p1}, Ljava/util/function/Predicate;->isEqual(Ljava/lang/Object;)Ljava/util/function/Predicate;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/stream/Stream;->noneMatch(Ljava/util/function/Predicate;)Z

    move-result p1

    return p1
.end method

.method static synthetic lambda$addDefaultExcludes$10(I)[Ljava/lang/String;
    .registers 1

    .line 1718
    new-array p0, p0, [Ljava/lang/String;

    return-object p0
.end method

.method static synthetic lambda$addDefaultExcludes$9(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const/16 v0, 0x2f

    .line 1713
    sget-char v1, Ljava/io/File;->separatorChar:C

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x5c

    sget-char v1, Ljava/io/File;->separatorChar:C

    .line 1714
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$addExcludes$2(I)[Ljava/lang/String;
    .registers 1

    .line 788
    new-array p0, p0, [Ljava/lang/String;

    return-object p0
.end method

.method static synthetic lambda$contentsExcluded$5(Lorg/apache/tools/ant/types/selectors/TokenizedPattern;)Z
    .registers 2

    const-string v0, "**"

    .line 1475
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/selectors/TokenizedPattern;->endsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$setExcludes$1(I)[Ljava/lang/String;
    .registers 1

    .line 764
    new-array p0, p0, [Ljava/lang/String;

    return-object p0
.end method

.method static synthetic lambda$setIncludes$0(I)[Ljava/lang/String;
    .registers 1

    .line 742
    new-array p0, p0, [Ljava/lang/String;

    return-object p0
.end method

.method public static match(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 2

    .line 536
    invoke-static {p0, p1}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->match(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method protected static match(Ljava/lang/String;Ljava/lang/String;Z)Z
    .registers 3

    .line 558
    invoke-static {p0, p1, p2}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->match(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method protected static matchPath(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 2

    .line 500
    invoke-static {p0, p1}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->matchPath(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method protected static matchPath(Ljava/lang/String;Ljava/lang/String;Z)Z
    .registers 3

    .line 518
    invoke-static {p0, p1, p2}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->matchPath(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method protected static matchPatternStart(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 2

    .line 462
    invoke-static {p0, p1}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->matchPatternStart(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method protected static matchPatternStart(Ljava/lang/String;Ljava/lang/String;Z)Z
    .registers 3

    .line 485
    invoke-static {p0, p1, p2}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->matchPatternStart(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method private static normalizePattern(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const/16 v0, 0x2f

    .line 803
    sget-char v1, Ljava/io/File;->separatorChar:C

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x5c

    sget-char v1, Ljava/io/File;->separatorChar:C

    .line 804
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 805
    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 806
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "**"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_2b
    return-object p0
.end method

.method private processIncluded(Lorg/apache/tools/ant/types/selectors/TokenizedPath;Ljava/io/File;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/tools/ant/types/selectors/TokenizedPath;",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1345
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/selectors/TokenizedPath;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1346
    invoke-interface {p3, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_35

    invoke-interface {p4, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_35

    invoke-interface {p5, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_17

    goto :goto_35

    .line 1350
    :cond_17
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/DirectoryScanner;->isExcluded(Lorg/apache/tools/ant/types/selectors/TokenizedPath;)Z

    move-result p1

    if-eqz p1, :cond_21

    .line 1351
    invoke-interface {p4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2f

    .line 1352
    :cond_21
    invoke-virtual {p0, v0, p2}, Lorg/apache/tools/ant/DirectoryScanner;->isSelected(Ljava/lang/String;Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_2c

    .line 1354
    invoke-interface {p3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x1

    goto :goto_30

    .line 1356
    :cond_2c
    invoke-interface {p5, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_2f
    const/4 p1, 0x0

    .line 1358
    :goto_30
    iget-boolean p2, p0, Lorg/apache/tools/ant/DirectoryScanner;->everythingIncluded:Z

    and-int/2addr p1, p2

    iput-boolean p1, p0, Lorg/apache/tools/ant/DirectoryScanner;->everythingIncluded:Z

    :cond_35
    :goto_35
    return-void
.end method

.method private processSlowScan([Ljava/lang/String;)V
    .registers 9

    .line 1127
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-ge v2, v0, :cond_1f

    aget-object v3, p1, v2

    .line 1128
    new-instance v4, Lorg/apache/tools/ant/types/selectors/TokenizedPath;

    invoke-direct {v4, v3}, Lorg/apache/tools/ant/types/selectors/TokenizedPath;-><init>(Ljava/lang/String;)V

    .line 1129
    invoke-direct {p0, v4}, Lorg/apache/tools/ant/DirectoryScanner;->scanDuringFastScan(Lorg/apache/tools/ant/types/selectors/TokenizedPath;)Z

    move-result v5

    if-nez v5, :cond_1c

    .line 1130
    new-instance v5, Ljava/io/File;

    iget-object v6, p0, Lorg/apache/tools/ant/DirectoryScanner;->basedir:Ljava/io/File;

    invoke-direct {v5, v6, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p0, v5, v4, v1}, Lorg/apache/tools/ant/DirectoryScanner;->scandir(Ljava/io/File;Lorg/apache/tools/ant/types/selectors/TokenizedPath;Z)V

    :cond_1c
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_1f
    return-void
.end method

.method public static removeDefaultExclude(Ljava/lang/String;)Z
    .registers 2

    .line 605
    sget-object v0, Lorg/apache/tools/ant/DirectoryScanner;->defaultExcludes:Ljava/util/Set;

    monitor-enter v0

    .line 606
    :try_start_3
    invoke-interface {v0, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_9
    move-exception p0

    .line 607
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw p0
.end method

.method public static resetDefaultExcludes()V
    .registers 2

    .line 616
    sget-object v0, Lorg/apache/tools/ant/DirectoryScanner;->defaultExcludes:Ljava/util/Set;

    monitor-enter v0

    .line 617
    :try_start_3
    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 618
    sget-object v1, Lorg/apache/tools/ant/DirectoryScanner;->DEFAULTEXCLUDES:[Ljava/lang/String;

    invoke-static {v0, v1}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 619
    monitor-exit v0

    return-void

    :catchall_d
    move-exception v1

    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_d

    throw v1
.end method

.method private scanDuringFastScan(Lorg/apache/tools/ant/types/selectors/TokenizedPath;)Z
    .registers 3

    .line 1136
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/DirectoryScanner;->couldHoldIncluded(Lorg/apache/tools/ant/types/selectors/TokenizedPath;)Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/DirectoryScanner;->contentsExcluded(Lorg/apache/tools/ant/types/selectors/TokenizedPath;)Z

    move-result p1

    if-nez p1, :cond_e

    const/4 p1, 0x1

    goto :goto_f

    :cond_e
    const/4 p1, 0x0

    :goto_f
    return p1
.end method

.method private scandir(Ljava/io/File;Lorg/apache/tools/ant/types/selectors/TokenizedPath;Z)V
    .registers 10

    if-eqz p1, :cond_58

    .line 1187
    invoke-virtual {p1}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_4b

    .line 1189
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_32

    .line 1191
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result p2

    const/4 p3, 0x0

    const/4 v0, 0x1

    if-nez p2, :cond_22

    .line 1192
    new-instance p2, Lorg/apache/tools/ant/BuildException;

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p1, v0, p3

    const-string p1, "%s is not a directory."

    invoke-direct {p2, p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p2

    .line 1194
    :cond_22
    new-instance p2, Lorg/apache/tools/ant/BuildException;

    new-array v0, v0, [Ljava/lang/Object;

    .line 1195
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, p3

    const-string p1, "IO error scanning directory \'%s\'"

    invoke-direct {p2, p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p2

    .line 1190
    :cond_32
    new-instance p2, Lorg/apache/tools/ant/BuildException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " does not exist."

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 1198
    :cond_4b
    new-instance v5, Ljava/util/LinkedList;

    invoke-direct {v5}, Ljava/util/LinkedList;-><init>()V

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    invoke-direct/range {v0 .. v5}, Lorg/apache/tools/ant/DirectoryScanner;->scandir(Ljava/io/File;Lorg/apache/tools/ant/types/selectors/TokenizedPath;Z[Ljava/lang/String;Ljava/util/Deque;)V

    return-void

    .line 1185
    :cond_58
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string p2, "dir must not be null."

    invoke-direct {p1, p2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private scandir(Ljava/io/File;Lorg/apache/tools/ant/types/selectors/TokenizedPath;Z[Ljava/lang/String;Ljava/util/Deque;)V
    .registers 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Lorg/apache/tools/ant/types/selectors/TokenizedPath;",
            "Z[",
            "Ljava/lang/String;",
            "Ljava/util/Deque<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move-object/from16 v0, p4

    move-object/from16 v8, p5

    .line 1203
    invoke-virtual/range {p2 .. p2}, Lorg/apache/tools/ant/types/selectors/TokenizedPath;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1204
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2d

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2d

    .line 1205
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_2d
    move-object v9, v1

    if-eqz p3, :cond_37

    .line 1209
    invoke-direct {v6, v9}, Lorg/apache/tools/ant/DirectoryScanner;->hasBeenScanned(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_37

    return-void

    .line 1212
    :cond_37
    iget-boolean v1, v6, Lorg/apache/tools/ant/DirectoryScanner;->followSymlinks:Z

    const/4 v10, 0x0

    if-nez v1, :cond_a7

    .line 1213
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1214
    array-length v2, v0

    move v3, v10

    :goto_43
    if-ge v3, v2, :cond_9e

    aget-object v4, v0, v3

    if-nez v7, :cond_50

    new-array v5, v10, [Ljava/lang/String;

    .line 1217
    invoke-static {v4, v5}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v5

    goto :goto_61

    .line 1219
    :cond_50
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v11, 0x1

    new-array v11, v11, [Ljava/lang/String;

    aput-object v4, v11, v10

    invoke-static {v5, v11}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v5

    .line 1221
    :goto_61
    invoke-static {v5}, Ljava/nio/file/Files;->isSymbolicLink(Ljava/nio/file/Path;)Z

    move-result v5

    if-eqz v5, :cond_98

    .line 1222
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1223
    new-instance v11, Ljava/io/File;

    invoke-direct {v11, v7, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1224
    invoke-virtual {v11}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_89

    .line 1225
    iget-object v4, v6, Lorg/apache/tools/ant/DirectoryScanner;->dirsExcluded:Ljava/util/Vector;

    invoke-virtual {v4, v5}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_94

    .line 1226
    :cond_89
    invoke-virtual {v11}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_94

    .line 1227
    iget-object v4, v6, Lorg/apache/tools/ant/DirectoryScanner;->filesExcluded:Ljava/util/Vector;

    invoke-virtual {v4, v5}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 1229
    :cond_94
    :goto_94
    invoke-direct {v6, v5, v11}, Lorg/apache/tools/ant/DirectoryScanner;->accountForNotFollowedSymlink(Ljava/lang/String;Ljava/io/File;)V

    goto :goto_9b

    .line 1231
    :cond_98
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_9b
    add-int/lit8 v3, v3, 0x1

    goto :goto_43

    :cond_9e
    new-array v0, v10, [Ljava/lang/String;

    .line 1234
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    goto :goto_ae

    .line 1236
    :cond_a7
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v8, v1}, Ljava/util/Deque;->addFirst(Ljava/lang/Object;)V

    :goto_ae
    move-object v11, v0

    .line 1239
    array-length v12, v11

    move v13, v10

    :goto_b1
    if-ge v13, v12, :cond_18f

    aget-object v0, v11, v13

    .line 1240
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1241
    new-instance v14, Lorg/apache/tools/ant/types/selectors/TokenizedPath;

    move-object/from16 v15, p2

    invoke-direct {v14, v15, v0}, Lorg/apache/tools/ant/types/selectors/TokenizedPath;-><init>(Lorg/apache/tools/ant/types/selectors/TokenizedPath;Ljava/lang/String;)V

    .line 1242
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v7, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    if-eqz p3, :cond_e3

    .line 1247
    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_e3

    .line 1248
    invoke-direct {v6, v14}, Lorg/apache/tools/ant/DirectoryScanner;->scanDuringFastScan(Lorg/apache/tools/ant/types/selectors/TokenizedPath;)Z

    move-result v2

    if-nez v2, :cond_e3

    new-array v2, v10, [Ljava/lang/String;

    goto :goto_e7

    .line 1252
    :cond_e3
    invoke-virtual {v5}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v2

    :goto_e7
    move-object v4, v2

    if-eqz v4, :cond_176

    .line 1255
    array-length v2, v4

    if-nez v2, :cond_f5

    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_f5

    goto/16 :goto_176

    .line 1262
    :cond_f5
    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_18b

    .line 1264
    iget-boolean v2, v6, Lorg/apache/tools/ant/DirectoryScanner;->followSymlinks:Z

    if-eqz v2, :cond_12e

    .line 1265
    invoke-direct {v6, v0, v7, v8}, Lorg/apache/tools/ant/DirectoryScanner;->causesIllegalSymlinkLoop(Ljava/lang/String;Ljava/io/File;Ljava/util/Deque;)Z

    move-result v0

    if-eqz v0, :cond_12e

    .line 1267
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "skipping symbolic link "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1268
    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " -- too many levels of symbolic links."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1267
    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1271
    iget-object v0, v6, Lorg/apache/tools/ant/DirectoryScanner;->notFollowedSymlinks:Ljava/util/Set;

    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto/16 :goto_18b

    .line 1275
    :cond_12e
    invoke-direct {v6, v14}, Lorg/apache/tools/ant/DirectoryScanner;->isIncluded(Lorg/apache/tools/ant/types/selectors/TokenizedPath;)Z

    move-result v0

    if-eqz v0, :cond_144

    move-object/from16 v0, p0

    move-object v1, v14

    move-object v2, v5

    move/from16 v3, p3

    move-object/from16 v16, v4

    move-object/from16 p4, v5

    move-object/from16 v5, p5

    .line 1276
    invoke-direct/range {v0 .. v5}, Lorg/apache/tools/ant/DirectoryScanner;->accountForIncludedDir(Lorg/apache/tools/ant/types/selectors/TokenizedPath;Ljava/io/File;Z[Ljava/lang/String;Ljava/util/Deque;)V

    goto :goto_165

    :cond_144
    move-object/from16 v16, v4

    move-object/from16 p4, v5

    .line 1279
    iput-boolean v10, v6, Lorg/apache/tools/ant/DirectoryScanner;->everythingIncluded:Z

    .line 1280
    iget-object v0, v6, Lorg/apache/tools/ant/DirectoryScanner;->dirsNotIncluded:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    if-eqz p3, :cond_165

    .line 1281
    invoke-direct {v6, v14}, Lorg/apache/tools/ant/DirectoryScanner;->scanDuringFastScan(Lorg/apache/tools/ant/types/selectors/TokenizedPath;)Z

    move-result v0

    if-eqz v0, :cond_165

    move-object/from16 v0, p0

    move-object/from16 v1, p4

    move-object v2, v14

    move/from16 v3, p3

    move-object/from16 v4, v16

    move-object/from16 v5, p5

    .line 1282
    invoke-direct/range {v0 .. v5}, Lorg/apache/tools/ant/DirectoryScanner;->scandir(Ljava/io/File;Lorg/apache/tools/ant/types/selectors/TokenizedPath;Z[Ljava/lang/String;Ljava/util/Deque;)V

    :cond_165
    :goto_165
    if-nez p3, :cond_18b

    move-object/from16 v0, p0

    move-object/from16 v1, p4

    move-object v2, v14

    move/from16 v3, p3

    move-object/from16 v4, v16

    move-object/from16 v5, p5

    .line 1286
    invoke-direct/range {v0 .. v5}, Lorg/apache/tools/ant/DirectoryScanner;->scandir(Ljava/io/File;Lorg/apache/tools/ant/types/selectors/TokenizedPath;Z[Ljava/lang/String;Ljava/util/Deque;)V

    goto :goto_18b

    :cond_176
    :goto_176
    move-object/from16 p4, v5

    .line 1256
    invoke-direct {v6, v14}, Lorg/apache/tools/ant/DirectoryScanner;->isIncluded(Lorg/apache/tools/ant/types/selectors/TokenizedPath;)Z

    move-result v0

    if-eqz v0, :cond_184

    move-object/from16 v0, p4

    .line 1257
    invoke-direct {v6, v14, v0}, Lorg/apache/tools/ant/DirectoryScanner;->accountForIncludedFile(Lorg/apache/tools/ant/types/selectors/TokenizedPath;Ljava/io/File;)V

    goto :goto_18b

    .line 1259
    :cond_184
    iput-boolean v10, v6, Lorg/apache/tools/ant/DirectoryScanner;->everythingIncluded:Z

    .line 1260
    iget-object v0, v6, Lorg/apache/tools/ant/DirectoryScanner;->filesNotIncluded:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_18b
    :goto_18b
    add-int/lit8 v13, v13, 0x1

    goto/16 :goto_b1

    .line 1291
    :cond_18f
    iget-boolean v0, v6, Lorg/apache/tools/ant/DirectoryScanner;->followSymlinks:Z

    if-eqz v0, :cond_196

    .line 1292
    invoke-interface/range {p5 .. p5}, Ljava/util/Deque;->removeFirst()Ljava/lang/Object;

    :cond_196
    return-void
.end method

.method private shouldSkipPattern(Ljava/lang/String;)Z
    .registers 6

    .line 1043
    invoke-static {p1}, Lorg/apache/tools/ant/util/FileUtils;->isAbsolutePath(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1d

    .line 1045
    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->basedir:Ljava/io/File;

    if-eqz v0, :cond_1b

    .line 1046
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lorg/apache/tools/ant/DirectoryScanner;->isCaseSensitive()Z

    move-result v3

    .line 1045
    invoke-static {p1, v0, v3}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->matchPatternStart(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_1b

    goto :goto_1c

    :cond_1b
    move v1, v2

    :goto_1c
    return v1

    .line 1049
    :cond_1d
    iget-object p1, p0, Lorg/apache/tools/ant/DirectoryScanner;->basedir:Ljava/io/File;

    if-nez p1, :cond_22

    goto :goto_23

    :cond_22
    move v1, v2

    :goto_23
    return v1
.end method


# virtual methods
.method public declared-synchronized addDefaultExcludes()V
    .registers 3

    monitor-enter p0

    .line 1713
    :try_start_1
    invoke-static {}, Lorg/apache/tools/ant/DirectoryScanner;->getDefaultExcludes()[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda7;

    invoke-direct {v1}, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda7;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 1715
    iget-object v1, p0, Lorg/apache/tools/ant/DirectoryScanner;->excludes:[Ljava/lang/String;

    if-eqz v1, :cond_1e

    .line 1716
    invoke-static {v1}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v1

    invoke-static {v1, v0}, Ljava/util/stream/Stream;->concat(Ljava/util/stream/Stream;Ljava/util/stream/Stream;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 1718
    :cond_1e
    new-instance v1, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda8;

    invoke-direct {v1}, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda8;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->toArray(Ljava/util/function/IntFunction;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    iput-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->excludes:[Ljava/lang/String;
    :try_end_2b
    .catchall {:try_start_1 .. :try_end_2b} :catchall_2d

    .line 1719
    monitor-exit p0

    return-void

    :catchall_2d
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized addExcludes([Ljava/lang/String;)V
    .registers 4

    monitor-enter p0

    if-eqz p1, :cond_38

    .line 782
    :try_start_3
    array-length v0, p1

    if-lez v0, :cond_38

    .line 783
    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->excludes:[Ljava/lang/String;

    if-eqz v0, :cond_31

    array-length v1, v0

    if-nez v1, :cond_e

    goto :goto_31

    .line 786
    :cond_e
    invoke-static {v0}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 787
    invoke-static {p1}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v1, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p1, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p1

    .line 786
    invoke-static {v0, p1}, Ljava/util/stream/Stream;->concat(Ljava/util/stream/Stream;Ljava/util/stream/Stream;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda6;-><init>()V

    .line 788
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->toArray(Ljava/util/function/IntFunction;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    iput-object p1, p0, Lorg/apache/tools/ant/DirectoryScanner;->excludes:[Ljava/lang/String;

    goto :goto_38

    .line 784
    :cond_31
    :goto_31
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/DirectoryScanner;->setExcludes([Ljava/lang/String;)V
    :try_end_34
    .catchall {:try_start_3 .. :try_end_34} :catchall_35

    goto :goto_38

    :catchall_35
    move-exception p1

    monitor-exit p0

    throw p1

    .line 791
    :cond_38
    :goto_38
    monitor-exit p0

    return-void
.end method

.method protected declared-synchronized clearResults()V
    .registers 2

    monitor-enter p0

    .line 1056
    :try_start_1
    new-instance v0, Lorg/apache/tools/ant/util/VectorSet;

    invoke-direct {v0}, Lorg/apache/tools/ant/util/VectorSet;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->filesIncluded:Ljava/util/Vector;

    .line 1057
    new-instance v0, Lorg/apache/tools/ant/util/VectorSet;

    invoke-direct {v0}, Lorg/apache/tools/ant/util/VectorSet;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->filesNotIncluded:Ljava/util/Vector;

    .line 1058
    new-instance v0, Lorg/apache/tools/ant/util/VectorSet;

    invoke-direct {v0}, Lorg/apache/tools/ant/util/VectorSet;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->filesExcluded:Ljava/util/Vector;

    .line 1059
    new-instance v0, Lorg/apache/tools/ant/util/VectorSet;

    invoke-direct {v0}, Lorg/apache/tools/ant/util/VectorSet;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->filesDeselected:Ljava/util/Vector;

    .line 1060
    new-instance v0, Lorg/apache/tools/ant/util/VectorSet;

    invoke-direct {v0}, Lorg/apache/tools/ant/util/VectorSet;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->dirsIncluded:Ljava/util/Vector;

    .line 1061
    new-instance v0, Lorg/apache/tools/ant/util/VectorSet;

    invoke-direct {v0}, Lorg/apache/tools/ant/util/VectorSet;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->dirsNotIncluded:Ljava/util/Vector;

    .line 1062
    new-instance v0, Lorg/apache/tools/ant/util/VectorSet;

    invoke-direct {v0}, Lorg/apache/tools/ant/util/VectorSet;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->dirsExcluded:Ljava/util/Vector;

    .line 1063
    new-instance v0, Lorg/apache/tools/ant/util/VectorSet;

    invoke-direct {v0}, Lorg/apache/tools/ant/util/VectorSet;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->dirsDeselected:Ljava/util/Vector;

    .line 1064
    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->basedir:Ljava/io/File;

    if-eqz v0, :cond_3f

    const/4 v0, 0x1

    goto :goto_40

    :cond_3f
    const/4 v0, 0x0

    :goto_40
    iput-boolean v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->everythingIncluded:Z

    .line 1065
    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->scannedDirs:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 1066
    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->notFollowedSymlinks:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V
    :try_end_4c
    .catchall {:try_start_1 .. :try_end_4c} :catchall_4e

    .line 1067
    monitor-exit p0

    return-void

    :catchall_4e
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method contentsExcluded(Lorg/apache/tools/ant/types/selectors/TokenizedPath;)Z
    .registers 4

    .line 1474
    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->excludePatterns:[Lorg/apache/tools/ant/types/selectors/TokenizedPattern;

    invoke-static {v0}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda9;

    invoke-direct {v1}, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda9;-><init>()V

    .line 1475
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda10;

    invoke-direct {v1}, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda10;-><init>()V

    .line 1476
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0, p1}, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda11;-><init>(Lorg/apache/tools/ant/DirectoryScanner;Lorg/apache/tools/ant/types/selectors/TokenizedPath;)V

    .line 1477
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p1

    return p1
.end method

.method protected couldHoldIncluded(Ljava/lang/String;)Z
    .registers 3

    .line 1401
    new-instance v0, Lorg/apache/tools/ant/types/selectors/TokenizedPath;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/types/selectors/TokenizedPath;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lorg/apache/tools/ant/DirectoryScanner;->couldHoldIncluded(Lorg/apache/tools/ant/types/selectors/TokenizedPath;)Z

    move-result p1

    return p1
.end method

.method declared-synchronized ensureNonPatternSetsReady()V
    .registers 3

    monitor-enter p0

    .line 1774
    :try_start_1
    iget-boolean v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->areNonPatternSetsReady:Z

    if-nez v0, :cond_1c

    .line 1775
    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->includeNonPatterns:Ljava/util/Map;

    iget-object v1, p0, Lorg/apache/tools/ant/DirectoryScanner;->includes:[Ljava/lang/String;

    invoke-direct {p0, v0, v1}, Lorg/apache/tools/ant/DirectoryScanner;->fillNonPatternSet(Ljava/util/Map;[Ljava/lang/String;)[Lorg/apache/tools/ant/types/selectors/TokenizedPattern;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->includePatterns:[Lorg/apache/tools/ant/types/selectors/TokenizedPattern;

    .line 1776
    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->excludeNonPatterns:Ljava/util/Map;

    iget-object v1, p0, Lorg/apache/tools/ant/DirectoryScanner;->excludes:[Ljava/lang/String;

    invoke-direct {p0, v0, v1}, Lorg/apache/tools/ant/DirectoryScanner;->fillNonPatternSet(Ljava/util/Map;[Ljava/lang/String;)[Lorg/apache/tools/ant/types/selectors/TokenizedPattern;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->excludePatterns:[Lorg/apache/tools/ant/types/selectors/TokenizedPattern;

    const/4 v0, 0x1

    .line 1777
    iput-boolean v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->areNonPatternSetsReady:Z
    :try_end_1c
    .catchall {:try_start_1 .. :try_end_1c} :catchall_1e

    .line 1779
    :cond_1c
    monitor-exit p0

    return-void

    :catchall_1e
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getBasedir()Ljava/io/File;
    .registers 2

    monitor-enter p0

    .line 656
    :try_start_1
    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->basedir:Ljava/io/File;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return-object v0

    :catchall_5
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getDeselectedDirectories()[Ljava/lang/String;
    .registers 3

    monitor-enter p0

    .line 1686
    :try_start_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/DirectoryScanner;->slowScan()V

    .line 1687
    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->dirsDeselected:Ljava/util/Vector;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_11

    monitor-exit p0

    return-object v0

    :catchall_11
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getDeselectedFiles()[Ljava/lang/String;
    .registers 3

    monitor-enter p0

    .line 1603
    :try_start_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/DirectoryScanner;->slowScan()V

    .line 1604
    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->filesDeselected:Ljava/util/Vector;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_11

    monitor-exit p0

    return-object v0

    :catchall_11
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getExcludedDirectories()[Ljava/lang/String;
    .registers 3

    monitor-enter p0

    .line 1669
    :try_start_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/DirectoryScanner;->slowScan()V

    .line 1670
    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->dirsExcluded:Ljava/util/Vector;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_11

    monitor-exit p0

    return-object v0

    :catchall_11
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getExcludedFiles()[Ljava/lang/String;
    .registers 3

    monitor-enter p0

    .line 1586
    :try_start_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/DirectoryScanner;->slowScan()V

    .line 1587
    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->filesExcluded:Ljava/util/Vector;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_11

    monitor-exit p0

    return-object v0

    :catchall_11
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public getIncludedDirectories()[Ljava/lang/String;
    .registers 3

    .line 1618
    monitor-enter p0

    .line 1619
    :try_start_1
    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->dirsIncluded:Ljava/util/Vector;

    if-eqz v0, :cond_13

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    .line 1622
    invoke-virtual {v0, v1}, Ljava/util/Vector;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 1623
    monitor-exit p0
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_1b

    .line 1624
    invoke-static {v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    return-object v0

    .line 1620
    :cond_13
    :try_start_13
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Must call scan() first"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_1b
    move-exception v0

    .line 1623
    monitor-exit p0
    :try_end_1d
    .catchall {:try_start_13 .. :try_end_1d} :catchall_1b

    throw v0
.end method

.method public declared-synchronized getIncludedDirsCount()I
    .registers 3

    monitor-enter p0

    .line 1634
    :try_start_1
    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->dirsIncluded:Ljava/util/Vector;

    if-eqz v0, :cond_b

    .line 1637
    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_13

    monitor-exit p0

    return v0

    .line 1635
    :cond_b
    :try_start_b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Must call scan() first"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_13
    .catchall {:try_start_b .. :try_end_13} :catchall_13

    :catchall_13
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public getIncludedFiles()[Ljava/lang/String;
    .registers 3

    .line 1535
    monitor-enter p0

    .line 1536
    :try_start_1
    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->filesIncluded:Ljava/util/Vector;

    if-eqz v0, :cond_13

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    .line 1539
    invoke-virtual {v0, v1}, Ljava/util/Vector;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 1540
    monitor-exit p0
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_1b

    .line 1541
    invoke-static {v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    return-object v0

    .line 1537
    :cond_13
    :try_start_13
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Must call scan() first"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_1b
    move-exception v0

    .line 1540
    monitor-exit p0
    :try_end_1d
    .catchall {:try_start_13 .. :try_end_1d} :catchall_1b

    throw v0
.end method

.method public declared-synchronized getIncludedFilesCount()I
    .registers 3

    monitor-enter p0

    .line 1551
    :try_start_1
    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->filesIncluded:Ljava/util/Vector;

    if-eqz v0, :cond_b

    .line 1554
    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_13

    monitor-exit p0

    return v0

    .line 1552
    :cond_b
    :try_start_b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Must call scan() first"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_13
    .catchall {:try_start_b .. :try_end_13} :catchall_13

    :catchall_13
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getNotFollowedSymlinks()[Ljava/lang/String;
    .registers 3

    monitor-enter p0

    .line 1701
    :try_start_1
    monitor-enter p0
    :try_end_2
    .catchall {:try_start_1 .. :try_end_2} :catchall_16

    .line 1702
    :try_start_2
    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->notFollowedSymlinks:Ljava/util/Set;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 1703
    monitor-exit p0
    :try_end_e
    .catchall {:try_start_2 .. :try_end_e} :catchall_13

    .line 1704
    :try_start_e
    invoke-static {v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V
    :try_end_11
    .catchall {:try_start_e .. :try_end_11} :catchall_16

    .line 1705
    monitor-exit p0

    return-object v0

    :catchall_13
    move-exception v0

    .line 1703
    :try_start_14
    monitor-exit p0
    :try_end_15
    .catchall {:try_start_14 .. :try_end_15} :catchall_13

    :try_start_15
    throw v0
    :try_end_16
    .catchall {:try_start_15 .. :try_end_16} :catchall_16

    :catchall_16
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getNotIncludedDirectories()[Ljava/lang/String;
    .registers 3

    monitor-enter p0

    .line 1652
    :try_start_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/DirectoryScanner;->slowScan()V

    .line 1653
    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->dirsNotIncluded:Ljava/util/Vector;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_11

    monitor-exit p0

    return-object v0

    :catchall_11
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getNotIncludedFiles()[Ljava/lang/String;
    .registers 3

    monitor-enter p0

    .line 1569
    :try_start_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/DirectoryScanner;->slowScan()V

    .line 1570
    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->filesNotIncluded:Ljava/util/Vector;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_11

    monitor-exit p0

    return-object v0

    :catchall_11
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getResource(Ljava/lang/String;)Lorg/apache/tools/ant/types/Resource;
    .registers 4

    monitor-enter p0

    .line 1730
    :try_start_1
    new-instance v0, Lorg/apache/tools/ant/types/resources/FileResource;

    iget-object v1, p0, Lorg/apache/tools/ant/DirectoryScanner;->basedir:Ljava/io/File;

    invoke-direct {v0, v1, p1}, Lorg/apache/tools/ant/types/resources/FileResource;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_a

    monitor-exit p0

    return-object v0

    :catchall_a
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method getScannedDirs()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1751
    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->scannedDirs:Ljava/util/Set;

    return-object v0
.end method

.method public declared-synchronized isCaseSensitive()Z
    .registers 2

    monitor-enter p0

    .line 666
    :try_start_1
    iget-boolean v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->isCaseSensitive:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return v0

    :catchall_5
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized isEverythingIncluded()Z
    .registers 2

    monitor-enter p0

    .line 829
    :try_start_1
    iget-boolean v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->everythingIncluded:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return v0

    :catchall_5
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method protected isExcluded(Ljava/lang/String;)Z
    .registers 3

    .line 1489
    new-instance v0, Lorg/apache/tools/ant/types/selectors/TokenizedPath;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/types/selectors/TokenizedPath;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lorg/apache/tools/ant/DirectoryScanner;->isExcluded(Lorg/apache/tools/ant/types/selectors/TokenizedPath;)Z

    move-result p1

    return p1
.end method

.method public declared-synchronized isFollowSymlinks()Z
    .registers 2

    monitor-enter p0

    .line 700
    :try_start_1
    iget-boolean v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->followSymlinks:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return v0

    :catchall_5
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method protected isIncluded(Ljava/lang/String;)Z
    .registers 3

    .line 1370
    new-instance v0, Lorg/apache/tools/ant/types/selectors/TokenizedPath;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/types/selectors/TokenizedPath;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lorg/apache/tools/ant/DirectoryScanner;->isIncluded(Lorg/apache/tools/ant/types/selectors/TokenizedPath;)Z

    move-result p1

    return p1
.end method

.method protected isSelected(Ljava/lang/String;Ljava/io/File;)Z
    .registers 5

    .line 1520
    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->selectors:[Lorg/apache/tools/ant/types/selectors/FileSelector;

    if-eqz v0, :cond_16

    .line 1521
    invoke-static {v0}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1, p2}, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda5;-><init>(Lorg/apache/tools/ant/DirectoryScanner;Ljava/lang/String;Ljava/io/File;)V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->allMatch(Ljava/util/function/Predicate;)Z

    move-result p1

    if-eqz p1, :cond_14

    goto :goto_16

    :cond_14
    const/4 p1, 0x0

    goto :goto_17

    :cond_16
    :goto_16
    const/4 p1, 0x1

    :goto_17
    return p1
.end method

.method synthetic lambda$contentsExcluded$6$org-apache-tools-ant-DirectoryScanner(Lorg/apache/tools/ant/types/selectors/TokenizedPath;Lorg/apache/tools/ant/types/selectors/TokenizedPattern;)Z
    .registers 4

    .line 1477
    invoke-virtual {p0}, Lorg/apache/tools/ant/DirectoryScanner;->isCaseSensitive()Z

    move-result v0

    invoke-virtual {p2, p1, v0}, Lorg/apache/tools/ant/types/selectors/TokenizedPattern;->matchPath(Lorg/apache/tools/ant/types/selectors/TokenizedPath;Z)Z

    move-result p1

    return p1
.end method

.method synthetic lambda$couldHoldIncluded$4$org-apache-tools-ant-DirectoryScanner(Lorg/apache/tools/ant/types/selectors/TokenizedPath;Lorg/apache/tools/ant/types/selectors/TokenizedPattern;)Z
    .registers 3

    .line 1415
    invoke-direct {p0, p1, p2}, Lorg/apache/tools/ant/DirectoryScanner;->couldHoldIncluded(Lorg/apache/tools/ant/types/selectors/TokenizedPath;Lorg/apache/tools/ant/types/selectors/TokenizedPattern;)Z

    move-result p1

    return p1
.end method

.method synthetic lambda$isExcluded$7$org-apache-tools-ant-DirectoryScanner(Lorg/apache/tools/ant/types/selectors/TokenizedPath;Lorg/apache/tools/ant/types/selectors/TokenizedPattern;)Z
    .registers 4

    .line 1508
    invoke-virtual {p0}, Lorg/apache/tools/ant/DirectoryScanner;->isCaseSensitive()Z

    move-result v0

    invoke-virtual {p2, p1, v0}, Lorg/apache/tools/ant/types/selectors/TokenizedPattern;->matchPath(Lorg/apache/tools/ant/types/selectors/TokenizedPath;Z)Z

    move-result p1

    return p1
.end method

.method synthetic lambda$isIncluded$3$org-apache-tools-ant-DirectoryScanner(Lorg/apache/tools/ant/types/selectors/TokenizedPath;Lorg/apache/tools/ant/types/selectors/TokenizedPattern;)Z
    .registers 4

    .line 1389
    invoke-virtual {p0}, Lorg/apache/tools/ant/DirectoryScanner;->isCaseSensitive()Z

    move-result v0

    invoke-virtual {p2, p1, v0}, Lorg/apache/tools/ant/types/selectors/TokenizedPattern;->matchPath(Lorg/apache/tools/ant/types/selectors/TokenizedPath;Z)Z

    move-result p1

    return p1
.end method

.method synthetic lambda$isSelected$8$org-apache-tools-ant-DirectoryScanner(Ljava/lang/String;Ljava/io/File;Lorg/apache/tools/ant/types/selectors/FileSelector;)Z
    .registers 5

    .line 1521
    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->basedir:Ljava/io/File;

    invoke-interface {p3, v0, p1, p2}, Lorg/apache/tools/ant/types/selectors/FileSelector;->isSelected(Ljava/io/File;Ljava/lang/String;Ljava/io/File;)Z

    move-result p1

    return p1
.end method

.method public scan()V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    const-string v0, "basedir "

    const-string v1, "basedir "

    .line 844
    iget-object v2, p0, Lorg/apache/tools/ant/DirectoryScanner;->scanLock:Ljava/lang/Object;

    monitor-enter v2

    .line 845
    :try_start_7
    iget-boolean v3, p0, Lorg/apache/tools/ant/DirectoryScanner;->scanning:Z

    if-eqz v3, :cond_1c

    .line 846
    :catch_b
    :goto_b
    iget-boolean v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->scanning:Z
    :try_end_d
    .catchall {:try_start_7 .. :try_end_d} :catchall_155

    if-eqz v0, :cond_15

    .line 848
    :try_start_f
    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->scanLock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V
    :try_end_14
    .catch Ljava/lang/InterruptedException; {:try_start_f .. :try_end_14} :catch_b
    .catchall {:try_start_f .. :try_end_14} :catchall_155

    goto :goto_b

    .line 852
    :cond_15
    :try_start_15
    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->illegal:Ljava/lang/IllegalStateException;

    if-nez v0, :cond_1b

    .line 855
    monitor-exit v2

    return-void

    .line 853
    :cond_1b
    throw v0

    :cond_1c
    const/4 v3, 0x1

    .line 857
    iput-boolean v3, p0, Lorg/apache/tools/ant/DirectoryScanner;->scanning:Z

    .line 858
    monitor-exit v2
    :try_end_20
    .catchall {:try_start_15 .. :try_end_20} :catchall_155

    .line 859
    iget-object v2, p0, Lorg/apache/tools/ant/DirectoryScanner;->basedir:Ljava/io/File;

    const/4 v4, 0x0

    .line 861
    :try_start_23
    monitor-enter p0
    :try_end_24
    .catchall {:try_start_23 .. :try_end_24} :catchall_143

    const/4 v5, 0x0

    .line 862
    :try_start_25
    iput-object v5, p0, Lorg/apache/tools/ant/DirectoryScanner;->illegal:Ljava/lang/IllegalStateException;

    .line 863
    invoke-virtual {p0}, Lorg/apache/tools/ant/DirectoryScanner;->clearResults()V

    .line 866
    iget-object v6, p0, Lorg/apache/tools/ant/DirectoryScanner;->includes:[Ljava/lang/String;

    if-nez v6, :cond_30

    move v7, v3

    goto :goto_31

    :cond_30
    move v7, v4

    :goto_31
    if-eqz v7, :cond_39

    const-string v6, "**"

    .line 867
    filled-new-array {v6}, [Ljava/lang/String;

    move-result-object v6

    :cond_39
    iput-object v6, p0, Lorg/apache/tools/ant/DirectoryScanner;->includes:[Ljava/lang/String;

    .line 868
    iget-object v6, p0, Lorg/apache/tools/ant/DirectoryScanner;->excludes:[Ljava/lang/String;

    if-nez v6, :cond_40

    goto :goto_41

    :cond_40
    move v3, v4

    :goto_41
    if-eqz v3, :cond_45

    new-array v6, v4, [Ljava/lang/String;

    .line 869
    :cond_45
    iput-object v6, p0, Lorg/apache/tools/ant/DirectoryScanner;->excludes:[Ljava/lang/String;

    .line 871
    iget-object v6, p0, Lorg/apache/tools/ant/DirectoryScanner;->basedir:Ljava/io/File;

    if-eqz v6, :cond_66

    iget-boolean v8, p0, Lorg/apache/tools/ant/DirectoryScanner;->followSymlinks:Z

    if-nez v8, :cond_66

    .line 872
    invoke-virtual {v6}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v6

    invoke-static {v6}, Ljava/nio/file/Files;->isSymbolicLink(Ljava/nio/file/Path;)Z

    move-result v6

    if-eqz v6, :cond_66

    .line 873
    iget-object v6, p0, Lorg/apache/tools/ant/DirectoryScanner;->notFollowedSymlinks:Ljava/util/Set;

    iget-object v8, p0, Lorg/apache/tools/ant/DirectoryScanner;->basedir:Ljava/io/File;

    invoke-virtual {v8}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v6, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 874
    iput-object v5, p0, Lorg/apache/tools/ant/DirectoryScanner;->basedir:Ljava/io/File;

    .line 877
    :cond_66
    iget-object v6, p0, Lorg/apache/tools/ant/DirectoryScanner;->basedir:Ljava/io/File;

    if-nez v6, :cond_7e

    if-eqz v7, :cond_df

    .line 880
    monitor-exit p0
    :try_end_6d
    .catchall {:try_start_25 .. :try_end_6d} :catchall_140

    .line 918
    iput-object v2, p0, Lorg/apache/tools/ant/DirectoryScanner;->basedir:Ljava/io/File;

    .line 919
    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->scanLock:Ljava/lang/Object;

    monitor-enter v0

    .line 920
    :try_start_72
    iput-boolean v4, p0, Lorg/apache/tools/ant/DirectoryScanner;->scanning:Z

    .line 921
    iget-object v1, p0, Lorg/apache/tools/ant/DirectoryScanner;->scanLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 922
    monitor-exit v0

    return-void

    :catchall_7b
    move-exception v1

    monitor-exit v0
    :try_end_7d
    .catchall {:try_start_72 .. :try_end_7d} :catchall_7b

    throw v1

    .line 883
    :cond_7e
    :try_start_7e
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v6

    if-nez v6, :cond_b7

    .line 884
    iget-boolean v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->errorOnMissingDir:Z

    if-eqz v0, :cond_a5

    .line 885
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/apache/tools/ant/DirectoryScanner;->basedir:Ljava/io/File;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, " does not exist."

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->illegal:Ljava/lang/IllegalStateException;

    goto :goto_db

    .line 890
    :cond_a5
    monitor-exit p0
    :try_end_a6
    .catchall {:try_start_7e .. :try_end_a6} :catchall_140

    .line 918
    iput-object v2, p0, Lorg/apache/tools/ant/DirectoryScanner;->basedir:Ljava/io/File;

    .line 919
    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->scanLock:Ljava/lang/Object;

    monitor-enter v0

    .line 920
    :try_start_ab
    iput-boolean v4, p0, Lorg/apache/tools/ant/DirectoryScanner;->scanning:Z

    .line 921
    iget-object v1, p0, Lorg/apache/tools/ant/DirectoryScanner;->scanLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 922
    monitor-exit v0

    return-void

    :catchall_b4
    move-exception v1

    monitor-exit v0
    :try_end_b6
    .catchall {:try_start_ab .. :try_end_b6} :catchall_b4

    throw v1

    .line 892
    :cond_b7
    :try_start_b7
    iget-object v1, p0, Lorg/apache/tools/ant/DirectoryScanner;->basedir:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_db

    .line 893
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->basedir:Ljava/io/File;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " is not a directory."

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lorg/apache/tools/ant/DirectoryScanner;->illegal:Ljava/lang/IllegalStateException;

    .line 897
    :cond_db
    :goto_db
    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->illegal:Ljava/lang/IllegalStateException;

    if-nez v0, :cond_13f

    .line 901
    :cond_df
    sget-object v0, Lorg/apache/tools/ant/types/selectors/TokenizedPath;->EMPTY_PATH:Lorg/apache/tools/ant/types/selectors/TokenizedPath;

    invoke-direct {p0, v0}, Lorg/apache/tools/ant/DirectoryScanner;->isIncluded(Lorg/apache/tools/ant/types/selectors/TokenizedPath;)Z

    move-result v0

    if-eqz v0, :cond_111

    .line 902
    sget-object v0, Lorg/apache/tools/ant/types/selectors/TokenizedPath;->EMPTY_PATH:Lorg/apache/tools/ant/types/selectors/TokenizedPath;

    invoke-direct {p0, v0}, Lorg/apache/tools/ant/DirectoryScanner;->isExcluded(Lorg/apache/tools/ant/types/selectors/TokenizedPath;)Z

    move-result v0

    if-eqz v0, :cond_f7

    .line 903
    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->dirsExcluded:Ljava/util/Vector;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_118

    :cond_f7
    const-string v0, ""

    .line 904
    iget-object v1, p0, Lorg/apache/tools/ant/DirectoryScanner;->basedir:Ljava/io/File;

    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/DirectoryScanner;->isSelected(Ljava/lang/String;Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_109

    .line 905
    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->dirsIncluded:Ljava/util/Vector;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_118

    .line 907
    :cond_109
    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->dirsDeselected:Ljava/util/Vector;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_118

    .line 910
    :cond_111
    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->dirsNotIncluded:Ljava/util/Vector;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 912
    :goto_118
    invoke-direct {p0}, Lorg/apache/tools/ant/DirectoryScanner;->checkIncludePatterns()V

    .line 913
    invoke-direct {p0}, Lorg/apache/tools/ant/DirectoryScanner;->clearCaches()V

    if-eqz v7, :cond_122

    move-object v0, v5

    goto :goto_124

    .line 914
    :cond_122
    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->includes:[Ljava/lang/String;

    :goto_124
    iput-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->includes:[Ljava/lang/String;

    if-eqz v3, :cond_129

    goto :goto_12b

    .line 915
    :cond_129
    iget-object v5, p0, Lorg/apache/tools/ant/DirectoryScanner;->excludes:[Ljava/lang/String;

    :goto_12b
    iput-object v5, p0, Lorg/apache/tools/ant/DirectoryScanner;->excludes:[Ljava/lang/String;

    .line 916
    monitor-exit p0
    :try_end_12e
    .catchall {:try_start_b7 .. :try_end_12e} :catchall_140

    .line 918
    iput-object v2, p0, Lorg/apache/tools/ant/DirectoryScanner;->basedir:Ljava/io/File;

    .line 919
    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->scanLock:Ljava/lang/Object;

    monitor-enter v0

    .line 920
    :try_start_133
    iput-boolean v4, p0, Lorg/apache/tools/ant/DirectoryScanner;->scanning:Z

    .line 921
    iget-object v1, p0, Lorg/apache/tools/ant/DirectoryScanner;->scanLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 922
    monitor-exit v0

    return-void

    :catchall_13c
    move-exception v1

    monitor-exit v0
    :try_end_13e
    .catchall {:try_start_133 .. :try_end_13e} :catchall_13c

    throw v1

    .line 898
    :cond_13f
    :try_start_13f
    throw v0

    :catchall_140
    move-exception v0

    .line 916
    monitor-exit p0
    :try_end_142
    .catchall {:try_start_13f .. :try_end_142} :catchall_140

    :try_start_142
    throw v0
    :try_end_143
    .catchall {:try_start_142 .. :try_end_143} :catchall_143

    :catchall_143
    move-exception v0

    .line 918
    iput-object v2, p0, Lorg/apache/tools/ant/DirectoryScanner;->basedir:Ljava/io/File;

    .line 919
    iget-object v1, p0, Lorg/apache/tools/ant/DirectoryScanner;->scanLock:Ljava/lang/Object;

    monitor-enter v1

    .line 920
    :try_start_149
    iput-boolean v4, p0, Lorg/apache/tools/ant/DirectoryScanner;->scanning:Z

    .line 921
    iget-object v2, p0, Lorg/apache/tools/ant/DirectoryScanner;->scanLock:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->notifyAll()V

    .line 922
    monitor-exit v1
    :try_end_151
    .catchall {:try_start_149 .. :try_end_151} :catchall_152

    .line 923
    throw v0

    :catchall_152
    move-exception v0

    .line 922
    :try_start_153
    monitor-exit v1
    :try_end_154
    .catchall {:try_start_153 .. :try_end_154} :catchall_152

    throw v0

    :catchall_155
    move-exception v0

    .line 858
    :try_start_156
    monitor-exit v2
    :try_end_157
    .catchall {:try_start_156 .. :try_end_157} :catchall_155

    throw v0
.end method

.method protected scandir(Ljava/io/File;Ljava/lang/String;Z)V
    .registers 5

    .line 1160
    new-instance v0, Lorg/apache/tools/ant/types/selectors/TokenizedPath;

    invoke-direct {v0, p2}, Lorg/apache/tools/ant/types/selectors/TokenizedPath;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p1, v0, p3}, Lorg/apache/tools/ant/DirectoryScanner;->scandir(Ljava/io/File;Lorg/apache/tools/ant/types/selectors/TokenizedPath;Z)V

    return-void
.end method

.method public declared-synchronized setBasedir(Ljava/io/File;)V
    .registers 2

    monitor-enter p0

    .line 645
    :try_start_1
    iput-object p1, p0, Lorg/apache/tools/ant/DirectoryScanner;->basedir:Ljava/io/File;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    .line 646
    monitor-exit p0

    return-void

    :catchall_5
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public setBasedir(Ljava/lang/String;)V
    .registers 5

    if-nez p1, :cond_4

    const/4 p1, 0x0

    goto :goto_1a

    .line 633
    :cond_4
    new-instance v0, Ljava/io/File;

    const/16 v1, 0x2f

    sget-char v2, Ljava/io/File;->separatorChar:C

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    const/16 v1, 0x5c

    sget-char v2, Ljava/io/File;->separatorChar:C

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object p1, v0

    .line 632
    :goto_1a
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/DirectoryScanner;->setBasedir(Ljava/io/File;)V

    return-void
.end method

.method public declared-synchronized setCaseSensitive(Z)V
    .registers 2

    monitor-enter p0

    .line 678
    :try_start_1
    iput-boolean p1, p0, Lorg/apache/tools/ant/DirectoryScanner;->isCaseSensitive:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    .line 679
    monitor-exit p0

    return-void

    :catchall_5
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public setErrorOnMissingDir(Z)V
    .registers 2

    .line 689
    iput-boolean p1, p0, Lorg/apache/tools/ant/DirectoryScanner;->errorOnMissingDir:Z

    return-void
.end method

.method public declared-synchronized setExcludes([Ljava/lang/String;)V
    .registers 3

    monitor-enter p0

    if-nez p1, :cond_7

    const/4 p1, 0x0

    .line 761
    :try_start_4
    iput-object p1, p0, Lorg/apache/tools/ant/DirectoryScanner;->excludes:[Ljava/lang/String;

    goto :goto_21

    .line 763
    :cond_7
    invoke-static {p1}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda2;-><init>()V

    .line 764
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->toArray(Ljava/util/function/IntFunction;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    iput-object p1, p0, Lorg/apache/tools/ant/DirectoryScanner;->excludes:[Ljava/lang/String;
    :try_end_21
    .catchall {:try_start_4 .. :try_end_21} :catchall_23

    .line 766
    :goto_21
    monitor-exit p0

    return-void

    :catchall_23
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setFollowSymlinks(Z)V
    .registers 2

    monitor-enter p0

    .line 709
    :try_start_1
    iput-boolean p1, p0, Lorg/apache/tools/ant/DirectoryScanner;->followSymlinks:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    .line 710
    monitor-exit p0

    return-void

    :catchall_5
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setIncludes([Ljava/lang/String;)V
    .registers 3

    monitor-enter p0

    if-nez p1, :cond_7

    const/4 p1, 0x0

    .line 739
    :try_start_4
    iput-object p1, p0, Lorg/apache/tools/ant/DirectoryScanner;->includes:[Ljava/lang/String;

    goto :goto_21

    .line 741
    :cond_7
    invoke-static {p1}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda0;-><init>()V

    .line 742
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda14;

    invoke-direct {v0}, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda14;-><init>()V

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->toArray(Ljava/util/function/IntFunction;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    iput-object p1, p0, Lorg/apache/tools/ant/DirectoryScanner;->includes:[Ljava/lang/String;
    :try_end_21
    .catchall {:try_start_4 .. :try_end_21} :catchall_23

    .line 744
    :goto_21
    monitor-exit p0

    return-void

    :catchall_23
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public setMaxLevelsOfSymlinks(I)V
    .registers 2

    .line 720
    iput p1, p0, Lorg/apache/tools/ant/DirectoryScanner;->maxLevelsOfSymlinks:I

    return-void
.end method

.method public declared-synchronized setSelectors([Lorg/apache/tools/ant/types/selectors/FileSelector;)V
    .registers 2

    monitor-enter p0

    .line 818
    :try_start_1
    iput-object p1, p0, Lorg/apache/tools/ant/DirectoryScanner;->selectors:[Lorg/apache/tools/ant/types/selectors/FileSelector;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    .line 819
    monitor-exit p0

    return-void

    :catchall_5
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method protected slowScan()V
    .registers 8

    .line 1078
    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->slowScanLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1079
    :try_start_3
    iget-boolean v1, p0, Lorg/apache/tools/ant/DirectoryScanner;->haveSlowResults:Z

    if-eqz v1, :cond_9

    .line 1080
    monitor-exit v0

    return-void

    .line 1082
    :cond_9
    iget-boolean v1, p0, Lorg/apache/tools/ant/DirectoryScanner;->slowScanning:Z

    if-eqz v1, :cond_19

    .line 1083
    :catch_d
    :goto_d
    iget-boolean v1, p0, Lorg/apache/tools/ant/DirectoryScanner;->slowScanning:Z
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_9a

    if-eqz v1, :cond_17

    .line 1085
    :try_start_11
    iget-object v1, p0, Lorg/apache/tools/ant/DirectoryScanner;->slowScanLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_16
    .catch Ljava/lang/InterruptedException; {:try_start_11 .. :try_end_16} :catch_d
    .catchall {:try_start_11 .. :try_end_16} :catchall_9a

    goto :goto_d

    .line 1090
    :cond_17
    :try_start_17
    monitor-exit v0

    return-void

    :cond_19
    const/4 v1, 0x1

    .line 1092
    iput-boolean v1, p0, Lorg/apache/tools/ant/DirectoryScanner;->slowScanning:Z

    .line 1093
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_17 .. :try_end_1d} :catchall_9a

    const/4 v0, 0x0

    .line 1095
    :try_start_1e
    monitor-enter p0
    :try_end_1f
    .catchall {:try_start_1e .. :try_end_1f} :catchall_88

    .line 1098
    :try_start_1f
    iget-object v2, p0, Lorg/apache/tools/ant/DirectoryScanner;->includes:[Ljava/lang/String;

    if-nez v2, :cond_25

    move v3, v1

    goto :goto_26

    :cond_25
    move v3, v0

    :goto_26
    if-eqz v3, :cond_2e

    const-string v2, "**"

    .line 1099
    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    :cond_2e
    iput-object v2, p0, Lorg/apache/tools/ant/DirectoryScanner;->includes:[Ljava/lang/String;

    .line 1100
    iget-object v2, p0, Lorg/apache/tools/ant/DirectoryScanner;->excludes:[Ljava/lang/String;

    if-nez v2, :cond_36

    move v4, v1

    goto :goto_37

    :cond_36
    move v4, v0

    :goto_37
    if-eqz v4, :cond_3b

    new-array v2, v0, [Ljava/lang/String;

    .line 1101
    :cond_3b
    iput-object v2, p0, Lorg/apache/tools/ant/DirectoryScanner;->excludes:[Ljava/lang/String;

    .line 1103
    iget-object v2, p0, Lorg/apache/tools/ant/DirectoryScanner;->dirsExcluded:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v2

    new-array v2, v2, [Ljava/lang/String;

    .line 1104
    iget-object v5, p0, Lorg/apache/tools/ant/DirectoryScanner;->dirsExcluded:Ljava/util/Vector;

    invoke-virtual {v5, v2}, Ljava/util/Vector;->copyInto([Ljava/lang/Object;)V

    .line 1106
    iget-object v5, p0, Lorg/apache/tools/ant/DirectoryScanner;->dirsNotIncluded:Ljava/util/Vector;

    invoke-virtual {v5}, Ljava/util/Vector;->size()I

    move-result v5

    new-array v5, v5, [Ljava/lang/String;

    .line 1107
    iget-object v6, p0, Lorg/apache/tools/ant/DirectoryScanner;->dirsNotIncluded:Ljava/util/Vector;

    invoke-virtual {v6, v5}, Ljava/util/Vector;->copyInto([Ljava/lang/Object;)V

    .line 1109
    invoke-virtual {p0}, Lorg/apache/tools/ant/DirectoryScanner;->ensureNonPatternSetsReady()V

    .line 1111
    invoke-direct {p0, v2}, Lorg/apache/tools/ant/DirectoryScanner;->processSlowScan([Ljava/lang/String;)V

    .line 1112
    invoke-direct {p0, v5}, Lorg/apache/tools/ant/DirectoryScanner;->processSlowScan([Ljava/lang/String;)V

    .line 1113
    invoke-direct {p0}, Lorg/apache/tools/ant/DirectoryScanner;->clearCaches()V

    const/4 v2, 0x0

    if-eqz v3, :cond_68

    move-object v3, v2

    goto :goto_6a

    .line 1114
    :cond_68
    iget-object v3, p0, Lorg/apache/tools/ant/DirectoryScanner;->includes:[Ljava/lang/String;

    :goto_6a
    iput-object v3, p0, Lorg/apache/tools/ant/DirectoryScanner;->includes:[Ljava/lang/String;

    if-eqz v4, :cond_6f

    goto :goto_71

    .line 1115
    :cond_6f
    iget-object v2, p0, Lorg/apache/tools/ant/DirectoryScanner;->excludes:[Ljava/lang/String;

    :goto_71
    iput-object v2, p0, Lorg/apache/tools/ant/DirectoryScanner;->excludes:[Ljava/lang/String;

    .line 1116
    monitor-exit p0
    :try_end_74
    .catchall {:try_start_1f .. :try_end_74} :catchall_85

    .line 1118
    iget-object v2, p0, Lorg/apache/tools/ant/DirectoryScanner;->slowScanLock:Ljava/lang/Object;

    monitor-enter v2

    .line 1119
    :try_start_77
    iput-boolean v1, p0, Lorg/apache/tools/ant/DirectoryScanner;->haveSlowResults:Z

    .line 1120
    iput-boolean v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->slowScanning:Z

    .line 1121
    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->slowScanLock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 1122
    monitor-exit v2

    return-void

    :catchall_82
    move-exception v0

    monitor-exit v2
    :try_end_84
    .catchall {:try_start_77 .. :try_end_84} :catchall_82

    throw v0

    :catchall_85
    move-exception v2

    .line 1116
    :try_start_86
    monitor-exit p0
    :try_end_87
    .catchall {:try_start_86 .. :try_end_87} :catchall_85

    :try_start_87
    throw v2
    :try_end_88
    .catchall {:try_start_87 .. :try_end_88} :catchall_88

    :catchall_88
    move-exception v2

    .line 1118
    iget-object v3, p0, Lorg/apache/tools/ant/DirectoryScanner;->slowScanLock:Ljava/lang/Object;

    monitor-enter v3

    .line 1119
    :try_start_8c
    iput-boolean v1, p0, Lorg/apache/tools/ant/DirectoryScanner;->haveSlowResults:Z

    .line 1120
    iput-boolean v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->slowScanning:Z

    .line 1121
    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner;->slowScanLock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 1122
    monitor-exit v3
    :try_end_96
    .catchall {:try_start_8c .. :try_end_96} :catchall_97

    .line 1123
    throw v2

    :catchall_97
    move-exception v0

    .line 1122
    :try_start_98
    monitor-exit v3
    :try_end_99
    .catchall {:try_start_98 .. :try_end_99} :catchall_97

    throw v0

    :catchall_9a
    move-exception v1

    .line 1093
    :try_start_9b
    monitor-exit v0
    :try_end_9c
    .catchall {:try_start_9b .. :try_end_9c} :catchall_9a

    throw v1
.end method

###### Class org.apache.tools.ant.DirectoryScanner$$ExternalSyntheticLambda1 (org.apache.tools.ant.DirectoryScanner$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda1;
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

    check-cast p1, Lorg/apache/tools/ant/types/selectors/TokenizedPattern;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.DirectoryScanner$$ExternalSyntheticLambda10 (org.apache.tools.ant.DirectoryScanner$$ExternalSyntheticLambda10)
.class public final synthetic Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda10;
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

    check-cast p1, Lorg/apache/tools/ant/types/selectors/TokenizedPattern;

    invoke-virtual {p1}, Lorg/apache/tools/ant/types/selectors/TokenizedPattern;->withoutLastToken()Lorg/apache/tools/ant/types/selectors/TokenizedPattern;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.DirectoryScanner$$ExternalSyntheticLambda11 (org.apache.tools.ant.DirectoryScanner$$ExternalSyntheticLambda11)
.class public final synthetic Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/DirectoryScanner;

.field public final synthetic f$1:Lorg/apache/tools/ant/types/selectors/TokenizedPath;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/DirectoryScanner;Lorg/apache/tools/ant/types/selectors/TokenizedPath;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda11;->f$0:Lorg/apache/tools/ant/DirectoryScanner;

    iput-object p2, p0, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda11;->f$1:Lorg/apache/tools/ant/types/selectors/TokenizedPath;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 4

    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda11;->f$0:Lorg/apache/tools/ant/DirectoryScanner;

    iget-object v1, p0, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda11;->f$1:Lorg/apache/tools/ant/types/selectors/TokenizedPath;

    check-cast p1, Lorg/apache/tools/ant/types/selectors/TokenizedPattern;

    invoke-virtual {v0, v1, p1}, Lorg/apache/tools/ant/DirectoryScanner;->lambda$contentsExcluded$6$org-apache-tools-ant-DirectoryScanner(Lorg/apache/tools/ant/types/selectors/TokenizedPath;Lorg/apache/tools/ant/types/selectors/TokenizedPattern;)Z

    move-result p1

    return p1
.end method

###### Class org.apache.tools.ant.DirectoryScanner$$ExternalSyntheticLambda12 (org.apache.tools.ant.DirectoryScanner$$ExternalSyntheticLambda12)
.class public final synthetic Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda12;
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

    check-cast p1, Lorg/apache/tools/ant/types/selectors/TokenizedPath;

    invoke-virtual {p1}, Lorg/apache/tools/ant/types/selectors/TokenizedPath;->toPattern()Lorg/apache/tools/ant/types/selectors/TokenizedPattern;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.DirectoryScanner$$ExternalSyntheticLambda13 (org.apache.tools.ant.DirectoryScanner$$ExternalSyntheticLambda13)
.class public final synthetic Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/DirectoryScanner;

.field public final synthetic f$1:Lorg/apache/tools/ant/types/selectors/TokenizedPath;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/DirectoryScanner;Lorg/apache/tools/ant/types/selectors/TokenizedPath;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda13;->f$0:Lorg/apache/tools/ant/DirectoryScanner;

    iput-object p2, p0, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda13;->f$1:Lorg/apache/tools/ant/types/selectors/TokenizedPath;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 4

    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda13;->f$0:Lorg/apache/tools/ant/DirectoryScanner;

    iget-object v1, p0, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda13;->f$1:Lorg/apache/tools/ant/types/selectors/TokenizedPath;

    check-cast p1, Lorg/apache/tools/ant/types/selectors/TokenizedPattern;

    invoke-virtual {v0, v1, p1}, Lorg/apache/tools/ant/DirectoryScanner;->lambda$couldHoldIncluded$4$org-apache-tools-ant-DirectoryScanner(Lorg/apache/tools/ant/types/selectors/TokenizedPath;Lorg/apache/tools/ant/types/selectors/TokenizedPattern;)Z

    move-result p1

    return p1
.end method

###### Class org.apache.tools.ant.DirectoryScanner$$ExternalSyntheticLambda14 (org.apache.tools.ant.DirectoryScanner$$ExternalSyntheticLambda14)
.class public final synthetic Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/IntFunction;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(I)Ljava/lang/Object;
    .registers 2

    invoke-static {p1}, Lorg/apache/tools/ant/DirectoryScanner;->lambda$setIncludes$0(I)[Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.DirectoryScanner$$ExternalSyntheticLambda2 (org.apache.tools.ant.DirectoryScanner$$ExternalSyntheticLambda2)
.class public final synthetic Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/IntFunction;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(I)Ljava/lang/Object;
    .registers 2

    invoke-static {p1}, Lorg/apache/tools/ant/DirectoryScanner;->lambda$setExcludes$1(I)[Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.DirectoryScanner$$ExternalSyntheticLambda3 (org.apache.tools.ant.DirectoryScanner$$ExternalSyntheticLambda3)
.class public final synthetic Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/DirectoryScanner;

.field public final synthetic f$1:Lorg/apache/tools/ant/types/selectors/TokenizedPath;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/DirectoryScanner;Lorg/apache/tools/ant/types/selectors/TokenizedPath;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda3;->f$0:Lorg/apache/tools/ant/DirectoryScanner;

    iput-object p2, p0, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda3;->f$1:Lorg/apache/tools/ant/types/selectors/TokenizedPath;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 4

    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda3;->f$0:Lorg/apache/tools/ant/DirectoryScanner;

    iget-object v1, p0, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda3;->f$1:Lorg/apache/tools/ant/types/selectors/TokenizedPath;

    check-cast p1, Lorg/apache/tools/ant/types/selectors/TokenizedPattern;

    invoke-virtual {v0, v1, p1}, Lorg/apache/tools/ant/DirectoryScanner;->lambda$isIncluded$3$org-apache-tools-ant-DirectoryScanner(Lorg/apache/tools/ant/types/selectors/TokenizedPath;Lorg/apache/tools/ant/types/selectors/TokenizedPattern;)Z

    move-result p1

    return p1
.end method

###### Class org.apache.tools.ant.DirectoryScanner$$ExternalSyntheticLambda4 (org.apache.tools.ant.DirectoryScanner$$ExternalSyntheticLambda4)
.class public final synthetic Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/DirectoryScanner;

.field public final synthetic f$1:Lorg/apache/tools/ant/types/selectors/TokenizedPath;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/DirectoryScanner;Lorg/apache/tools/ant/types/selectors/TokenizedPath;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda4;->f$0:Lorg/apache/tools/ant/DirectoryScanner;

    iput-object p2, p0, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda4;->f$1:Lorg/apache/tools/ant/types/selectors/TokenizedPath;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 4

    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda4;->f$0:Lorg/apache/tools/ant/DirectoryScanner;

    iget-object v1, p0, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda4;->f$1:Lorg/apache/tools/ant/types/selectors/TokenizedPath;

    check-cast p1, Lorg/apache/tools/ant/types/selectors/TokenizedPattern;

    invoke-virtual {v0, v1, p1}, Lorg/apache/tools/ant/DirectoryScanner;->lambda$isExcluded$7$org-apache-tools-ant-DirectoryScanner(Lorg/apache/tools/ant/types/selectors/TokenizedPath;Lorg/apache/tools/ant/types/selectors/TokenizedPattern;)Z

    move-result p1

    return p1
.end method

###### Class org.apache.tools.ant.DirectoryScanner$$ExternalSyntheticLambda5 (org.apache.tools.ant.DirectoryScanner$$ExternalSyntheticLambda5)
.class public final synthetic Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/DirectoryScanner;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/DirectoryScanner;Ljava/lang/String;Ljava/io/File;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda5;->f$0:Lorg/apache/tools/ant/DirectoryScanner;

    iput-object p2, p0, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda5;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda5;->f$2:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 5

    iget-object v0, p0, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda5;->f$0:Lorg/apache/tools/ant/DirectoryScanner;

    iget-object v1, p0, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda5;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda5;->f$2:Ljava/io/File;

    check-cast p1, Lorg/apache/tools/ant/types/selectors/FileSelector;

    invoke-virtual {v0, v1, v2, p1}, Lorg/apache/tools/ant/DirectoryScanner;->lambda$isSelected$8$org-apache-tools-ant-DirectoryScanner(Ljava/lang/String;Ljava/io/File;Lorg/apache/tools/ant/types/selectors/FileSelector;)Z

    move-result p1

    return p1
.end method

###### Class org.apache.tools.ant.DirectoryScanner$$ExternalSyntheticLambda6 (org.apache.tools.ant.DirectoryScanner$$ExternalSyntheticLambda6)
.class public final synthetic Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/IntFunction;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(I)Ljava/lang/Object;
    .registers 2

    invoke-static {p1}, Lorg/apache/tools/ant/DirectoryScanner;->lambda$addExcludes$2(I)[Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.DirectoryScanner$$ExternalSyntheticLambda7 (org.apache.tools.ant.DirectoryScanner$$ExternalSyntheticLambda7)
.class public final synthetic Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda7;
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

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lorg/apache/tools/ant/DirectoryScanner;->lambda$addDefaultExcludes$9(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.DirectoryScanner$$ExternalSyntheticLambda8 (org.apache.tools.ant.DirectoryScanner$$ExternalSyntheticLambda8)
.class public final synthetic Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/IntFunction;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(I)Ljava/lang/Object;
    .registers 2

    invoke-static {p1}, Lorg/apache/tools/ant/DirectoryScanner;->lambda$addDefaultExcludes$10(I)[Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.DirectoryScanner$$ExternalSyntheticLambda9 (org.apache.tools.ant.DirectoryScanner$$ExternalSyntheticLambda9)
.class public final synthetic Lorg/apache/tools/ant/DirectoryScanner$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    check-cast p1, Lorg/apache/tools/ant/types/selectors/TokenizedPattern;

    invoke-static {p1}, Lorg/apache/tools/ant/DirectoryScanner;->lambda$contentsExcluded$5(Lorg/apache/tools/ant/types/selectors/TokenizedPattern;)Z

    move-result p1

    return p1
.end method
