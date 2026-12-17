###### Class org.eclipse.jgit.lib.BaseRepositoryBuilder (org.eclipse.jgit.lib.BaseRepositoryBuilder)
.class public Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;
.super Ljava/lang/Object;
.source "BaseRepositoryBuilder.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<B:",
        "Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;",
        "R:",
        "Lorg/eclipse/jgit/lib/Repository;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private alternateObjectDirectories:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private bare:Z

.field private ceilingDirectories:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private config:Lorg/eclipse/jgit/lib/Config;

.field private fs:Lorg/eclipse/jgit/util/FS;

.field private gitDir:Ljava/io/File;

.field private indexFile:Ljava/io/File;

.field private initialBranch:Ljava/lang/String;

.field private mustExist:Z

.field private objectDirectory:Ljava/io/File;

.field private workTree:Ljava/io/File;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "master"

    .line 113
    iput-object v0, p0, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->initialBranch:Ljava/lang/String;

    return-void
.end method

.method private static getSymRef(Ljava/io/File;Ljava/io/File;Lorg/eclipse/jgit/util/FS;)Ljava/io/File;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 75
    invoke-static {p1}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/File;)[B

    move-result-object v0

    .line 76
    invoke-static {v0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->isSymRef([B)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_5e

    const/16 v1, 0x8

    .line 82
    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result v4

    :goto_12
    add-int/lit8 v5, v4, -0x1

    .line 83
    aget-byte v5, v0, v5

    const/16 v6, 0xa

    if-eq v5, v6, :cond_5b

    const/16 v6, 0xd

    if-ne v5, v6, :cond_28

    .line 85
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v5

    invoke-virtual {v5}, Lorg/eclipse/jgit/util/SystemReader;->isWindows()Z

    move-result v5

    if-nez v5, :cond_5b

    :cond_28
    if-eq v4, v1, :cond_43

    .line 93
    invoke-static {v0, v1, v4}, Lorg/eclipse/jgit/util/RawParseUtils;->decode([BII)Ljava/lang/String;

    move-result-object p1

    .line 94
    invoke-virtual {p2, p0, p1}, Lorg/eclipse/jgit/util/FS;->resolve(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p2

    .line 95
    invoke-virtual {p2}, Ljava/io/File;->isAbsolute()Z

    move-result v0

    if-eqz v0, :cond_39

    return-object p2

    .line 98
    :cond_39
    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object p0

    return-object p0

    .line 89
    :cond_43
    new-instance p0, Ljava/io/IOException;

    .line 90
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->invalidGitdirRef:Ljava/lang/String;

    new-array v0, v3, [Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v2

    .line 89
    invoke-static {p2, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_5b
    add-int/lit8 v4, v4, -0x1

    goto :goto_12

    .line 77
    :cond_5e
    new-instance p0, Ljava/io/IOException;

    .line 78
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->invalidGitdirRef:Ljava/lang/String;

    new-array v0, v3, [Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v2

    .line 77
    invoke-static {p2, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private guessWorkTreeOrFail()Ljava/io/File;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 744
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->getConfig()Lorg/eclipse/jgit/lib/Config;

    move-result-object v0

    const-string v1, "worktree"

    const-string v2, "core"

    const/4 v3, 0x0

    .line 748
    invoke-virtual {v0, v2, v3, v1}, Lorg/eclipse/jgit/lib/Config;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_20

    .line 751
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->safeFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->getGitDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Lorg/eclipse/jgit/util/FS;->resolve(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v0

    return-object v0

    :cond_20
    const-string v1, "bare"

    .line 756
    invoke-virtual {v0, v2, v3, v1}, Lorg/eclipse/jgit/lib/Config;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_3c

    const/4 v4, 0x1

    .line 757
    invoke-virtual {v0, v2, v1, v4}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_33

    .line 758
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->setBare()Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    return-object v3

    .line 761
    :cond_33
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->getGitDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    return-object v0

    .line 764
    :cond_3c
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->getGitDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, ".git"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_55

    .line 768
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->getGitDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    return-object v0

    .line 773
    :cond_55
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->setBare()Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    return-object v3
.end method

.method private static isSymRef([B)Z
    .registers 6

    .line 61
    array-length v0, p0

    const/16 v1, 0x9

    const/4 v2, 0x0

    if-ge v0, v1, :cond_7

    return v2

    .line 63
    :cond_7
    aget-byte v0, p0, v2

    const/16 v1, 0x67

    if-ne v0, v1, :cond_3d

    const/4 v0, 0x1

    .line 64
    aget-byte v1, p0, v0

    const/16 v3, 0x69

    if-ne v1, v3, :cond_3d

    const/4 v1, 0x2

    .line 65
    aget-byte v1, p0, v1

    const/16 v4, 0x74

    if-ne v1, v4, :cond_3d

    const/4 v1, 0x3

    .line 66
    aget-byte v1, p0, v1

    const/16 v4, 0x64

    if-ne v1, v4, :cond_3d

    const/4 v1, 0x4

    .line 67
    aget-byte v1, p0, v1

    if-ne v1, v3, :cond_3d

    const/4 v1, 0x5

    .line 68
    aget-byte v1, p0, v1

    const/16 v3, 0x72

    if-ne v1, v3, :cond_3d

    const/4 v1, 0x6

    .line 69
    aget-byte v1, p0, v1

    const/16 v3, 0x3a

    if-ne v1, v3, :cond_3d

    const/4 v1, 0x7

    .line 70
    aget-byte p0, p0, v1

    const/16 v1, 0x20

    if-ne p0, v1, :cond_3d

    return v0

    :cond_3d
    return v2
.end method


# virtual methods
.method public addAlternateObjectDirectories(Ljava/util/Collection;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/io/File;",
            ">;)TB;"
        }
    .end annotation

    if-eqz p1, :cond_17

    .line 228
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_17

    :cond_d
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    .line 229
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->addAlternateObjectDirectory(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    goto :goto_6

    .line 231
    :cond_17
    :goto_17
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->self()Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    move-result-object p1

    return-object p1
.end method

.method public addAlternateObjectDirectories([Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/io/File;",
            ")TB;"
        }
    .end annotation

    if-eqz p1, :cond_f

    .line 247
    array-length v0, p1

    const/4 v1, 0x0

    :goto_4
    if-lt v1, v0, :cond_7

    goto :goto_f

    :cond_7
    aget-object v2, p1, v1

    .line 248
    invoke-virtual {p0, v2}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->addAlternateObjectDirectory(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 250
    :cond_f
    :goto_f
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->self()Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    move-result-object p1

    return-object p1
.end method

.method public addAlternateObjectDirectory(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")TB;"
        }
    .end annotation

    if-eqz p1, :cond_12

    .line 208
    iget-object v0, p0, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->alternateObjectDirectories:Ljava/util/List;

    if-nez v0, :cond_d

    .line 209
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->alternateObjectDirectories:Ljava/util/List;

    .line 210
    :cond_d
    iget-object v0, p0, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->alternateObjectDirectories:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 212
    :cond_12
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->self()Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    move-result-object p1

    return-object p1
.end method

.method public addCeilingDirectories(Ljava/util/Collection;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/io/File;",
            ">;)TB;"
        }
    .end annotation

    if-eqz p1, :cond_17

    .line 496
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_17

    :cond_d
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    .line 497
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->addCeilingDirectory(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    goto :goto_6

    .line 499
    :cond_17
    :goto_17
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->self()Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    move-result-object p1

    return-object p1
.end method

.method public addCeilingDirectories([Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/io/File;",
            ")TB;"
        }
    .end annotation

    if-eqz p1, :cond_f

    .line 515
    array-length v0, p1

    const/4 v1, 0x0

    :goto_4
    if-lt v1, v0, :cond_7

    goto :goto_f

    :cond_7
    aget-object v2, p1, v1

    .line 516
    invoke-virtual {p0, v2}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->addCeilingDirectory(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 518
    :cond_f
    :goto_f
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->self()Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    move-result-object p1

    return-object p1
.end method

.method public addCeilingDirectory(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")TB;"
        }
    .end annotation

    if-eqz p1, :cond_12

    .line 476
    iget-object v0, p0, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->ceilingDirectories:Ljava/util/List;

    if-nez v0, :cond_d

    .line 477
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->ceilingDirectories:Ljava/util/List;

    .line 478
    :cond_d
    iget-object v0, p0, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->ceilingDirectories:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 480
    :cond_12
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->self()Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    move-result-object p1

    return-object p1
.end method

.method public build()Lorg/eclipse/jgit/lib/Repository;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TR;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 625
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->setup()Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;-><init>(Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;)V

    .line 626
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->isMustExist()Z

    move-result v1

    if-eqz v1, :cond_24

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getObjectDatabase()Lorg/eclipse/jgit/lib/ObjectDatabase;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectDatabase;->exists()Z

    move-result v1

    if-eqz v1, :cond_1a

    goto :goto_24

    .line 627
    :cond_1a
    new-instance v0, Lorg/eclipse/jgit/errors/RepositoryNotFoundException;

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->getGitDir()Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/errors/RepositoryNotFoundException;-><init>(Ljava/io/File;)V

    throw v0

    :cond_24
    :goto_24
    return-object v0
.end method

.method public findGitDir()Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TB;"
        }
    .end annotation

    .line 535
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->getGitDir()Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_14

    .line 536
    new-instance v0, Ljava/io/File;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->findGitDir(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    .line 537
    :cond_14
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->self()Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    move-result-object v0

    return-object v0
.end method

.method public findGitDir(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")TB;"
        }
    .end annotation

    .line 556
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->getGitDir()Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_46

    .line 557
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->safeFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v0

    :cond_a
    if-nez p1, :cond_d

    goto :goto_46

    .line 559
    :cond_d
    new-instance v1, Ljava/io/File;

    const-string v2, ".git"

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 560
    invoke-static {v1, v0}, Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;->isGitRepository(Ljava/io/File;Lorg/eclipse/jgit/util/FS;)Z

    move-result v2

    if-eqz v2, :cond_1e

    .line 561
    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->setGitDir(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    goto :goto_46

    .line 563
    :cond_1e
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_2c

    .line 565
    :try_start_24
    invoke-static {p1, v1, v0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->getSymRef(Ljava/io/File;Ljava/io/File;Lorg/eclipse/jgit/util/FS;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->setGitDir(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;
    :try_end_2b
    .catch Ljava/io/IOException; {:try_start_24 .. :try_end_2b} :catch_36

    goto :goto_46

    .line 570
    :cond_2c
    invoke-static {p1, v0}, Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;->isGitRepository(Ljava/io/File;Lorg/eclipse/jgit/util/FS;)Z

    move-result v1

    if-eqz v1, :cond_36

    .line 571
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->setGitDir(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    goto :goto_46

    .line 575
    :catch_36
    :cond_36
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_a

    .line 576
    iget-object v1, p0, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->ceilingDirectories:Ljava/util/List;

    if-eqz v1, :cond_a

    .line 577
    invoke-interface {v1, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 581
    :cond_46
    :goto_46
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->self()Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    move-result-object p1

    return-object p1
.end method

.method public getAlternateObjectDirectories()[Ljava/io/File;
    .registers 3

    .line 259
    iget-object v0, p0, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->alternateObjectDirectories:Ljava/util/List;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/io/File;

    .line 262
    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/io/File;

    return-object v0
.end method

.method protected getConfig()Lorg/eclipse/jgit/lib/Config;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 708
    iget-object v0, p0, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->config:Lorg/eclipse/jgit/lib/Config;

    if-nez v0, :cond_a

    .line 709
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->loadConfig()Lorg/eclipse/jgit/lib/Config;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->config:Lorg/eclipse/jgit/lib/Config;

    .line 710
    :cond_a
    iget-object v0, p0, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->config:Lorg/eclipse/jgit/lib/Config;

    return-object v0
.end method

.method public getFS()Lorg/eclipse/jgit/util/FS;
    .registers 2

    .line 145
    iget-object v0, p0, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->fs:Lorg/eclipse/jgit/util/FS;

    return-object v0
.end method

.method public getGitDir()Ljava/io/File;
    .registers 2

    .line 171
    iget-object v0, p0, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->gitDir:Ljava/io/File;

    return-object v0
.end method

.method public getIndexFile()Ljava/io/File;
    .registers 2

    .line 354
    iget-object v0, p0, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->indexFile:Ljava/io/File;

    return-object v0
.end method

.method public getInitialBranch()Ljava/lang/String;
    .registers 2

    .line 391
    iget-object v0, p0, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->initialBranch:Ljava/lang/String;

    return-object v0
.end method

.method public getObjectDirectory()Ljava/io/File;
    .registers 2

    .line 193
    iget-object v0, p0, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->objectDirectory:Ljava/io/File;

    return-object v0
.end method

.method public getWorkTree()Ljava/io/File;
    .registers 2

    .line 329
    iget-object v0, p0, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->workTree:Ljava/io/File;

    return-object v0
.end method

.method public isBare()Z
    .registers 2

    .line 286
    iget-boolean v0, p0, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->bare:Z

    return v0
.end method

.method public isMustExist()Z
    .registers 2

    .line 308
    iget-boolean v0, p0, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->mustExist:Z

    return v0
.end method

.method protected loadConfig()Lorg/eclipse/jgit/lib/Config;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 724
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->getGitDir()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_43

    .line 729
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->safeFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->getGitDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "config"

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/util/FS;->resolve(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 730
    new-instance v1, Lorg/eclipse/jgit/storage/file/FileBasedConfig;

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->safeFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;-><init>(Ljava/io/File;Lorg/eclipse/jgit/util/FS;)V

    .line 732
    :try_start_1d
    invoke-virtual {v1}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->load()V
    :try_end_20
    .catch Lorg/eclipse/jgit/errors/ConfigInvalidException; {:try_start_1d .. :try_end_20} :catch_21

    return-object v1

    :catch_21
    move-exception v1

    .line 734
    new-instance v2, Ljava/lang/IllegalArgumentException;

    .line 735
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->repositoryConfigFileInvalid:Ljava/lang/String;

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    .line 736
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v4, v5

    const/4 v0, 0x1

    invoke-virtual {v1}, Lorg/eclipse/jgit/errors/ConfigInvalidException;->getMessage()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v4, v0

    .line 734
    invoke-static {v3, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 740
    :cond_43
    new-instance v0, Lorg/eclipse/jgit/lib/Config;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/Config;-><init>()V

    return-object v0
.end method

.method public readEnvironment()Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TB;"
        }
    .end annotation

    .line 405
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->readEnvironment(Lorg/eclipse/jgit/util/SystemReader;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    move-result-object v0

    return-object v0
.end method

.method public readEnvironment(Lorg/eclipse/jgit/util/SystemReader;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/util/SystemReader;",
            ")TB;"
        }
    .end annotation

    .line 421
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->getGitDir()Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_16

    const-string v0, "GIT_DIR"

    .line 422
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/util/SystemReader;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_16

    .line 424
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->setGitDir(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    .line 427
    :cond_16
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->getObjectDirectory()Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_2c

    const-string v0, "GIT_OBJECT_DIRECTORY"

    .line 428
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/util/SystemReader;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2c

    .line 430
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->setObjectDirectory(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    .line 433
    :cond_2c
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->getAlternateObjectDirectories()[Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_53

    const-string v0, "GIT_ALTERNATE_OBJECT_DIRECTORIES"

    .line 434
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/util/SystemReader;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_53

    .line 436
    sget-object v2, Ljava/io/File;->pathSeparator:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v2, v0

    move v3, v1

    :goto_43
    if-lt v3, v2, :cond_46

    goto :goto_53

    :cond_46
    aget-object v4, v0, v3

    .line 437
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v5}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->addAlternateObjectDirectory(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_43

    .line 441
    :cond_53
    :goto_53
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->getWorkTree()Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_69

    const-string v0, "GIT_WORK_TREE"

    .line 442
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/util/SystemReader;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_69

    .line 444
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->setWorkTree(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    .line 447
    :cond_69
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->getIndexFile()Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_7f

    const-string v0, "GIT_INDEX_FILE"

    .line 448
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/util/SystemReader;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_7f

    .line 450
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->setIndexFile(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    .line 453
    :cond_7f
    iget-object v0, p0, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->ceilingDirectories:Ljava/util/List;

    if-nez v0, :cond_a2

    const-string v0, "GIT_CEILING_DIRECTORIES"

    .line 454
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/util/SystemReader;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_a2

    .line 456
    sget-object v0, Ljava/io/File;->pathSeparator:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v0, p1

    :goto_92
    if-lt v1, v0, :cond_95

    goto :goto_a2

    :cond_95
    aget-object v2, p1, v1

    .line 457
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->addCeilingDirectory(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_92

    .line 461
    :cond_a2
    :goto_a2
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->self()Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    move-result-object p1

    return-object p1
.end method

.method protected requireGitDirOrWorkTree()V
    .registers 3

    .line 635
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->getGitDir()Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_19

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->getWorkTree()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_d

    goto :goto_19

    .line 636
    :cond_d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 637
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->eitherGitDirOrWorkTreeRequired:Ljava/lang/String;

    .line 636
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_19
    :goto_19
    return-void
.end method

.method protected safeFS()Lorg/eclipse/jgit/util/FS;
    .registers 2

    .line 783
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v0

    if-eqz v0, :cond_b

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v0

    goto :goto_d

    :cond_b
    sget-object v0, Lorg/eclipse/jgit/util/FS;->DETECTED:Lorg/eclipse/jgit/util/FS;

    :goto_d
    return-object v0
.end method

.method protected final self()Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TB;"
        }
    .end annotation

    return-object p0
.end method

.method public setBare()Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TB;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 274
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->setIndexFile(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    .line 275
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->setWorkTree(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    const/4 v0, 0x1

    .line 276
    iput-boolean v0, p0, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->bare:Z

    .line 277
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->self()Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    move-result-object v0

    return-object v0
.end method

.method public setFS(Lorg/eclipse/jgit/util/FS;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/util/FS;",
            ")TB;"
        }
    .end annotation

    .line 135
    iput-object p1, p0, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->fs:Lorg/eclipse/jgit/util/FS;

    .line 136
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->self()Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    move-result-object p1

    return-object p1
.end method

.method public setGitDir(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")TB;"
        }
    .end annotation

    .line 160
    iput-object p1, p0, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->gitDir:Ljava/io/File;

    const/4 p1, 0x0

    .line 161
    iput-object p1, p0, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->config:Lorg/eclipse/jgit/lib/Config;

    .line 162
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->self()Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    move-result-object p1

    return-object p1
.end method

.method public setIndexFile(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")TB;"
        }
    .end annotation

    .line 344
    iput-object p1, p0, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->indexFile:Ljava/io/File;

    .line 345
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->self()Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    move-result-object p1

    return-object p1
.end method

.method public setInitialBranch(Ljava/lang/String;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TB;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/InvalidRefNameException;
        }
    .end annotation

    .line 372
    invoke-static {p1}, Lorg/eclipse/jgit/util/StringUtils;->isEmptyOrNull(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string p1, "master"

    .line 373
    iput-object p1, p0, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->initialBranch:Ljava/lang/String;

    goto :goto_22

    .line 375
    :cond_b
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "refs/heads/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/lib/Repository;->isValidRefName(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_27

    .line 379
    iput-object p1, p0, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->initialBranch:Ljava/lang/String;

    .line 381
    :goto_22
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->self()Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    move-result-object p1

    return-object p1

    .line 376
    :cond_27
    new-instance v0, Lorg/eclipse/jgit/api/errors/InvalidRefNameException;

    .line 377
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->branchNameInvalid:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 376
    invoke-direct {v0, p1}, Lorg/eclipse/jgit/api/errors/InvalidRefNameException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setMustExist(Z)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)TB;"
        }
    .end annotation

    .line 298
    iput-boolean p1, p0, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->mustExist:Z

    .line 299
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->self()Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    move-result-object p1

    return-object p1
.end method

.method public setObjectDirectory(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")TB;"
        }
    .end annotation

    .line 183
    iput-object p1, p0, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->objectDirectory:Ljava/io/File;

    .line 184
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->self()Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    move-result-object p1

    return-object p1
.end method

.method public setWorkTree(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")TB;"
        }
    .end annotation

    .line 319
    iput-object p1, p0, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->workTree:Ljava/io/File;

    .line 320
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->self()Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    move-result-object p1

    return-object p1
.end method

.method public setup()Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TB;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 600
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->requireGitDirOrWorkTree()V

    .line 601
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->setupGitDir()V

    .line 602
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->setupWorkTree()V

    .line 603
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->setupInternals()V

    .line 604
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->self()Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    move-result-object v0

    return-object v0
.end method

.method protected setupGitDir()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 649
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->getGitDir()Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_30

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->getWorkTree()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_30

    .line 650
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->getWorkTree()Ljava/io/File;

    move-result-object v1

    const-string v2, ".git"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 651
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_21

    .line 652
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->setGitDir(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    goto :goto_30

    .line 654
    :cond_21
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->getWorkTree()Ljava/io/File;

    move-result-object v1

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->safeFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v2

    invoke-static {v1, v0, v2}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->getSymRef(Ljava/io/File;Ljava/io/File;Lorg/eclipse/jgit/util/FS;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->setGitDir(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    :cond_30
    :goto_30
    return-void
.end method

.method protected setupInternals()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 696
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->getObjectDirectory()Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_1d

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->getGitDir()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1d

    .line 697
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->safeFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->getGitDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "objects"

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/util/FS;->resolve(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->setObjectDirectory(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    :cond_1d
    return-void
.end method

.method protected setupWorkTree()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 669
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v0

    if-nez v0, :cond_b

    .line 670
    sget-object v0, Lorg/eclipse/jgit/util/FS;->DETECTED:Lorg/eclipse/jgit/util/FS;

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->setFS(Lorg/eclipse/jgit/util/FS;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    .line 674
    :cond_b
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->isBare()Z

    move-result v0

    if-nez v0, :cond_1e

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->getWorkTree()Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_1e

    .line 675
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->guessWorkTreeOrFail()Ljava/io/File;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->setWorkTree(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    .line 677
    :cond_1e
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->isBare()Z

    move-result v0

    if-nez v0, :cond_49

    .line 682
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->getGitDir()Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_35

    .line 683
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->getWorkTree()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->setGitDir(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    .line 684
    :cond_35
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->getIndexFile()Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_49

    .line 685
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->getGitDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "index"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->setIndexFile(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    :cond_49
    return-void
.end method
